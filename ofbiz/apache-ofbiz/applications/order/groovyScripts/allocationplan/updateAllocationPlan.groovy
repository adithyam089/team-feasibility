
    import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.entity.GenericValue
import java.math.BigDecimal

def updateAllocation(){
def planId = context.planId ?: "10000"  // Use actual planId
def allocationData = [
    "10000": [
        allocatedQuantity: "12",
        prioritySeqId: "1",
        productId: "GZ-2644"
    ]
]


GenericValue userLogin = context.userLogin

allocationData.each { planItemSeqId, item ->
    try {
        // Find existing AllocationPlanItem record
        GenericValue allocationPlanItem = EntityQuery.use(delegator)
            .from("AllocationPlanItem")
            .where("planId", planId, "planItemSeqId", planItemSeqId, "productId", item.productId)
            .queryOne()

        if (allocationPlanItem) {
            // Update fields directly
            allocationPlanItem.allocatedQuantity = new BigDecimal(item.allocatedQuantity)
            allocationPlanItem.prioritySeqId = item.prioritySeqId
            

            allocationPlanItem.store()  // Save changes to DB

            logInfo("Updated AllocationPlanItem ${planItemSeqId} with allocatedQuantity=${item.allocatedQuantity}")
        } else {
            logInfo("AllocationPlanItem ${planItemSeqId} not found")
        }
    } catch (Exception e) {
        logError("Error updating AllocationPlanItem ${planItemSeqId}: ${e.message}")
    }
}
}