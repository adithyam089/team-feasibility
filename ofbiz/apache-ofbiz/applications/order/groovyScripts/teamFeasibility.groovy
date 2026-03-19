import org.apache.ofbiz.service.ServiceUtil
import java.sql.Date
import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilDateTime

def createTeamFeasibility() {

    def delegator = dctx.delegator
    def params = context.parameters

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
        // CREATE HEADER
        // -------------------------

        delegator.create("TeamFeasibilityHeader", [
                feasibilityId : feasibilityId,
                documentNo    : params.documentNo,
                date          : headerDate,
                customer      : params.customer,
                partNo        : params.partNo,
                partName      : params.partName,
                revNo         : params.revNo,
                conclusion    : params.conclusion,
                targetDate    : targetDate,
                responsibility: params.responsibility,
                preparedBy    : params.preparedBy,
                reviewedBy    : params.reviewedBy,
                approvedBy    : params.approvedBy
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
        // MAIN QUESTIONS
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
        // RETURN RESULT
        // ===============================
        Map result = ServiceUtil.returnSuccess()

        result.put("header", header)
        result.put("dataList", dataList)
        result.put("trainingList", trainingList)
        result.put("cftList", cftList)
        result.put("revisionList", revisionList)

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

            /* ===== REVISION AUTO INCREMENT ===== */

            Integer currentRev = 0

            if (header.revNo) {
                currentRev = header.revNo as Integer
            }

            currentRev = currentRev + 1
            header.revNo = currentRev.toString()

            /* ===== UPDATE HEADER FIELDS ===== */

            header.documentNo = params.documentNo
            header.date = params.date
            header.customer = params.customer
            header.partNo = params.partNo
            header.partName = params.partName
            header.conclusion = params.conclusion
            header.targetDate = params.targetDate
            header.responsibility = params.responsibility
            header.preparedBy = params.preparedBy
            header.reviewedBy = params.reviewedBy
            header.approvedBy = params.approvedBy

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
