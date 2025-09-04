import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

def cond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "ORDER_CREATED")
], EntityOperator.AND)

def orders = delegator.findList("OrderHeader", cond, null, ["orderDate DESC"], null, false)
quotePending=from('Quote').where('statusId','QUO_CREATED').queryList()
numberOfpending=orders.size() + quotePending.size()
context.pendingOrders = orders
context.pendingQuote=quotePending
context.pendingOrderCount = numberOfpending
