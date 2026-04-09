/*
 * Licensed to the Apache Software Foundation (ASF) under one
 * or more contributor license agreements.  See the NOTICE file
 * distributed with this work for additional information
 * regarding copyright ownership.  The ASF licenses this file
 * to you under the Apache License, Version 2.0 (the
 * "License"); you may not use this file except in compliance
 * with the License.  You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */

// The only required parameter is "productionRunId".
// The "actionForm" parameter triggers actions (see "ProductionRunSimpleEvents.xml").
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.entity.util.EntityUtil
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.manufacturing.jobshopmgt.ProductionRun
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.DelegatorFactory
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.base.util.UtilMisc

productionRunId = parameters.productionRunId ?: parameters.workEffortId
String masterProductionId = productionRunId
logInfo("Master production: " + masterProductionId)

Set<String> collectedIds = new HashSet<>()
collectedIds.add(masterProductionId)
workEffortAndContents=[]
def findRelatedProductions
findRelatedProductions = { String parentId ->
    // Find both parent → child and child → parent relationships
    def assocList = EntityQuery.use(delegator)
        .from("WorkEffort")
        .where("workEffortParentId" ,parentId)
        .queryList()

    assocList.each { assoc ->
        // Include both directions
        def relatedId = assoc.workEffortId
        workEffortContent=from('WorkEffortContentMange').where('workEffortId',relatedId).queryFirst()
        if(workEffortContent){
            workEffortAndContents.add(workEffortContent)
        }
        if (!collectedIds.contains(relatedId)) {
            collectedIds.add(relatedId)
        }
    }
}

// Start recursion
findRelatedProductions(masterProductionId)
logInfo('Routing Task List' + workEffortAndContents)
context.workEffortAndContents=workEffortAndContents


