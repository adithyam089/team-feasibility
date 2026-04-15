import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.entity.GenericModelException

def userLogin = context.userLogin

context.pendingAssFlow = []
context.pendingOrders = []
context.pendingQuote = []
context.pendingAppNotifications = []
context.pendingRequests = []
context.pendingOrderCount = 0

if (!(userLogin && userLogin.userLoginId)) {
    return
}

def recipientIds = [userLogin.userLoginId]
def recipientPartyIds = []
if (userLogin.partyId && !recipientIds.contains(userLogin.partyId)) {
    recipientIds << userLogin.partyId
    recipientPartyIds << userLogin.partyId
}
if (userLogin.partyId && !recipientPartyIds.contains(userLogin.partyId)) {
    recipientPartyIds << userLogin.partyId
}

def pendingShiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
], EntityOperator.OR)

def auditApprovalCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("partyId", EntityOperator.IN, recipientIds),
        EntityCondition.makeCondition("docType", EntityOperator.NOT_EQUAL, null),
        pendingShiftCond
], EntityOperator.AND)

def approvalList = from("DocumentApprovel")
        .where(auditApprovalCond)
        .orderBy("-genId")
        .queryList()
context.pendingAssFlow = approvalList

def requestNotificationCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("recipientUserLoginId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "NTF_PENDING")
], EntityOperator.AND)

try {
    delegator.getModelEntity("AppNotification")
    context.pendingAppNotifications = from("AppNotification")
        .where(requestNotificationCond)
        .orderBy("-lastUpdatedDate", "-createdDate")
        .queryList()
} catch (GenericModelException e) {
    Debug.logWarning(e, "AppNotification entity is not available yet; skipping centralized bell rows", "GetPendingOrders")
    context.pendingAppNotifications = []
}



def orderRoleList = from("OrderRole")
        .where(EntityCondition.makeCondition("partyId", EntityOperator.IN, recipientIds))
        .queryList()
def orderIds = orderRoleList.collect { it.orderId }.findAll { it }.unique()



def activeQuoteRoleCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("partyId", EntityOperator.IN, recipientIds),
        EntityCondition.makeCondition("roleTypeId", EntityOperator.NOT_EQUAL, "REQ_TAKER"),
        EntityCondition.makeCondition([
                EntityCondition.makeCondition("thruDate", EntityOperator.EQUALS, null),
                EntityCondition.makeCondition("thruDate", EntityOperator.GREATER_THAN, UtilDateTime.nowTimestamp())
        ], EntityOperator.OR)
], EntityOperator.AND)

def quoteRoleList = from("QuoteRole")
        .where(activeQuoteRoleCond)
        .queryList()
def quoteIds = quoteRoleList.collect { it.quoteId }.findAll { it }.unique()

if (quoteIds) {
    def quoteCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds),
            EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "QUO_CREATED")
    ], EntityOperator.AND)

    context.pendingQuote = from("Quote")
            .where(quoteCond)
            .orderBy("-issueDate")
            .queryList()
}

context.pendingOrderCount = context.pendingOrders.size() + context.pendingQuote.size() + context.pendingAssFlow.size() +  context.pendingAppNotifications.size()