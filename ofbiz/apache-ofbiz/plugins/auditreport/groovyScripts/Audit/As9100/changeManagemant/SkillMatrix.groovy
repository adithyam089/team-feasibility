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

import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
def userLogin = context.userLogin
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

    def skillDocId = delegator.getNextSeqId("SkillMatricHeader")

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
            statusId            :"Open",
            everyQuarter         : header.assement,
        ])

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



if (parameters.approver){
    logInfo("Work Inside the Approver " + skillDocId)
    doc=skillDocId
    configDoc=from('SkillMatricHeader').where('skillDocId',doc).queryFirst()
    logInfo("Work Inside the Approver " + configDoc)
    logInfo("Work Inside the Approver " + parameters.open)
    stuatsDoc=""
    if(parameters.viewer){
        Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"skill",
                docId:parameters.docId,
                statusId     : "Send For View",
                partyId:parameters.senderApprover,
            ]
        delegator.create("DocumentApprovel",newApproval)
        //             user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
        // logInfo("tested email" + user)
        // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
        //  if (!emailpurpose) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
        // def sendTo = emailDetail.infoString
    
        // if (!sendTo) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // dispatcher.runAsync("sendEmailNotification", [
        //     userLogin : userLogin,
        //     docId     : parameters.docId,
        //     docType   : "skill",
        //     partyId   : parameters.senderApprover
        // ])
        }
        if(parameters.createApprover){
            logInfo("Work Inside the Approver created")
            Map<String,Object> newApproval =[
            genId : delegator.getNextSeqId("DocumentApprovel"),
            docId:parameters.docId,
            docType:"skill",
            statusId     : "Send to review",
            partyId:parameters.senderApprover,
        ]
        delegator.create("DocumentApprovel",newApproval)
        // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
        // logInfo("tested email" + user)
        // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
        // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
        // def sendTo = emailDetail.infoString
    
        // if (!sendTo) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // delegator.create("DocumentApprovel",newApproval)
        // dispatcher.runAsync("sendEmailNotification", [
        //     userLogin : userLogin,
        //     docId     : parameters.docId,
        //     docType   : "skill",
        //     partyId   : parameters.senderApprover
        // ])
        }
    if(parameters.open && parameters.approved == "ti"){
        configDoc.statusId="closed"
        stuatsDoc="closed"
        configDoc.store()
        logInfo("update the main closed")
    }
    if(parameters.approved == "ti"){
            documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
            logInfo("update the main closed")
            if(documentFlow){
                 level="N"
                if(!parameters.senderApprover){
                    if(!stuatsDoc){
                        status="Approved"
                        level="Y"
                    } else {
                        status="Closed"
                        level="N"
                    }
                } else {
                    if(!parameters.role){
                        status="Request For Clearence"
                        level="Y"
                    } else {
                        status="Document Approved"
                    } 
                }
            if(parameters.closedDoc){
                 def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "skill"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                    EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
                ], EntityOperator.AND)
                endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
                endFinder.levelOfEdit = "N"
                endFinder.store()
                level="Y"
            }
            documentFlow.levelOfEdit = level
            documentFlow.shiftStatusId = status
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()
            logInfo("it is working inside")
           
            if(!parameters.senderApprover){
                
            } else {
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"skill",
                levelOfEdit :level,
                docId:parameters.docId,
                statusId     : "Document Send To " + parameters.senderApprover,
                partyId:parameters.senderApprover,
            ]
            delegator.create("DocumentApprovel",newApproval)
                    // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
                    // logInfo("tested email" + user)
                    // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
                    // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
                    // def sendTo = emailDetail.infoString
                
                    // if (!sendTo) {
                    //     return ServiceUtil.returnError("Email address missing")
                    // }
                    // dispatcher.runAsync("sendEmailNotification", [
                    //     userLogin : userLogin,
                    //     docId     : parameters.docId,
                    //     docType   : "skill",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
            }

        }
        if(parameters.approved == "re"){
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                documentFlow.shiftStatusId="Rejected"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                if(parameters.senderApprover){
                    Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docId:parameters.docId,
                    docType:"skill",
                    statusId     : "Send Back to review",
                    partyId:parameters.senderApprover,
                ]
                    delegator.create("DocumentApprovel",newApproval)
                    // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
                    // logInfo("tested email" + user)
                    // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
                    // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
                    // def sendTo = emailDetail.infoString
                
                    // if (!sendTo) {
                    //     return ServiceUtil.returnError("Email address missing")
                    // }
                    // dispatcher.runAsync("sendEmailNotification", [
                    //     userLogin : userLogin,
                    //     docId     : parameters.docId,
                    //     docType   : "skill",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
                }
        }
        
}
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

    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, skillDocId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "skill"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
    closedRequest=null
    if(endFinder){
        closedRequest=endFinder
    }
     def approvalCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, skillDocId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "skill"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    // logInfo("tested")
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    logInfo("Approve for view box" + approvalBox)
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest
    context.approver=from("DocumentApprovel").where(["docId":skillDocId,"docType":"skill"]).queryList()
    tempformateId=skillDocId
    def completeCondForSendView = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, skillDocId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "skill"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                ], EntityOperator.AND)
    context.docSender=from('DocumentApprovel').where(completeCondForSendView).queryFirst()
    shiftCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
            ], EntityOperator.OR)
    statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, skillDocId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("statusId", EntityOperator.NOT_EQUAL, "Send For View"),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "skill"),
        shiftCond
        ], EntityOperator.AND)
    approvals=from('DocumentApprovel').where(statusCond).queryFirst()
    logInfo("Tested for document approvals" + approvals)
    context.docStatus=skillHeader.statusId
    context.approvals=approvals
    approvalList=from('DocumentApprovel').where(["docId":skillDocId,"docType":"skill"]).queryList()
    context.approvalList=approvalList 
}


