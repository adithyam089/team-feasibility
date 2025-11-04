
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
    String masterProductionId = productionRunId
logInfo("Master production: " + masterProductionId)

Set<String> collectedIds = new HashSet<>()
collectedIds.add(masterProductionId)
def colorDataWithProduction=[]
def findRelatedProductions
findRelatedProductions = { String parentId ->
    // Find both parent → child and child → parent relationships
    def assocList = EntityQuery.use(delegator)
        .from("WorkEffortAssoc")
        .where(EntityCondition.makeCondition([
            EntityCondition.makeCondition("workEffortIdTo", EntityOperator.EQUALS, parentId),
            EntityCondition.makeCondition("workEffortIdFrom", EntityOperator.EQUALS, parentId)
        ], EntityOperator.OR))
        .queryList()

    assocList.each { assoc ->
        // Include both directions
        def data=[:]
        def relatedId = assoc.workEffortIdFrom == parentId ? assoc.workEffortIdTo : assoc.workEffortIdFrom
        if (!collectedIds.contains(relatedId)) {
            workEffort=from('WorkEffort').where('workEffortId',relatedId).queryFirst()
            if(workEffort.currentStatusId == 'PRUN_CREATED'){
                data.put("color", "blue")
                data.put("textcolor", "white")
                data.put("workEffortId", relatedId)
            }else if(workEffort.currentStatusId == 'PRUN_RUNNING'){
                data.put("color", "yellow")
                data.put("textcolor", "black")
                data.put("workEffortId", relatedId)
            }else if(workEffort.currentStatusId == 'PRUN_COMPLETED'){
                data.put("color", "green")
                data.put("textcolor", "white")
                data.put("workEffortId", relatedId)
            }else{
                data.put("color", "#376ce7ff")
                data.put("textcolor", "white")
                data.put("workEffortId", relatedId)
            }
            colorDataWithProduction.add(data)
            collectedIds.add(relatedId)
            findRelatedProductions(relatedId)
        }
    }
}
workEffortParent=from('WorkEffort').where('workEffortId',masterProductionId).queryFirst()
if(workEffortParent.currentStatusId == 'PRUN_CREATED'){
    colorDataWithProduction.add(["color":"blue","workEffortId":masterProductionId])
        
            }else if(workEffortParent.currentStatusId == 'PRUN_RUNNING'){
                colorDataWithProduction.add(["textcolor":"black","color":"yellow","workEffortId":masterProductionId])
            
            }else if(workEffortParent.currentStatusId == 'PRUN_COMPLETED'){
                colorDataWithProduction.add(["textcolor":"white","color":"green","workEffortId":masterProductionId])
                
            }
            else if(workEffortParent.currentStatusId == 'PRUN_CREATED'){
                colorDataWithProduction.add(["textcolor":"white","color":"blue","workEffortId":masterProductionId])
            }else{
                colorDataWithProduction.add(["textcolor":"white","color":"#5584f1ff","workEffortId":masterProductionId])
                
            }

logInfo('Test color' + colorDataWithProduction)
// Start recursion
findRelatedProductions(masterProductionId)

logInfo("All related productions: " + collectedIds)
context.listProduction = colorDataWithProduction
}

logInfo('Uploaded file found; processing sub-content'+ productionRunId)

def delegator = delegator ?: DelegatorFactory.getDelegator("default")

// 🔹 Step 1: Find the topmost (root) production run
def findRoot
findRoot = { String workEffortId ->
    def parentAssoc = EntityQuery.use(delegator)
        .from("WorkEffortAssoc")
        .where("workEffortIdTo", workEffortId,
               "workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
        .queryFirst()

    if (parentAssoc) {
        // keep going up until no parent
        return findRoot(parentAssoc.workEffortIdFrom)
    } else {
        return workEffortId
    }
}

// 🔹 Step 2: Recursively find all child runs
def findChildren
findChildren = { String parentId ->
    def childAssocs = EntityQuery.use(delegator)
        .from("WorkEffortAssoc")
        .where("workEffortIdFrom", parentId,
               "workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
        .queryList()

    def children = []
    childAssocs.each { assoc ->
        def childId = assoc.workEffortIdTo
        def childRun = EntityQuery.use(delegator)
            .from("WorkEffort")
            .where("workEffortId", childId)
            .queryOne()

        if (childRun) {
            def node = [
                workEffortId : childRun.workEffortId,
                workEffortName : childRun.workEffortName,
                statusId : childRun.currentStatusId,
                children : findChildren(childRun.workEffortId)
            ]
            children.add(node)
        }
    }
    return children
}

// 🔹 Step 3: Start with any run, find root, then full tree
def startId = productionRunId // replace with your productionRunId
def rootId = findRoot(startId)

def rootRun = EntityQuery.use(delegator)
    .from("WorkEffort")
    .where("workEffortId", rootId)
    .queryOne()

def productionTree = [
    workEffortId : rootRun.workEffortId,
    workEffortName : rootRun.workEffortName,
    statusId : rootRun.currentStatusId,
    children : findChildren(rootRun.workEffortId)
]

// 🔹 Pass to UI or JSON
context.productionRunTree = productionTree
logInfo("test " +productionTree )