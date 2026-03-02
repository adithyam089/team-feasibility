import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.security.Security
import org.apache.ofbiz.base.util.UtilDateTime

def security = context.security
def userLogin = context.userLogin

def UpdateRiskManagement(){
    logInfo("tested one")
    List<Map<String, Object>> partiesDetails = parameters.riskManagement
    logInfo("input" +partiesDetails )
    docId=partiesDetails[-1].docId
    riskData=from("RiskManagementData").where("docId",docId).queryFirst()
    def parties = partiesDetails[0]
                    riskData.controlsMitigation   = parties.controlsAvailable
                    riskData.o2                   = parties.O2
                    riskData.c2                   = parties.C2
                    riskData.rpn2                 = parties.rpn2
                    riskData.riskAcceptability    = parties.riskAcceptance
                    riskData.actionPlan           = parties.actionPlan
                    riskData.responsibility       = parties.responsibility
                    riskData.targetDate           = parties.targetDate
                    riskData.store() 
        logInfo("output"+riskData)
        genId = delegator.getNextSeqId("updateDocuments")
        Map<String,Object> newHeader =[
            genId:genId,
            docId:docId,
            userLogin:userLogin,
            dateOfUserChange:UtilDateTime.nowTimestamp()
        ]
    delegator.create("updateDocuments",newHeader)
        return [docId : docId]
    }

def createRiskManagement(){
    List<Map<String, Object>> partiesDetails = parameters.riskManagement
    def type=partiesDetails[-1].type   
    
    logInfo('Uploaded file found; processing sub-content'+partiesDetails)
    if(type == "As9100"){
    (0..<partiesDetails.size()-1).each{ i ->
        docId = delegator.getNextSeqId("RiskManagementHeader")
        Map<String,Object> newHeader =[
            docId:docId,
            statusId     : "Send Approval to HOD",
            date:partiesDetails[-1].saveDate,
            prepared:userLogin.userLoginId,
            stuatsDoc:"Open",
            typeHeader:partiesDetails[-1].type,
        ]
        delegator.create("RiskManagementHeader",newHeader)
        Map<String,Object> newApproval =[
            genId : delegator.getNextSeqId("DocumentApprovel"),
            docId:docId,
            docType:"Risk",
            statusId     : "Send Approval to HOD",
            acknoweldge:partiesDetails[-1].acknolwedge,
            partyId:partiesDetails[-1].nextSender,
        ]
        delegator.create("DocumentApprovel",newApproval)
        // user=from("UserLogin").where('userLoginId',partiesDetails[-1].nextSender).queryFirst()
        // logInfo("tested email" + user)
        // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
        // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
        // def sendTo = emailDetail.infoString
   
        // if (!sendTo) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // dispatcher.runAsync("sendEmailNotification", [
        //     userLogin : userLogin,
        //     docId     : docId,
        //     docType   : "Risk",
        //     partyId   : partiesDetails[-1].nextSender
        // ])
    
        def parties = partiesDetails[i]
        if (parties != null && parties instanceof Map) {
                            def genId = delegator.getNextSeqId("DesignDatas")
                            Map<String, Object> newTable = [
                        genId                : genId,
                        docId                : docId,
                        serialNo             : parties.serialNo,
                        interestedParties    : parties.interestedParties,
                        riskIdentified       : parties.riskIdentified,
                        consequences         : parties.consequences,
                        opportunities        : parties.opportunities,
                        o1                   : parties.O1,
                        c1                   : parties.C1,
                        rpn1                 : parties.rpn1,
                        controlsMitigation   : parties.controlsAvailable,
                        o2                   : parties.O2,
                        c2                   : parties.C2,
                        rpn2                 : parties.rpn2,
                        riskAcceptability    : parties.riskAcceptance,
                        actionPlan           : parties.actionPlan,
                        responsibility       : parties.responsibility,
                        targetDate           : parties.targetDate
                            ]
                delegator.create("RiskManagementData", newTable)
            }
        }
    }
    else if(type == "CONTROLMATRIX"){
       def docId=partiesDetails[-1].docId
    Map<String,Object> newHeader =[
        docId:partiesDetails[-1].docId,
        revision:partiesDetails[-1].revision,
        date:partiesDetails[-1].saveDate,
        issueNumber:partiesDetails[-1].issue,
        approve:partiesDetails[-1].approver ,
        previewer:partiesDetails[-1].previewer,
        prepared:partiesDetails[-1].preparer,
        typeHeader:partiesDetails[-1].type,
    ]
    delegator.create("ControlMatrix",newHeader)
    (0..<partiesDetails.size()-1).each{ i ->
        def parties = partiesDetails[i]
    if (parties != null && parties instanceof Map) {
                        def genId = delegator.getNextSeqId("ChangeMatrixData")
                        Map<String, Object> newTable = [
                            genId: genId,
                            docId: partiesDetails[-1].docId,
                            changeInitiated: parties.changeInitiated,
                            changeImpact:parties.changeImpact,
                            methodOfInitiation: parties.methodOfInitiation,
                            reviewed: parties.reviewed,
                            approvalAuthority: parties.approvalAuthority,
                            modeCommunication:parties.modeCommunication,
                            actions: parties.actions,
                            implementation: parties.implementation,
                            status: parties.status,
                        ]

                        delegator.create("ChangeMatrixData", newTable)

        }
    } 
    }
    return [docId : docId]
}

