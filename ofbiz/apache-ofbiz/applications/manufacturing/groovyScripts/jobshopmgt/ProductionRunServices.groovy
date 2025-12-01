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

import org.apache.ofbiz.service.GenericServiceException
import org.apache.ofbiz.entity.GenericEntityException
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.base.util.UtilMisc
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.manufacturing.jobshopmgt.ProductionRun
import org.apache.ofbiz.manufacturing.techdata.TechDataServices
import org.apache.ofbiz.entity.util.EntityUtil
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilGenerics
import org.apache.ofbiz.service.ModelService;

// Define module name (for logging)
module = "ProductionRunServices.groovy"
import org.apache.ofbiz.entity.util.EntityUtil;
import org.apache.ofbiz.manufacturing.bom.BOMNode;
import org.apache.ofbiz.manufacturing.bom.BOMTree;
import org.apache.ofbiz.manufacturing.techdata.TechDataServices;
import org.apache.ofbiz.manufacturing.jobshopmgt.ProductionRun

/**
 * Assign the selected party to the production run or task.
 */
def createProductionRunPartyAssign() {
    parameters.statusId = "PRTYASGN_ASSIGNED"
    if (!parameters.workEffortId) {
        parameters.workEffortId = parameters.productionRunId
    }

    Map serviceResult = run service: "assignPartyToWorkEffort", with: parameters
    if (ServiceUtil.isError(serviceResult)) {
        return serviceResult
    }
    return [successMessage: null, productionRunId: parameters.workEffortId]
}

/**
 *Associate the production run to another production run
 */
def createProductionRunAssoc() {
    Map serviceContext = [workEffortAssocTypeId: "WORK_EFF_PRECEDENCY"]
    if ("WF_PREDECESSOR" == parameters.workFlowSequenceTypeId) {
        serviceContext.workEffortIdFrom = parameters.productionRunIdTo
        serviceContext.workEffortIdTo = parameters.productionRunId
    } else if ("WF_SUCCESSOR" == parameters.workFlowSequenceTypeId) {
        serviceContext.workEffortIdFrom = parameters.productionRunId
        serviceContext.workEffortIdTo = parameters.productionRunIdTo
    }

    Map serviceResult = run service: "createWorkEffortAssoc", with: serviceContext
    if (ServiceUtil.isError(serviceResult)) {
        return serviceResult
    }
    return success()
}

/**
 *Issues the Inventory for a Production Run Task
 */
def issueProductionRunTask() {
    GenericValue workEffort = from("WorkEffort").where(parameters).queryOne()
    parameters.failIfItemsAreNotAvailable = parameters.failIfItemsAreNotAvailable ?: "Y"
    parameters.failIfItemsAreNotOnHand = parameters.failIfItemsAreNotOnHand ?: "Y"
    if (workEffort && "PRUN_CANCELLED" != workEffort.currentStatusId) {
        from("WorkEffortGoodStandard")
                .where(workEffortId: workEffort.workEffortId,
                        statusId: "WEGS_CREATED",
                        workEffortGoodStdTypeId: "PRUNT_PROD_NEEDED")
                .filterByDate()
                .queryList()
                .each { component ->
                    if (component.productId) {
                        Map callSvcMap = component.getAllFields()
                        BigDecimal totalIssuance = 0.0
                        from("WorkEffortAndInventoryAssign")
                                .where(workEffortId: workEffort.workEffortId,
                                        productId: component.productId)
                                .queryList()
                                .each { issuance ->
                                    if (issuance.quantity) {
                                        totalIssuance += issuance.quantity
                                    }
                                }
                        if (totalIssuance != 0) {
                            callSvcMap.quantity = component.estimatedQuantity - totalIssuance
                        }
                        callSvcMap.reserveOrderEnumId = parameters.reserveOrderEnumId
                        callSvcMap.description = "BOM Part"
                        callSvcMap.failIfItemsAreNotAvailable = parameters.failIfItemsAreNotAvailable
                        callSvcMap.failIfItemsAreNotOnHand = parameters.failIfItemsAreNotOnHand

                        Map serviceResult = run service: "issueProductionRunTaskComponent", with: callSvcMap
                        if (ServiceUtil.isError(serviceResult)) {
                            return serviceResult
                        }
                    }
                    logInfo("Issued inventory for workEffortId ${workEffort.workEffortId}")
                }
    }
    return success()
}

/**
 *Issues the Inventory for a Production Run Task Component
 */
