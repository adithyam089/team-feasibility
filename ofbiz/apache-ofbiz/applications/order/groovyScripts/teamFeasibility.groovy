import org.apache.ofbiz.service.ServiceUtil
import java.sql.Date
import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilDateTime
import javax.servlet.http.Part
import org.apache.commons.fileupload.servlet.ServletFileUpload
import org.apache.commons.fileupload.disk.DiskFileItemFactory
import org.apache.commons.fileupload.servlet.ServletRequestContext
import org.apache.ofbiz.base.util.UtilMisc

def createTeamFeasibility() {

  def params = parameters

    try {

        logInfo("=========== START Team Feasibility Service ===========")

        // LOG ALL PARAMETERS
        params.each { key, value ->
            logInfo("PARAM -> ${key} : ${value}")
        }

        String feasibilityId = delegator.getNextSeqId("TeamFeasibilityHeader")
        logInfo("Generated Feasibility ID : ${feasibilityId}")

        def headerDate = params.date ? Date.valueOf(params.date) : null
        def targetDate = params.targetDate ? Date.valueOf(params.targetDate) : null

        logInfo("Header Date : ${headerDate}")
        logInfo("Target Date : ${targetDate}")

        // -------------------------
        // HANDLE ATTACHMENT
        // -------------------------
        byte[] fileBytes = null
        String fileName = null
        String contentType = null

        if (params.attachmentFile != null && params.attachmentFile instanceof java.nio.ByteBuffer) {
            def fileBuffer = params.attachmentFile
            fileBytes = new byte[fileBuffer.remaining()]
            fileBuffer.get(fileBytes)

            fileName = params._attachmentFile_fileName
            contentType = params._attachmentFile_contentType

            logInfo("Processed uploaded file during create: " + fileName)
        }

        // -------------------------
        // CREATE HEADER
        // -------------------------

        delegator.create("TeamFeasibilityHeader", [
                feasibilityId         : feasibilityId,
                documentNo            : params.documentNo,
                date                  : headerDate,
                customer              : params.customer,
                partNo                : params.partNo,
                partName              : params.partName,
                revNo                 : params.revNo,
                feasibilityType       : params.feasibilityType,
                conclusion            : params.conclusion,
                targetDate            : targetDate,
                responsibility        : params.responsibility,
                preparedBy            : params.preparedBy,
                reviewedBy            : params.reviewedBy,
                approvedBy            : params.approvedBy,
                attachmentData        : fileBytes,
                attachmentFileName    : fileName,
                attachmentContentType : contentType
        ])

        logInfo("Header Saved Successfully")

        // -------------------------
        // STORE MAIN QUESTIONS
        // -------------------------

        for (int i = 1; i <= 10; i++) {

            def ans = params["q${i}"] ?: "N"
            def cons = params["c${i}"] ?: "N/A"

            logInfo("Main Question ${i} -> Answer:${ans}  Consideration:${cons}")

            delegator.create("TeamFeasibilityData", [
                    feasibilityDataId : delegator.getNextSeqId("TeamFeasibilityData"),
                    feasibilityId     : feasibilityId,
                    questionNo        : i,
                    consideration     : cons,
                    answer            : ans
            ])
        }

        logInfo("All Main Questions Saved")

        // -------------------------
        // STORE SUB QUESTIONS
        // -------------------------

        def subQuestions = [
                "6a","6b","6c",
                "9a","9b","9c",
                "10a","10b","10c","10d"
        ]

        subQuestions.each { code ->

            def ans = params["q${code}Ans"] ?: "N"
            def cons = params["q${code}"] ?: "N/A"

            logInfo("Sub Question ${code} -> Answer:${ans} Consideration:${cons}")

            delegator.create("TeamFeasibilityData", [
                    feasibilityDataId : delegator.getNextSeqId("TeamFeasibilityData"),
                    feasibilityId     : feasibilityId,
                    questionNo        : code.replaceAll("[a-z]", "") as Integer,
                    subQuestionCode   : code,
                    subConsideration  : cons,
                    subAnswer         : ans
            ])
        }

        logInfo("All Sub Questions Saved")

        // -------------------------
        // STORE TRAINING DETAILS
        // -------------------------

        def trainingPurposeList = params.trainingPurpose instanceof List ? params.trainingPurpose : [params.trainingPurpose]
        def trainingDateList = params.trainingDate instanceof List ? params.trainingDate : [params.trainingDate]
        def traineeList = params.trainee instanceof List ? params.trainee : [params.trainee]
        def trainingManualList = params.trainingManual instanceof List ? params.trainingManual : [params.trainingManual]
        def completionDateList = params.completionDate instanceof List ? params.completionDate : [params.completionDate]
        def signatureList = params.signature instanceof List ? params.signature : [params.signature]

        logInfo("TRAINING PURPOSE LIST -> ${trainingPurposeList}")
        logInfo("TRAINING DATE LIST -> ${trainingDateList}")
        logInfo("TRAINEE LIST -> ${traineeList}")
        logInfo("TRAINING MANUAL LIST -> ${trainingManualList}")
        logInfo("COMPLETION DATE LIST -> ${completionDateList}")
        logInfo("SIGNATURE LIST -> ${signatureList}")

        if (trainingPurposeList && trainingPurposeList[0]) {

            for (int i = 0; i < trainingPurposeList.size(); i++) {

                def trainingDate = trainingDateList[i] ? Date.valueOf(trainingDateList[i]) : null
                def completionDate = completionDateList[i] ? Date.valueOf(completionDateList[i]) : null

                logInfo("Saving Training Row ${i+1}")

                delegator.create("TeamFeasibilityTraining", [
                        trainingId      : delegator.getNextSeqId("TeamFeasibilityTraining"),
                        feasibilityId   : feasibilityId,
                        trainingPurpose : trainingPurposeList[i],
                        trainingDate    : trainingDate,
                        trainee         : traineeList[i],
                        trainingManual  : trainingManualList[i],
                        completionDate  : completionDate,
                        signature       : signatureList[i]
                ])
            }
        }

        logInfo("Training Data Saved")

        // -------------------------
        // STORE CFT SIGN OFF
        // -------------------------

        def cftList = params.cftSignOff instanceof List ? params.cftSignOff : [params.cftSignOff]

        logInfo("CFT SIGN OFF LIST -> ${cftList}")

        if (cftList && cftList[0]) {

            for (int i = 0; i < cftList.size(); i++) {

                logInfo("Saving CFT Row ${i+1} -> ${cftList[i]}")

                delegator.create("TeamFeasibilityCft", [
                        cftId         : delegator.getNextSeqId("TeamFeasibilityCft"),
                        feasibilityId : feasibilityId,
                        signOff       : cftList[i]
                ])
            }
        }

        logInfo("CFT Data Saved")

        // -------------------------
        // STORE REVISION DETAILS
        // -------------------------

        def revDateList = params.revDate instanceof List ? params.revDate : [params.revDate]
        def revReasonList = params.revReason instanceof List ? params.revReason : [params.revReason]

        logInfo("REVISION DATE LIST -> ${revDateList}")
        logInfo("REVISION REASON LIST -> ${revReasonList}")

        if (revDateList && revDateList[0]) {

            for (int i = 0; i < revDateList.size(); i++) {

                def revDate = revDateList[i] ? Date.valueOf(revDateList[i]) : null

                logInfo("Saving Revision Row ${i+1}")

                delegator.create("TeamFeasibilityRevision", [
                        revisionId    : delegator.getNextSeqId("TeamFeasibilityRevision"),
                        feasibilityId : feasibilityId,
                        revNo         : "#0" + (i + 1),
                        revDate       : revDate,
                        reason        : revReasonList[i]
                ])
            }
        }

        logInfo("Revision Data Saved")

        logInfo("=========== Team Feasibility Saved Successfully : ${feasibilityId} ===========")

        def result = ServiceUtil.returnSuccess("Team Feasibility Saved Successfully")
        result.feasibilityId = feasibilityId

        return result

    } catch (Exception e) {

        logError("Team Feasibility ERROR -> " + e.toString())
        return ServiceUtil.returnError(e.toString())
    }
}

