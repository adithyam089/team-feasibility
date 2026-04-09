import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.*
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import java.text.SimpleDateFormat

/**
 * Save Internal Audit Observation Form
 * Equivalent to saveCmAudit() logic
 */

    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
    def userLogin = context.userLogin
    def ncReportId = parameters.ncReportId
    def delegator = delegator

   
     

 if (parameters.ncReportId && parameters.auditNcReport) {
        logInfo("It is working here" + parameters.ncReportId)
        stuatsDoc=""
        def fematitle = from("InternalAuditNCReport").where("ncReportId", parameters.ncReportId).queryOne()
        if(parameters.open && parameters.approved == "Approve"){
            fematitle.statusId="closed"
            stuatsDoc="closed"
            fematitle.store()
            logInfo("update the main closed")
        }
        if(parameters.approved == "Approve"){
                logInfo("It is working approve condition" + parameters.flowId)
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                    level="N"
                    if(!parameters.senderApprover){
                        if(!stuatsDoc){
                            status="Approved"
                            level="Y"
                        } else {
                            status="Closed"
                            level="N"
                        }
                    } else {
                        if(!parameters.role){
                            status="Request For Clearence"
                            level="Y"
                        } else {
                            status="Document Approved"
                        } 
                    }
                    if(parameters.closedDoc){
                        def completeCond = EntityCondition.makeCondition([
                            EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.ncReportId),
                            EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "NC"),
                            EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
                        ], EntityOperator.AND)
                        endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
                        endFinder.levelOfEdit = "N"
                        endFinder.store()
                        level="Y"
                    }
                documentFlow.levelOfEdit = level
                documentFlow.shiftStatusId = status
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                if(!parameters.role){

                }else{
                        Map<String,Object> newDocRole =[
                        genId : delegator.getNextSeqId("DocumentRoles"),
                        docId:parameters.ncReportId,
                        docType   : "NC",
                        roleType:parameters.role,
                        userLogin:parameters.roleName,
                    ]
                    delegator.create("DocumentRoles",newDocRole)  
                }
                logInfo("It is working approve condition" + parameters.senderApprover)
                if(parameters.senderApprover){
                    logInfo("inside approval")
                    Map<String,Object> newApproval =[
                        genId : delegator.getNextSeqId("DocumentApprovel"),
                        docType:"NC",
                        levelOfEdit :level,
                        docId:parameters.ncReportId,
                        statusId     : "Send to"+ parameters.senderApprover,
                        partyId:parameters.senderApprover,
                    ]
                    delegator.create("DocumentApprovel",newApproval)
                    user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
                }
                }
        }
        if(parameters.approved == "reject"){
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                documentFlow.shiftStatusId="Rejected"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
               
                if(!parameters.senderApprover){
                    
                } else {

                    logInfo("inside approval")
                    Map<String,Object> newApproval =[
                        genId : delegator.getNextSeqId("DocumentApprovel"),
                        docType:"NC",
                        docId:parameters.ncReportId,
                        statusId     : "Rejected",
                        partyId:parameters.senderApprover,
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
                    //     docId     : parameters.docId,
                    //     docType   : "NC",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
                }
        }
        
        logInfo("It is working here" + parameters.ncReportId)
        shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)

        statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.ncReportId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
        approval=from('DocumentApprovel').where(statusCond).queryFirst()
        logInfo("It is working here" + approval)
        remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.ncReportId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL, null),
        ], EntityOperator.AND)
        context.remark=from('DocumentApprovel').where(remarksCond).queryFirst()
                context.approval=approval
        approvalList=from('DocumentApprovel').where("docId",parameters.ncReportId).queryList()
        logInfo("It is working here" + parameters.ncReportId)
                context.approvalList=approvalList
        
        }     