// code for display the list of user
if(parameters.createRisk){
    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
}

// view the document code

if (parameters.docId && parameters.printdoc) {
    // view for document
    def fematitle = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle
    stuatsDoc=""
    if(parameters.open && parameters.approved == "ti"){
        fematitle.stuatsDoc="closed"
        stuatsDoc="closed"
        fematitle.store()
    }

    context.date = fematitle?.date
    if(parameters.approved == "ti"){
        documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
        if(documentFlow){
            def acknoweldge = false
            if(parameters.needAck){
                acknoweldge = true
            }
            logInfo("status" + parameters.status)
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
                    status="Request For Closed"
                    level="Y"
                } else {
                    status="Approved By " + parameters.role
                } 
            }
            if(status == "Request For Closed"){
                 def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "Risk"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                    EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
                ], EntityOperator.AND)
                logInfo("tested")
                endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
                endFinder.levelOfEdit = "N"
                endFinder.store()
            }
            documentFlow.levelOfEdit = level
            documentFlow.shiftStatusId = status
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()
            
            fematitle.statusId=status
            fematitle.store()
            if(!parameters.senderApprover){
                
            } else {
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"Risk",
                levelOfEdit :level,
                docId:parameters.docId,
                statusId     : "Document Send To " + parameters.senderApprover,
                acknoweldge:acknoweldge,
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
            //     docType   : "Risk",
            //     partyId   : parameters.senderApprover
            // ])
            }
            if(!parameters.role){

            }else{
                Map<String,Object> newDocRole =[
                genId : delegator.getNextSeqId("DocumentRoles"),
                docId:parameters.docId,
                docType   : "risk",
                roleType:parameters.role,
                userLogin:parameters.roleName,
            ]
            delegator.create("DocumentRoles",newDocRole)  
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
            fematitle.statusId="Rejected"
            fematitle.store()
            if(parameters.senderApprover){
            Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"Risk",
                levelOfEdit :"N",
                docId:parameters.docId,
                statusId     : "Document is Rejected and Send To " + parameters.senderApprover,
                partyId:parameters.senderApprover]
                 delegator.create("DocumentApprovel",newApproval)
            }
        }
        Map<String,Object> newDocRole =[
                genId : delegator.getNextSeqId("DocumentRoles"),
                docId:parameters.docId,
                docType   : "risk",
                roleType:parameters.role,
                userLogin:parameters.roleName,
            ]
            delegator.create("DocumentRoles",newDocRole)  
    }
    def femaDetail = from("RiskManagementData").where("docId", parameters.docId).queryList()

    context.ramsOutputDetails = femaDetail.collect { record ->
        return [
            serialNo: record.serialNo,
            interestedParties: record.interestedParties,
            riskIdentified: record.riskIdentified,
            consequences: record.consequences,
            opportunities: record.opportunities,
            O1: record.o1, // O1
            C1: record.c1, // C1
            rpn1: record.rpn1,
            controlsMitigation: record.controlsMitigation,
            O2: record.o2, // O2
            C2: record.c2, // C2
            rpn2: record.rpn2,
            riskAcceptability: record.riskAcceptability,
            actionPlan: record.actionPlan,
            responsibility: record.responsibility,
            targetDate: record.targetDate
        ]
    }
    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
    ], EntityOperator.AND)
    def statusCloseCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "Risk"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved")
    ], EntityOperator.AND)
    approval=from('DocumentApprovel').where(statusCond).queryFirst()
    context.approval=approval
    approvalList=from('DocumentApprovel').where(["docId":parameters.docId,"docType":"Risk"]).queryList()
    context.approvalList=approvalList
    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
    context.printdoc = fematitle?.date
    context.approvalstate=from('DocumentApprovel').where(statusCloseCond).queryFirst()

    context.closed = fematitle.stuatsDoc
    def roleCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "risk")
    ], EntityOperator.AND)
    context.role=from('DocumentRoles').where(roleCond).queryList()
      output = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
   
    context.docStatus=output.stuatsDoc 
    partyId=userLogin.partyId
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "Risk"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    def approvalCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "Risk"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    // logInfo("tested")
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    logInfo("test"+approvalBox)

    endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
    logInfo("End "+ endFinder)
    closedRequest=null
    if(endFinder){
        closedRequest=endFinder
    }
    logInfo("Tested for the document closed" + userLogin.userLoginId)
    logInfo("Tested for the document closed" + userLogin)
    logInfo("Tested for the document closed" + endFinder)
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest
}

