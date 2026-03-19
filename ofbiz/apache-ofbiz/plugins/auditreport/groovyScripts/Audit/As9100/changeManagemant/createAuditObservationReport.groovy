import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.*
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import java.text.SimpleDateFormat

/**
 * Save Internal Audit Observation Form
 */
def userLogin = context.userLogin
context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
if (parameters.docId ) {
    
        planCreatr= from("InternalAuditObservationHeader").where(["docId":parameters.docId,"stautsId":"Closed"]).queryOne()
        if(planCreatr){
            context.docSender=planCreatr
        }
        logInfo("work here")
        context.sender=from('DocumentRoles').where(["docId":parameters.docId,"docType":"schedule"]).queryList()
        def viewCond = EntityCondition.makeCondition([
    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "obs"),
    EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For View")]
    , EntityOperator.AND)
context.listOfView=from('DocumentApprovel').where(viewCond).queryList()
logInfo("test" + context.listOfView)
}
if (parameters.docId && parameters.observation) {
    logInfo("It is working here" + parameters.docId)
    def fematitle = from("InternalAuditObservationHeader").where("docId",parameters.docId).queryOne()
    if (parameters.senderApprover){
        logInfo("It is working here" + parameters.send)
        
        if(parameters.send){
            logInfo("It is working here" + parameters.docId)
            Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docType:"obs",
                    docId:parameters.docId,
                    statusId     : "Send For View",
                    partyId:parameters.senderApprover,
                ]
            delegator.create("DocumentApprovel",newApproval)
             logInfo("It is working here" + parameters.docId)
        }
    }
    if(parameters.approved == "ti"){
        logInfo("It is working capprove condition" + parameters.flowId)
        documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
        if(documentFlow){
            logInfo("inside here approval")
            documentFlow.shiftStatusId="Document Reviewed By MR"
            documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
            documentFlow.remarksContent=parameters.remarks
            documentFlow.store()
            if(parameters.acknowldge){
                fematitle.approveBy=parameters.acknowldge
                fematitle.statusId="Closed"
            }
            if(parameters.review){
                fematitle.reviewBy=parameters.review
                fematitle.statusId="Document Reviewed"
            }
            fematitle.statusId="Document Approved By MR"
            fematitle.store()
            if(!parameters.senderApprover){
                
            } else {

                logInfo("inside approval")
                Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docType:"obs",
                    docId:parameters.docId,
                    statusId     : "Send to"+ parameters.senderApprover,
                    partyId:parameters.senderApprover,
                ]
                delegator.create("DocumentApprovel",newApproval)
                user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    def sendTo = emailDetail.infoString
   
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }
    dispatcher.runAsync("sendEmailNotification", [
        userLogin : userLogin,
        docId     : parameters.docId,
        docType   : "obs",
        partyId   : parameters.senderApprover
    ])
            }

        }
        
    }
        if(parameters.approved == "re"){
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                documentFlow.shiftStatusId="Rejected"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                if(parameters.acknowldge){
                    fematitle.approveBy=parameters.acknowldge
                    fematitle.statusId="Document Acknowledged Reject"
                }
               
                fematitle.store()
                }
                if(parameters.senderApprover){
                Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docType:"obs",
                    docId:parameters.docId,
                    statusId     : "Send to"+ parameters.senderApprover,
                    partyId:parameters.senderApprover,
                ]
                delegator.create("DocumentApprovel",newApproval)
                user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    def sendTo = emailDetail.infoString
   
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }
    dispatcher.runAsync("sendEmailNotification", [
        userLogin : userLogin,
        docId     : parameters.docId,
        docType   : "obs",
        partyId   : parameters.senderApprover
    ])
            }
        }
        remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL, null),
        ], EntityOperator.AND)
        context.remark=from('DocumentApprovel').where(remarksCond).queryFirst()
}
def createAuditObservation() {

    logInfo("Saving Internal Audit Observation ...")
    // -------------------------------
    //     PARSE PAYLOAD
    // -------------------------------
    def payload = parameters.auditPayload
    logInfo("Payload received: ${payload}")
    if (!payload) {
        logError("No payload received for Internal Audit")
        return error("No data received")
    }

    Map<String, Object> header = payload.auditHeader
    List<Map<String, Object>> notesList = payload.auditObservationList
    // -------------------------------
    //     CREATE HEADER RECORD
    // -------------------------------
    if(header.preparedBy){
            preparedBy= header.preparedBy
        } else{
            preparedBy=userLogin.userLoginId
        }
    Map<String, Object> headerRecord = [
            docId               : header.docId,
            doctype             : "INTERNAL_AUDIT",
            process             : header.process,
            department          : header.department,
            docDate             : header.docDate,
            auditNo             : header.auditNo,
            auditorName         : header.auditorName,
            auditeeName         : header.auditeeName,
            preparedBy          : preparedBy,
            statusId            :"Send Approval to MR "
    ]

    delegator.create("InternalAuditObservationHeader", headerRecord)
     Map<String,Object> newApproval =[
            genId : delegator.getNextSeqId("DocumentApprovel"),
            docId:header.docId,
            docType:"obs",
            statusId     : "Send Approval",
            partyId:header.senderApprover,
        ]
    delegator.create("DocumentApprovel",newApproval)
    // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
    // logInfo("tested email" + user)
    // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    // def sendTo = emailDetail.infoString
   
    // if (!sendTo) {
    //     return ServiceUtil.returnError("Email address missing")
    // }
    // dispatcher.runAsync("sendEmailNotification", [
    //     userLogin : userLogin,
    //     docId     : header.docId,
    //     docType   : "obs",
    //     partyId   : parameters.senderApprover
    // ])
    logInfo("Header saved: ${headerRecord}")

    // -------------------------------
    //     CREATE NOTES ROWS
    // -------------------------------
    notesList.each { Map row ->

        def noteId = delegator.getNextSeqId("InternalAuditObservation")

        Map<String, Object> noteRecord = [
                noteId     : noteId,
                docId      : header.docId,
                clause     : row.clause,
                observation: row.observation,
                category   : row.category
        ]

        delegator.create("InternalAuditObservation", noteRecord)
        logInfo("Saved Note Row: ${noteRecord}")
    }

    // -------------------------------
    //     RESPONSE
    // -------------------------------
    context.success = "Internal Audit Observation saved successfully."
    return "success"
}