logInfo("It is recNo" + parameters.recNo)
logInfo("It is recNo" + parameters.noteNo)
if(parameters.recNo && parameters.noteNo){
    logInfo("It is recNo" + parameters.recNo)
    docId=parameters.recNo
    auditObservation=from("InternalAuditObservationHeader").where('docId',docId).queryFirst()
    auditData=from('InternalAuditObservation').where('noteId',parameters.noteNo).queryFirst()
    context.auditObservation=auditObservation
    context.auditData=auditData
}   
def createAuditNC() {
    logInfo("Saving Audit NC Report ...")

    // ncReport is expected to be a Map, not a List
    def payload = parameters.ncReport

    // If it's wrapped in a list accidentally, get first element
    if (payload instanceof java.util.List) {
        payload = payload[0]
    }

    logInfo("Payload received: ${payload}")
    if (!payload) {
        logError("No payload received for Audit NC Report")
        return error("No data received")
    }

    Map<String, Object> data = payload as Map<String,Object>
    List<String> whyAnalysis = data.whyAnalysis ?: []

    def ncReportId = delegator.getNextSeqId("InternalAuditNCReport")

    Map ctx = [
        ncReportId              : ncReportId,
        recNo                   : data.recNo,
        recDate                 : data.recDate,
        shift                   : data.shift,
        process                 : data.process,
        department              : data.department,
        clause                  : data.clause,
        auditor                 : data.auditor,
        auditee                 : data.auditee,
        criticality             : data.criticality,
        section                 : data.section,
        auditFinding            : data.auditFinding,
        statusId                : "Send Approval to MR",

        immediateAction         : data.immediate?.action,
        immediateWho            : data.immediate?.who,
        immediateTargetDate     : data.immediate?.targetDate,
        immediateCompletionDate : data.immediate?.completionDate,

        correctiveAction        : data.corrective?.action,
        correctiveWho           : data.corrective?.who,
        correctiveTargetDate    : data.corrective?.targetDate,
        correctiveCompletionDate: data.corrective?.completionDate,

        preventiveAction        : data.preventive?.action,
        preventiveWho           : data.preventive?.who,
        preventiveTargetDate    : data.preventive?.targetDate,
        preventiveCompletionDate: data.preventive?.completionDate,

        horizontalAction        : data.horizontal?.action,
        horizontalWho           : data.horizontal?.who,
        horizontalTargetDate    : data.horizontal?.targetDate,
        horizontalCompletionDate: data.horizontal?.completionDate,

        verification            : data.verification,
        preparedBy              : userLogin.userLoginId,
        userLogin               : userLogin
    ]

    def result = dispatcher.runSync("createNcReportService", ctx)
    if (result.responseMessage == "error") {
        return error(result.errorMessage)
    }

    if (data.ncReportId) {
        def report = from("InternalAuditNCReport")
                .where("ncReportId", ncReportId)
                .queryFirst()
        if (report) {
            report.parentDocId = data.ncReportId
            report.store()
        }
    }

    // Create approval
    delegator.create("DocumentApprovel", [
        genId    : delegator.getNextSeqId("DocumentApprovel"),
        docId    : ncReportId,
        docType :"NC",
        statusId : "Send Approval to MR",
        partyId  : data.sendToApprover
    ])
     user=from("UserLogin").where('userLoginId',data.sendToApprover).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    def sendTo = emailDetail.infoString
   
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }
    dispatcher.runAsync("sendEmailNotification", [
        userLogin : userLogin,
        docId     : ncReportId,
        docType   : "NC",
        partyId   : data.sendToApprover
    ])

    // Create WHY analysis
    int index = 1
    whyAnalysis.each { whyText ->
        def resultwhy = dispatcher.runSync("createNcAuditWhy", [
            whyId      : delegator.getNextSeqId("InternalAuditNCWhy"),
            ncReportId : ncReportId,
            whyLevel   : index++,
            whyText    : whyText,
            userLogin  : userLogin
        ])

        if (resultwhy.responseMessage == "error") {
            return error(resultwhy.errorMessage)
        }
        index++
    }

    return success("Audit NC Report saved successfully.")
}