// code for view 
if (parameters.docId && parameters.create) {
    def fematitle = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
    def femaDetail = from("RiskManagementData").where("docId", parameters.docId).queryList()

    context.ramsOutputTitle = fematitle
    context.ramsOutputDetails = femaDetail
}
// code for pdf

// --- FOR TURTLE DIAGRAM ---
if (parameters.docId && parameters.turtle) {
    def fematitle = from("RiskHeader").where("docId", parameters.docId).queryOne()
    def femaDetail = from("TurtleData").where("docId", parameters.docId).queryList()

    context.ramsOutputTitle = fematitle
    context.ramsOutputDetails = femaDetail
    context.date = fematitle?.date
    context.printdoc = fematitle?.date

    logInfo("Turtle data loaded for docId: ${parameters.docId}")
}

if(parameters.list){
    def query = from("RiskManagementHeader")
    def ramsList = query.queryList()
    outputRiskDatas=[]
    
    ramsList.each{data ->
        outputRiskData=[:]
        riskData=from("RiskManagementData").where("docId",data.docId).queryFirst()
        
        outputRiskData.put("riskheader", data)
        outputRiskData.put("riskData", riskData)
        outputRiskDatas.add(outputRiskData)
    }
    logInfo("Risk Data" + outputRiskDatas)
    context.ramsOutputDetails=outputRiskDatas
}

// if (parameters.docId && parameters.workflowStepId) {
//     def fematitle = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
//     context.ramsOutputTitle = fematitle
//     context.date = fematitle?.date
//     def femaDetail = from("RiskManagementData").where("docId", parameters.docId).queryList()
//     context.ramsOutputDetails = femaDetail.collect { record ->
//         return [
//             serialNo: record.serialNo,
//             interestedParties: record.interestedParties,
//             riskIdentified: record.riskIdentified,
//             consequences: record.consequences,
//             opportunities: record.opportunities,
//             O1: record.o1, // O1
//             C1: record.c1, // C1
//             rpn1: record.rpn1,
//             controlsMitigation: record.controlsMitigation,
//             O2: record.o2, // O2
//             C2: record.c2, // C2
//             rpn2: record.rpn2,
//             riskAcceptability: record.riskAcceptability,
//             actionPlan: record.actionPlan,
//             responsibility: record.responsibility,
//             targetDate: record.targetDate
//         ]
//     }
    
//     context.step = from("AsWorkflowStep")
//         .where("workflowStepId", parameters.workflowStepId)
//         .queryOne()
// }
// --- FOR APPROVE ---
// if (context.approveDoc) {

//     def partyId = userLogin?.partyId
//     if (!partyId) {
//         logError("No logged-in user")
//         return
//     }

//     def userRoles = delegator.findList(
//         "PartyRole",
//         EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, partyId),
//         null,
//         null,
//         null,
//         false
//     )*.roleTypeId

//     logInfo("Logged-in user roles: ${userRoles}")

//     if (!userRoles) {
//         context.approvalTasks = []
//         return
//     }

//     def pendingSteps = delegator.findList(
//         "AsWorkflowStep",
//         EntityCondition.makeCondition("stepStatus", EntityOperator.EQUALS, "PENDING"),
//         null,
//         ["stepSeqId"],
//         null,
//         false
//     )

//     def approvalTasks = []

//     pendingSteps.each { step ->

//     if (!userRoles.contains(step.roleTypeId)) {
//         return
//     }

