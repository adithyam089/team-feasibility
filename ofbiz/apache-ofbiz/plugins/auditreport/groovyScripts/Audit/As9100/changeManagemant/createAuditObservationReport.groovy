import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.*
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import java.text.SimpleDateFormat

/**
 * Save Internal Audit Observation Form
 * Equivalent to saveCmAudit() logic
 */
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

    Map<String, Object> headerRecord = [
            docId               : header.docId,
            doctype             : "INTERNAL_AUDIT",
            process             : header.process,
            department          : header.department,
            docDate             : header.docDate,
            auditNo             : header.auditNo,
            auditorName         : header.auditorName,
            auditeeName         : header.auditeeName,
            reviewBy            : header.reviewedBy,
            preparedBy          : header.preparedBy,
            approveBy           : header.approvedBy
    ]

    delegator.create("InternalAuditObservationHeader", headerRecord)

    logInfo("Header saved: ${headerRecord}")

    // -------------------------------
    //     CREATE NOTES ROWS
    // -------------------------------
    notesList.each { Map row ->

        def noteId = delegator.getNextSeqId("InternalAuditObservationNotes")

        Map<String, Object> noteRecord = [
                noteId     : noteId,
                docId      : header.docId,
                clause     : row.clause,
                observation: row.observation,
                category   : row.category
        ]

        delegator.create("InternalAuditObservationNotes", noteRecord)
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
    def existingNotes = from("InternalAuditObservationNotes")
            .where("docId", header.recordNo)
            .queryList()

    def existingNoteIds = existingNotes*.noteId as Set
    def sentNoteIds = rows*.noteId.findAll { it } as Set

    // -------- DELETE REMOVED ROWS --------
    def toDelete = existingNoteIds - sentNoteIds

    toDelete.each { noteId ->
        delegator.removeByAnd("InternalAuditObservationNotes", [noteId: noteId])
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
                    noteId     : delegator.getNextSeqId("InternalAuditObservationNotes"),
                    docId      : header.recordNo,
                    clause     : r.clause,
                    observation: r.observation,
                    category   : r.category
            ])
        }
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
        context.internalAuditList = list

        logInfo("Internal Audit Search Result: " + list)

    } else {
        // If no filters → show all
        def list = from("InternalAuditObservationHeader").queryList()
        context.internalAuditList = list
        logInfo("No filters → showing all Internal Audit records"+ list)
    }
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

  
    def detailRaw = from("InternalAuditObservationNotes")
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

    def detailRaw = from("InternalAuditObservationNotes")
            .where("docId", header.docId)
            .queryList()

    context.auditRows = detailRaw

    logInfo("Loaded Data for EDIT Mode: ${detailRaw}")
}

