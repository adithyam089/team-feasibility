import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

def cond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "ORDER_CREATED")
], EntityOperator.AND)

def orders = delegator.findList("OrderHeader", cond, null, ["orderDate DESC"], null, false)

context.pendingOrders = orders
context.pendingOrderCount = orders.size()
logInfo("Pending orders"+orders)