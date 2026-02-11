import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator


def userLogin = context.userLogin
def cond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "ORDER_CREATED")
], EntityOperator.AND)

if (userLogin && userLogin.userLoginId){

 def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("docType", EntityOperator.NOT_EQUAL, null),
        shiftCond
    ], EntityOperator.AND)
    approvalList=from('DocumentApprovel').where(statusCond).queryList()
    context.pendingApproval=approvalList
// logInfo("tested" + context.pendingApproval)

def orders = delegator.findList("OrderHeader", cond, null, ["orderDate DESC"], null, false)
quotePending=from('Quote').where('statusId','QUO_CREATED').queryList()

numberOfpending=orders.size() + quotePending.size() + approvalList.size()
context.pendingOrders = orders

context.pendingQuote=quotePending
context.pendingOrderCount = numberOfpending

}


