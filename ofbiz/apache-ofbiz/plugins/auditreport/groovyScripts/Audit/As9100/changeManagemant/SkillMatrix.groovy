import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.entity.condition.EntityConditionBuilder
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.service.*
import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.entity.*
import java.sql.Timestamp
import java.util.List
import java.sql.Time
import java.text.SimpleDateFormat
import org.apache.ofbiz.entity.condition.*

    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
    def userLogin = context.userLogin
    def skillDocId = parameters.skillDocId
    def delegator = delegator

    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)
    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, skillDocId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
    approval=from('DocumentApprovel').where(statusCond).queryFirst()
    logInfo("It is working here" + approval)
    context.skillDocId=skillDocId
    context.approval=approval
 if (parameters.skillDocId && parameters.hrSkillMatrix) {
        logInfo("It is working here" + parameters.skillDocId)
        def fematitle = from("SkillMatricHeader").where("skillDocId", parameters.skillDocId).queryOne()
if(parameters.approved == "Approve") {

    documentFlow = from('DocumentApprovel')
                    .where('genId', parameters.flowId)
                    .queryFirst()

    if(documentFlow){

        // 🔹 Current Approver
        def currentApprover = documentFlow.partyId

        // 🔹 Update current approval row
        documentFlow.shiftStatusId = "Approved"
        documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
        documentFlow.remarksContent = parameters.remarks
        documentFlow.store()

        // 🔹 Update header → ONLY Approved By Current User
        fematitle.statusId = "Approved By " + currentApprover
        fematitle.approvedBy = currentApprover
        fematitle.store()

        // 🔥 Create next approval level (BUT DO NOT CHANGE HEADER STATUS AGAIN)
        if(parameters.sendToApprover){

            delegator.create("DocumentApprovel", [
                genId         : delegator.getNextSeqId("DocumentApprovel"),
                docId         : parameters.skillDocId,
                partyId       : parameters.sendToApprover,
                shiftStatusId : null,
                createdStamp  : UtilDateTime.nowTimestamp(),
                createdTxStamp: UtilDateTime.nowTimestamp()
            ])

            logInfo("Next approval created for " + parameters.sendToApprover)
        }
    }
}
        if(parameters.approved == "reject") {

    documentFlow = from('DocumentApprovel')
                    .where('genId', parameters.flowId)
                    .queryFirst()

    if(documentFlow){

        documentFlow.shiftStatusId = "Rejected"
        documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
        documentFlow.remarksContent = parameters.remarks
        documentFlow.store()

        fematitle.statusId = "Rejected"
        fematitle.approvedBy = userLogin.userLoginId
        fematitle.store()
    }
}
        
        logInfo("It is working here" + parameters.skillDocId)
        shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)

        statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.skillDocId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
        approval=from('DocumentApprovel').where(statusCond).queryFirst()
        logInfo("It is working here" + approval)
        remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.skillDocId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL, null),
        ], EntityOperator.AND)
        context.remark=from('DocumentApprovel').where(remarksCond).queryFirst()
                context.approval=approval
        approvalList=from('DocumentApprovel').where("docId",parameters.skillDocId).queryList()
        logInfo("It is working here" + parameters.skillDocId)
                context.approvalList=approvalList
        
        }

def createSkillMatrixTemplate(){
    templateList=parameters.TemplateList;
    logInfo("Data" + templateList)
    if(templateList){
        templateId= delegator.getNextSeqId("SkillMatricTemplate")
        GenericValue template = makeValue("SkillMatricTemplate", parameters)
        template.templateId= templateId
        template.templateName =  templateList[0]
        template.create()
        
        templateList.drop(1).each{data ->
           skillTitleId=delegator.getNextSeqId("SkillMatricTopic")
           GenericValue skillTopic = makeValue("SkillMatricTopic", parameters)
           skillTopic.skillTitleId=skillTitleId
           skillTopic.templateId=templateId
           skillTopic.skillName=data.mainSkill
           skillTopic.create()
           data.subSkills.each{subskill->
            GenericValue skillSubTopic = makeValue("SkillMatricSubTopic", parameters)
            skillSubTopic.skillSubTitleId=delegator.getNextSeqId("SkillMatricSubTopic")
            skillSubTopic.skillTitleId=skillTitleId
            skillSubTopic.subTitleName=subskill
            skillSubTopic.create()
           }
        } 
    }
}

