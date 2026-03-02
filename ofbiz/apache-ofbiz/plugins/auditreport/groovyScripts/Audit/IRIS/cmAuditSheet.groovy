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
import java.util.Base64


def saveCmAudit() {
    def payload = parameters.cmAuditData
    if (!payload) {
        logError("No payload received for CM Audit Save")
        return error("No data received")
    }

    Map<String, Object> header = payload.cmAuditHeader
    List<Map<String, Object>> rows = payload.cmAuditRows
    logInfo("Test" + rows)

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
            typeHeader    : header.type ?: "CM_AUDIT",
            statusDoc     : "Open",
    ]

    delegator.create("CmAuditHeader", headerRecord)

    // -------------------------------
    //     CREATE TABLE ROWS
    // -------------------------------
    rows.each { row ->
    def tableId = delegator.getNextSeqId("CmAuditTableHeader")
        delegator.create("CmAuditTableHeader", [
            tableId         : tableId,
            cmAuditId       : cmAuditId,
            partNo          : row.part_no?.value,
            partDescription : row.description?.value
        ])
        row.each { key, fieldObj ->

            if (key in ["srNo", "part_no", "description"]) return

            def genId = delegator.getNextSeqId("CmAuditTableData")

            delegator.create("CmAuditTableData", [
                genId      : genId,
                tableId   : tableId,
                fieldName : key,
                fieldValue: fieldObj?.value
            ])
            if (fieldObj?.file?.base64) {
                byte[] fileBytes = Base64.decoder.decode(fieldObj.file.base64)
                delegator.create("ConfigAuditDoc", [
                    docId    : delegator.getNextSeqId("ConfigAuditDoc"),
                    genId    : genId,
                    fileName : fieldObj.file.name,
                    fileData : fileBytes
                ])
            }
            }
    }
    logInfo("Dynamic audit table created successfully.")
    context.success = "CM Audit Sheet Saved Successfully"
    return "success"
}

def updateCmAudit() {

    def payload = parameters.cmAuditData
    if (!payload) {
        logError("No payload received for CM Audit Update")
        return error("No data received")
    }

    Map<String, Object> header = payload.cmAuditHeader
    List<Map<String, Object>> rows = payload.cmAuditRows

    def cmAuditId = header.cmAuditId
    if (!cmAuditId) {
        return error("cmAuditId is required for update")
    }

    // -------------------------------
    //     UPDATE HEADER
    // -------------------------------
    def headerRecord = delegator.findOne("CmAuditHeader", [cmAuditId: cmAuditId], false)
    if (!headerRecord) {
        return error("CM Audit Header not found")
    }

    headerRecord.setNonPKFields([
        formatNo       : header.formatNoNew,
        revision       : header.revision,
        date           : header.saveDate,
        projectName    : header.projectName,
        projectNo      : header.projectNo,
        poNo           : header.poNo,
        woNo           : header.woNo,
        assemblyName   : header.assemblyName,
        drawingNo      : header.drawingNo,
        qcpNo          : header.qcpNo,
        serialNo       : header.serialNo,
        qty            : header.qty,
        assemblyNo     : header.assemblyNo,
        note           : header.note,
        cftMember      : header.cftMember,
        auditee        : header.auditee,
        projectManager : header.projectManager,
        auditor        : header.auditor,
        typeHeader     : header.type ?: "CM_AUDIT"
    ])
    headerRecord.store()

    // -------------------------------
    //     DELETE OLD TABLE DATA
    // -------------------------------
    def oldTableHeaders = delegator.findByAnd(
        "CmAuditTableHeader",
        [cmAuditId: cmAuditId],
        null,
        false
    )

    oldTableHeaders.each { tableHeader ->
        def tableId = tableHeader.tableId

        // delete documents
        def tableDataList = delegator.findByAnd(
            "CmAuditTableData",
            [tableId: tableId],
            null,
            false
        )

        tableDataList.each { data ->
            delegator.removeByAnd("ConfigAuditDoc", [genId: data.genId])
        }

        delegator.removeByAnd("CmAuditTableData", [tableId: tableId])
        tableHeader.remove()
    }

    // -------------------------------
    //     RE-CREATE TABLE ROWS
    // -------------------------------
    rows.each { row ->

        def tableId = delegator.getNextSeqId("CmAuditTableHeader")
        delegator.create("CmAuditTableHeader", [
            tableId        : tableId,
            cmAuditId      : cmAuditId,
            partNo         : row.part_no?.value,
            partDescription: row.description?.value
        ])

        row.each { key, fieldObj ->
            if (key in ["srNo", "part_no", "description"]) return

            def genId = delegator.getNextSeqId("CmAuditTableData")
            delegator.create("CmAuditTableData", [
                genId      : genId,
                tableId   : tableId,
                fieldName : key,
                fieldValue: fieldObj?.value
            ])

            if (fieldObj?.file?.base64) {
                byte[] fileBytes = Base64.decoder.decode(fieldObj.file.base64)
                delegator.create("ConfigAuditDoc", [
                    docId    : delegator.getNextSeqId("ConfigAuditDoc"),
                    genId    : genId,
                    fileName : fieldObj.file.name,
                    fileData : fileBytes
                ])
            }
        }
    }

    logInfo("CM Audit updated successfully")
    context.success = "CM Audit Sheet Updated Successfully"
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

    def delegator = context.delegator

    /* ================= HEADER ================= */
    def header = from("CmAuditHeader")
            .where("formatNo", parameters.formatNo)
            .queryFirst()

    if (!header) {
        logError("No CM Audit Header found for formatNo=${parameters.formatNo}")
        return
    }

    context.cmAuditListTitle = header

    /* ================= TABLE HEADERS ================= */
    def tableHeaders = from("CmAuditTableHeader")
            .where("cmAuditId", header.cmAuditId)
            .queryList()

    def finalRows = []
    def columnSet = new LinkedHashSet()   // preserves order

    tableHeaders.each { rowHdr ->

        def fieldDataList = from("CmAuditTableData")
                .where("tableId", rowHdr.tableId)
                .queryList()
        
        def fieldMap = [:]

        fieldDataList.each { f ->
            columnSet.add(f.fieldName)

            /* ---- Fetch related docs ---- */
            def docList = from("ConfigAuditDoc")
                    .where("genId", f.genId)
                    .queryList()

            def docs = []

            docList.each { d ->
                byte[] bytes =d.fileData
                docs << [
                    docId      : d.docId,
                    fileName   : d.fileName,
                    fileBase64 : Base64.encoder.encodeToString(bytes)
                ]
            }

            fieldMap[f.fieldName] = [
                value     : f.fieldValue,
                documents : docs
            ]
        }

        finalRows << [
            partNo          : rowHdr.partNo,
            partDescription : rowHdr.partDescription,
            fieldMap        : fieldMap
        ]
    }
    logInfo("test" + finalRows)
    context.cmAuditColumns   = columnSet as List
    context.cmAuditListDetail = finalRows
    context.pageLayoutWidth=columnSet.size() + 10 +"in";
    logInfo("width" + context.pageLayoutWidth)
    logInfo("CM Audit loaded. Rows=${finalRows.size()}, Cols=${columnSet.size()}")
}


