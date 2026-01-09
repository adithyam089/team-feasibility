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
import org.apache.ofbiz.base.util.*
import groovy.json.JsonOutput
import groovy.json.JsonSlurper
import org.apache.ofbiz.entity.condition.*
import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar

def nowTs = UtilDateTime.nowTimestamp()

def createQSPdata(){
try {

    // ✅ STEP 1: Extract FIRST object from the List
    def qspDataList = parameters.qspData
    if (!qspDataList || !(qspDataList instanceof List) || qspDataList.isEmpty()) {
        return [responseMessage: "error", errorMessage: "qspData list is empty"]
    }

    def qspData = qspDataList[0]   //  VERY IMPORTANT FIX

    if (!qspData.docId) {
        return [responseMessage: "error", errorMessage: "docId missing"]
    }

    def docId = qspData.docId.toString()
    def department = qspData.department?.toString() ?: ""

    //  STEP 2: Insert Header
    def headerMap = [
        docId           : docId,
        parenDocId      : qspData.parenDocId?.toString(),
        issueNo         : qspData.issueNo?.toString(),
        revision        : qspData.revision?.toString(),
        issueDate       : qspData.issueDate?.toString(),
        saveDate        : qspData.saveDate?.toString(),
        department      : department,
        preparedBy      : qspData.preparedBy?.toString(),
        reviewedBy      : qspData.reviewedBy?.toString(),
        approvedBy      : qspData.approvedBy?.toString(),
        purpose         : qspData.purpose?.toString(),
        scope           : qspData.scope?.toString(),
        responsibility  : qspData.responsibility?.toString(),
        definitions     : qspData.definitions?.toString(),
        breakdown       : qspData.breakdownMaintenance?.toString(),
        pokeyoke        : qspData.pokeyoke?.toString(),
        predictive      : qspData.predictive?.toString(),
        objectives      : qspData.objectives?.toString()
    ]

    delegator.create("QSPHeader", headerMap)

    //  STEP 3: Insert Procedures (AUTO stepNo)
    List procedures = qspData.procedure ?: []

    procedures.eachWithIndex { step, index ->

        Long stepNoVal = (index + 1) as Long   //  GUARANTEED SINGLE VALUE

        def stepMap = [
            procedureId      : delegator.getNextSeqId("QSPProcedure"),
            docId            : docId,
            department       : department,
            stepNo           : stepNoVal.toString(),
            stepTitle        : step.stepTitle?.toString(),
            stepDescription : step.stepDescription?.toString()
        ]

        delegator.create("QSPProcedure", stepMap)
    }

    //  STEP 4: Insert Documents (AUTO slNo)
    List documents = qspData.documents ?: []

    documents.eachWithIndex { doc, index ->

        Long slNoVal = (index + 1) as Long   //  GUARANTEED SINGLE VALUE

        def docRow = [
            docRowId       : delegator.getNextSeqId("QSPDocument"),
            docId          : docId,
            department     : department,
            slNo           : slNoVal,
            document       : doc.document?.toString(),
            identification: doc.identification?.toString(),
            traceability  : doc.traceability?.toString()
        ]

        delegator.create("QSPDocument", docRow)
    }

    return [
        responseMessage: "success",
        success        : true,
        message        : "QSP saved successfully"
    ]

} catch (Exception e) {
    e.printStackTrace()
    return [
        responseMessage: "error",
        success        : false,
        errorMessage   : e.getMessage()
    ]
}
}

