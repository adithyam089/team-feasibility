import org.apache.ofbiz.service.ServiceUtil
import groovy.json.JsonOutput
def productId = parameters.productId
def orderType = parameters.orderType
def result = dispatcher.runSync("findOrders", [
    userLogin: userLogin,
        orderTypeId : parameters.orderType,
        productId: productId,
        viewSize: 50
])

def orderList = result.orderList ?: []

def priceHistory = []

orderList.each { order ->

    // ✅ Manually fetch OrderItems
    def items = from("OrderItem")
            .where("orderId", order.orderId,
                   "productId", productId)
            .queryList()

    items.each { item ->
        if(orderType == "SALES_ORDER"){
            roleType="BILL_TO_CUSTOMER"
        } else {
            roleType = "BILL_FROM_VENDOR"
        }
        // ✅ Get customer
        def role = from("OrderRole")
                .where("orderId", order.orderId,
                       "roleTypeId", roleType)
                .queryFirst()

        def partyName = ""
        if (role) {
            def party = delegator.findOne("PartyNameView", [partyId: role.partyId], false)
            partyName = party?.groupName ?: party?.firstName ?: ""
        }

        def rate = item.unitPrice ?: 0

        priceHistory.add([
                customer  : partyName,
                orderId   : order.orderId,
                orderDate : order.orderDate,
                quantity  : item.quantity,
                rate      : rate,
                finalRate : rate 
        ])
    }
}
def responseMap = [
    priceHistory: priceHistory
]

response.setContentType("application/json")
response.setCharacterEncoding("UTF-8")
response.getWriter().write(JsonOutput.toJson(responseMap))
response.getWriter().flush()

return "none"