def updateInternalAudit() {
    logInfo("=== Updating Internal Audit Report ===")

    def auditData = parameters.auditData

    def header = auditData.auditHeader
    def rows = auditData.auditRows

    // ---------------- UPDATE HEADER ----------------
    runService("updateInternalAuditHeader", [
            docId       : header.recordNo,
            process     : header.process,
            department  : header.dept,
            auditNo     : header.auditNo,
            docDate     : header.auditDate,
            auditorName : header.auditorName,
            auditeeName : header.auditeeName,
            preparedBy  : header.preparedBy,
            reviewBy    : header.reviewedBy,
            approveBy   : header.approvedBy
    ])

    // -------- LOAD EXISTING NOTES --------
    def existingNotes = from("InternalAuditObservation")
            .where("docId", header.recordNo)
            .queryList()

    def existingNoteIds = existingNotes*.noteId as Set
    def sentNoteIds = rows*.noteId.findAll { it } as Set

    // -------- DELETE REMOVED ROWS --------
    def toDelete = existingNoteIds - sentNoteIds

    toDelete.each { noteId ->
        delegator.removeByAnd("InternalAuditObservation", [noteId: noteId])
    }

    // -------- UPDATE OR CREATE ROWS --------
    rows.each { r ->

        if (r.noteId) {
            // --- UPDATE ROW ---
            runService("updateInternalAuditNote", [
                    noteId     : r.noteId,
                    docId      : r.docId,
                    clause     : r.clause,
                    observation: r.observation,
                    category   : r.category
            ])
        } else {
            // --- CREATE NEW ROW ---
            runService("createInternalAuditNote", [
                    noteId     : delegator.getNextSeqId("InternalAuditObservation"),
                    docId      : header.recordNo,
                    clause     : r.clause,
                    observation: r.observation,
                    category   : r.category
            ])
        }
    }

    return "success"
}