Timestamp toTimestampSafe(def dateStr) {
    if (!dateStr) {
        return null
    }

    dateStr = dateStr.toString().trim()

    if (!dateStr.matches("\\d{4}-\\d{2}-\\d{2}")) {
        Debug.logWarning("Invalid date format received: " + dateStr, "SkillMatrix")
        return null
    }

    return UtilDateTime.toTimestamp(dateStr)
}

def createSkillMatrix() {

    def skillMatrixList = parameters.skillMatrixList
    def headers = skillMatrixList.header
    logInfo("Data" + skillMatrixList)

    def skillDocId = delegator.getNextSeqId("SkillMatricHeader")
    def sendToApprover = null
    Timestamp saveTs = toTimestampSafe(headers.saveDate)
    template=""
    headers.each{header -> 
    template=header.templateId
        GenericValue headerGV = delegator.makeValue("SkillMatricHeader", [
            skillDocId           : skillDocId,
            department           : header.department ?: "",
            reviewedOn           : header.review ?: "",
            nextReviewOn         : header.nextreview ?: "",
            updateNo             : saveTs,
            preparedBy           : header.prepare ?: "",
            reviewedBy           : header.prepareview ?: "",
            approvedBy           : header.approve ?: "",
            addtionalDetail      : "",
            additionalPreviewer  : "",
            everyQuarter         : header.assement,
            statusId             : "Send Approval to MR",
        ])
    sendToApprover = header.sendToApprover
    delegator.create(headerGV)
    }
    /* ================= EMPLOYEES ================= */

    skillMatrixList.employees.each { emps ->
        emps.each{ emp ->
        logInfo("test" + emp)
        def emplId = delegator.getNextSeqId("SkillMatricEmployee")

        GenericValue empGV = delegator.makeValue("SkillMatricEmployee", [
            emplId   : emplId,
            empId    : emp.employeeId,
            empName  : emp.employeeName,
            position : emp.designation,
            functionEmp : emp.function,
        ])

        delegator.create(empGV)

        delegator.create(delegator.makeValue("SkillMatricDocAndEmployee", [
            docId      : delegator.getNextSeqId("SkillMatricDocAndEmployee"),
            skillDocId : skillDocId,
            templateId : template,
            emplId     : emplId
        ]))

        emp.skills.each { m ->
            // UPDATED: Added skillTitleId to ensure Actual and Training Plan save correctly
            delegator.create(delegator.makeValue("EmployeeSkillRecord", [
                skillId      : delegator.getNextSeqId("EmployeeSkillRecord"),
                emplId       : emplId,
                skillTitleId : m.skillTitleId, 
                should       : m.should ?: "0",
                actual       : m.actual ?: "0",
                trainingPlan : m.trainingPlan ?: "0"
            ]))
        }
        }
    }

    // Create approval
    delegator.create("DocumentApprovel", [
        genId    : delegator.getNextSeqId("DocumentApprovel"),
        docId    : skillDocId,
        doctype   : "skill",
        statusId : "Send Approval to MR",
        partyId  : sendToApprover
    ])
    user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    def sendTo = emailDetail.infoString
   
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }
    dispatcher.runAsync("sendEmailNotification", [
        userLogin : userLogin,
        docId     : skillDocId,
        docType   : "skill",
        partyId   : parameters.senderApprover
    ])

    
    // --- UPDATED: Return success with the new ID for the frontend to switch to Update mode ---
    Map result = ServiceUtil.returnSuccess("Data stored successfully")
    result.put("skillDocId", skillDocId)
    return result
}