def getTeamFeasibilityDetail() {

    Delegator delegator = dctx.delegator
    String module = "TEAM_FEASIBILITY_SERVICE"

    try {

        String feasibilityId = parameters.feasibilityId

        Debug.logInfo("Fetching Team Feasibility for ID : ${feasibilityId}", module)

        if (!feasibilityId) {
            return ServiceUtil.returnError("feasibilityId is required")
        }

        // ===============================
        // FETCH HEADER
        // ===============================
        GenericValue header = delegator.findOne(
                "TeamFeasibilityHeader",
                [feasibilityId: feasibilityId],
                false
        )

        // ===============================
        // FETCH MAIN QUESTION DATA
        // ===============================
        List<GenericValue> dbData = delegator.findByAnd(
                "TeamFeasibilityData",
                [feasibilityId: feasibilityId],
                ["questionNo"],
                false
        ) ?: []

        Debug.logInfo("Question records found : ${dbData.size()}", module)

        // ===============================
        // FETCH TRAINING DATA
        // ===============================
        List<GenericValue> trainingList = delegator.findByAnd(
                "TeamFeasibilityTraining",
                [feasibilityId: feasibilityId],
                ["trainingDate"],
                false
        ) ?: []

        Debug.logInfo("Training records found : ${trainingList.size()}", module)

        // ===============================
        // FETCH CFT SIGN OFF
        // ===============================
        List<GenericValue> cftList = delegator.findByAnd(
                "TeamFeasibilityCft",
                [feasibilityId: feasibilityId],
                ["cftId"],
                false
        ) ?: []

        Debug.logInfo("CFT records found : ${cftList.size()}", module)

        // ===============================
        // FETCH REVISION DETAILS
        // ===============================
        List<GenericValue> revisionList = delegator.findByAnd(
                "TeamFeasibilityRevision",
                [feasibilityId: feasibilityId],
                ["revNo"],
                false
        ) ?: []

        Debug.logInfo("Revision records found : ${revisionList.size()}", module)

        // ===============================
        // CONVERT QUESTION DATA
        // ===============================
        Map dataMap = [:]

        dbData.each { item ->

            if (item.subQuestionCode) {
                dataMap[item.subQuestionCode] = item
            } else {
                dataMap[item.questionNo] = item
            }

        }

        List dataList = []

        // ===============================
        // MAIN QUESTIONS + SUB QUESTIONS
        // ===============================
        for (int i = 1; i <= 10; i++) {

            def record = dataMap[i]

            if (record) {
                dataList.add(record)
            } else {
                dataList.add([
                        questionNo: i,
                        answer: "N",
                        consideration: "N/A"
                ])
            }

            // SUB QUESTIONS
            if (i == 6) {

                ["6a","6b","6c"].each { code ->

                    def r = dataMap[code]

                    if (r) {
                        dataList.add(r)
                    } else {
                        dataList.add([
                                questionNo: 6,
                                subQuestionCode: code,
                                subAnswer: "N",
                                subConsideration: "N/A"
                        ])
                    }

                }
            }

            if (i == 9) {

                ["9a","9b","9c"].each { code ->

                    def r = dataMap[code]

                    if (r) {
                        dataList.add(r)
                    } else {
                        dataList.add([
                                questionNo: 9,
                                subQuestionCode: code,
                                subAnswer: "N",
                                subConsideration: "N/A"
                        ])
                    }

                }
            }

            if (i == 10) {

                ["10a","10b","10c","10d"].each { code ->

                    def r = dataMap[code]

                    if (r) {
                        dataList.add(r)
                    } else {
                        dataList.add([
                                questionNo: 10,
                                subQuestionCode: code,
                                subAnswer: "N",
                                subConsideration: "N/A"
                        ])
                    }

                }
            }

        }

        // ===============================
        // FETCH USERS (FOR DROPDOWN)
        // ===============================
        List userList = []

        List<GenericValue> userLogins = delegator.findList(
                "UserLogin",
                null,
                null,
                ["userLoginId"],
                null,
                false
        ) ?: []

        userLogins.each { ul ->

            if (!ul.partyId) return

            GenericValue party = delegator.findOne(
                    "Party",
                    [partyId: ul.partyId],
                    false
            )

            userList.add([
                    userLoginId: ul.userLoginId,
                    partyId: ul.partyId,
                    partyName: party?.description ?: ul.partyId
            ])
        }

        Debug.logInfo("User list count : ${userList.size()}", module)
// ===============================
// FETCH APPROVAL FLOW (🔥 FIXED)
// ===============================
List<GenericValue> approvalList = delegator.findByAnd(
        "TeamFeasibilityApproval",
        [feasibilityId: feasibilityId],
        ["stepSeq"],   // ascending
        false
) ?: []

Debug.logInfo("Approval steps found : ${approvalList.size()}", module)

// 🔥 PRINT EACH STEP
approvalList.each { flow ->

    Debug.logInfo(
        "STEP -> Seq: ${flow.stepSeq} | " +
        "From: ${flow.fromUserLoginId} | " +
        "To: ${flow.toUserLoginId} | " +
        "Status: ${flow.statusId}",
        module
    )
}
        // ===============================
        // RETURN RESULT
        // ===============================
        Map result = ServiceUtil.returnSuccess()

      result.put("header", header) 
        result.put("dataList", dataList)
        result.put("trainingList", trainingList)
        result.put("cftList", cftList)
        result.put("revisionList", revisionList)
result.put("approvalList", approvalList)
        // 🔥 IMPORTANT
        result.put("userList", userList)

        Debug.logInfo("Team Feasibility Data Loaded Successfully", module)

        return result

    } catch (Exception e) {

        Debug.logError(e, "Error fetching Team Feasibility", module)

        return ServiceUtil.returnError("Error loading Team Feasibility")

    }

}