//     def instance = delegator.findOne(
//         "AsWorkflowInstance",
//         [workflowInstanceId: step.workflowInstanceId],
//         false
//     )

//     if (!instance) return

//     approvalTasks << [
//         workflowStepId: step.workflowStepId,
//         documentId: instance.documentId,
//         documentVersionId: instance.documentVersionId,
//         stepTypeId: step.roleTypeId,
//         createdStamp: instance.createdDate,
//         statusId: instance.statusId
//     ]
//     }

//     context.approvalTasks = approvalTasks 
//     logInfo("Approve data loaded: ${approvalTasks}")
// }

// def submitRiskForApproval() {

//     logInfo("Submitting Risk Management Document for Approval: docId=${parameters.docId}, revision=${parameters.revision}")
//     def header = delegator.findOne(
//         "RiskManagementHeader",
//         [docId: parameters.docId, revision: parameters.revision],
//         false
//     )

//     header.set("statusId", "UNDER_REVIEW")
//     delegator.store(header)

//     dispatcher.runSync("startApprovalWorkflow", [
//         documentId        : header.docId,
//         documentVersionId: header.revision.toString(),
//         docCategoryId    : "RISK_ASSESSMENT",
//         userLogin        : userLogin
//     ])

//     return success()
// }

//code for search
// if (parameters.approver == 'update') {
//     if (parameters.docId || parameters.revision || parameters.approve || parameters.incharge || 
//         parameters.date_fld0_value || parameters.prepared || parameters.typer || parameters.hod) {

//         def conditions = []

//         if (parameters.revision) {
//             conditions << EntityCondition.makeCondition("revision", EntityOperator.LIKE, "%" + parameters.revision + "%")
//         }
//         if (parameters.approve) {
//             conditions << EntityCondition.makeCondition("approve", EntityOperator.LIKE, "%" + parameters.approve + "%")
//         }
//         if (parameters.incharge) {
//             conditions << EntityCondition.makeCondition("incharge", EntityOperator.LIKE, "%" + parameters.incharge + "%")
//         }
//         if (parameters.docId) {
//             conditions << EntityCondition.makeCondition("docId", EntityOperator.LIKE, "%" + parameters.docId + "%")
//         }
//         if (parameters.prepared) {
//             conditions << EntityCondition.makeCondition("prepared", EntityOperator.LIKE, "%" + parameters.prepared + "%")
//         }
//         if (parameters.typer) {
//             conditions << EntityCondition.makeCondition("typeHeader", EntityOperator.LIKE, "%" + parameters.typer + "%")
//         }
//         if (parameters.hod) {
//             conditions << EntityCondition.makeCondition("hod", EntityOperator.LIKE, "%" + parameters.hod + "%")
//         }        

//         // --- DATE FILTER ---
//         if (parameters.date_fld0_value) {
//             try {
//                 def sdf = new SimpleDateFormat("yyyy-MM-dd")
//                 sdf.setLenient(false)
//                 def utilDate = sdf.parse(parameters.date_fld0_value.trim())
//                 def startTimestamp = new Timestamp(utilDate.getTime())

//                 Calendar cal = Calendar.getInstance()
//                 cal.setTime(utilDate)
//                 cal.add(Calendar.DAY_OF_MONTH, 1)
//                 def endTimestamp = new Timestamp(cal.getTimeInMillis())

//                 logInfo("Searching between: ${startTimestamp} and ${endTimestamp}")

//                 conditions << EntityCondition.makeCondition([
//                     EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
//                     EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.LESS_THAN, endTimestamp)
//                 ], EntityOperator.AND)
//             } catch (Exception e) {
//                 logError("Failed to parse date_fld0_value: ${parameters.date_fld0_value}, Error: ${e.message}")
//             }
//         }

//         def condition = null
//         if (conditions) {
//             condition = EntityCondition.makeCondition(conditions, EntityOperator.AND)
//         }

//         def query = from("RiskManagementHeader")
//         if (condition != null) {
//             query = query.where(condition)
//         }

//         def ramsList = query.queryList()
//         context.ramsList = ramsList
//         logInfo("Filtered RiskManagementHeader records found: ${ramsList?.size()}")
//     } else {
//         def query = from("RiskManagementHeader")
//         def ramsList = query.queryList()
//         context.ramsList = ramsList
//         logInfo("No filter applied. Loaded all RiskManagementHeader records.")
//     }
// }