if (parameters.docId && parameters.printDoc) {

    logInfo("Loading Internal Audit for PRINT — docId: ${parameters.docId}")

    def header = from("InternalAuditObservationHeader")
            .where("docId", parameters.docId)
            .queryOne()

    if (!header) {
        logError("No Internal Audit Header found for docId=${parameters.docId}")
        return
    }

    context.auditHeader = header

  
    def detailRaw = from("InternalAuditObservation")
            .where("docId", header.docId)
            .queryList()

    context.auditRows = detailRaw

    logInfo("Loaded Observation Rows for PRINT: ${detailRaw}")
}



if (parameters.docId && parameters.create) {

    logInfo("Loading Internal Audit for EDIT — docId: ${parameters.docId}")

    def header = from("InternalAuditObservationHeader")
            .where("docId", parameters.docId)
            .queryOne()

    context.auditHeader = header

    def detailRaw = from("InternalAuditObservation")
            .where("docId", header.docId)
            .queryList()

    context.auditRows = detailRaw

    logInfo("Loaded Data for EDIT Mode: ${detailRaw}")
}

//approval list condition.

docId = parameters.docId
def delegator = delegator

def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)
def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("partyId", EntityOperator.NOT_EQUAL, null),
        shiftCond
        ], EntityOperator.AND)
approval=from('DocumentApprovel').where(statusCond).queryFirst()
context.docId=docId
context.approval=approval

//search logic

if (parameters.approver == 'update') {

    if (parameters.docId || parameters.auditNo ||
        parameters.process || parameters.department || parameters.auditorName ||
        parameters.docDate) {

        def conditions = []

        if (parameters.docId) {
            conditions << EntityCondition.makeCondition("docId", EntityOperator.LIKE, "%" + parameters.docId + "%")
        }
        if (parameters.auditNo) {
            conditions << EntityCondition.makeCondition("auditNo", EntityOperator.LIKE, "%" + parameters.auditNo + "%")
        }
        if (parameters.process) {
            conditions << EntityCondition.makeCondition("process", EntityOperator.LIKE, "%" + parameters.process + "%")
        }
        if (parameters.department) {
            conditions << EntityCondition.makeCondition("department", EntityOperator.LIKE, "%" + parameters.department + "%")
        }
        if (parameters.auditorName) {
            conditions << EntityCondition.makeCondition("auditorName", EntityOperator.LIKE, "%" + parameters.auditorName + "%")
        }

        // DATE FILTER
        if (parameters.docDate) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                sdf.setLenient(false)
                def utilDate = sdf.parse(parameters.docDate.trim())
                def startTimestamp = new Timestamp(utilDate.getTime())

                Calendar cal = Calendar.getInstance()
                cal.setTime(utilDate)
                cal.add(Calendar.DAY_OF_MONTH, 1)
                def endTimestamp = new Timestamp(cal.getTimeInMillis())

                conditions << EntityCondition.makeCondition([
                        EntityCondition.makeCondition("docDate", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                        EntityCondition.makeCondition("docDate", EntityOperator.LESS_THAN, endTimestamp)
                ], EntityOperator.AND)

            } catch (Exception e) {
                logError("Invalid date: ${parameters.docDate} - ${e.message}")
            }
        }

        def condition = conditions ? EntityCondition.makeCondition(conditions, EntityOperator.AND) : null
        def query = from("InternalAuditObservationHeader")

        if (condition != null) query = query.where(condition).orderBy("-createdStamp")

        def list = query.queryList()
        context.internalAuditList = list

        logInfo("Internal Audit Search Result: " + list)

    } else {
        // If no filters → show all
        def list = from("InternalAuditObservationHeader").orderBy("-createdStamp").queryList()
        context.internalAuditList = list
        logInfo("No filters → showing all Internal Audit records"+ list)
    }
}