def module = "TeamFeasibilityService"

def updateTeamFeasibility() {

    def delegator = dctx.delegator
    def params = context.parameters

    try {

        Debug.logInfo("=== UPDATE TEAM FEASIBILITY START ===", module)
        Debug.logInfo("Received Parameters: ${params}", module)

        /* ===============================
           FIX FEASIBILITY ID
        =============================== */

        String feasibilityId = params.feasibilityId instanceof List ?
                params.feasibilityId[0] :
                params.feasibilityId

/* ===============================
   UPDATE HEADER
=============================== */

def header = delegator.findOne(
        "TeamFeasibilityHeader",
        [feasibilityId: feasibilityId],
        false
)

if (header) {

    Integer currentRev = 0

    if (header.revNo) {
        currentRev = header.revNo as Integer
    }

    currentRev = currentRev + 1
    header.revNo = currentRev.toString()

    /* ===== SAFE HEADER UPDATE ===== */

    header.documentNo = params.documentNo
    header.date = params.date ? Date.valueOf(params.date) : null
    header.customer = params.customer
    header.partNo = params.partNo
    header.partName = params.partName

    // ✅ IMPORTANT FIX
    header.feasibilityType = params.feasibilityType ?: ""

    header.conclusion = params.conclusion
    header.targetDate = params.targetDate ? Date.valueOf(params.targetDate) : null
    header.responsibility = params.responsibility
    header.preparedBy = params.preparedBy
    header.reviewedBy = params.reviewedBy
    header.approvedBy = params.approvedBy

    // -------------------------
    // HANDLE ATTACHMENT
    // -------------------------
    if (params.attachmentFile != null && params.attachmentFile instanceof java.nio.ByteBuffer) {
        def fileBuffer = params.attachmentFile
        byte[] fileBytes = new byte[fileBuffer.remaining()]
        fileBuffer.get(fileBytes)

        header.attachmentData = fileBytes
        header.attachmentFileName = params._attachmentFile_fileName
        header.attachmentContentType = params._attachmentFile_contentType

        Debug.logInfo("Processed uploaded file during update: " + header.attachmentFileName, module)
    }

    header.store()
}

        /* ===============================
           UPDATE QUESTIONS
        =============================== */

        def questionList = delegator.findByAnd(
                "TeamFeasibilityData",
                [feasibilityId: feasibilityId],
                null,
                false
        )

        questionList.each { q ->

            if (!q.subQuestionCode) {

                def ans = params.get("q${q.questionNo}")
                def cons = params.get("c${q.questionNo}")

                if (ans != null) q.answer = ans
                if (cons != null) q.consideration = cons

            } else {

                def ans = params.get("q${q.subQuestionCode}Ans")
                def cons = params.get("q${q.subQuestionCode}")

                if (ans != null) q.subAnswer = ans
                if (cons != null) q.subConsideration = cons
            }

            q.store()
        }


        /* ===============================
           UPDATE TRAINING
        =============================== */

        Debug.logInfo("===== TRAINING UPDATE START =====", module)

        def trainingList = delegator.findByAnd(
                "TeamFeasibilityTraining",
                [feasibilityId: feasibilityId],
                null,
                false
        )

      def purposeList = params.trainingPurpose instanceof List ? params.trainingPurpose : [params.trainingPurpose]
def dateList = params.trainingDate instanceof List ? params.trainingDate : [params.trainingDate]
def traineeList = params.trainee instanceof List ? params.trainee : [params.trainee]
def manualList = params.trainingManual instanceof List ? params.trainingManual : [params.trainingManual]
def completionList = params.completionDate instanceof List ? params.completionDate : [params.completionDate]
def signatureList = params.signature instanceof List ? params.signature : [params.signature]
if (!purposeList) {
    Debug.logInfo("No training rows received", module)
    return ServiceUtil.returnSuccess()
}

        if (purposeList) {

            for (int i = 0; i < purposeList.size(); i++) {

                if (i < trainingList.size()) {

                    def row = trainingList[i]

                    row.trainingPurpose = purposeList[i]
                    row.trainingDate = dateList?.getAt(i)
                    row.trainee = traineeList?.getAt(i)
                    row.trainingManual = manualList?.getAt(i)
                    row.completionDate = completionList?.getAt(i)
                    row.signature = signatureList?.getAt(i)

                    row.store()

                } else {

                    delegator.create("TeamFeasibilityTraining", [

                            trainingId      : delegator.getNextSeqId("TeamFeasibilityTraining"),
                            feasibilityId   : feasibilityId,
                            trainingPurpose : purposeList[i],
                            trainingDate    : dateList?.getAt(i),
                            trainee         : traineeList?.getAt(i),
                            trainingManual  : manualList?.getAt(i),
                            completionDate  : completionList?.getAt(i),
                            signature       : signatureList?.getAt(i)
                    ])
                }
            }
        }

        Debug.logInfo("===== TRAINING UPDATE END =====", module)


        /* ===============================
           UPDATE CFT
        =============================== */

        Debug.logInfo("===== CFT UPDATE START =====", module)

        def cftRows = delegator.findByAnd(
                "TeamFeasibilityCft",
                [feasibilityId: feasibilityId],
                null,
                false
        )

        def signList = params.cftSignOff

        if (signList) {

            for (int i = 0; i < signList.size(); i++) {

                if (i < cftRows.size()) {

                    def row = cftRows[i]
                    row.signOff = signList[i]
                    row.store()

                } else {

                    delegator.create("TeamFeasibilityCft", [

                            cftId         : delegator.getNextSeqId("TeamFeasibilityCft"),
                            feasibilityId : feasibilityId,
                            signOff       : signList[i]
                    ])
                }
            }
        }

        Debug.logInfo("===== CFT UPDATE END =====", module)


    /* ===============================
   UPDATE REVISION TABLE
=============================== */

Debug.logInfo("===== REVISION SAVE START =====", module)

def revIdList   = params.revisionId
def revNoList   = params.revNo
def revDateList = params.revDate
def reasonList  = params.revReason

if (revNoList) {

    for (int i = 0; i < revNoList.size(); i++) {

        def revisionId = revIdList?.getAt(i)
        def revNo      = revNoList?.getAt(i)?.trim()
        def revDate    = revDateList?.getAt(i)
        def reason     = reasonList?.getAt(i)?.trim()

        /* Skip completely empty row */
        if (!revNo && !revDate && !reason) {
            continue
        }

        /* ===============================
           UPDATE EXISTING RECORD
        =============================== */

        if (revisionId) {

            def row = delegator.findOne(
                    "TeamFeasibilityRevision",
                    [revisionId: revisionId],
                    false
            )

            if (row) {

                boolean changed = false

                if (row.revNo != revNo) {
                    row.revNo = revNo
                    changed = true
                }

                if (row.revDate != revDate) {
                    row.revDate = revDate
                    changed = true
                }

                if (row.reason != reason) {
                    row.reason = reason
                    changed = true
                }

                if (changed) {
                    row.store()
                }
            }

        }

        /* ===============================
           CREATE NEW RECORD
        =============================== */

        else {

            /* Check duplicate revision */
            def existingRev = org.apache.ofbiz.entity.util.EntityQuery.use(delegator)
                    .from("TeamFeasibilityRevision")
                    .where("feasibilityId", feasibilityId,
                           "revNo", revNo)
                    .queryFirst()

            if (!existingRev) {

                delegator.create("TeamFeasibilityRevision", [
                        revisionId   : delegator.getNextSeqId("TeamFeasibilityRevision"),
                        feasibilityId: feasibilityId,
                        revNo        : revNo,
                        revDate      : revDate,
                        reason       : reason
                ])

                Debug.logInfo("New revision created : " + revNo, module)

            } else {

                Debug.logInfo("Duplicate revision skipped : " + revNo, module)

            }
        }

    }
}

Debug.logInfo("===== REVISION SAVE END =====", module)
        Debug.logInfo("=== UPDATE TEAM FEASIBILITY SUCCESS ===", module)

        return ServiceUtil.returnSuccess("Feasibility Updated Successfully")

    }

    catch (Exception e) {

        Debug.logError(e, "Team Feasibility Update Error", module)

        return ServiceUtil.returnError(e.getMessage())
    }
}

