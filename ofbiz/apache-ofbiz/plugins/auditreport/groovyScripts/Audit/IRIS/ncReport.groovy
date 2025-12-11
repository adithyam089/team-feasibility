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
            .where("docId", header.recordNo)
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
        def whydata = "why" + index
        if (r.whyId) {
            // --- UPDATE ROW ---
            runService("updateNcAuditWhy", [
                    whyId      : r.whyId,
                    ncReportId : r.ncReportId,
                    whyLevel   : index,
                    whyText    : r.whydata,
                    userLogin  : userLogin
            ])
        } else {
            // --- CREATE NEW ROW ---
            runService("createInternalAuditNote", [
                    whyId      : delegator.getNextSeqId("InternalAuditNCWhy"),
                    ncReportId      : data.ncReportId,
                    whyLevel   : index,
                    whyText    : r.whydata,
                    userLogin  : userLogin
            ])
        }
        index++
    }

    return "success"
}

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

        if (condition != null) query = query.where(condition)

        def list = query.queryList()
        context.internalAuditNcList = list

        logInfo("Internal Audit Search Result: " + list)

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

