import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.service.DispatchContext
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

def startWorkflow() {
    def delegator = context.delegator
    def dispatcher = context.dispatcher
    def userLogin = context.userLogin

    def workflowInstanceId = delegator.getNextSeqId("AsWorkflowInstance")

    delegator.create("AsWorkflowInstance", [
        workflowInstanceId : workflowInstanceId,
        documentId         : context.documentId,
        documentVersionId  : context.documentVersionId,
        currentStepSeqId   : 1,
        statusId           : "UNDER_APPROVAL",
        createdDate        : UtilDateTime.nowTimestamp()
    ])

    def configs = delegator.findList(
        "AsWorkflowConfig",
        EntityCondition.makeCondition("docCategoryId", context.docCategoryId),
        null, ["stepSeqId"], null, false
    )

    configs.each { cfg ->

        def users = delegator.findList(
            "PartyRole",
            EntityCondition.makeCondition("roleTypeId", cfg.roleTypeId),
            null, null, null, false
        )

        users.each { u ->
            delegator.create("AsWorkflowStep", [
                workflowStepId     : delegator.getNextSeqId("AsWorkflowStep"),
                workflowInstanceId : workflowInstanceId,
                stepSeqId          : cfg.stepSeqId,
                roleTypeId         : cfg.roleTypeId,
                partyId            : u.partyId,
                stepStatus         : (cfg.stepSeqId == 1 ? "PENDING" : "WAITING")
            ])
        }
    }

    //  Notify first step approvers
    def firstSteps = from("AsWorkflowStep")
        .where("workflowInstanceId", workflowInstanceId,
               "stepSeqId", 1L,
               "stepStatus", "PENDING")
        .queryList()

    firstSteps.each {
        sendWorkflowNotification(
            userLogin.partyId,
            it.partyId,
            "Approval Required",
            "Document ${context.documentId} is waiting for your approval",
            "workflowStepId=${firstSteps.workflowStepId};documentId=${context.documentId}"
        )
    }

    return success()
}


def performAction() {
    def delegator = context.delegator
    def userLogin = context.userLogin

    def step = delegator.findOne("AsWorkflowStep",
        [workflowStepId: context.workflowStepId], false)

    if (!step || step.partyId != userLogin.partyId || step.stepStatus != "PENDING") {
        return error("Unauthorized or invalid workflow action")
    }

    step.stepStatus = (context.action == "APPROVE") ? "APPROVED" : "REJECTED"
    step.actionDate = UtilDateTime.nowTimestamp()
    step.comments   = context.comments
    step.store()
    //cancelCurrentUserNotification(step.workflowStepId, userLogin.partyId)

    def instance = delegator.findOne(
        "AsWorkflowInstance",
        [workflowInstanceId: step.workflowInstanceId], false
    )

    def header = from("RiskManagementHeader")
        .where("docId", instance.documentId)
        .queryOne()

    /* ================= REJECT ================= */
    if (context.action == "REJECT") {

        instance.statusId = "DRAFT"
        instance.store()

        header.statusId = "REVISION_REQUIRED"
        header.store()

    from("AsWorkflowStep")
        .where(
            EntityCondition.makeCondition([
            EntityCondition.makeCondition("workflowInstanceId", EntityOperator.EQUALS, step.workflowInstanceId),
            EntityCondition.makeCondition("stepStatus", EntityOperator.IN, ["PENDING", "WAITING"])
        ], EntityOperator.AND)
    )
    .queryList()
    .each { wfStep ->
        wfStep.stepStatus = "CANCELLED"
        wfStep.store()
    }

        def authorLogin = delegator.findOne(
            "UserLogin", [userLoginId: header.prepared], false)

        sendWorkflowNotification(
            userLogin.partyId,
            authorLogin.partyId,
            "Document Rejected",
            "Document ${instance.documentId} rejected.\nComments: ${context.comments}",
            "workflowStepId=${step.workflowStepId};documentId=${instance.documentId}"
        )

        return success("Rejected and sent back to author")
    }

    /* =============== APPROVE ================= */

    // Update header based on role
    switch (step.roleTypeId) {
        case "DEPT_INCHARGE":
            header.incharge = userLogin.userLoginId
            break
        case "DOC_APPROVER":
            header.approve = userLogin.userLoginId
            break
        case "DOC_HOD":
            header.hod = userLogin.userLoginId
            header.statusId = "APPROVED"
            header.effectiveDate = UtilDateTime.nowTimestamp()
            break
    }
    header.store()

    // Check if more PENDING in same step
    def pendingSameStep = from("AsWorkflowStep")
        .where("workflowInstanceId", step.workflowInstanceId,
               "stepSeqId", step.stepSeqId,
               "stepStatus", "PENDING")
        .queryCount()

    if (pendingSameStep > 0) {
        return success("Approval recorded, waiting for others")
    }

    /* =========== ACTIVATE NEXT STEP =========== */
    def nextSeq = step.stepSeqId + 1

    def nextSteps = from("AsWorkflowStep")
        .where("workflowInstanceId", step.workflowInstanceId,
               "stepSeqId", nextSeq,
               "stepStatus", "WAITING")
        .queryList()

    if (nextSteps) {
        nextSteps.each {
            it.stepStatus = "PENDING"
            it.store()

            sendWorkflowNotification(
                userLogin.partyId,
                it.partyId,
                "Approval Required",
                "Document ${instance.documentId} awaiting your approval",
                "workflowStepId=${it.workflowStepId};documentId=${instance.documentId}"
            )
        }

        instance.currentStepSeqId = nextSeq
        instance.statusId = "UNDER_APPROVAL"
        instance.store()
    } else {
        instance.statusId = "APPROVED"
        instance.store()
    }

    // Notify author
    def authorLogin = delegator.findOne(
        "UserLogin", [userLoginId: header.prepared], false)

    sendWorkflowNotification(
        userLogin.partyId,
        authorLogin.partyId,
        "Document Approved",
        "Document ${instance.documentId} approved by ${userLogin.userLoginId}",
        "workflowStepId=${step.workflowStepId};documentId=${instance.documentId}"
    )

    return success("Approval completed successfully")
}