def updateAuditNC() {

    logInfo("Updating Audit NC Report ...")

    def payload = parameters.ncReport

    // If accidentally wrapped in list, unwrap it
    if (payload instanceof java.util.List) {
        payload = payload[0]
    }

    if (!payload) {
        logError("No payload received for Audit NC Report")
        return error("No data received")
    }

    Map<String, Object> data = payload as Map<String, Object>
    List<Map<String, Object>> whyAnalysis = data.whyAnalysis ?: []

    logInfo("Payload received: ${data}")

    // ---------------- UPDATE HEADER ----------------
    def result = dispatcher.runSync("updateNcReport", [
        ncReportId              : data.ncReportId,
        recNo                   : data.recNo,
        recDate                 : data.recDate ?: null,
        shift                   : data.shift,

        process                 : data.process,
        department              : data.department,
        clause                  : data.clause,
        auditor                 : data.auditor,
        auditee                 : data.auditee,
        criticality             : data.criticality,
        section                 : data.section,

        auditFinding            : data.auditFinding,

        immediateAction         : data.immediate?.action,
        immediateWho            : data.immediate?.who,
        immediateTargetDate     : data.immediate?.targetDate ?: null,
        immediateCompletionDate : data.immediate?.completionDate ?: null,

        correctiveAction        : data.corrective?.action,
        correctiveWho           : data.corrective?.who,
        correctiveTargetDate    : data.corrective?.targetDate ?: null,
        correctiveCompletionDate: data.corrective?.completionDate ?: null,

        preventiveAction        : data.preventive?.action,
        preventiveWho           : data.preventive?.who,
        preventiveTargetDate    : data.preventive?.targetDate ?: null,
        preventiveCompletionDate: data.preventive?.completionDate ?: null,

        horizontalAction        : data.horizontal?.action,
        horizontalWho           : data.horizontal?.who,
        horizontalTargetDate    : data.horizontal?.targetDate ?: null,
        horizontalCompletionDate: data.horizontal?.completionDate ?: null,

        verification            : data.verification,
        userLogin               : userLogin
    ])

    if (result.responseMessage == "error") {
        return error(result.errorMessage)
    }

    // ---------------- LOAD EXISTING WHY ROWS ----------------
    def existingWhy = from("InternalAuditNCWhy")
            .where("ncReportId", data.ncReportId)
            .queryList()

    def existingWhyIds = existingWhy*.whyId as Set
    def sentWhyIds = whyAnalysis*.whyId.findAll { it } as Set

    // ---------------- DELETE REMOVED ROWS ----------------
    def toDelete = existingWhyIds - sentWhyIds
    toDelete.each { whyId ->
        delegator.removeByAnd("InternalAuditNCWhy", [whyId: whyId])
    }

    // ---------------- UPDATE OR CREATE WHY ROWS ----------------
    int index = 1

    whyAnalysis.each { r ->

        if (r.whyId) {

            def updateWhy = dispatcher.runSync("updateNcAuditWhy", [
                whyId      : r.whyId,
                ncReportId : data.ncReportId,
                whyLevel   : index,
                whyText    : r.whyText,
                userLogin  : userLogin
            ])

            if (updateWhy.responseMessage == "error") {
                return error(updateWhy.errorMessage)
            }

        } else {

            def createWhy = dispatcher.runSync("createNcAuditWhy", [
                whyId      : delegator.getNextSeqId("InternalAuditNCWhy"),
                ncReportId : data.ncReportId,
                whyLevel   : index,
                whyText    : r.whyText,
                userLogin  : userLogin
            ])

            if (createWhy.responseMessage == "error") {
                return error(createWhy.errorMessage)
            }
        }

        index++
    }

    logInfo("Audit NC Report updated successfully: ${data.ncReportId}")

    return success("Audit NC Report updated successfully.")
}


