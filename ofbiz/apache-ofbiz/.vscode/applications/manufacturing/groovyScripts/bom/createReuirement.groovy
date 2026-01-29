import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.Debug

def createStockRequestBulk() {
    logInfo('Bom number' + parameters.bomId)
    def userLogin = context.userLogin

    // Fixed parameters from URL
    def lookupFlag = context.lookupFlag
    def mainProductId = context.productId
    def mainQty = context.quantity
    def bomType = context.bomType
    def type = context.type

    // Selected products list
    requestData = parameters.requestData
    logInfo("products" + requestData)
    if (!requestData || requestData.size() == 0) {
        return ServiceUtil.returnError("No products selected for requirement")
    }

    // 🔹 1. CREATE REQUIREMENT HEADER (ONE TIME)

    String requirementId = delegator.getNextSeqId("Requirement")

    delegator.create("Requirement", [
        requirementId            : requirementId,
        requirementTypeId        : "PRODUCT_REQUIREMENT",
        useCase                  :parameters.bomId,
        createdByUserLogin       : userLogin.userLoginId,
    ])

    Debug.logInfo("Created Requirement : " + requirementId, "REQ")

    List<String> productIds = []
        Map<String, BigDecimal> productQtyMap = [:]

        def items = requestData.split(",")

        items.each { item ->
            def parts = item.split(":")

            if (parts.size() == 2) {
                String prodId = parts[0]
                BigDecimal qty = parts[1].toBigDecimal()

                productIds.add(prodId)
                productQtyMap.put(prodId, qty)
            }
        }
    productIds.each { prodId ->

    BigDecimal requiredQty = productQtyMap.get(prodId)

    if (requiredQty && requiredQty > 0) {

        String requireProductId = delegator.getNextSeqId("RequirementProduct")

        delegator.create("RequirementProduct", [
            RequireProductId     :requireProductId,
            requirementId        : requirementId,
            requirementTypeId    : "PRODUCT_REQUIREMENT",
            productId            : prodId,
            statusId             : "REQ_CREATED",
            description          : "Requested from BOM No ${parameters.bomId}",
            requiredByDate       : UtilDateTime.nowTimestamp(),
            quantity             : requiredQty,
            reason               : "Stock not available"
        ])

        Debug.logInfo("Added product " + prodId + " qty " + requiredQty + " to Requirement " + requirementId, "REQ")
    }
}


    // 🔹 3. SUCCESS RETURN (will redirect to runBomSimulation)

    request.setAttribute("requirementId", requirementId)
    return "success"
}