def sendWorkflowNotification(fromPartyId, toPartyId, subject, message, note) {

    def commId = delegator.getNextSeqId("CommunicationEvent")

    delegator.create("CommunicationEvent", [
        communicationEventId : commId,
        communicationEventTypeId : "AUTO_EMAIL_COMM",
        subject : subject,
        content : message,
        statusId : "COM_IN_PROGRESS",
        entryDate : UtilDateTime.nowTimestamp(),
        note : note
    ])

    ensurePartyRole(fromPartyId, "ORIGINATOR")
    ensurePartyRole(toPartyId, "ADDRESSEE")

    delegator.create("CommunicationEventRole", [
        communicationEventId : commId,
        partyId : fromPartyId,
        roleTypeId : "ORIGINATOR"
    ])

    delegator.create("CommunicationEventRole", [
        communicationEventId : commId,
        partyId : toPartyId,
        roleTypeId : "ADDRESSEE"
    ])
}

def cancelCurrentUserNotification(workflowStepId, partyId) {

    def cond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, partyId),
        EntityCondition.makeCondition("roleTypeId", EntityOperator.EQUALS, "ADDRESSEE"),
        EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "COM_IN_PROGRESS"),
        EntityCondition.makeCondition("note", EntityOperator.LIKE, "%workflowStepId=${workflowStepId}%")
    ], EntityOperator.AND)

    from("CommunicationEventAndRole")
        .where(cond)
        .queryList()
        .each { ce ->
            def comm = delegator.findOne(
                "CommunicationEvent",
                [communicationEventId: ce.communicationEventId],
                false
            )
            if (comm) {
                comm.statusId = "COM_COMPLETED"
                comm.store()
            }
        }
}

def ensurePartyRole(String partyId, String roleTypeId) {
    if (!partyId || !roleTypeId) {
        return
    }

    def partyRole = delegator.findOne(
        "PartyRole",
        [partyId: partyId, roleTypeId: roleTypeId],
        false
    )

    if (!partyRole) {
        delegator.create("PartyRole", [
            partyId: partyId,
            roleTypeId: roleTypeId
        ])
    }
}