def sendTeamFeasibilityForApproval() {

    def delegator = dctx.delegator
    def dispatcher = dctx.dispatcher
    def userLogin = context.userLogin

    String module = "TEAM_FEASIBILITY"

    try {

        Debug.logInfo("=== SEND FOR APPROVAL START ===", module)

        String feasibilityId = parameters.feasibilityId
        String sendTo = parameters.sendToUserLoginId

        Debug.logInfo("FeasibilityId: ${feasibilityId}", module)
        Debug.logInfo("Send To: ${sendTo}", module)

        // ===============================
        // VALIDATION
        // ===============================
        if (!feasibilityId) {
            return ServiceUtil.returnError("Feasibility ID is missing")
        }

        if (!sendTo) {
            return ServiceUtil.returnError("Please select a user")
        }

        if (sendTo == userLogin.userLoginId) {
            return ServiceUtil.returnError("You cannot send document to yourself")
        }

        // ===============================
        // FETCH HEADER
        // ===============================
        def header = delegator.findOne(
                "TeamFeasibilityHeader",
                [feasibilityId: feasibilityId],
                false
        )

        if (!header) {
            return ServiceUtil.returnError("Document not found")
        }

        // ===============================
        // GET LAST FLOW
        // ===============================
        def lastFlow = from("TeamFeasibilityApproval")
                .where("feasibilityId", feasibilityId)
                .orderBy("-stepSeq")
                .queryFirst()

        // ===============================
        // BUSINESS RULES (FINAL ✅)
        // ===============================

        // FIRST TIME SEND → allowed
        if (!lastFlow) {
            Debug.logInfo("First time send", module)
        }

       // ✅ Block only if pending with another user
if (lastFlow && lastFlow.statusId == "PENDING"
        && lastFlow.toUserLoginId != userLogin.userLoginId) {

    return ServiceUtil.returnError("Document is pending with another user")
}

      // ✅ Allow resend after rejection (if current user holds it)
if (lastFlow && lastFlow.statusId == "REJECTED") {

    if (lastFlow.toUserLoginId != userLogin.userLoginId) {
        return ServiceUtil.returnError("Only assigned user can resend rejected document")
    }

    Debug.logInfo("Resending after rejection allowed", module)
}

       // ✅ Allow send if APPROVED or REJECTED
if (lastFlow 
        && lastFlow.statusId != "APPROVED" 
        && lastFlow.statusId != "REJECTED"
         && lastFlow.statusId != "PENDING") {

    return ServiceUtil.returnError("Document is not ready for sending")
}
        // ❌ Only current holder can send next
        if (lastFlow && lastFlow.toUserLoginId != userLogin.userLoginId) {
            return ServiceUtil.returnError("Only current assigned user can send this document")
        }

        // ===============================
        // CLOSE PREVIOUS STEP
        // ===============================
        if (lastFlow && lastFlow.statusId == "APPROVED") {
            lastFlow.set("statusId", "COMPLETED")
            lastFlow.store()
            Debug.logInfo("Previous step marked COMPLETED", module)
        }

        // ===============================
        // CALCULATE NEXT STEP
        // ===============================
        Long nextSeq = lastFlow ? (lastFlow.stepSeq as Long) + 1 : 1

        Debug.logInfo("Next Step Sequence: ${nextSeq}", module)

        // ===============================
// CREATE APPROVAL FLOW RECORD
// ===============================
def approval = delegator.makeValue("TeamFeasibilityApproval")

// ✅ Generate PK manually
String approvalId = delegator.getNextSeqId("TeamFeasibilityApproval")
approval.set("approvalId", approvalId)

approval.set("feasibilityId", feasibilityId)
approval.set("stepSeq", nextSeq)
approval.set("fromUserLoginId", userLogin.userLoginId)
approval.set("toUserLoginId", sendTo)
approval.set("statusId", "PENDING")

approval.create()

Debug.logInfo("Approval flow record created", module)

        // ===============================
        // UPDATE HEADER
        // ===============================
        header.set("statusId", "TF_PENDING_APPROVAL")
        header.set("sentToUserLoginId", sendTo)
        header.set("sentByUserLoginId", userLogin.userLoginId)
        header.set("sentDate", UtilDateTime.nowTimestamp())

        header.store()

        Debug.logInfo("Header updated successfully", module)

        // ===============================
        // NOTIFICATION (OPTIONAL)
        // ===============================
        try {

            dispatcher.runAsync("createNotification", [
                    userLogin: userLogin,
                    userLoginId: sendTo,
                    notificationTypeId: "INFO",
                    subject: "Team Feasibility Approval Required",
                    content: "Document ${feasibilityId} is waiting for your approval."
            ])

            Debug.logInfo("Notification sent to ${sendTo}", module)

        } catch (Exception ne) {
            Debug.logWarning("Notification failed: ${ne.getMessage()}", module)
        }

        // ===============================
        // SUCCESS
        // ===============================
        Map result = ServiceUtil.returnSuccess()
        result.put("message", "Document sent successfully")

        Debug.logInfo("=== SEND FOR APPROVAL END ===", module)

        return result

    } catch (Exception e) {

        Debug.logError(e, "Error sending for approval", module)

        return ServiceUtil.returnError("Error sending document for approval")
    }
}
def approveTeamFeasibility() {

    def delegator = dctx.delegator
    def dispatcher = dctx.dispatcher
    def userLogin = context.userLogin

    String module = "TEAM_FEASIBILITY"

    try {

        Debug.logInfo("=== APPROVE START ===", module)

        String feasibilityId = parameters.feasibilityId
        String remarks = parameters.remarks

        if (!feasibilityId) {
            return ServiceUtil.returnError("Feasibility ID missing")
        }

        // ===============================
        // GET LAST FLOW
        // ===============================
        def lastFlow = from("TeamFeasibilityApproval")
                .where("feasibilityId", feasibilityId)
                .orderBy("-stepSeq")
                .queryFirst()

        if (!lastFlow) {
            return ServiceUtil.returnError("No approval flow found")
        }

        // ===============================
        // VALIDATIONS
        // ===============================
        if (lastFlow.statusId != "PENDING") {
            return ServiceUtil.returnError("This document is not pending approval")
        }

        if (lastFlow.toUserLoginId != userLogin.userLoginId) {
            return ServiceUtil.returnError("You are not authorized to approve")
        }

        // ===============================
        // UPDATE APPROVAL RECORD
        // ===============================
        lastFlow.set("statusId", "APPROVED")
        lastFlow.set("remarks", remarks) // ✅ store remarks
        lastFlow.set("actionDate", UtilDateTime.nowTimestamp())

        lastFlow.store()

        Debug.logInfo("Approval updated", module)

        // ===============================
        // UPDATE HEADER
        // ===============================
        def header = delegator.findOne(
                "TeamFeasibilityHeader",
                [feasibilityId: feasibilityId],
                false
        )

        header.set("statusId", "TF_APPROVED")
        header.store()

        Debug.logInfo("Header marked APPROVED", module)

        // ===============================
        // NOTIFICATION (optional)
        // ===============================
        try {
            dispatcher.runAsync("createNotification", [
                    userLogin: userLogin,
                    userLoginId: lastFlow.fromUserLoginId,
                    notificationTypeId: "INFO",
                    subject: "Feasibility Approved",
                    content: "Document ${feasibilityId} has been approved."
            ])
        } catch (Exception e) {
            Debug.logWarning("Notification failed", module)
        }

        return ServiceUtil.returnSuccess("Document approved successfully")

    } catch (Exception e) {
        Debug.logError(e, "Error in approval", module)
        return ServiceUtil.returnError("Error approving document")
    }
}