def issueProductionRunTaskComponent() {
    GenericValue workEffort = from("WorkEffort").where("workEffortId", parameters.workEffortId).queryOne()
    GenericValue productionRun = from("WorkEffort").where("workEffortId", workEffort.workEffortParentId).queryOne()
    if (['PRUN_CANCELLED', 'PRUN_CLOSED'].contains(productionRun.currentStatusId)) {
        return error(UtilProperties.getMessage('ManufacturingUiLabels',
                'ManufacturingAddProdCompInCompCanStatusError', locale))
    }
    String productId = parameters.productId
    GenericValue workEffortGoodStandard = null
    BigDecimal estimatedQuantity = parameters.quantity ?: 0.0
    if (parameters.fromDate) {
        workEffortGoodStandard = from("WorkEffortGoodStandard")
                .where("workEffortId", parameters.workEffortId,
                        "productId", parameters.productId,
                        "fromDate", parameters.fromDate,
                        "workEffortGoodStdTypeId", "PRUNT_PROD_NEEDED")
                .queryOne()
        productId = workEffortGoodStandard.productId
        if (!parameters.quantity) {
            estimatedQuantity = workEffortGoodStandard.estimatedQuantity
        }

        if (!productId) {
            Map serviceResult = run service: "createWorkEffortGoodStandard", with: [workEffortId: parameters.workEffortId,
                                                                                    productId: parameters.productId,
                                                                                    workEffortGoodStdTypeId: "PRUNT_PROD_NEEDED",
                                                                                    fromDate: parameters.fromDate,
                                                                                    estimatedQuantity: estimatedQuantity,
                                                                                    statusId: "WEGS_CREATED"]
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
            // if the task is in completed status we want to make WEIA for the added product as well
            if ("PRUN_COMPLETED" == workEffort.currentStatusId) {
                productId = parameters.productId
            }
        }

    // kind of like the inventory reservation routine, find InventoryItems to issue from,
    // but instead of doing the reservation just create an issuance and an inventory item detail for the change
    if (productId) {
        String orderBy = "+datetimeReceived"
        nowTimestamp = UtilDateTime.nowTimestamp()

            // before we do the find, put together the orderBy list based on which reserveOrderEnumId is specified
            switch (parameters.reserveOrderEnumId) {
                case "INVRO_FIFO_EXP":
                    orderBy = "+expireDate"
                    break
                case "INVRO_LIFO_EXP":
                    orderBy = "-expireDate"
                    break
                case "INVRO_LIFO_REC":
                    orderBy = "-datetimeReceived"
                    break
                default:
                    parameters.reserveOrderEnumId = "INVRO_FIFO_REC"
                    break
            }
            Map lookupFieldMap = [productId: productId,
                                  facilityId: workEffort.facilityId]
            if (parameters.lotId) {
                parameters.failIfItemsAreNotAvailable = "Y"
                lookupFieldMap.lotId = parameters.lotId
            }
            if (parameters.locationSeqId) {
                lookupFieldMap.locationSeqId = parameters.locationSeqId
            }
            List inventoryItemList = from("InventoryItem")
                    .where(lookupFieldMap)
                    .orderBy(orderBy)
                    .queryList()

            if (parameters.locationSeqId && parameters.secondaryLocationSeqId) {
                lookupFieldMap.locationSeqId = parameters.locationSeqId
                inventoryItemList << from("InventoryItem")
                        .where(lookupFieldMap)
                        .orderBy(orderBy)
                        .queryList()
            }

            GenericValue lastNonSerInventoryItem = null
            parameters.quantityNotIssued = estimatedQuantity
            parameters.useReservedItems = "N"

            inventoryItemList.each { inventoryItem ->
                issueProductionRunTaskComponentInline(parameters, inventoryItem, lastNonSerInventoryItem)
            }

            if (parameters.failIfItemsAreNotAvailable != "Y" && parameters.quantityNotIssued != 0) {
                parameters.useReservedItems = "Y"
                inventoryItemList.each { inventoryItem ->
                    if (parameters.quantityNotIssued > 0) {
                        inventoryItem.refresh()
                        issueProductionRunTaskComponentInline(parameters, inventoryItem, lastNonSerInventoryItem)
                    }
                }
            }
            // if quantityNotIssued is not 0, then pull it from the last non-serialized inventory item found, in the quantityNotIssued field
            if (parameters.quantityNotIssued != 0) {
                if (parameters.failIfItemsAreNotAvailable == "Y" || !parameters.failIfItemsAreNotOnHand) {
                    GenericValue product
                    if (productId) {
                        product = from("Product").where(productId: productId).cache().queryOne()
                    }
                    Map paramMap = [productId: productId,
                                    internalName: product ? product.internalName : '',
                                    parameters: parameters]
                    return ServiceUtil.returnError((UtilProperties.getMessage('ManufacturingUiLabels',
                            'ManufacturingMaterialsNotAvailable', paramMap, parameters.locale)))
                }
                if (lastNonSerInventoryItem) {
                    Map serviceResult = run service: "assignInventoryToWorkEffort", with: [workEffortId: parameters.workEffortId,
                                                                                           inventoryItemId: lastNonSerInventoryItem.inventoryItemId,
                                                                                           quantity: parameters.quantityNotIssued]
                    if (ServiceUtil.isError(serviceResult)) {
                        return serviceResult
                    }

                    // subtract from quantityNotIssued from the availableToPromise and quantityOnHand of existing inventory item
                    // instead of updating InventoryItem, add an InventoryItemDetail
                    serviceResult = run service: "createInventoryItemDetail", with: [inventoryItemId: lastNonSerInventoryItem.inventoryItemId,
                                                                                     workEffortId: parameters.workEffortId,
                                                                                     availableToPromiseDiff: -parameters.quantityNotIssued,
                                                                                     quantityOnHandDiff: -parameters.quantityNotIssued,
                                                                                     reasonEnumId: parameters.reasonEnumId,
                                                                                     description: parameters.description]
                    if (ServiceUtil.isError(serviceResult)) {
                        return error(ServiceUtil.getErrorMessage(serviceResult))
                    }
                    serviceResult = run service: "balanceInventoryItems", with: [inventoryItemId: lastNonSerInventoryItem.inventoryItemId]
                    if (ServiceUtil.isError(serviceResult)) {
                        return error(ServiceUtil.getErrorMessage(serviceResult))
                    }
                } else {
                    // no non-ser inv item, create a non-ser InventoryItem with availableToPromise = -quantityNotIssued
                    Map serviceResult = run service: "createInventoryItem", with: [productId: productId,
                                                                                   facilityId: workEffort.facilityId,
                                                                                   inventoryItemTypeId: "NON_SERIAL_INV_ITEM"]
                    if (ServiceUtil.isError(serviceResult)) {
                        return serviceResult
                    }
                    String inventoryItemId = serviceResult.inventoryItemId
                    serviceResult = run service: "assignInventoryToWorkEffort", with: [workEffortId: workEffort.workEffortId,
                                                                                       inventoryItemId: inventoryItemId,
                                                                                       quantity: parameters.quantityNotIssued]
                    if (ServiceUtil.isError(serviceResult)) {
                        return serviceResult
                    }

                    // also create a detail record with the quantities
                    serviceResult = run service: "createInventoryItemDetail",
                            with: [workEffortId: workEffort.workEffortId,
                                   inventoryItemId: inventoryItemId,
                                   availableToPromiseDiff: -parameters.quantityNotIssued,
                                   quantityOnHandDiff: -parameters.quantityNotIssued,
                                   reasonEnumId: parameters.reasonEnumId,
                                   description: parameters.description]
                    if (ServiceUtil.isError(serviceResult)) {
                        return serviceResult
                    }
                    parameters.quantityNotIssued = 0.0
                }
            }
            if (workEffortGoodStandard) {
                BigDecimal totalIssuance = 0.0
                from("WorkEffortAndInventoryAssign")
                        .where("workEffortId", workEffortGoodStandard.workEffortId,
                                "productId", workEffortGoodStandard.productId)
                        .queryList()
                        .each { issuance ->
                            totalIssuance += issuance.quantity
                        }
                if (workEffortGoodStandard.estimatedQuantity <= totalIssuance) {
                    workEffortGoodStandard.statusId = "WEGS_COMPLETED"
                    workEffortGoodStandard.store()
                }
            }
        }
    }
    return success()
}


