import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

def userLogin = context.userLogin

if (!userLogin) {
    context.pendingApproval = []
    context.pendingApprovalCount = 0
    return
}

def cond = EntityCondition.makeCondition([
    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.partyId),
    EntityCondition.makeCondition("roleTypeId", EntityOperator.EQUALS, "ADDRESSEE"),
    EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "COM_IN_PROGRESS")
], EntityOperator.AND)

def pendingApproval = from("CommunicationEventAndRole")
        .where(cond)
        .orderBy("-entryDate")
        .queryList()

// Limit for dropdown (last 5)
context.pendingApproval = pendingApproval.take(5)

// Badge count
context.pendingApprovalCount = pendingApproval.size()

def approvalList = []

context.pendingApproval.each { notif ->

    def data = parseNote(notif.note)

    def row = [:]

    // copy entity fields you need
    row.communicationEventId = notif.communicationEventId
    row.content              = notif.content
    row.subject              = notif.subject
    row.entryDate            = notif.entryDate
    row.note                 = notif.note

    // derived fields (NOT entity fields)
    row.workflowStepId = data.workflowStepId?.replaceAll(/[\[\]]/, "")
    row.documentId     = data.documentId

    approvalList << row
}

logInfo("Pending approvals found: ${approvalList}")

context.pendingApproval = approvalList

def parseNote(String note) {
    def map = [:]
    note?.split(";")?.each {
        def parts = it.split("=")
        if (parts.size() == 2) {
            map[parts[0]] = parts[1]
        }
    }
    return map
}