if (parameters.approver == 'update') {

    if (parameters.docId || parameters.revision || parameters.department ||
        parameters.preparedBy || parameters.reviewedBy || parameters.approvedBy || parameters.issueDate) {

        def conditions = []

        if (parameters.revision) {
            conditions << EntityCondition.makeCondition("revision", EntityOperator.LIKE, "%" + parameters.revision + "%")
        }

        if (parameters.department) {
            conditions << EntityCondition.makeCondition("department", EntityOperator.LIKE, "%" + parameters.department + "%")
        }

        if (parameters.docId) {
            conditions << EntityCondition.makeCondition("docId", EntityOperator.LIKE, "%" + parameters.docId + "%")
        }

        if (parameters.preparedBy) {
            conditions << EntityCondition.makeCondition("preparedBy", EntityOperator.LIKE, "%" + parameters.preparedBy + "%")
        }

        if (parameters.reviewedBy) {
            conditions << EntityCondition.makeCondition("reviewedBy", EntityOperator.LIKE, "%" + parameters.reviewedBy + "%")
        }

        if (parameters.approvedBy) {
            conditions << EntityCondition.makeCondition("approvedBy", EntityOperator.LIKE, "%" + parameters.approvedBy + "%")
        }

        // --- DATE FILTER ---
        if (parameters.issueDate) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                sdf.setLenient(false)
                def utilDate = sdf.parse(parameters.issueDate.trim())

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
                logError("Failed to parse issueDate: ${parameters.issueDate}")
            }
        }

        def condition = null
        if (conditions) {
            condition = EntityCondition.makeCondition(conditions, EntityOperator.AND)
        }

        def query = from("QSPHeader")
        if (condition != null) {
            query = query.where(condition)
        }

        def qspList = query.queryList()
        context.qspList = qspList

        logInfo("Filtered QSPHeader records found: ${qspList?.size()}")

    } else {

        def qspList = from("QSPHeader").queryList()
        context.qspList = qspList

        logInfo("No filter applied. Loaded all QSPHeader records.")
    }
}
logInfo("Print document loaded for docId: ${parameters.docId}")
if (parameters.docId && parameters.printdoc) {

    def qspHeader = from("QSPHeader")
                     .where("docId", parameters.docId)
                     .queryOne()

    context.qspOutputTitle = qspHeader
    context.date = qspHeader?.issueDate

    // 1️⃣ Fetch procedures for the given docId
def qspProcedures = from("QSPProcedure")
        .where("docId", parameters.docId)
        .queryList()


logInfo("Print document loaded for docId: ")

    def qspDocuments = from("QSPDocument")
                        .where("docId", parameters.docId)
                        .queryList()

    context.qspOutputProcedures = qspProcedures
    context.qspOutputDocuments  = qspDocuments

    context.printdoc = qspHeader?.issueDate

    logInfo("Print document loaded for docId: ${parameters.docId}")

    // ========= ADD REVISION HISTORY HERE =========
    String selectedDocId = parameters.docId
    String baseDocId = selectedDocId.contains("_R") ?
            selectedDocId.substring(0, selectedDocId.lastIndexOf("_R")) :
            selectedDocId

    def revisionList = from("QSPHeader")
            .where(EntityCondition.makeCondition(
                    "docId", EntityOperator.LIKE, baseDocId + "_R%"))
            .orderBy("revision")
            .queryList()

    List revisionHistoryList = []
    int slNo = 1

    revisionList.each { row ->
        Map m = [:]
        m.slNo = slNo++
        m.docId = row.docId
        m.revisionNo = row.revision
        m.revisionDate = row.saveDate
        m.revisionDetails = row.purpose
        m.preparedBy = row.preparedBy
        m.approvedBy = row.approvedBy
        revisionHistoryList.add(m)
    }

    context.revisionHistoryList = revisionHistoryList

    logInfo("Revision history loaded: ${revisionHistoryList}")

}
if (parameters.docId && parameters.printDoc) {

    def qspHeader = from("QSPHeader")
                     .where("docId", parameters.docId)
                     .queryOne()

    context.qspOutputTitle = qspHeader
    context.date = qspHeader?.issueDate

    // 1️⃣ Fetch procedures for the given docId
def qspProcedures = from("QSPProcedure")
        .where("docId", parameters.docId)
        .queryList()


logInfo("Print document loaded for docId: ${qspProcedures}")

    def qspDocuments = from("QSPDocument")
                        .where("docId", parameters.docId)
                        .queryList()

    context.qspOutputProcedures = qspProcedures
    context.qspOutputDocuments  = qspDocuments

    context.printdoc = qspHeader?.issueDate

    logInfo("Print document loaded for docId: ${parameters.docId}")

    // ========= ADD REVISION HISTORY HERE =========
    String selectedDocId = parameters.docId
    String baseDocId = selectedDocId.contains("_R") ?
            selectedDocId.substring(0, selectedDocId.lastIndexOf("_R")) :
            selectedDocId

    def revisionList = from("QSPHeader")
            .where(EntityCondition.makeCondition(
                    "docId", EntityOperator.LIKE, baseDocId + "_R%"))
            .orderBy("revision")
            .queryList()

    List revisionHistoryList = []
    int slNo = 1

    revisionList.each { row ->
        Map m = [:]
        m.slNo = slNo++
        m.docId = row.docId
        m.revisionNo = row.revision
        m.revisionDate = row.saveDate
        m.revisionDetails = row.purpose
        m.preparedBy = row.preparedBy
        m.approvedBy = row.approvedBy
        revisionHistoryList.add(m)
    }

    context.revisionHistoryList = revisionHistoryList

    logInfo("Revision history loaded: ${revisionHistoryList}")

}
if (parameters.docId && parameters.create) {

    def qspHeader = from("QSPHeader")
                     .where("docId", parameters.docId)
                     .queryOne()

    def qspProcedure = from("QSPProcedure")
                        .where("docId", parameters.docId)
                        .queryList()

    def qspDocuments = from("QSPDocument")
                        .where("docId", parameters.docId)
                        .queryList()

    context.qspOutputTitle      = qspHeader
    context.qspOutputProcedures = qspProcedure
    context.qspOutputDocuments  = qspDocuments

    logInfo("Create/View data loaded for docId: ${parameters.docId}")
}