if (parameters.approver == 'update') {

if (parameters.recNo || parameters.recDate ||
    parameters.shift || parameters.process || parameters.department ||
    parameters.auditee || parameters.auditor) {

    def conditions = []

    // STRING FILTERS
    if (parameters.recNo) {
        conditions << EntityCondition.makeCondition("recNo", EntityOperator.LIKE, "%" + parameters.recNo + "%")
    }
    if (parameters.shift) {
        conditions << EntityCondition.makeCondition("shift", EntityOperator.LIKE, "%" + parameters.shift + "%")
    }
    if (parameters.process) {
        conditions << EntityCondition.makeCondition("process", EntityOperator.LIKE, "%" + parameters.process + "%")
    }
    if (parameters.department) {
        conditions << EntityCondition.makeCondition("department", EntityOperator.LIKE, "%" + parameters.department + "%")
    }
    if (parameters.auditee) {
        conditions << EntityCondition.makeCondition("auditee", EntityOperator.LIKE, "%" + parameters.auditee + "%")
    }
    if (parameters.auditor) {
        conditions << EntityCondition.makeCondition("auditor", EntityOperator.LIKE, "%" + parameters.auditor + "%")
    }

    // DATE FILTER (recDate)
    if (parameters.recDate) {
        try {
            def sdf = new SimpleDateFormat("yyyy-MM-dd")
            sdf.setLenient(false)
            def utilDate = sdf.parse(parameters.recDate.trim())
            def startTimestamp = new Timestamp(utilDate.getTime())

            Calendar cal = Calendar.getInstance()
            cal.setTime(utilDate)
            cal.add(Calendar.DAY_OF_MONTH, 1)
            def endTimestamp = new Timestamp(cal.getTimeInMillis())

            conditions << EntityCondition.makeCondition([
                    EntityCondition.makeCondition("recDate", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                    EntityCondition.makeCondition("recDate", EntityOperator.LESS_THAN, endTimestamp)
            ], EntityOperator.AND)

        } catch (Exception e) {
            logError("Invalid recDate: ${parameters.recDate} - ${e.message}")
        }
    }

    def condition = conditions ? EntityCondition.makeCondition(conditions, EntityOperator.AND) : null

    // FETCH FROM InternalAuditNCReport
    def query = from("InternalAuditNCReport")

    if (condition != null) query = query.where(condition).orderBy("-createdStamp")

    def list = query.queryList()
    context.internalAuditNcList = list

    logInfo("Internal Audit NC Search Result: " + list)
} else {
        // If no filters → show all
        def list = from("InternalAuditNCReport").orderBy("-createdStamp").queryList()
        context.internalAuditNcList = list
        logInfo("No filters → showing all Internal Audit NC records"+ list)
    }
}


if (parameters.recNo && parameters.printDoc) {

    logInfo("Loading Internal Audit for PRINT — recNo: ${parameters.recNo}")
    def header = null

    if (parameters.ncReportId) {
        header = from("InternalAuditNCReport")
                .where("recNo", parameters.recNo)
                .where("ncReportId", parameters.ncReportId)
                .queryFirst()
    } else {
        header = from("InternalAuditNCReport")
                .where("recNo", parameters.recNo)
                .queryFirst()
    }
    if (!header) {
        logError("No Internal Audit Header found for recNo=${parameters.recNo}")
        return
    }
    def docList = from("ConfigAuditDoc")
                    .where("docId", header.recNo)
                    .queryList()

            def docs = []

            docList.each { d ->
                byte[] bytes =d.fileData
                docs << [
                    docId      : d.docId,
                    type:d.docType,
                    fileName   : d.fileName,
                    fileBase64 : Base64.encoder.encodeToString(bytes)
                ]
            }
    context.doc=docs
    context.ncReportHeader = header

  
    def detailRaw = from("InternalAuditNCWhy")
            .where("ncReportId", header.ncReportId)
            .queryList()

    context.whyAnalysis = detailRaw

    logInfo("Loaded Observation Rows for PRINT: ${detailRaw}")

    def documentFlow=from('DocumentApprovel').where('docId',header.ncReportId).queryFirst()
    context.documentFlow = documentFlow
}



if (parameters.docId && parameters.create) {

    logInfo("Loading Internal Audit for PRINT — recNo: ${parameters.recNo}")

    def header = from("InternalAuditNCReport")
            .where("recNo", parameters.recNo)
            .queryOne()

    if (!header) {
        logError("No Internal Audit Header found for recNo=${parameters.recNo}")
        return
    }

    context.ncReportHeader = header

  
    def detailRaw = from("InternalAuditNCWhy")
            .where("recNo", header.recNo)
            .queryList()

    context.whyAnalysis = detailRaw

    logInfo("Loaded Observation Rows for PRINT: ${detailRaw}")
}
 def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, ""),
        ], EntityOperator.OR)
    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.ncReportId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "NC"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
    approval=from('DocumentApprovel').where(statusCond).queryFirst()
    logInfo("It is working here" + approval)
    context.ncReportId=ncReportId
    context.approval=approval
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.ncReportId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "NC"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
    closedRequest=null
    if(endFinder){
        closedRequest=endFinder
    }
     def approvalCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.ncReportId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "NC"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    // logInfo("tested")
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    logInfo("Approve for view box" + approvalBox)
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest