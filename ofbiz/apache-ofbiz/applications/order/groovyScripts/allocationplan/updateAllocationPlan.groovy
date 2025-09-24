import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.service.ServiceUtil
import java.math.BigDecimal

def updateAllocation() {
    def planId = parameters.planId ?: "10000"
    def userLogin = context.userLogin
    def userLoginId = userLogin.userLoginId

    def allocatedQuantityMap = parameters.allocatedQuantityMap ?: [:]
    def prioritySeqIdMap = parameters.prioritySeqIdMap ?: [:]
    def productIdMap = parameters.productIdMap ?: [:]
    def rowSubmitMap = parameters.rowSubmitMap ?: [:]

    def allocationPlanItems = []

    allocatedQuantityMap.each { key, newAllocatedQty ->
        try {
            def planItemSeqId = key.split('_')[1]
            def productId = productIdMap["pim_${planItemSeqId}"]
            def prioritySeqId = prioritySeqIdMap["psim_${planItemSeqId}"]

            if (rowSubmitMap["rsm_${planItemSeqId}"] != 'Y') {
                logInfo("Skipping planItemSeqId ${planItemSeqId} because rowSubmit is not Y")
                return
            }

            if (!productId) {
                logError("No productId for planItemSeqId ${planItemSeqId}")
                return
            }

            // Find existing AllocationPlanItem
            GenericValue allocationPlanItem = EntityQuery.use(delegator)
                .from("AllocationPlanItem")
                .where("planId", planId, "planItemSeqId", planItemSeqId, "productId", productId)
                .queryOne()

            if (allocationPlanItem) {
                BigDecimal currentQty = allocationPlanItem.allocatedQuantity ?: BigDecimal.ZERO
                BigDecimal newQty = new BigDecimal(newAllocatedQty)

                // Fetch OrderItem to get original order quantity
                GenericValue orderItem = EntityQuery.use(delegator)
                    .from("OrderItem")
                    .where("orderId", allocationPlanItem.getString("orderId"),
                           "orderItemSeqId", allocationPlanItem.getString("orderItemSeqId"))
                    .queryOne()
                BigDecimal orderQty = orderItem?.quantity ?: BigDecimal.ZERO

                // Check: only update if newQty > currentQty AND newQty <= orderQty
                if (newQty > currentQty && newQty <= orderQty) {
                    allocationPlanItem.allocatedQuantity = newQty
                    allocationPlanItem.prioritySeqId = prioritySeqId
                    allocationPlanItem.store()
                    logInfo("Updated AllocationPlanItem ${planItemSeqId} for product ${productId} with new quantity ${newQty}")

                    allocationPlanItems.add(allocationPlanItem)
                } else {
                    logInfo("Skipped AllocationPlanItem ${planItemSeqId}. Current: ${currentQty}, New: ${newQty}, OrderQty: ${orderQty}")
                }
            } else {
                logInfo("AllocationPlanItem ${planItemSeqId} for product ${productId} not found")
            }

        } catch (Exception e) {
            logError("Error updating AllocationPlanItem ${key}: ${e.message}")
        }
    }

    if (!allocationPlanItems.isEmpty()) {
        String facilityId = null
        String productId = null
        def serviceCtx = [:]
        def serviceResult = [:]

        // Approve each allocation plan item
        allocationPlanItems.each { item ->
            productId = item.getString("productId")
            serviceCtx.put("planId", planId)
            serviceCtx.put("planItemSeqId", item.getString("planItemSeqId"))
            serviceCtx.put("productId", productId)
            serviceCtx.put("statusId", "ALLOC_PLAN_ITEM_APRV")
            serviceCtx.put("lastModifiedByUserLogin", userLoginId)
            serviceCtx.put("userLogin", userLogin)

            serviceResult = dispatcher.runSync("updateAllocationPlanItems", serviceCtx)
            if (ServiceUtil.isError(serviceResult)) {
                return ServiceUtil.returnError(ServiceUtil.getErrorMessage(serviceResult))
            }
            serviceCtx.clear()

            // Get facilityId from OrderHeader (single facility case)
            GenericValue orderHeader = EntityQuery.use(delegator)
                .from("OrderHeader")
                .where("orderId", item.getString("orderId"))
                .queryOne()
            if (orderHeader != null) {
                facilityId = orderHeader.getString("originFacilityId")
            }
        }

        // Get all approved allocation items for this plan
        def itemConditions = []
        itemConditions.add(EntityCondition.makeCondition("planId", planId))
        itemConditions.add(EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "ALLOC_PLAN_ITEM_APRV"))
        allocationPlanItems = EntityQuery.use(delegator)
            .from("AllocationPlanItem")
            .where(itemConditions)
            .queryList()

        if (!allocationPlanItems.isEmpty()) {
            // Reassign inventory for approved items
            serviceCtx.put("productId", productId)
            serviceCtx.put("facilityId", facilityId)
            serviceCtx.put("allocationPlanAndItemList", allocationPlanItems)
            serviceCtx.put("userLogin", userLogin)
            serviceResult = dispatcher.runSync("reassignInventoryReservationsByAllocationPlan", serviceCtx)
            if (ServiceUtil.isError(serviceResult)) {
                return ServiceUtil.returnError(ServiceUtil.getErrorMessage(serviceResult))
            }
        }
    }
}