/**
 *Does a issuance for one InventoryItem, meant to be called in-line
 */
def issueProductionRunTaskComponentInline(Map parameters,
                                          GenericValue inventoryItem,
                                          GenericValue lastNonSerInventoryItem) {

    if (parameters.quantityNotIssued > 0) {
        if ("SERIALIZED_INV_ITEM" == inventoryItem.inventoryItemTypeId &&
                "INV_AVAILABLE" == inventoryItem.statusId) {
            inventoryItem.statusId = "INV_DELIVERED"
            inventoryItem.store()
            Map serviceResult = run service: "assignInventoryToWorkEffort", with: [workEffortId: parameters.workEffortId,
                                                                                   inventoryItemId: parameters.inventoryItemId,
                                                                                   quantity: 1]
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
            parameters.quantityNotIssued = parameters.quantityNotIssued - 1
        }
        if ((!inventoryItem.statusId || "INV_AVAILABLE" == inventoryItem.statusId) &&
                "NON_SERIAL_INV_ITEM" == inventoryItem.inventoryItemTypeId) {
            BigDecimal inventoryItemQuantity = "Y" != parameters.useReservedItems ?
                    inventoryItem.availableToPromiseTotal:
                    inventoryItem.quantityOnHandTotal

            // reduce atp on inventoryItem if availableToPromise greater than 0, if not the code at the end of this method will handle it
            if (inventoryItemQuantity && inventoryItemQuantity > 0) {
                parameters.deductAmount = parameters.quantityNotIssued > inventoryItemQuantity ?
                        inventoryItemQuantity:
                        parameters.quantityNotIssued
                Map serviceResult = run service: "assignInventoryToWorkEffort", with: [workEffortId: parameters.workEffortId,
                                                                                   inventoryItemId: inventoryItem.inventoryItemId,
                                                                                   quantity: parameters.deductAmount]
                if (ServiceUtil.isError(serviceResult)) {
                    return serviceResult
                }

                serviceResult = run service: "createInventoryItemDetail", with: [inventoryItemId: inventoryItem.inventoryItemId,
                                                                                 workEffortId: parameters.workEffortId,
                                                                                 availableToPromiseDiff: -parameters.deductAmount,
                                                                                 quantityOnHandDiff: -parameters.deductAmount,
                                                                                 reasonEnumId: parameters.reasonEnumId,
                                                                                 description: parameters.description]
                if (ServiceUtil.isError(serviceResult)) {
                    return serviceResult
                }
                parameters.quantityNotIssued -= parameters.deductAmount
                serviceResult = run service: "balanceInventoryItems", with: [inventoryItemId: inventoryItem.inventoryItemId]
                if (ServiceUtil.isError(serviceResult)) {
                    return serviceResult
                }
                lastNonSerInventoryItem = inventoryItem
            }
        }
    }
    return success()
}

/**
 *Issue one InventoryItem to a WorkEffort
 */
def issueInventoryItemToWorkEffort() {
    GenericValue inventoryItem = parameters.inventoryItem
    BigDecimal quantityIssued = 0.0
    if ("SERIALIZED_INV_ITEM" == inventoryItem.inventoryItemTypeId && inventoryItem.statusId) {
        inventoryItem.statusId = "INV_DELIVERED"
        inventoryItem.store()
        quantityIssued = 1
        Map serviceResult = run service: "assignInventoryToWorkEffort", with: [workEffortId: parameters.workEffortId,
                                                                               inventoryItemId: inventoryItem.inventoryItemId,
                                                                               quantity: quantityIssued]
        if (ServiceUtil.isError(serviceResult)) {
            return serviceResult
        }
    }
    if ("NON_SERIAL_INV_ITEM" == inventoryItem.inventoryItemTypeId &&
            inventoryItem.availableToPromiseTotal &&
            inventoryItem.availableToPromiseTotal > 0) {

        quantityIssued = !parameters.quantity || parameters.quantity > inventoryItem.availableToPromiseTotal ?
                parameters.quantity:
                inventoryItem.availableToPromiseTotal
        Map serviceResult = run service: "assignInventoryToWorkEffort", with: [workEffortId: parameters.workEffortId,
                                                                               inventoryItemId: inventoryItem.inventoryItemId,
                                                                               quantity: quantityIssued]
        if (ServiceUtil.isError(serviceResult)) {
            return serviceResult
        }

        serviceResult = run service: "createInventoryItemDetail", with: [inventoryItemId: inventoryItem.inventoryItemId,
                                                                         workEffortId: parameters.workEffortId,
                                                                         availableToPromiseDiff: - quantityIssued,
                                                                         quantityOnHandDiff: - quantityIssued,
                                                                         reasonEnumId: parameters.reasonEnumId,
                                                                         description: parameters.description]
        if (ServiceUtil.isError(serviceResult)) {
            return serviceResult
        }
        parameters.quantityNotIssued -= parameters.deductAmount
    }
    return [successMessage: null, finishedProductId: inventoryItem.productId, quantityIssued: quantityIssued]
}

/**
 * Create a Rework Task inside an existing Production Run
 * This function behaves like a "mini production run creation" for rework.
 */
def createProductionRunReworkTask() {
    Map result = ServiceUtil.returnSuccess()
    Map serviceContext = [:]
    Map serviceResult = [:]

    def now = UtilDateTime.nowTimestamp()
    def productionRunId = parameters.productionRunId
    def routingTaskId = parameters.routingTaskId
    def reworkQuantity = parameters.reworkQuantity as BigDecimal
    def userLogin = parameters.userLogin
    def locale = parameters.locale ?: Locale.getDefault()
    def reworkTaskId = null;

    if (!productionRunId || !routingTaskId || !reworkQuantity) {
        return ServiceUtil.returnError("Missing required parameters: productionRunId, routingTaskId, or reworkQuantity.")
    }

    try {
        def productionRun = from("WorkEffort").where("workEffortId", productionRunId).queryOne()
        if (!productionRun) {
            return ServiceUtil.returnError("ProductionRun not found: ${productionRunId}")
        }

        def origTask = from("WorkEffort").where("workEffortId", routingTaskId).queryOne()
        if (!origTask) {
            return ServiceUtil.returnError("Routing task not found: ${routingTaskId}")
        }

        def facilityId = productionRun.facilityId
        def startDate = UtilDateTime.nowTimestamp()
        def routingId = productionRun.workEffortParentId

        // Get productId from WorkEffortGoodStandard
        def origGoodStd = from("WorkEffortGoodStandard")
                .where("workEffortId", productionRunId,
                       "workEffortGoodStdTypeId", "PRUN_PROD_DELIV")
                .queryFirst()

        def productId = origGoodStd?.productId
        if (!productId) {
            Debug.logInfo("No productId found for rework task ${routingTaskId}", module)
        }

        try {
            def routingInMap = UtilMisc.toMap("productId", productId, "applicableDate", startDate, "userLogin", userLogin)
            if (routingTaskId) {
                routingInMap.put("workEffortId", routingId)
            }

            def routingOutMap = dispatcher.runSync("getProductRouting", routingInMap)
            if (ServiceUtil.isError(routingOutMap)) {
                return ServiceUtil.returnError(ServiceUtil.getErrorMessage(routingOutMap))
            }

            routing = routingOutMap.get("routing") as GenericValue
            routingTaskAssocs = UtilGenerics.cast(routingOutMap.get("tasks"))
            logInfo("RoutingTaskAssocs ${routingTaskAssocs}")

            } catch (GenericServiceException gse) {
                Debug.logWarning(gse.getMessage(), module)
            }

        def targetAssoc = routingTaskAssocs?.find { it.sequenceNum == origTask.priority }

        if (!targetAssoc) {
            Debug.logWarning("No matching routing task association found for ${routingTaskId}", module)
            return ServiceUtil.returnError("No matching routing task association found for ${routingTaskId}")
        }


            def routingTask = null;
                try {
                    routingTask = targetAssoc.getRelatedOne("ToWorkEffort", false);
                } catch (GenericEntityException e) {
                    Debug.logError(e.getMessage(), module);
                }
        logInfo("routingTask reworkQuantity ${routingTask} ${reworkQuantity}")
        // Calculate the estimatedCompletionDate
        def totalTime = ProductionRun.getEstimatedTaskTime(routingTask, reworkQuantity, dispatcher)
        def endDate = TechDataServices.addForward(TechDataServices.getTechDataCalendar(routingTask),startDate,totalTime)        
        logInfo("EndTime Totaltime ${totalTime} ${endDate}")

        def sequenceNum = targetAssoc.get("sequenceNum");
        sequenceNum = sequenceNum + 1;

        // Create the new rework task (WorkEffort)
        serviceContext.clear()
        serviceContext.put("workEffortTypeId", "PROD_ORDER_TASK")
        serviceContext.put("priority", sequenceNum)
        serviceContext.put("workEffortPurposeTypeId", "WEPT_PRODUCTION_RUN")
        serviceContext.put("workEffortName", "Rework of " + (origTask.workEffortName ?: routingTaskId))
        serviceContext.put("description", "Auto-created rework for ${routingTaskId}")
        serviceContext.put("fixedAssetId", routingTask.get("fixedAssetId"))
        serviceContext.put("workEffortParentId", productionRunId)
        serviceContext.put("facilityId", facilityId)
        serviceContext.put("reWorkCapture", "Y")
        serviceContext.put("reservPersons", routingTask.get("reservPersons"))
        serviceContext.put("currentStatusId", "PRUN_CREATED")
        serviceContext.put("quantityToProduce", reworkQuantity)
        serviceContext.put("estimatedStartDate", startDate)
        serviceContext.put("estimatedCompletionDate", endDate);
        serviceContext.put("estimatedSetupMillis", routingTask.get("estimatedSetupMillis"))
        serviceContext.put("estimatedMilliSeconds", routingTask.get("estimatedMilliSeconds"))
        serviceContext.put("createdDate", now)
        serviceContext.put("userLogin", userLogin)

        try {
            serviceResult = dispatcher.runSync("createWorkEffort", serviceContext)
            if (ServiceUtil.isError(serviceResult)) {
                return ServiceUtil.returnError(ServiceUtil.getErrorMessage(serviceResult))
            }
        } catch (GenericServiceException e) {
            Debug.logError(e, "Problem calling createWorkEffort for rework", module)
            return ServiceUtil.returnError(e.getMessage())
        }

        reworkTaskId = serviceResult.workEffortId
        Debug.logInfo("Created Rework Task [${reworkTaskId}] for ProductionRun [${productionRunId}]", module)

        // Create WorkEffortGoodStandard for output product
        if (productId) {
            serviceContext.clear()
            serviceContext.put("workEffortId", reworkTaskId)
            serviceContext.put("productId", productId)
            serviceContext.put("workEffortGoodStdTypeId", "PRUN_PROD_DELIV")
            serviceContext.put("statusId", "WEGS_CREATED")
            serviceContext.put("estimatedQuantity", reworkQuantity)
            serviceContext.put("fromDate", startDate)
            serviceContext.put("userLogin", userLogin)

            try {
                serviceResult = dispatcher.runSync("createWorkEffortGoodStandard", serviceContext)
                if (ServiceUtil.isError(serviceResult)) {
                    return ServiceUtil.returnError(ServiceUtil.getErrorMessage(serviceResult))
                }
            } catch (GenericServiceException e) {
                Debug.logError(e, "Problem calling createWorkEffortGoodStandard for rework", module)
                return ServiceUtil.returnError(e.getMessage())
            }
        }

        // Clone materials (PRUNT_PROD_NEEDED)
        def inputGoods = from("WorkEffortGoodStandard")
                .where("workEffortId", routingTaskId,
                       "workEffortGoodStdTypeId", "PRUNT_PROD_NEEDED")
                .queryList()

        inputGoods.each { input ->
            serviceContext.clear()
            serviceContext.put("workEffortId", reworkTaskId)
            serviceContext.put("productId", input.productId)
            serviceContext.put("workEffortGoodStdTypeId", "PRUNT_PROD_NEEDED")
            serviceContext.put("statusId", "WEGS_CREATED")
            serviceContext.put("estimatedQuantity", input.estimatedQuantity)
            serviceContext.put("fromDate", now)
            serviceContext.put("userLogin", userLogin)

            try {
                dispatcher.runSync("createWorkEffortGoodStandard", serviceContext)
            } catch (GenericServiceException e) {
                Debug.logError(e, "Problem copying input material to rework task", module)
            }
        }

        // Link the rework task to its source
        serviceContext.clear()
        serviceContext.put("userLogin", userLogin)
        serviceContext.put("workEffortIdFrom", routingTaskId)
        serviceContext.put("workEffortIdTo", reworkTaskId)
        serviceContext.put("workEffortAssocTypeId", "WORK_EFF_REWORK")
        try {
            dispatcher.runSync("createWorkEffortAssoc", serviceContext)
        } catch (GenericServiceException e) {
            Debug.logError(e, "Problem creating rework association", module)
        }

    

        // Update ProductionRun's estimatedCompletionDate
        def newEndDate = UtilDateTime.addDaysToTimestamp(startDate, 1)
        serviceContext.clear()
        serviceContext.put("workEffortId", productionRunId)
        serviceContext.put("estimatedCompletionDate", newEndDate)
        serviceContext.put("userLogin", userLogin)

        try {
            dispatcher.runSync("updateWorkEffort", serviceContext)
        } catch (GenericServiceException e) {
            Debug.logError(e, "Problem updating estimatedCompletionDate for rework", module)
        }

        result.reworkTaskId = reworkTaskId
        result.message = "Rework task ${reworkTaskId} created successfully with quantity ${reworkQuantity}"


        // Call the Java service
        parentWorkEffort=from('WorkEffort').where('workEffortId',routingTaskId).queryFirst()
        // parentWorkEffort.
        def statusCtx = [
            productionRunId: productionRunId,
            workEffortId: routingTaskId,
            userLogin: userLogin,
            locale: locale
        ]

        def statusResult = dispatcher.runSync("changeProductionRunTaskStatus", statusCtx)

        // Check for success/failure
        if (ServiceUtil.isError(statusResult)) {
           logError("Failed to change Production Run Task status: " + ServiceUtil.getErrorMessage(statusResult))
            return ServiceUtil.returnError("Error updating Production Run Task status.")
        }

        return result

    } catch (Exception e) {
        Debug.logError(e, "Error creating rework task", module)
        return ServiceUtil.returnError("Error creating rework task: ${e.message}")
    }
}