def rejectTeamFeasibility() {

    def delegator = dctx.delegator
    def dispatcher = dctx.dispatcher
    def userLogin = context.userLogin

    String module = "TEAM_FEASIBILITY"

    try {

        Debug.logInfo("=== REJECT START ===", module)

        String feasibilityId = parameters.feasibilityId
        String remarks = parameters.remarks

        if (!feasibilityId) {
            return ServiceUtil.returnError("Feasibility ID missing")
        }

        if (!remarks) {
            return ServiceUtil.returnError("Remarks required for rejection")
        }

        // ===============================
        // LOG EXISTING FLOW
        // ===============================
        List<GenericValue> allSteps = from("TeamFeasibilityApproval")
                .where("feasibilityId", feasibilityId)
                .orderBy("stepSeq")
                .queryList()

        Debug.logInfo("----- EXISTING FLOW -----", module)

        allSteps.each { step ->
            Debug.logInfo(
                "STEP -> Seq: ${step.stepSeq} | From: ${step.fromUserLoginId} | To: ${step.toUserLoginId} | Status: ${step.statusId}",
                module
            )
        }

        Debug.logInfo("------------------------", module)

        // ===============================
        // GET CURRENT STEP
        // ===============================
        def lastFlow = allSteps ? allSteps.last() : null

        if (!lastFlow) {
            return ServiceUtil.returnError("No approval flow found")
        }

        Debug.logInfo(
            "Current Step -> Seq: ${lastFlow.stepSeq}, To: ${lastFlow.toUserLoginId}, Status: ${lastFlow.statusId}",
            module
        )

        // ===============================
        // VALIDATION
        // ===============================
        if (lastFlow.statusId != "PENDING") {
            return ServiceUtil.returnError("Only pending step can be rejected")
        }

        if (lastFlow.toUserLoginId != userLogin.userLoginId) {
            return ServiceUtil.returnError("You are not authorized to reject")
        }

        // ===============================
        // MARK CURRENT AS REJECTED
        // ===============================
        lastFlow.set("statusId", "REJECTED")
        lastFlow.set("remarks", remarks)
        lastFlow.set("actionDate", UtilDateTime.nowTimestamp())
        lastFlow.store()

        Debug.logInfo(
            "REJECT ACTION -> Step ${lastFlow.stepSeq} rejected by ${userLogin.userLoginId} with remarks: ${remarks}",
            module
        )

        // ===============================
        // SEND BACK TO PREVIOUS USER
        // ===============================
        String sendBackTo = lastFlow.fromUserLoginId
        Long nextSeq = (lastFlow.stepSeq as Long) + 1

        Debug.logInfo(
            "RETURN FLOW -> From ${userLogin.userLoginId} back to ${sendBackTo}",
            module
        )

        // ===============================
        // CREATE NEW STEP
        // ===============================
        String approvalId = delegator.getNextSeqId("TeamFeasibilityApproval")

        def newFlow = delegator.makeValue("TeamFeasibilityApproval")

        newFlow.set("approvalId", approvalId)
        newFlow.set("feasibilityId", feasibilityId)
        newFlow.set("stepSeq", nextSeq)
        newFlow.set("fromUserLoginId", userLogin.userLoginId)
        newFlow.set("toUserLoginId", sendBackTo)
        newFlow.set("statusId", "PENDING")
        newFlow.set("remarks", "Returned: " + remarks)
        newFlow.set("actionDate", UtilDateTime.nowTimestamp())

        newFlow.create()

        Debug.logInfo(
            "NEW STEP CREATED -> Seq: ${nextSeq} | From: ${userLogin.userLoginId} | To: ${sendBackTo} | Status: PENDING",
            module
        )

        // ===============================
        // UPDATE HEADER
        // ===============================
        def header = delegator.findOne(
                "TeamFeasibilityHeader",
                [feasibilityId: feasibilityId],
                false
        )

        header.set("statusId", "TF_REJECTED")
        header.set("sentToUserLoginId", sendBackTo)
        header.set("sentByUserLoginId", userLogin.userLoginId)
        header.set("sentDate", UtilDateTime.nowTimestamp())
        header.store()

        Debug.logInfo("Header updated after rejection", module)

        // ===============================
        // LOG FINAL FLOW
        // ===============================
        List<GenericValue> finalSteps = from("TeamFeasibilityApproval")
                .where("feasibilityId", feasibilityId)
                .orderBy("stepSeq")
                .queryList()

        Debug.logInfo("===== FINAL FLOW AFTER REJECT =====", module)

        finalSteps.each { step ->
            Debug.logInfo(
                "STEP -> Seq: ${step.stepSeq} | From: ${step.fromUserLoginId} | To: ${step.toUserLoginId} | Status: ${step.statusId}",
                module
            )
        }

        Debug.logInfo("==================================", module)

        // ===============================
        // NOTIFICATION (OPTIONAL)
        // ===============================
        try {
            dispatcher.runAsync("createNotification", [
                    userLogin: userLogin,
                    userLoginId: sendBackTo,
                    notificationTypeId: "INFO",
                    subject: "Feasibility Rejected",
                    content: "Document ${feasibilityId} was rejected and sent back with remarks."
            ])
        } catch (Exception ne) {
            Debug.logWarning("Notification failed: ${ne.getMessage()}", module)
        }

        Debug.logInfo("=== REJECT END ===", module)

        return ServiceUtil.returnSuccess("Document rejected and sent back successfully")

    } catch (Exception e) {

        Debug.logError(e, "Error rejecting document", module)

        return ServiceUtil.returnError("Error rejecting document")
    }
}

