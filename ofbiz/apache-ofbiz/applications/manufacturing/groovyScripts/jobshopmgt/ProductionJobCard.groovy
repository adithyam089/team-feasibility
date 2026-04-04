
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
            if(inventory.createdStamp){
                context.invDate= inventory.createdStamp.toLocalDate().toString()
            }else{
                context.invDate=null
            }
        }
        }
       logInfo("task"+ context.productionRunRoutingTasks.estimatedMilliSeconds)
       logInfo("material"+ context.productionRunComponents)
    }
    workorder=from("partyOrder").where('productionRunId',productionRunId).queryOne()
    if(workorder){
    partyDetail=from("WorkOrder").where('workOrderNumber',workorder.poNumber).queryOne()
    if(partyDetail.createdStamp){
        context.workDate=UtilDateTime.toDateString(partyDetail.createdStamp , "MM/dd/yyyy")
    }else{
        context.workDate=null
    }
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
def delegator = delegator ?: DelegatorFactory.getDelegator("default")

// Step 1️⃣: Prepare collected list
def productionList = collectedIds?.collect { it.toString() } ?: []
if (productionList.isEmpty()) {
    logInfo("No production IDs found in collectedIds.")
    context.productionTree = []
    return
}

// Step 2️⃣: Fetch all WORK_EFF_PRECEDENCY relationships
def assocs = EntityQuery.use(delegator)
    .from("WorkEffortAssoc")
    .where("workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
    .queryList()

// Step 3️⃣: Build Parent → Children map (Parent = workEffortIdTo, Child = workEffortIdFrom)
def childrenMap = [:].withDefault { [] }
def childCount = [:].withDefault { 0 }

assocs.each { assoc ->
    def parent = assoc.workEffortIdTo
    def child  = assoc.workEffortIdFrom
    if (productionList.contains(parent) && productionList.contains(child)) {
        if (!childrenMap[parent].contains(child)) {
            childrenMap[parent] << child
        }
        childCount[child]++
    }
}

// Step 4️⃣: Identify top-level parents (those never appear as children)
def allChildren = childrenMap.values().flatten().unique()
def allParents = childrenMap.keySet()
def roots = allParents.findAll { !allChildren.contains(it) }

// Fallback: if no roots found, take unique parents
if (roots.isEmpty() && !allParents.isEmpty()) {
    roots = [allParents[0]]
}

// Step 5️⃣: Define color logic for statuses
def getStatusColors = { statusId ->
    switch (statusId) {
        case "PRUN_CREATED":     return [color: "#add8e6", text: "#000"] // light blue
        case "PRUN_CLOSED":      return [color: "#001f3f", text: "#fff"] // navy blue
        case "PRUN_SCHEDULED":   return [color: "#007bff", text: "#fff"] // blue
        case "PRUN_DOC_PRINTED": return [color: "#00ffff", text: "#000"] // cyan
        case "PRUN_RUNNING":     return [color: "#ff9800", text: "#000"] // orange
        case "PRUN_COMPLETED":   return [color: "#4caf50", text: "#fff"] // green
        default:                 return [color: "#2f3e46", text: "#fff"] // dark gray
    }
}

// Step 6️⃣: Recursive builder
def buildTree
buildTree = { String parentId, Set visited = [] ->
    if (visited.contains(parentId)) return null
    visited << parentId

    def we = EntityQuery.use(delegator)
        .from("WorkEffort")
        .where("workEffortId", parentId)
        .queryOne()

    def statusId = we?.currentStatusId ?: ""
    def colors = getStatusColors(statusId)

    def node = [
        workEffortId: parentId,
        description : we?.workEffortName ?: (we?.description ?: ""),
        color       : colors.color,
        textcolor   : colors.text,
        children    : []
    ]

    if (childrenMap[parentId]) {
        node.children = childrenMap[parentId]
            .collect { buildTree(it, visited.clone()) }
            .findAll { it != null }
    }

    return node
}

// Step 7️⃣: Build trees for top-level parents (like 37004)
def trees = roots.collect { buildTree(it) }.findAll { it != null }

// Step 8️⃣: Set in context
context.productionTree = trees
logInfo("✅ Final Production Tree (Parent=To, Child=From): " + trees)

}

logInfo('Uploaded file found; processing sub-content'+ productionRunId)

// def delegator = delegator ?: DelegatorFactory.getDelegator("default")

// def findRoot
// findRoot = { String workEffortId ->
//     def parentAssoc = EntityQuery.use(delegator)
//         .from("WorkEffortAssoc")
//         .where("workEffortIdTo", workEffortId,
//                "workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
//         .queryFirst()

//     if (parentAssoc) {
//         return findRoot(parentAssoc.workEffortIdFrom)
//     }
//     return workEffortId
// }

// def rootWorkEffortId = findRoot(productionRunId)

// // Prevent infinite loops
// def visited = [] as Set

// def buildTree
// buildTree = { String workEffortId ->
//     if (!workEffortId || visited.contains(workEffortId)) return null
//     visited << workEffortId

//     def workEffort = EntityQuery.use(delegator)
//         .from("WorkEffort")
//         .where("workEffortId", workEffortId)
//         .queryOne()

//     if (!workEffort) return null

//     def node = [
//         workEffortId: workEffort.workEffortId,
//         description : workEffort.workEffortName ?: "No Description",
//         children    : []
//     ]

//     // Only go forward in precedence
//     def assocList = EntityQuery.use(delegator)
//         .from("WorkEffortAssoc")
//         .where("workEffortIdFrom", workEffortId,
//                "workEffortAssocTypeId", "WORK_EFF_PRECEDENCY")
//         .queryList()

//     assocList.each { assoc ->
//         def childNode = buildTree(assoc.workEffortIdTo)
//         if (childNode) node.children << childNode
//     }

//     return node
// }

// def treeData = buildTree(rootWorkEffortId)
// context.productionRunTree = treeData

// logInfo("Tree built successfully: root=${rootWorkEffortId}, nodes=${visited.size()}")
