import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.*
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.entity.condition.EntityConditionBuilder
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.entity.serialize.XmlSerializer
import org.apache.ofbiz.product.product.KeywordIndex
import org.apache.ofbiz.product.product.ProductWorker
import org.apache.ofbiz.service.*
import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.entity.*
import java.sql.Timestamp
import java.util.List
import java.text.SimpleDateFormat

logInfo("Loading CM Audit for PRINT — FormatNo: ${parameters.formatNo} ${parameters.printDoc}")

def saveCmAudit() {

    // Parse incoming JSON
    def payload = parameters.cmAuditData
    if (!payload) {
        logError("No payload received for CM Audit Save")
        return error("No data received")
    }

    Map<String, Object> header = payload.cmAuditHeader
    List<Map<String, Object>> rows = payload.cmAuditRows

    logInfo("CM Audit Payload: " + payload)

    // -------------------------------
    //     CREATE HEADER RECORD
    // -------------------------------
    def cmAuditId = delegator.getNextSeqId("CmAuditHeader")
    Map<String, Object> headerRecord = [
            cmAuditId     : cmAuditId,   // new PK
            formatNo      : header.formatNoNew,
            revision      : header.revision,
            date          : header.saveDate,
            projectName   : header.projectName,
            projectNo     : header.projectNo,
            poNo          : header.poNo,
            woNo          : header.woNo,
            assemblyName  : header.assemblyName,
            drawingNo     : header.drawingNo,
            qcpNo         : header.qcpNo,
            serialNo      : header.serialNo,
            qty           : header.qty,
            assemblyNo    : header.assemblyNo,
            note          : header.note,
            cftMember     : header.cftMember,
            auditee       : header.auditee,
            projectManager: header.projectManager,
            auditor       : header.auditor,
            typeHeader    : header.type ?: "CM_AUDIT"
    ]

    delegator.create("CmAuditHeader", headerRecord)

    // -------------------------------
    //     CREATE TABLE ROWS
    // -------------------------------

rows.eachWithIndex { Map row, int rowIndex ->

    row.each { key, value ->

        def genId = delegator.getNextSeqId("CmAuditTableData")

        Map<String, Object> newRow = [
            "genId"     : genId,
            "cmAuditId" : headerRecord.cmAuditId,   // FK to header
            "fieldName" : key,
            "fieldValue": value?.toString()
        ]

        delegator.create("CmAuditTableData", newRow)
        logInfo("Saved Field: " + newRow)
    }
}

    logInfo("Dynamic audit table created successfully.")    

    // -------------------------------
    //     RESPONSE BACK TO SCREEN
    // -------------------------------
    context.success = "CM Audit Sheet Saved Successfully"
    return "success"
}

if (parameters.approver == 'update') {

    if (parameters.cmAuditId || parameters.formatNo || parameters.revision ||
        parameters.projectName || parameters.projectNo || parameters.date_fld0_value ||
        parameters.auditor || parameters.typeHeader) {

        def conditions = []

        if (parameters.formatNo) {
            conditions << EntityCondition.makeCondition("formatNo", EntityOperator.LIKE, "%" + parameters.formatNo + "%")
        }
        if (parameters.revision) {
            conditions << EntityCondition.makeCondition("revision", EntityOperator.LIKE, "%" + parameters.revision + "%")
        }
        if (parameters.projectName) {
            conditions << EntityCondition.makeCondition("projectName", EntityOperator.LIKE, "%" + parameters.projectName + "%")
        }
        if (parameters.projectNo) {
            conditions << EntityCondition.makeCondition("projectNo", EntityOperator.LIKE, "%" + parameters.projectNo + "%")
        }
        if (parameters.cmAuditId) {
            conditions << EntityCondition.makeCondition("cmAuditId", EntityOperator.LIKE, "%" + parameters.cmAuditId + "%")
        }
        if (parameters.auditor) {
            conditions << EntityCondition.makeCondition("auditor", EntityOperator.LIKE, "%" + parameters.auditor + "%")
        }
        if (parameters.typeHeader) {
            conditions << EntityCondition.makeCondition("typeHeader", EntityOperator.LIKE, "%" + parameters.typeHeader + "%")
        }

        // DATE FILTER (same logic as Change Register)
        if (parameters.date_fld0_value) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                sdf.setLenient(false)
                def utilDate = sdf.parse(parameters.date_fld0_value.trim())
                def startTimestamp = new Timestamp(utilDate.getTime())

                Calendar cal = Calendar.getInstance()
                cal.setTime(utilDate)
                cal.add(Calendar.DAY_OF_MONTH, 1)
                def endTimestamp = new Timestamp(cal.getTimeInMillis())

                logInfo("Searching between: ${startTimestamp} and ${endTimestamp}")

                conditions << EntityCondition.makeCondition([
                        EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                        EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.LESS_THAN, endTimestamp)
                ], EntityOperator.AND)

            } catch (Exception e) {
                logError("Invalid date: ${parameters.date_fld0_value} - ${e.message}")
            }
        }

        // Combine all conditions
        if (conditions) {
            condition = EntityCondition.makeCondition(conditions, EntityOperator.AND)
        }

        def query = from("CmAuditHeader")
        if (condition != null) query = query.where(condition)

        def resultList = query.queryList()
        context.cmAuditList = resultList

        logInfo("CM Audit Search Result: " + resultList)

    } else {
        def query = from("CmAuditHeader")
        def list = query.queryList()
        context.cmAuditList = list
        logInfo("No search params showing all dynamic table rows")
    }
}

if (parameters.formatNo && parameters.printDoc) {

    logInfo("Loading CM Audit for PRINT — FormatNo: ${parameters.formatNo}")

    def header = from("CmAuditHeader")
            .where("formatNo", parameters.formatNo)
            .queryOne()

    if (!header) {
        logError("No CM Audit Header found for formatNo=${parameters.formatNo}")
        return
    }

    context.cmAuditListTitle = header

    // Load table rows using cmAuditId (CORRECT)
    def detailRaw = from("CmAuditTableData")
            .where("cmAuditId", header.cmAuditId)
            .queryList()

    // Reconstruct rows into row-wise objects

    context.cmAuditListDetail = detailRaw

    logInfo("Loaded Table Rows: ${detailRaw}")
}

if (parameters.formatNo && parameters.create) {

    logInfo("Loading CM Audit for CREATE — FormatNo: ${parameters.formatNo}")

    def header = from("CmAuditHeader")
            .where("formatNo", parameters.formatNo)
            .queryOne()

    context.cmAuditListTitle = header

    def detailRaw = from("CmAuditTableData")
            .where("cmAuditId", header.cmAuditId)
            .queryList()

    context.cmAuditListDetail = buildDynamicRows(detailRaw)

    logInfo("Data loaded for create mode.")
}

