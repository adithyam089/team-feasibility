import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.*
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import java.text.SimpleDateFormat

/**
 * Save Internal Audit Observation Form
 * Equivalent to saveCmAudit() logic
 */
def createAuditNC() {

    logInfo("Saving Audit NC Report ...")
    // -------------------------------
    //     PARSE PAYLOAD
    // -------------------------------
    def payload = parameters.ncReport
    logInfo("Payload received: ${payload}")
    if (!payload) {
        logError("No payload received for Audit NC Report")
        return error("No data received")
    }

    Map<String, Object> data = payload
    List<Map<String, Object>> whyAnalysis = payload.whyAnalysis

    def ncReportId = delegator.getNextSeqId("InternalAuditNCReport")

// Prepare service context
Map ctx = [
        ncReportId            : ncReportId,
        recNo                 : data.recNo,
        recDate               : data.recDate,
        shift                 : data.shift,

        process               : data.process,
        department            : data.department,
        clause                : data.clause,
        auditor               : data.auditor,
        auditee               : data.auditee,
        criticality           : data.criticality,
        section               : data.section,

        auditFinding          : data.auditFinding,

        immediateAction       : data.immediateAction,
        immediateWho          : data.immediateWho,
        immediateTargetDate   : data.immediateTarget,
        immediateCompletionDate   : data.immediateCompletion,

        correctiveAction      : data.correctiveAction,
        correctiveWho         : data.correctiveWho,
        correctiveTargetDate      : data.correctiveTarget,
        correctiveCompletionDate  : data.correctiveCompletion,

        preventiveAction      : data.preventiveAction,
        preventiveWho         : data.preventiveWho,
        preventiveTargetDate      : data.preventiveTarget,
        preventiveCompletionDate  : data.preventiveCompletion,

        horizontal            : data.horizontal,
        horizontalWho         : data.horizontalWho,
        horizontalTargetDate      : data.horizontalTarget,
        horizontalCompletionDate  : data.horizontalCompletion,

        verification          : data.verification,
        userLogin             : userLogin
]

def result = dispatcher.runSync("createNcReport", ctx)

if (result.errorMessage) {
    request.setAttribute("error", result.errorMessage)
    return "error"
}

    // -------------------------------
    //     CREATE NOTES ROWS
    // -------------------------------
    def index = 1
    whyAnalysis.each { whyText  ->

        def whyId = delegator.getNextSeqId("InternalAuditObservationNotes")
        def whydata = "why" + index

        Map<String, Object> whyRecord = [
                whyId      : whyId,
                ncReportId : ncReportId,
                whyLevel   : index,
                whyText    : whyText,
                userLogin  : userLogin 
        ]

        def resultwhy = dispatcher.runSync("createNcAuditWhy", whyRecord)

        if (resultwhy.errorMessage) {
            request.setAttribute("error", resultwhy.errorMessage)
            return "error"
        }
        index++
    }

    // -------------------------------
    //     RESPONSE
    // -------------------------------
    context.success = "Audit NC Report saved successfully."
    return "success"
}

def updateAuditNC() {

    def payload = parameters.ncReport
    logInfo("Payload received: ${payload}")
    if (!payload) {
        logError("No payload received for Audit NC Report")
        return error("No data received")
    }

    Map<String, Object> data = payload
    List<Map<String, Object>> whyAnalysis = payload.whyAnalysis

    // ---------------- UPDATE HEADER ----------------
    runService("updateNcReport", [
        ncReportId            : data.ncReportId,
        recNo                 : data.recNo,
        recDate               : data.recDate,
        shift                 : data.shift,

        process               : data.process,
        department            : data.department,
        clause                : data.clause,
        auditor               : data.auditor,
        auditee               : data.auditee,
        criticality           : data.criticality,
        section               : data.section,

        auditFinding          : data.auditFinding,

        immediateAction       : data.immediateAction,
        immediateWho          : data.immediateWho,
        immediateTargetDate       : data.immediateTarget,
        immediateCompletionDate   : data.immediateCompletion,

        correctiveAction      : data.correctiveAction,
        correctiveWho         : data.correctiveWho,
        correctiveTargetDate      : data.correctiveTarget,
        correctiveCompletionDate  : data.correctiveCompletion,

        preventiveAction      : data.preventiveAction,
        preventiveWho         : data.preventiveWho,
        preventiveTargetDate      : data.preventiveTarget,
        preventiveCompletionDate  : data.preventiveCompletion,

        horizontal            : data.horizontal,
        horizontalWho         : data.horizontalWho,
        horizontalTargetDate      : data.horizontalTarget,
        horizontalCompletionDate  : data.horizontalCompletion,

        verification          : data.verification,
        userLogin             : userLogin
    ])

    // -------- LOAD EXISTING NOTES --------
    def existingWhy = from("InternalAuditNCWhy")
            .where("ncReportId", data.ncReportId)
            .queryList()

    def existingWhyIds = existingWhy*.whyId as Set
    def sentWhyIds = whyAnalysis*.whyId.findAll { it } as Set

    // -------- DELETE REMOVED ROWS --------
    def toDelete = existingWhyIds - sentWhyIds
    toDelete.each { whyId ->
        delegator.removeByAnd("InternalAuditNCWhy", [whyId: whyId])
    }

    // -------- UPDATE OR CREATE ROWS --------
def index = 1
whyAnalysis.each { r ->
    if (r.whyId) {
        runService("updateNcAuditWhy", [
            whyId      : r.whyId,
            ncReportId : r.ncReportId,
            whyLevel   : index,
            whyText    : r.whyText,
            userLogin  : userLogin
        ])
    } else {
        runService("createInternalAuditNote", [
            whyId      : delegator.getNextSeqId("InternalAuditNCWhy"),
            ncReportId : r.ncReportId,
            whyLevel   : index,
            whyText    : r.whyText,
            userLogin  : userLogin
        ])
    }
    index++
}

    return "success"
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

    if (condition != null) query = query.where(condition)

    def list = query.queryList()
    context.internalAuditNcList = list

    logInfo("Internal Audit NC Search Result: " + list)
} else {
        // If no filters → show all
        def list = from("InternalAuditNCReport").queryList()
        context.internalAuditNcList = list
        logInfo("No filters → showing all Internal Audit NC records"+ list)
    }
}


if (parameters.recNo && parameters.printDoc) {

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
            .where("ncReportId", header.ncReportId)
            .queryList()

    context.whyAnalysis = detailRaw

    logInfo("Loaded Observation Rows for PRINT: ${detailRaw}")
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