if (parameters.docId && parameters.download) {
    def docIds = parameters.docId?.tokenize(",") ?: []
    def qspDetails = []


    docIds.each { data ->
        def qspDetail = [:] // create a new map for each doc


        def qspHeader = from("QSPHeader")
                        .where("docId", data)
                        .queryOne()
        qspDetail['qspOutputTitle'] = qspHeader
        qspDetail['date'] = qspHeader?.issueDate


        def qspProcedure = from("QSPProcedure")
                            .where("docId", data)
                            .queryList()
        qspDetail['qspOutputProcedures'] = qspProcedure


        def qspDocuments = from("QSPDocument")
                            .where("docId", data)
                            .queryList()
        qspDetail['qspOutputDocuments'] = qspDocuments


        qspDetail['printdoc'] = qspHeader?.issueDate


        qspDetails.add(qspDetail)
    }
    context.qspDetail=qspDetails
    logInfo("test: ${qspDetails}")


    logInfo("Print document loaded for docId: ${docIds}")


    // ========= ADD REVISION HISTORY HERE =========
    String selectedDocId = parameters.docId
    String baseDocId = selectedDocId.contains("_R") ?
            selectedDocId.substring(0, selectedDocId.lastIndexOf("_R")) :
            selectedDocId


    def revisionList = from("QSPHeader")
            .where(EntityCondition.makeCondition(
                    "docId", EntityOperator.LIKE, baseDocId + "_R%"))
            .orderBy("revision")
            .queryList()


    List revisionHistoryList = []
    int slNo = 1


    revisionList.each { row ->
        Map m = [:]
        m.slNo = slNo++
        m.docId=row.docId
        m.revisionNo = row.revision
        m.revisionDate = row.saveDate
        m.revisionDetails = row.purpose
        m.preparedBy = row.preparedBy
        m.approvedBy = row.approvedBy
        revisionHistoryList.add(m)
    }


    context.revisionHistoryList = revisionHistoryList


    logInfo("Revision history loaded: ${revisionHistoryList}")


}


