import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.base.util.UtilValidate
if(parameters.update){
    logInfo("run inside the container")
    orderId=parameters.orderId
    actualDeliveryDate=parameters.actualDeliveryDate
    statusId=parameters.statusId
    productId=parameters.productId
    requirementId=parameters.requirementId
    quantity=parameters.quantity
    orderItem=from('OrderItem').where(['orderId':orderId,'productId':productId]).queryFirst()
    if(orderItem){
        orderItem.actualDeliveryDate=actualDeliveryDate
        orderItem.deliveryStatus=statusId
        orderItem.store()
    }
}
    String reqId = parameters.requirementId
if(reqId){
    List commitments = delegator.findList(
        "OrderRequirementCommitment",
        EntityCondition.makeCondition("requirementId", EntityOperator.EQUALS, reqId),
        null, null, null, false
    )
    Set orderedProductIds = new HashSet()
List orderedItems = []

commitments.each { c ->

    def item = delegator.findOne("OrderItem", [
        orderId: c.orderId,
        orderItemSeqId: c.orderItemSeqId
    ], false)

    if (item) {

        orderedProductIds.add(item.productId)

        def requirementPro = from('RequirementProduct')
            .where([
                requirementId: c.requirementId,
                productId: item.productId
            ])
            .queryFirst()

        def deliveryDate = item.estimatedDeliveryDate

        if (!deliveryDate) {
            def quoteItem = from('QuoteItem')
                .where([
                    quoteId: item.quoteId,
                    productId: item.productId
                ])
                .queryFirst()

            deliveryDate = quoteItem?.estimatedDeliveryDate
        }

        orderedItems << [
            orderId: item.orderId,
            orderItemSeqId: item.orderItemSeqId,
            productId: item.productId,
            requiredByDate: requirementPro?.requiredByDate,
            quantity: item.quantity,
            estimatedDeliveryDate: deliveryDate,
            actualDeliveryDate: item.actualDeliveryDate,
            deliveryStatus: item.deliveryStatus,
            requirementId: c.requirementId
        ]
    }
}

    

    // ─────────────────────────────────────────────
    // STEP 2: Get ALL RequirementProduct
    // ─────────────────────────────────────────────
   List allReqProducts = delegator.findList(
    "RequirementProduct",
    EntityCondition.makeCondition("requirementId", EntityOperator.EQUALS, reqId),
    null, null, null, false
)

    List unorderedRequirements = []

allReqProducts.each { r ->

    if (!orderedProductIds.contains(r.productId)) {

        unorderedRequirements << [
            requirementId    : r.requirementId,
            productId        : r.productId,
            requirementTypeId: r.requirementTypeId,
            quantity         : r.quantity,
            statusId         : r.statusId,
            description      : r.description,
            requiredByDate   : r.requiredByDate
        ]
    }
}
        context.orderedItems=orderedItems
    context.unorderedRequirements=unorderedRequirements
    logInfo("test-order" + orderedItems)
    logInfo("test-notorder" + unorderedRequirements)
}
