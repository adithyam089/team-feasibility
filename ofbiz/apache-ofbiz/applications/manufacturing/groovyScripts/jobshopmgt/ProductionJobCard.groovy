
import org.apache.ofbiz.manufacturing.jobshopmgt.ProductionRun
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.entity.util.EntityUtilProperties
import java.sql.Timestamp
import java.util.Calendar
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.service.ServiceUtil

productionRunId = parameters.workEffort

logInfo('Uploaded file found; processing sub-content'+ productionRunId)
if (productionRunId) {
    ProductionRun productionRun = new ProductionRun(productionRunId, delegator, dispatcher)
    if (productionRun.exist()) {
        productionRunId = productionRun.getGenericValue().workEffortId
        context.productionRunId = productionRunId
        context.productionRun = productionRun.getGenericValue()
        quantityProduced = productionRun.getGenericValue().quantityProduced ?: 0.0
        quantityRejected = productionRun.getGenericValue().quantityRejected ?: 0.0
        rework = productionRun.getGenericValue().rework ?: 0.0
        // Prepare production run header data
        productionRunData = [:]
        productionRunData.productionRunId = productionRunId
        productionRunData.productId = productionRun.getProductProduced().productId
        productionRunData.currentStatusId = productionRun.getGenericValue().currentStatusId
        productionRunData.facilityId = productionRun.getGenericValue().facilityId
        productionRunData.workEffortName = productionRun.getProductionRunName()
        productionRunData.description = productionRun.getDescription()
        productionRunData.quantity = productionRun.getQuantity()
        productionRunData.estimatedStartDate = productionRun.getEstimatedStartDate()
        productionRunData.quantityProduced = quantityProduced
        productionRunData.quantityRejected = quantityRejected
        productionRunData.rework = rework
        productionRunData.estimatedCompletionDate = productionRun.getEstimatedCompletionDate()
        productionRunData.actualCompletionDate = productionRun.getGenericValue().getTimestamp("actualCompletionDate")
        if(productionRunData.actualCompletionDate){
        context.completionProduction=productionRunData.actualCompletionDate.toLocalDate().toString()
        }
        product=from('Product').where('productId',productionRun.getProductProduced().productId).queryOne()
        if(product){
        context.product=product
        }
		manufacturer = from("WorkEffortPartyAssignment").where("workEffortId", productionRunId, "roleTypeId", "MANUFACTURER").filterByDate().queryFirst()
        if (manufacturer){
            productionRunData.manufacturerId = manufacturer.partyId
        }
        context.productionRunData = productionRunData
        logInfo("Load Production Data" + context.productionRunData)
        context.productionRunRoutingTasks = productionRun.getProductionRunRoutingTasks()
        context.productionRunComponents = productionRun.getProductionRunComponents()
        productionRunComponents = productionRun.getProductionRunComponents()
        context.lengthProduction=productionRunComponents.size
        context.quantity = productionRun.getQuantity()
        inventoryItems = from("WorkEffortInventoryProduced").where("workEffortId", productionRunId).queryList()
        context.inventoryItems = inventoryItems
        if(inventoryItems){
        inventoryItems.each {inventory ->
          context.invDate= inventory.createdStamp.toLocalDate().toString()

        }
        }
       logInfo("task"+ context.productionRunRoutingTasks.estimatedMilliSeconds)
       logInfo("material"+ context.productionRunComponents)
    }
    workorder=from("partyOrder").where('productionRunId',productionRunId).queryOne()
    if(workorder){
    partyDetail=from("WorkOrder").where('workOrderNumber',workorder.poNumber).queryOne()
    context.workDate=UtilDateTime.toDateString(partyDetail.createdStamp , "MM/dd/yyyy")
    context.customer=partyDetail.customerName
    context.order=partyDetail.orderNumber
    context.workOrderNumber=partyDetail.workOrderNumber
    context.orderDate=UtilDateTime.toDateString(partyDetail.orderDate, "MM/dd/yyyy")
    context.productType=partyDetail.productType
    logInfo('party changes'+ partyDetail)
    context.partyDetail=partyDetail
    }


def delegator = delegator ?: DelegatorFactory.getDelegator("default")

def rootId = productionRunId
if (!rootId) {
    context.errorMessage = "Missing workEffortId or masterProductionId"
    return
}

// --- Color helper ---
def getColorData = { workEffort ->
    def color = "#5584f1ff"
    def textcolor = "white"

    switch (workEffort.currentStatusId) {
        case "PRUN_CREATED":
            color = "blue"
            textcolor = "white"
            break
        case "PRUN_RUNNING":
            color = "yellow"
            textcolor = "black"
            break
        case "PRUN_COMPLETED":
            color = "green"
            textcolor = "white"
            break
    }

    return [ color: color, textcolor: textcolor ]
}

// --- Recursive closure to build the tree ---
def buildTree
buildTree = { String parentId ->
    def parent = EntityQuery.use(delegator)
        .from("WorkEffort")
        .where("workEffortId", parentId)
        .queryOne()

    if (!parent) return null

    def colorInfo = getColorData(parent)

    // find direct children (where parentId = workEffortIdFrom)
    def childrenAssocs = EntityQuery.use(delegator)
        .from("WorkEffortAssoc")
        .where("workEffortIdFrom", parentId,
               "workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
        .queryList()

    def childNodes = []
    childrenAssocs.each { assoc ->
        def childId = assoc.workEffortIdTo
        def childNode = buildTree.call(childId)
        if (childNode) {
            childNodes.add(childNode)
        }
    }

    return [
        workEffortId: parent.workEffortId,
        workEffortName: parent.workEffortName,
        currentStatusId: parent.currentStatusId,
        color: colorInfo.color,
        textcolor: colorInfo.textcolor,
        children: childNodes
    ]
}

// --- Find the root (top-most parent) ---
def findTopParent
findTopParent = { String currentId ->
    def parentAssoc = EntityQuery.use(delegator)
        .from("WorkEffortAssoc")
        .where("workEffortIdTo", currentId,
               "workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
        .queryFirst()

    if (parentAssoc) {
        return findTopParent.call(parentAssoc.workEffortIdFrom)
    }
    return currentId
}

def topParentId = findTopParent.call(rootId)
def tree = buildTree.call(topParentId)

context.productionTree = tree
logInfo("Production hierarchy: ${tree}")

}
