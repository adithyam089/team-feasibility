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



def security = context.security
def userLogin = context.userLogin

def createAuditSchedule(){
    auditScheduleDatas=parameters.auditScheduleList;
    logInfo("Data" + auditScheduleDatas)
    if(auditScheduleDatas){

       docId= auditScheduleDatas.document[0].docId
        GenericValue newEntityHeader = makeValue("InternalAuditScheduleHeader", parameters)
        newEntityHeader.docId= auditScheduleDatas.document[0].docId
        if(auditScheduleDatas.document[0].prepare){
            newEntityHeader.preparedBy= auditScheduleDatas.document[0].prepare
        } else{
            newEntityHeader.preparedBy=userLogin.userLoginId
        }
        newEntityHeader.statusId ="Send Acknowledgement to Auditor"
        newEntityHeader.scheduleDate =  auditScheduleDatas.document[0].date
        newEntityHeader.iqaNo =  auditScheduleDatas.document[0].iqa
        newEntityHeader.addtionalDetail = auditScheduleDatas.document[0].management
        newEntityHeader.additionalPreviewer = auditScheduleDatas.document[0].acknowledge
        newEntityHeader.create()
        Map<String,Object> newApproval =[
            genId : delegator.getNextSeqId("DocumentApprovel"),
            docType:"schedule",
            docId:docId,
            statusId     : "Send Acknowledgement to Auditor",
            partyId:auditScheduleDatas.document[0].senderApprover,
        ]
        delegator.create("DocumentApprovel",newApproval)
        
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

    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()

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
    header.statusId ="Send Approval to MR"
    header.docId = docId
    if(inputJson.document.prepare){
        header.preparedBy = inputJson.document.prepare
    } else{
        header.preparedBy =userLogin.userLoginId
    }
    delegator.create(header)    
    Map<String,Object> newApproval =[
        genId : delegator.getNextSeqId("DocumentApprovel"),
        docId:docId,
        docType:"plan",
        statusId     : "Send Approval to MR",
        partyId:inputJson.document.senderApprover,
    ]
    delegator.create("DocumentApprovel",newApproval)
    logInfo("department" + inputJson.departments)
    inputJson.departments.each { dept ->
    def departmentId = delegator.getNextSeqId("InternalAuditDepartment")
    GenericValue deptGV = delegator.makeValue("InternalAuditDepartment")
    deptGV.departmentId = departmentId
    deptGV.docId = docId
    deptGV.departmentName = dept.department
    delegator.create(deptGV)
    logInfo("tetsing here" )
    dept.months.each { monthData ->
        logInfo("inside here" )
        def plannedTs = monthData.planned
        logInfo("tetsing here" )
        Calendar cal = Calendar.getInstance()
      
        if (plannedTs) {
            logInfo("tetsing here"   )
            GenericValue planGV = delegator.makeValue("InternalAuditPlan")
            planGV.planId = delegator.getNextSeqId("InternalAuditPlan")
            planGV.departmentId = departmentId
            logInfo("tetsing here" )
            planGV.planYear = monthData.plannedYear
            logInfo("tetsing here" + cal.get(Calendar.MONTH) )
            planGV.planMonth = monthData.month
            logInfo("tetsing here" )
            planGV.plannedDate = plannedTs
            delegator.create(planGV)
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
    /* =========================
     * 3️⃣ INSERT NEW DEPARTMENTS, PLANS, ACTUALS
     * ========================= */
    inputJson.departments.each { dept ->
    
    deptGV = from("InternalAuditDepartment").where(["docId":docId,"departmentName":dept.department]).queryFirst()
    
    logInfo("tetsing here" )
    dept.months.each { monthData ->
        logInfo("inside here" )
        def plannedTs = monthData.planned
        def actualTs = monthData.actual
        logInfo("tetsing here" )
        Calendar cal = Calendar.getInstance()
        if (plannedTs) {
            logInfo("tetsing here"   )
            GenericValue planGV = from("InternalAuditPlan").where(["planId":monthData.planId,"departmentId":deptGV.departmentId]).queryFirst()
            planGV.planYear = monthData.plannedYear
            planGV.planMonth = monthData.plannedmonthNo
            planGV.plannedDate = plannedTs
            planGV.store()
        
        if (actualTs) {
            planId= monthData.planId
            actualPl=from('InternalAuditActual').where('actualId',planId).queryFirst()
            if(actualPl){
                actualPl.departmentId = deptGV.departmentId
                actualPl.actualDate = actualTs
                logInfo("Test Data" + actualPl)
                actualGV.store()
            } else {
                GenericValue actualGV = delegator.makeValue("InternalAuditActual")
                actualGV.actualId = delegator.getNextSeqId("InternalAuditActual")
                actualGV.departmentId = deptGV.departmentId
                actualGV.actualDate = actualTs
                logInfo("Test Data" + actualGV)
                delegator.create(actualGV)
            }
            
        }
        }
    }
    }

    return success("Internal Audit Plan fully replaced successfully", [docId: docId])
}
