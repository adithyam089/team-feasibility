import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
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
import java.sql.Time
import java.text.SimpleDateFormat

def createAuditSchedule(){
    auditScheduleDatas=parameters.auditScheduleList;
    logInfo("Data" + auditScheduleDatas)
    if(auditScheduleDatas){

       docId= auditScheduleDatas.document[0].docId
        GenericValue newEntityHeader = makeValue("InternalAuditScheduleHeader", parameters)
        newEntityHeader.docId= auditScheduleDatas.document[0].docId
        newEntityHeader.scheduleDate =  auditScheduleDatas.document[0].date
        newEntityHeader.iqaNo =  auditScheduleDatas.document[0].iqa
        newEntityHeader.reviewBy = auditScheduleDatas.document[0].review
        newEntityHeader.preparedBy = auditScheduleDatas.document[0].prepare
        newEntityHeader.approveBy = auditScheduleDatas.document[0].approve
        newEntityHeader.addtionalDetail = auditScheduleDatas.document[0].management
        newEntityHeader.additionalPreviewer = auditScheduleDatas.document[0].acknowledge
        newEntityHeader.create()
        
        auditScheduleDatas.versionControl.each{data ->
            def process = data.process
            def auditDate = data.auditDate
            def auditTime = data.auditTime
            def auditName = data.auditName
            def auditeeName = data.auditeeName
            def scope = data.scope

            for (int i = 0; i < process.size(); i++) {
                String timeStr = auditTime[i]       // e.g., "18:28"
                SimpleDateFormat sdf = new SimpleDateFormat("HH:mm")
                java.util.Date dateObj = sdf.parse(timeStr)
                Time sqlTime = new Time(dateObj.getTime())

                GenericValue newEntity = delegator.makeValue("InternalAuditScheduleNotes")
                newEntity.noteId = delegator.getNextSeqId("InternalAuditScheduleNotes")
                newEntity.docId = docId
                newEntity.department = process[i]
                newEntity.auditDate = auditDate[i]
                newEntity.time = sqlTime
                newEntity.auditeeName = auditName[i]
                newEntity.auditorName = auditeeName[i]
                newEntity.scopeAudit = scope[i]
                delegator.create(newEntity)
            }
        } 
    }
}
Timestamp toTimestampSafe(String dateStr) {
    if (UtilValidate.isEmpty(dateStr)) {
        return null
    }
    try {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd")
        sdf.setLenient(false)
        return new Timestamp(sdf.parse(dateStr).time)
    } catch (Exception e) {
        Debug.logError("Invalid date format: ${dateStr}", "AuditMangementRegister")
        return null
    }
}

def createAuditPlan() {
    def inputJson = parameters.auditPayload
    def delegator = delegator
    def dispatcher = dispatcher
    tester = from('InternalAuditHeader').where('docId',inputJson.document.docId).queryFirst()
    if(tester){
        updateInternalAuditPlan()

    } else {
        def docId = inputJson.document.docId ?: delegator.getNextSeqId("InternalAuditHeader")
    GenericValue header = delegator.makeValue("InternalAuditHeader")
    header.docId = docId
    header.preparedBy = inputJson.document.prepare
    header.reviewBy = inputJson.document.review
    header.approveBy = inputJson.document.approve
    delegator.create(header)

    inputJson.departments.each { dept ->
    def departmentId = delegator.getNextSeqId("InternalAuditDepartment")
    GenericValue deptGV = delegator.makeValue("InternalAuditDepartment")
    deptGV.departmentId = departmentId
    deptGV.docId = docId
    deptGV.departmentName = dept.department
    deptGV.preparedBy = inputJson.document.prepare
    deptGV.reviewBy = inputJson.document.review
    deptGV.approveBy = inputJson.document.approve
    delegator.create(deptGV)
    logInfo("tetsing here" )
    dept.months.each { monthData ->
        logInfo("inside here" )
        def plannedTs = monthData.planned
        def actualTs = monthData.actual
        logInfo("tetsing here" )
        Calendar cal = Calendar.getInstance()
      
        if (plannedTs) {
            logInfo("tetsing here"   )
            GenericValue planGV = delegator.makeValue("InternalAuditPlan")
            planGV.planId = delegator.getNextSeqId("InternalAuditPlan")
            planGV.departmentId = departmentId
            logInfo("tetsing here" )
            planGV.planYear = cal.get(Calendar.YEAR)
            logInfo("tetsing here" )
            planGV.planMonth = cal.get(Calendar.MONTH) + 1
            logInfo("tetsing here" )
            planGV.plannedDate = plannedTs
            delegator.create(planGV)
        }
        if (actualTs) {
            logInfo("tetsing here" )
            GenericValue actualGV = delegator.makeValue("InternalAuditActual")
            actualGV.actualId = delegator.getNextSeqId("InternalAuditActual")
            actualGV.departmentId = departmentId
            actualGV.actualDate = actualTs
            delegator.create(actualGV)
        }
    }
}
    }
    
    return ["success": true]
}


