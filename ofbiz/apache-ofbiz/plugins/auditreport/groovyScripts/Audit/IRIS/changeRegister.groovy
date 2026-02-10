import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar
import org.apache.ofbiz.base.util.UtilDateTime


context.userLoginList = from("UserLogin").where('enabled', 'Y').queryList()

def createChangeRegister() {

    List<Map<String, Object>> partiesDetails = parameters.changeRegister

    if (!partiesDetails) {
        logError("No changeRegister data received")
        return
    }

    def last = partiesDetails[-1]
    def docId = last.docId ?: delegator.getNextSeqId("ChangeRegister") // Generate if null

    logInfo("Processing Change Register for: " + docId)

    Map<String,Object> newHeader = [
        docId      : docId,
        revision   : last.revision ?: "1",
        date       : last.saveDate ?: UtilDateTime.nowTimestamp(),
        approve    : last.approver ?: "",
        reviewer   : last.reviewer ?: "",
        prepared   : last.preparer ?: (userLogin?.userLoginId ?: "system"),
        typeHeader : last.type ?: "GENERAL"
    ]

    delegator.create("ChangeRegister", newHeader)



    def genIdApproval = delegator.getNextSeqId("DocumentApprovel")

    Map newApproval = [
        genId       : genIdApproval,
        docId       : docId,
        statusId    : "Send Approval to HOD",
        acknoweldge : last.acknolwedge ?: "N",
        partyId     : last.nextSender ?: ""
    ]

    delegator.create("DocumentApprovel", newApproval)

    (0..<partiesDetails.size()-1).each { i ->

        def parties = partiesDetails[i]

        if (parties instanceof Map) {

            def genId = delegator.getNextSeqId("ChangeMatrixData")

            Map<String, Object> newTable = [
                genId               : genId,
                docId               : docId,
                changeDate          : parties.changeDate ?: UtilDateTime.nowTimestamp(),
                changeMan           : parties.changeMan ?: "",
                changeMachine       : parties.changeMachine ?: "",
                changeMaterial      : parties.changeMaterial ?: "",
                changeMethod        : parties.changeMethod ?: "",
                changeType          : parties.changeType ?: "",
                requestBy           : parties.requestBy ?: "",
                approveBy           : parties.approveBy ?: "",
                custCommunication   : parties.custCommunication ?: "",
                remark              : parties.remark ?: "",
            ]

            delegator.create("ChangeRegisterData", newTable)
        }
    }
}



if (parameters.approver == 'update') {

    def conditions = []

    if (parameters.docId) {
        conditions << EntityCondition.makeCondition(
            "docId", EntityOperator.LIKE, "%" + parameters.docId + "%"
        )
    }

    if (parameters.prepared) {
        conditions << EntityCondition.makeCondition(
            "prepared", EntityOperator.LIKE, "%" + parameters.prepared + "%"
        )
    }

    if (parameters.typer) {
        conditions << EntityCondition.makeCondition(
            "typeHeader", EntityOperator.LIKE, "%" + parameters.typer + "%"
        )
    }

    // DATE FILTER
    if (parameters.date_fld0_value) {
        try {
            def sdf = new SimpleDateFormat("yyyy-MM-dd")
            def utilDate = sdf.parse(parameters.date_fld0_value.trim())
            def startTimestamp = new Timestamp(utilDate.getTime())

            Calendar cal = Calendar.getInstance()
            cal.setTime(utilDate)
            cal.add(Calendar.DAY_OF_MONTH, 1)
            def endTimestamp = new Timestamp(cal.getTimeInMillis())

            conditions << EntityCondition.makeCondition([
                EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.LESS_THAN, endTimestamp)
            ], EntityOperator.AND)

        } catch (Exception e) {
            logError("Date parse failed: " + e.message)
        }
    }

    def query = from("ChangeRegister")
    if (conditions) {
        query = query.where(EntityCondition.makeCondition(conditions, EntityOperator.AND))
    }

    context.ramsList = query.queryList()
}


if (parameters.docId && parameters.printdoc) {

    def fematitle = from('ChangeRegister').where('docId', parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle

    context.ramsOutputDetails = from('ChangeRegisterData').where('docId', parameters.docId).queryList()

    // APPROVAL FLOW
    context.approvalList = from("DocumentApprovel").where("docId", parameters.docId).queryList()

    // CURRENT USER PENDING APPROVAL
    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin?.userLoginId ?: ""),
        shiftCond
    ], EntityOperator.AND)

    context.approval = from('DocumentApprovel').where(statusCond).queryFirst()
}



if (parameters.docId && parameters.create) {

    context.userLoginList = from("UserLogin").where('enabled', 'Y').queryList()
    def fematitle = from('ChangeRegister').where('docId', parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle
    context.ramsOutputDetails = from('ChangeRegisterData').where('docId', parameters.docId).queryList()
    context.approvalList = from("DocumentApprovel").where("docId", parameters.docId).queryList()
}
if(parameters.docId && parameters.approved) {
    def fematitle = from('ChangeRegister').where('docId', parameters.docId).queryOne()
    if(!fematitle) return

    def documentFlow = from('DocumentApprovel').where('genId', parameters.flowId).queryFirst()
    
    if(parameters.approved == "ti") {  // APPROVE
        if(documentFlow) {
            def status = parameters.status ?: "Approved"  // default to "Approved" if empty
            def acknoweldge = parameters.needAck ?: false

            documentFlow.shiftStatusId = status
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()

            // Only create new approval if status is not "Approved"
            if(status != "Approved") {
                Map<String,Object> newApproval = [
                    genId      : delegator.getNextSeqId("DocumentApprovel"),
                    docId      : parameters.docId,
                    statusId   : status,
                    acknoweldge: acknoweldge,
                    partyId    : parameters.senderApprover
                ]
                delegator.create("DocumentApprovel", newApproval)
            }

            // Always create DocumentRoles
            Map<String,Object> newDocRole = [
                genId    : delegator.getNextSeqId("DocumentRoles"),
                docId    : parameters.docId,
                docType  : "changeRegister",
                roleType : parameters.role,
                userLogin: parameters.roleName
            ]
            delegator.create("DocumentRoles", newDocRole)
        }
    }

    if(parameters.approved == "re") {  // REJECT
        if(documentFlow) {
            documentFlow.shiftStatusId = "Rejected"
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()
        }

        Map<String,Object> newDocRole = [
            genId    : delegator.getNextSeqId("DocumentRoles"),
            docId    : parameters.docId,
            docType  : "changeRegister",
            roleType : parameters.role,
            userLogin: parameters.roleName
        ]
        delegator.create("DocumentRoles", newDocRole)
    }
}