def uploadFeasibilityAttachment() {

    println "========= BACKEND HIT ========="

    try {

        def delegator = request.getAttribute("delegator")

        // ✅ Get multipart data from OFBiz
        def multiPartMap = request.getAttribute("multiPartMap")

        if (!multiPartMap) {
            request.setAttribute("_ERROR_MESSAGE_", "Multipart data not found")
            return "error"
        }

        // ✅ Get form field
        String feasibilityId = multiPartMap.get("feasibilityId")

        // ✅ Get file as ByteBuffer
        def fileBuffer = multiPartMap.get("attachmentFile")

        println "FINAL feasibilityId => ${feasibilityId}"
        println "FILE BUFFER => ${fileBuffer}"

        if (!feasibilityId) {
            request.setAttribute("_ERROR_MESSAGE_", "Missing feasibilityId")
            return "error"
        }

        if (!fileBuffer) {
            request.setAttribute("_ERROR_MESSAGE_", "No file selected")
            return "error"
        }

        // ✅ Convert ByteBuffer → byte[]
        byte[] fileBytes = new byte[fileBuffer.remaining()]
        fileBuffer.get(fileBytes)

        // ✅ Get file metadata
        String fileName = multiPartMap.get("_attachmentFile_fileName")
        String contentType = multiPartMap.get("_attachmentFile_contentType")

        println "FileName => ${fileName}"
        println "ContentType => ${contentType}"

        // 🔍 Fetch DB record
        def header = delegator.findOne(
                "TeamFeasibilityHeader",
                UtilMisc.toMap("feasibilityId", feasibilityId),
                false
        )

        if (!header) {
            request.setAttribute("_ERROR_MESSAGE_", "Record not found")
            return "error"
        }

        // ✅ Save into DB
        header.set("attachmentFileName", fileName)
        header.set("attachmentContentType", contentType)
        header.set("attachmentData", fileBytes)

        header.store()

        println "✅ FILE SAVED SUCCESSFULLY"

        return "success"

    } catch (Exception e) {
        e.printStackTrace()
        request.setAttribute("_ERROR_MESSAGE_", e.getMessage())
        return "error"
    }
}
def downloadFeasibilityAttachment() {

    try {

        def delegator = request.getAttribute("delegator")
        def response = response

        String feasibilityId = request.getParameter("feasibilityId")

        if (!feasibilityId) {
            response.getWriter().write("Missing feasibilityId")
            return "none"
        }

        def header = delegator.findOne(
                "TeamFeasibilityHeader",
                UtilMisc.toMap("feasibilityId", feasibilityId),
                false
        )

        if (!header || !header.get("attachmentData")) {
            response.setContentType("text/plain")
            response.getWriter().write("No attachment found for this record")
            return "none"
        }

        byte[] fileBytes = header.getBytes("attachmentData")
        String fileName = header.getString("attachmentFileName")
        String contentType = header.getString("attachmentContentType")

        response.setContentType(contentType ?: "application/octet-stream")
        response.setHeader("Content-Disposition", "attachment; filename=\"${fileName}\"")
        response.setContentLength(fileBytes.length)

        def out = response.getOutputStream()
        out.write(fileBytes)
        out.flush()
        out.close()

        return "none"

    } catch (Exception e) {
        e.printStackTrace()

        response.setContentType("text/plain")
        response.getWriter().write("Error while downloading file")

        return "none"
    }
}