def updateInternalAuditPlan() {
    def inputJson = parameters.auditPayload
    def docId = inputJson?.document?.docId
    logInfo("Working: " + inputJson)

    if (!docId) {
        return error("docId is required for update")
    }

    department = from("InternalAuditDepartment").where("docId", docId).queryList()
    
    .each { deptGV ->
        delegator.removeByAnd("InternalAuditPlan", [departmentId: deptGV.departmentId])
        delegator.removeByAnd("InternalAuditActual", [departmentId: deptGV.departmentId])
    }

    delegator.removeByAnd("InternalAuditDepartment", [docId: docId])
    
    GenericValue headerGV = from("InternalAuditHeader").where("docId", docId).queryFirst()
    if (!headerGV) {
        headerGV = delegator.makeValue("InternalAuditHeader")
        headerGV.docId = docId
    }

    headerGV.preparedBy = inputJson.document.prepare
    headerGV.reviewBy = inputJson.document.review
    headerGV.approveBy = inputJson.document.approve
    headerGV.lastUpdatedStamp = UtilDateTime.nowTimestamp()
    delegator.store(headerGV)

    /* =========================
     * 3️⃣ INSERT NEW DEPARTMENTS, PLANS, ACTUALS
     * ========================= */
    inputJson.departments.each { dept ->
    def departmentId = delegator.getNextSeqId("InternalAuditDepartment")
    GenericValue deptGV = delegator.makeValue("InternalAuditDepartment")
    deptGV.departmentId = departmentId
    deptGV.docId = docId
    deptGV.departmentName = dept.department
    deptGV.preparedBy = inputJson.document.prepare
    deptGV.reviewBy = inputJson.document.review
    deptGV.approveBy = inputJson.document.approve
    delegator.create(deptGV)
    logInfo("tetsing here" )
    dept.months.each { monthData ->
        logInfo("inside here" )
        def plannedTs = monthData.planned
        def actualTs = monthData.actual
        logInfo("tetsing here" )
        Calendar cal = Calendar.getInstance()
      
        if (plannedTs) {
            logInfo("tetsing here"   )
            GenericValue planGV = delegator.makeValue("InternalAuditPlan")
            planGV.planId = delegator.getNextSeqId("InternalAuditPlan")
            planGV.departmentId = departmentId
            logInfo("tetsing here" )
            planGV.planYear = cal.get(Calendar.YEAR)
            logInfo("tetsing here" )
            planGV.planMonth = cal.get(Calendar.MONTH) + 1
            logInfo("tetsing here" )
            planGV.plannedDate = plannedTs
            delegator.create(planGV)
        }
        if (actualTs) {
            logInfo("tetsing here" )
            GenericValue actualGV = delegator.makeValue("InternalAuditActual")
            actualGV.actualId = delegator.getNextSeqId("InternalAuditActual")
            actualGV.departmentId = departmentId
            actualGV.actualDate = actualTs
            delegator.create(actualGV)
        }
    }
    }

    return success("Internal Audit Plan fully replaced successfully", [docId: docId])
}