def cloneWorkEffort(){
    routingTask=parameters.routingTaskId
    parentProductionRun=parameters.productionRunId
    ProductionRun productionRun = new ProductionRun(parentProductionRun, delegator, dispatcher)
    workEffort=from('WorkEffort').where('workEffortId',routingTask).queryFirst()
    Map serviceContext = new HashMap<>();
    serviceContext.put("priority", workEffort.priority);
                serviceContext.put("workEffortPurposeTypeId", "WEPT_PRODUCTION_RUN");
                serviceContext.put("workEffortName", workEffort.workEffortName);
                serviceContext.put("description", workEffort.description);
                serviceContext.put("fixedAssetId", workEffort."fixedAssetId");
                serviceContext.put("workEffortTypeId", "PROD_ORDER_TASK");
                serviceContext.put("currentStatusId", "PRUN_CREATED");
                serviceContext.put("workEffortParentId", productionRunId);
                serviceContext.put("facilityId", facilityId);
                serviceContext.put("reservPersons", routingTask.get("reservPersons"));
                serviceContext.put("estimatedStartDate", startDate);
                serviceContext.put("estimatedCompletionDate", endDate);
                serviceContext.put("estimatedSetupMillis", routingTask.get("estimatedSetupMillis"));
                serviceContext.put("estimatedMilliSeconds", routingTask.get("estimatedMilliSeconds"));
                serviceContext.put("quantityToProduce", pRQuantity);
                serviceContext.put("userLogin", userLogin);
}