if(parameters.createNext && parameters.createNext == "print") {
    formateId=parameters.formateId
    context.auditCheckList=from("AuditCheckList").where('formateId',formateId).queryFirst()
    logInfo("tets" + context.auditCheckList)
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

if (parameters.formatNo && parameters.printDocument) {

    logInfo("Loading CM Audit for PRINT — FormatNo: ${parameters.formatNo}")

    def delegator = context.delegator

    /* ================= HEADER ================= */
    def header = from("CmAuditHeader")
            .where("formatNo", parameters.formatNo)
            .queryFirst()

    if (!header) {
        logError("No CM Audit Header found for formatNo=${parameters.formatNo}")
        return
    }

    context.cmAuditListTitle = header

    /* ================= TABLE DATA ================= */
    def tableHeaders = from("CmAuditTableHeader")
            .where("cmAuditId", header.cmAuditId)
            .queryList()

    def rows = []
    def columnSet = new LinkedHashSet()   // preserve order

    tableHeaders.each { rowHdr ->

        def fieldDataList = from("CmAuditTableData")
                .where("tableId", rowHdr.tableId)
                .queryList()

        def fieldMap = [:]

        fieldDataList.each { f ->
            columnSet.add(f.fieldName)

            def docList = from("ConfigAuditDoc")
                    .where("genId", f.genId)
                    .queryList()

            def docs = docList.collect { d ->
                [
                    docId    : d.docId,
                    fileName : d.fileName,
                    base64   : d.fileData
                                ? Base64.encoder.encodeToString(d.fileData)
                                : null
                ]
            }

            fieldMap[f.fieldName] = [
                value     : f.fieldValue ?: "",
                documents : docs
            ]
        }

        rows << [
            partNo          : rowHdr.partNo,
            partDescription : rowHdr.partDescription,
            fieldMap        : fieldMap
        ]
    }

    context.cmAuditColumns    = columnSet as List
    context.cmAuditListDetail = rows
     context.pageLayoutWidth=columnSet.size() +6 +"in";
    logInfo("width" + context.pageLayoutWidth)
    logInfo("CM Audit loaded. Rows=${rows.size()}, Cols=${columnSet.size()}")
    logInfo("CM Audit loaded. Rows=${rows.size()}, Cols=${columnSet.size()}")
}


