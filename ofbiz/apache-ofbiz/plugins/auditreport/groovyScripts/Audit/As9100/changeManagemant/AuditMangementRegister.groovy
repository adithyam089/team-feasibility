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
import java.sql.Date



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
         user=from("UserLogin").where('userLoginId',auditScheduleDatas.document[0].senderApprover).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    def sendTo = emailDetail.infoString
   
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }
    dispatcher.runAsync("sendEmailNotification", [
        userLogin : userLogin,
        docId     : docId,
        docType   : "schedule",
        partyId   : auditScheduleDatas.document[0].senderApprover
    ])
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
     user=from("UserLogin").where('userLoginId',inputJson.document.senderApprover).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    def sendTo = emailDetail.infoString
   
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }
    dispatcher.runAsync("sendEmailNotification", [
        userLogin : userLogin,
        docId     : docId,
        docType   : "plan",
        partyId   : inputJson.document.senderApprover
    ])
    logInfo("department" + inputJson.departments)
    inputJson.departments.each { dept ->
    departmentId = delegator.getNextSeqId("InternalAuditDepartment")
    tested=departmentId
    GenericValue deptGV = delegator.makeValue("InternalAuditDepartment")
    deptGV.departmentId = departmentId
    deptGV.docId = docId
    deptGV.departmentName = dept.department
    delegator.create(deptGV)
    logInfo("tetsing here" )
    plannedDate = null
    dept.months.each { monthData ->
        logInfo("inside here" )
        if(monthData.planned){
             plannedDate = Date.valueOf( monthData.planned + "-01")
        } 
        if(plannedDate == null){
            plannedDate=null
        }
        def plannedTs = monthData.planned
        logInfo("tetsing here" )
        Calendar cal = Calendar.getInstance()
      
        if (plannedTs) {

            logInfo("tetsing here insode the module"   )
            logInfo("date"  +tested)
            GenericValue planGV = delegator.makeValue("InternalAuditPlan")
            planGV.planId = delegator.getNextSeqId("InternalAuditPlan")
            planGV.departmentId = tested
            logInfo("tetsing here" )
            planGV.planYear = monthData.plannedYear
            planGV.planMonth = monthData.month
            logInfo("tetsing here" )
            planGV.planDate = plannedTs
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

    inputJson.departments.each { dept ->
    
    deptGV = from("InternalAuditDepartment").where(["docId":docId,"departmentName":dept.department]).queryFirst()
    
    logInfo("tetsing here" )
    logInfo("monthe" + dept.months)
    dept.months.each { monthData ->
        def actualTs = monthData.actual
        if (actualTs) {
            planId= monthData.planId
            if(planId){
                planPl=from('InternalAuditPlan').where('planId',planId).queryFirst()
            if(planPl){
                actualPl=from('InternalAuditActual').where('planId',planId).queryFirst()
                logInfo("actual " + actualPl)
                logInfo("Month data" + monthData)
            if(actualPl){
                logInfo("Existing Date" + monthData)
                actualPl.departmentId = deptGV.departmentId
                actualPl.actualDated = actualTs
                logInfo("Test Data" + actualPl)
                actualPl.store()
            } else {
                logInfo("new created" + monthData)
                GenericValue actualGV = delegator.makeValue("InternalAuditActual")
                actualGV.actualId = delegator.getNextSeqId("InternalAuditActual")
                actualGV.departmentId = deptGV.departmentId
                actualGV.planId = planId
                actualGV.actualDated = actualTs
                delegator.create(actualGV)
            }
            }
            }
        }
    }
    }

    return success("Internal Audit Plan fully replaced successfully", [docId: docId])
}