if (productionRunId) {
    ProductionRun productionRun = new ProductionRun(productionRunId, delegator, dispatcher)
    if (productionRun.exist()) {
        productionRunId = productionRun.getGenericValue().workEffortId
        context.productionRunId = productionRunId
        context.productionRun = productionRun.getGenericValue()

        // Find all the order items to which this production run is linked.
        orderItems = from("WorkOrderItemFulfillment").where("workEffortId", productionRunId).queryList()
        if (orderItems) {
            context.orderItems = orderItems
        }

        quantityToProduce = productionRun.getGenericValue().get("quantityToProduce") ?: 0.0
        rework = productionRun.getGenericValue().get("rework") ?: 0.0
        // Find the inventory items produced
        inventoryItems = from("WorkEffortInventoryProduced").where("workEffortId", productionRunId).queryList()
        context.inventoryItems = inventoryItems
        if (inventoryItems) {
            lastWorkEffortInventoryProduced = (GenericValue)inventoryItems.get(inventoryItems.size() - 1)
            lastInventoryItem = lastWorkEffortInventoryProduced.getRelatedOne("InventoryItem", false)
            context.lastLotId = lastInventoryItem.lotId
        }

        // Find if the production run can produce inventory.
        quantityProduced = productionRun.getGenericValue().quantityProduced ?: 0.0
        quantityRejected = productionRun.getGenericValue().quantityRejected ?: 0.0
        quantityToProduced = productionRun.getGenericValue().quantityToProduce ?: 0.0
        lastTask = productionRun.getLastProductionRunRoutingTask()
        quantityDeclared = lastTask ? (lastTask.quantityProduced ?: 0.0) : 0.0 
        
        context.canDeclareAndProduce = "N"
        
        if (lastTask && (("PRUN_RUNNING".equals(lastTask.currentStatusId) || "PRUN_RUN_END".equals(lastTask.currentStatusId)) || "PRUN_COMPLETED".equals(lastTask.currentStatusId))) {
            context.canDeclareAndProduce = "Y"
        }
        maxQuantity = quantityDeclared 
        logInfo("test" + quantityProduced)
        logInfo("test" + maxQuantity)
        productionRunData = [:]
        productionRunData.workEffortId = productionRunId
        productionRunData.workOrderId = productionRun.getGenericValue().workOrderId
        productionRunData.productId = productionRun.getProductProduced().productId
        productionRunData.rework=rework
        productionRunData.product = productionRun.getProductProduced()
        if (maxQuantity > 0 && !"WIP".equals(productionRun.getProductProduced().productTypeId)
                &&(rework)) {
            productionRunData.quantity = maxQuantity
            context.canProduce = "Y"
        }
        productionRunData.quantityToProduce = quantityToProduce
        productionRunData.quantityProduced = quantityProduced
        productionRunData.quantityRejected = quantityRejected
        
        productionRunData.quantityRemaining = quantityToProduce - quantityProduced
        productionRunData.estimatedCompletionDate = productionRun.getEstimatedCompletionDate()
        productionRunData.productionRunName = productionRun.getProductionRunName()
        productionRunData.description = productionRun.getDescription()
        productionRunData.estimatedStartDate = productionRun.getEstimatedStartDate()
        productionRunData.actualStartDate = productionRun.getGenericValue().getTimestamp("actualStartDate")
        productionRunData.actualCompletionDate = productionRun.getGenericValue().getTimestamp("actualCompletionDate")
        productionRunData.currentStatusId = productionRun.getGenericValue().currentStatusId
        productionRunData.facilityId = productionRun.getGenericValue().facilityId
        
        manufacturer = from("WorkEffortPartyAssignment").where("workEffortId", productionRunId, "roleTypeId", "MANUFACTURER").filterByDate().queryFirst()
        if (manufacturer){
            productionRunData.manufacturerId = manufacturer.partyId
        }
        context.productionRunData = productionRunData
        updateForm =parameters.updateForm
        actionForm = parameters.actionForm ?: "beforeActionProductionRun"
        context.actionForm = actionForm
        logInfo("productionrun data" + productionRunData)
        //---------------
        // Routing tasks
        //---------------
        // routingTask update sub-screen

        routingTaskId = parameters.routingTaskId
        qualtityEnd =parameters.qualityEnd
        if (routingTaskId && qualtityEnd){
             routingTask = from("WorkEffort").where("workEffortId", routingTaskId).queryOne()
                routingTask.actualQualityCompletionDate =UtilDateTime.nowTimestamp()
            routingTask.store()  
        }
        def reworkTasks = from("WorkEffort")
        .where("workEffortParentId", productionRunId)
        .queryList()

        if (routingTaskId && ("UpdateRoutingTask".equals(actionForm) || "EditRoutingTask".equals(actionForm))) {
            context.routingTaskId=parameters.routingTaskId
            logInfo("start button" + context.routingTaskId)
            routingTask = from("WorkEffort").where("workEffortId", routingTaskId).queryOne()
            routingTask.percentComplete = 75
            if("ChnagerRoutingTask".equals(updateForm)){
                routingTask.currentStatusId="PRUN_RUN_QC"
            }
            if(routingTask.actualQualityStartDate == null) {
                routingTask.actualQualityStartDate =UtilDateTime.nowTimestamp()
            }
            routingTask.store()
            logInfo("actualQualityStartDate"  + routingTask.actualQualityStartDate)
            Map routingTaskData = routingTask.getAllFields()
            routingTaskData.estimatedSetupMillis = routingTask.getDouble("estimatedSetupMillis")
            routingTaskData.estimatedMilliSeconds = routingTask.getDouble("estimatedMilliSeconds")
            context.routingTaskData = routingTaskData
            routingTaskData.partyId = userLogin.partyId
            context.routingTaskId = routingTaskId
            logInfo('routing Task ' + routingTaskData)
            // Get the list of deliverable products, i.e. the WorkEffortGoodStandard entries
            // with workEffortGoodStdTypeId = "PRUNT_PROD_DELIV":
            // first of all we get the template task (the routing task)
            templateTaskAssoc = from("WorkEffortAssoc").where("workEffortIdTo", routingTask.workEffortId, "workEffortAssocTypeId", "WORK_EFF_TEMPLATE").filterByDate().queryFirst()
            templateTask = [:]
            if (templateTaskAssoc) {
                templateTask = templateTaskAssoc.getRelatedOne("FromWorkEffort", false)
            }
            delivProducts = []
            if (templateTask) {
                delivProducts = EntityUtil.filterByDate(templateTask.getRelated("WorkEffortGoodStandard", [workEffortGoodStdTypeId : "PRUNT_PROD_DELIV"], null, false))
            }
            context.delivProducts = delivProducts
            // Get the list of delivered products, i.e. inventory items
            prunInventoryProduced = from("WorkEffortAndInventoryProduced").where("workEffortId", routingTaskId).queryList()
            context.prunInventoryProduced = prunInventoryProduced
        }

        //  RoutingTasks list
        List productionRunRoutingTasks = productionRun.getProductionRunRoutingTasks()
        String startTaskId = null // which production run task is ready to start and has the [Start] buton next to it
        String issueTaskId = null // which production run task is ready to have products issued with [Issue Components] button
        String completeTaskId = null // which task has the [Complete] button next to it
        String endTaskId = null
        String declareTaskId =null
        String reworkButton = null
        productionRunRoutingTasks.each { task ->
            // only PRUN_RUNNING tasks can have items issued or production run completed
            if ("PRUN_RUNNING".equals(task.currentStatusId) ){
                components = from("WorkEffortGoodStandard").where("workEffortId", task.workEffortId, "workEffortGoodStdTypeId", "PRUNT_PROD_NEEDED", "statusId", "WEGS_CREATED").queryList()
                if (components) {
                    issueTaskId = task.workEffortId
                }
            } 
            if (("PRUN_RUN_END".equals(task.currentStatusId))) {
                declareTaskId = task.workEffortId
            }
            if (("PRUN_RUN_QC".equals(task.currentStatusId))) {
                completeTaskId = task.workEffortId
            }
            if("PRUN_RUNNING".equals(task.currentStatusId) && !issueTaskId){
                endTaskId = task.workEffortId
            }
            // the first CREATED and SCHEDULED task will be the startTaskId.  As the issue and complete tasks are filled out this condition will no longer be true
            if (!startTaskId &&
                  !issueTaskId &&
                  !completeTaskId &&
                  !endTaskId &&
                  !declareTaskId &&
                  ("PRUN_CREATED".equals(task.currentStatusId) ||
                   "PRUN_SCHEDULED".equals(task.currentStatusId) ||
                   "PRUN_DOC_PRINTED".equals(task.currentStatusId))) {
                startTaskId = task.workEffortId
            }
            
        }
        context.productionRunRoutingTasks = productionRunRoutingTasks
        context.startTaskId = (startTaskId ? startTaskId: "null")
        context.issueTaskId = (issueTaskId? issueTaskId: "null")
         rendoutingTaskId = parameters.workEffortId
        logInfo('workEffort End')
        if (rendoutingTaskId && ("EndProduction".equals(actionForm) )) {
            logInfo('workEffort End')
            routingTask = from("WorkEffort").where("workEffortId", rendoutingTaskId).queryOne()
            startTime = UtilDateTime.nowTimestamp()
            routingTask.actualCompletionDate=startTime
            logInfo('workEffort End' + routingTask)
            routingTask.store()
            startTaskId=rendoutingTaskId
        }
      logInfo('workEffort End' + startTaskId)
       if(parameters.end){
        context.endTaskId=null
       }
       else{
        context.endTaskId = (endTaskId? endTaskId: "null")
       }
        
        
        logInfo('task end'+ endTaskId)
        context.completeTaskId = (completeTaskId != null? completeTaskId: "null")

        //  Product components list
        productionRunComponents = productionRun.getProductionRunComponents()
        productionRunComponentsData = []
        productionRunComponentsDataReadyForIssuance = []
        productionRunComponentsAlreadyIssued = []
        if (productionRunComponents) {
            productionRunComponents.each { component ->
                product = component.getRelatedOne("Product", false)
                componentName = product.getString("internalName")
                productionRunTask = component.getRelatedOne("WorkEffort", false)
                workEffortName = productionRunTask.getString("workEffortName")
                Map componentData = component.getAllFields()
                componentData.internalName = componentName
                componentData.workEffortName = workEffortName
                componentData.facilityId = productionRunTask.facilityId
                issuances = from("WorkEffortAndInventoryAssign").where("workEffortId", component.workEffortId, "productId", product.productId).queryList()
                totalIssued = 0.0
                issuances.each { issuance ->
                    issued = issuance.quantity
                    if (issued) {
                        totalIssued += issued
                    }
                }
                returns = from("WorkEffortAndInventoryProduced").where("workEffortId", component.workEffortId , "productId", product.productId).queryList()
                totalReturned = 0.0
                returns.each { returned ->
                    returnDetail = from("InventoryItemDetail").where("inventoryItemId", returned.inventoryItemId).orderBy("inventoryItemDetailSeqId").queryFirst()
                    if (returnDetail) {
                        qtyReturned = returnDetail.quantityOnHandDiff
                        if (qtyReturned) {
                            totalReturned += qtyReturned
                        }
                    }
                }
                componentData.issuedQuantity = totalIssued
                componentData.returnedQuantity = totalReturned
                componentData.currentStatusId = productionRunTask.currentStatusId
                if ("PRUN_RUNNING".equals(productionRunTask.currentStatusId) || "PRUN_RUN_END".equals(productionRunTask.currentStatusId)) {
                    componentData.isRunning = "Y"
                } else {
                    componentData.isRunning = "null"
                }
                productionRunComponentsData.add(componentData)
                if (("PRUN_RUNNING".equals(productionRunTask.currentStatusId) || "PRUN_RUN_END".equals(productionRunTask.currentStatusId) ) && "WEGS_CREATED".equals(component.getString("statusId"))) {
                    productionRunComponentsDataReadyForIssuance.add(componentData)
                } else if (totalIssued > 0.0) {
                    productionRunComponentsAlreadyIssued.add(componentData)
                }
            }
        }
        // Content
        productionRunContents = from("WorkEffortContentAndInfo").where("workEffortId", productionRunId).orderBy("-fromDate").filterByDate().queryList()
        context.productionRunContents = productionRunContents
        context.productionRunComponents = productionRunComponents
        context.productionRunComponentsData = productionRunComponentsData
        context.productionRunComponentsDataReadyForIssuance = productionRunComponentsDataReadyForIssuance
        context.productionRunComponentsAlreadyIssued = productionRunComponentsAlreadyIssued
    }

}