def updateSkillMatrix() {
    def skillMatrixList = parameters.skillMatrixList
    def headers = skillMatrixList.header
    def skillDocId = headers.skillDocId // Use the ID passed from the frontend

    if (!skillDocId) return "error"

    // 1. Update Header
    GenericValue headerGV = from("SkillMatricHeader").where("skillDocId", skillDocId).queryFirst()
    if (headerGV) {
        headerGV.department = headers.department ?: ""
        headerGV.reviewedOn = headers.review ?: ""
        headerGV.nextReviewOn = headers.nextreview ?: ""
        headerGV.everyQuarter = headers.assement ?: ""
        headerGV.preparedBy = headers.prepare ?: ""
        headerGV.reviewedBy = headers.prepareview ?: ""
        headerGV.approvedBy = headers.approve ?: ""
        headerGV.store() // Use store() to update existing record
    }

    // 2. Refresh Employee Skills
    // Delete existing links and records for this DocId to recreate them updated
    delegator.removeByAnd("SkillMatricDocAndEmployee", [skillDocId: skillDocId])
    
    skillMatrixList.employees.each { emp ->
        def emplId = delegator.getNextSeqId("SkillMatricEmployee")
        
        GenericValue empGV = delegator.makeValue("SkillMatricEmployee", [
            emplId   : emplId,
            empId    : emp.employeeId,
            empName  : emp.employeeName,
            position : emp.designation,
            functionEmp : emp.function,
        ])
        delegator.create(empGV)

        delegator.create(delegator.makeValue("SkillMatricDocAndEmployee", [
            docId      : delegator.getNextSeqId("SkillMatricDocAndEmployee"),
            skillDocId : skillDocId,
            templateId : headers.templateId,
            emplId     : emplId
        ]))

        emp.skills.each { m ->
            delegator.create(delegator.makeValue("EmployeeSkillRecord", [
                skillId      : delegator.getNextSeqId("EmployeeSkillRecord"),
                emplId       : emplId,
                skillTitleId : m.skillTitleId, 
                should       : m.should ?: "0",
                actual       : m.actual ?: "0",
                trainingPlan : m.trainingPlan ?: "0"
            ]))
        }
    }
    return ServiceUtil.returnSuccess("Data updated successfully")
}

String numberToAlpha(int num) {
    String result = ""
    while (num > 0) {
        num--
        int letterCode = ((int) 'A') + (num % 26)
        result = ((char) letterCode).toString() + result
        num = num / 26
    }
    return result
}

templateId=parameters.templateId
if(templateId){
    topics=from("SkillMatricTopic").where('templateId',templateId).queryList()
    logInfo("test" + topics)
    topicDetails=[]
    
    topics.each{topic->
        topicsubDetails=[:]
        subtitle=from('SkillMatricSubTopic').where('skillTitleId',topic.skillTitleId).queryList()
        topicsubDetails.put('Header',topic)
        topicsubDetails.put('SubHeader',subtitle)
        topicDetails.add(topicsubDetails)
    }
    context.templateId=templateId
    context.topicDetails=topicDetails
}

skillDocId=parameters.skillDocId
if(skillDocId){
    skillHeader=from('SkillMatricHeader').where("skillDocId",skillDocId).queryFirst()
    context.header=skillHeader
    skillDocDetails=from("SkillMatricDocAndEmployee").where("skillDocId",skillDocId).queryList()
    skillDoctemp=from("SkillMatricDocAndEmployee").where("skillDocId",skillDocId).queryFirst()
    skillOutDetails=[]
    skillDetails=[:]
    skillDocDetails.each{data ->
        employee=from("SkillMatricEmployee").where("emplId",data.emplId).queryFirst()
        skillDetails.put("employe",employee)
        employeeSkill=from("EmployeeSkillRecord").where("emplId",data.emplId).queryList()
        skillDetails.put("skill",employeeSkill)
        skillOutDetails.add(skillDetails)
    }
    lenghtDetect = 0;
    letter=1;
    context.skillOutDetails=skillOutDetails
    topics=from("SkillMatricTopic").where('templateId',skillDoctemp.templateId).queryList()
    topicDetails=[]
    topics.each{topic->
        topicsubDetails=[:]
        subtitle=from('SkillMatricSubTopic').where('skillTitleId',topic.skillTitleId).queryList()
        topicsubDetails.put('letter',numberToAlpha(letter))
        topicsubDetails.put('Header',topic)
        topicsubDetails.put('SubHeader',subtitle)
        lenghtDetect=lenghtDetect+subtitle.size()
        topicDetails.add(topicsubDetails)
        letter++
    }
    context.topicDetails=topicDetails
    logInfo("lenghtDetect" + lenghtDetect)
    context.pageLayoutWidth=lenghtDetect - 1.7 + "in";
}