/**
 * Create a Task inside an existing Production Run if the production run completed with Rework pending
 * This function behaves like a "mini production run creation" for rework.
 */
/**
 * Create a Rework Task inside an existing Production Run,
 * and also create the next routing task automatically when rework is triggered later.
 */
def createProductionRunPartedRework() {
    Map result = ServiceUtil.returnSuccess()
    Map serviceContext = [:]
    Map serviceResult = [:]

    Debug.logInfo("Params in createProductionRunPartedRework: ${parameters}", module)

    def now = UtilDateTime.nowTimestamp()
    def productionRunId = parameters.productionRunId
    def routingTaskId = parameters.routingTaskId
    def reworkQuantity = parameters.reworkQuantity as BigDecimal
    def userLogin = parameters.userLogin
    def locale = parameters.locale ?: Locale.getDefault()
    def reworkTaskId = null
    def nextTaskId = null

    if (!productionRunId || !routingTaskId || !reworkQuantity) {
        return ServiceUtil.returnError("Missing required parameters: productionRunId, routingTaskId, or reworkQuantity.")
    }

    try {
        def productionRun = from("WorkEffort").where("workEffortId", productionRunId).queryOne()
        if (!productionRun) return ServiceUtil.returnError("ProductionRun not found: ${productionRunId}")

        def origTask = from("WorkEffort").where("workEffortId", routingTaskId).queryOne()
        if (!origTask) return ServiceUtil.returnError("Routing task not found: ${routingTaskId}")

        def facilityId = productionRun.facilityId
        def startDate = now
        def routingId = productionRun.workEffortParentId

        // Get productId from WorkEffortGoodStandard
        def origGoodStd = from("WorkEffortGoodStandard")
                .where("workEffortId", productionRunId, "workEffortGoodStdTypeId", "PRUN_PROD_DELIV")
                .queryFirst()
        def productId = origGoodStd?.productId

        // ✅ Get routing + tasks
        def routingOutMap = dispatcher.runSync("getProductRouting",
                [productId: productId, applicableDate: startDate, userLogin: userLogin])
        if (ServiceUtil.isError(routingOutMap))
            return ServiceUtil.returnError(ServiceUtil.getErrorMessage(routingOutMap))

        def routingTaskAssocs = UtilGenerics.cast(routingOutMap.get("tasks"))
        def orgSequenceNum = origTask.get("priority")

        def sequenceNum = 0;
        for (GenericValue routingTaskAssoc : routingTaskAssocs) {
            def currSequenceNum = routingTaskAssoc.get("sequenceNum")
            Debug.logInfo("currSequenceNum > orgSequenceNum: ${currSequenceNum} ${orgSequenceNum}", module)
            if(currSequenceNum >= orgSequenceNum){
                GenericValue routingTask = routingTaskAssoc.getRelatedOne("ToWorkEffort", false)

                def totalTime = ProductionRun.getEstimatedTaskTime(routingTask, reworkQuantity, dispatcher)
                def endDate = TechDataServices.addForward(TechDataServices.getTechDataCalendar(routingTask), startDate, totalTime)
                sequenceNum += 100;

                // ✅ Create rework task
                serviceContext = [
                    workEffortTypeId: "PROD_ORDER_TASK",
                    priority: sequenceNum,
                    workEffortPurposeTypeId: "WEPT_PRODUCTION_RUN",
                    workEffortName: "Rework of " + routingTask.get("workEffortName"),
                    description: "Auto-created rework for ${routingTaskId}",
                    fixedAssetId: routingTask.get("fixedAssetId"),
                    workEffortParentId: productionRunId,
                    facilityId: facilityId,
                    reWorkCapture: "Y",
                    reservPersons: routingTask.get("reservPersons"),
                    currentStatusId: "PRUN_CREATED",
                    quantityToProduce: reworkQuantity,
                    estimatedStartDate: startDate,
                    estimatedCompletionDate: endDate,
                    estimatedSetupMillis: routingTask.get("estimatedSetupMillis"),
                    estimatedMilliSeconds: routingTask.get("estimatedMilliSeconds"),
                    createdDate: now,
                    userLogin: userLogin
                 ]

                serviceResult = dispatcher.runSync("createWorkEffort", serviceContext)
                if (ServiceUtil.isError(serviceResult))
                    return ServiceUtil.returnError(ServiceUtil.getErrorMessage(serviceResult))

                reworkTaskId = serviceResult.workEffortId
                Debug.logInfo("Created Rework Task [${reworkTaskId}] for ProductionRun [${productionRunId}]", module)

                // ✅ Clone product good standards (output and inputs)
                if (productId) {
                    dispatcher.runSync("createWorkEffortGoodStandard", [
                        workEffortId: reworkTaskId,
                        productId: productId,
                        workEffortGoodStdTypeId: "PRUN_PROD_DELIV",
                        statusId: "WEGS_CREATED",
                        estimatedQuantity: reworkQuantity,
                        fromDate: startDate,
                        userLogin: userLogin
                    ])
                }

                def inputGoods = from("WorkEffortGoodStandard")
                    .where("workEffortId", routingTaskId, "workEffortGoodStdTypeId", "PRUNT_PROD_NEEDED")
                    .queryList()
                inputGoods.each { input ->
                    dispatcher.runSync("createWorkEffortGoodStandard", [
                    workEffortId: reworkTaskId,
                    productId: input.productId,
                    workEffortGoodStdTypeId: "PRUNT_PROD_NEEDED",
                    statusId: "WEGS_CREATED",
                    estimatedQuantity: input.estimatedQuantity,
                    fromDate: now,
                    userLogin: userLogin
                ])
                 }

                // ✅ Link rework task to original
                dispatcher.runSync("createWorkEffortAssoc", [
                    userLogin: userLogin,
                    workEffortIdFrom: routingTaskId,
                    workEffortIdTo: reworkTaskId,
                    workEffortAssocTypeId: "WORK_EFF_REWORK"
                 ])
                startDate = endDate;
            }
        }


        // Update production run completion estimate
        dispatcher.runSync("updateWorkEffort", [
            workEffortId: productionRunId,
            estimatedCompletionDate: UtilDateTime.addDaysToTimestamp(startDate, 1),
            currentStatusId: "PRUN_RUNNING",
            userLogin: userLogin,
            reWorkCapture: "Y",
        ])

        result.reworkTaskId = reworkTaskId
        return result

    } catch (Exception e) {
        Debug.logError(e, "Error creating rework + next routing task", module)
        return ServiceUtil.returnError("Error creating rework and next task: ${e.message}")
    }
}

def resultPopup() {
    List<GenericValue> reservations = []
    Timestamp vTimestamp = UtilDateTime.nowTimestamp()
    Timestamp oneMinuteAgo = new Timestamp(vTimestamp.getTime() - (60 * 1000L))

    try {
        reservations = EntityQuery.use(delegator)
                .from("MachineReservation")
                .where(
                    EntityCondition.makeCondition("fixedAssetId", EntityOperator.EQUALS, "Sub_Contract"),
                    EntityCondition.makeCondition("createdStamp",
                            EntityOperator.GREATER_THAN_EQUAL_TO, oneMinuteAgo)
                )
                .queryList()
    } catch (Exception e) {
        Debug.logError(e, "Error fetching recent Sub_Contract reservations", MODULE)
    }

    Debug.logInfo("Manufacturing Reserve: ${reservations}", MODULE)

    if (UtilValidate.isNotEmpty(reservations)) {

        StringBuilder message = new StringBuilder()
        int count = 1

        reservations.each { res ->

            String workEffortId = res.getString("workEffortId")
            GenericValue workEffort = null

            try {
                workEffort = EntityQuery.use(delegator)
                        .from("WorkEffort")
                        .where("workEffortId", workEffortId)
                        .queryFirst()
            } catch (Exception e) {
                Debug.logError(e, MODULE)
            }

            String productionRunId = res.getString("parentWorkEffortId")
            String partName        = res.getString("productId")
            String seqNo           = res.getString("priority")
            String routingTask     = workEffort?.getString("workEffortName")

            message.append("${count}.  ${productionRunId} | ${partName} | ${seqNo} | ${routingTask}<br/>")
            count++
        }

        if (UtilValidate.isNotEmpty(message.toString())) {
            result.put(
                    ModelService.SUCCESS_MESSAGE,
                    UtilProperties.getMessage(
                            RESOURCE,
                            "The Following Task Are Move to Sub Contract",
                            UtilMisc.toMap("productionRunId", message.toString()),
                            locale
                    )
            )
        }
    }
}

