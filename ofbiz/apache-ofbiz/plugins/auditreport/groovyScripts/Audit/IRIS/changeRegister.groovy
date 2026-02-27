import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar
import org.apache.ofbiz.base.util.UtilDateTime


context.userLoginList = from("UserLogin").where('enabled', 'Y').queryList()

def createChangeRegister() {

    List<Map<String, Object>> partiesDetails = parameters.changeRegister

    if (!partiesDetails) {
        logError("No changeRegister data received")
        return
    }

    def last = partiesDetails[-1]
    def docId =delegator.getNextSeqId("ChangeRegister")

    logInfo("Processing Change Register for: " + docId)

    Map<String,Object> newHeader = [
        docId      : docId,
        statusId   : "Send Approval to HOD",
        date       : last.saveDate ?: UtilDateTime.nowTimestamp(),
        prepared   : last.preparer ?: (userLogin?.userLoginId ?: "system"),
        stuatsDoc  :"Open",
        typeHeader : last.type ?: "GENERAL"
    ]

    delegator.create("ChangeRegister", newHeader)
    def genIdApproval = delegator.getNextSeqId("DocumentApprovel")

    Map newApproval = [
        genId       : genIdApproval,
        docId       : docId,
        docType     :"change",
        statusId    : "Send Approval to HOD",
        acknoweldge : last.acknolwedge ?: "N",
        partyId     : last.nextSender ?: ""
    ]
    logInfo("it is created the doument approval flow")
    logInfo("it is created the doument approval flow" + docId)
    delegator.create("DocumentApprovel", newApproval)
    // user=from("UserLogin").where('userLoginId',last.nextSender).queryFirst()
    //     logInfo("tested email" + user)
    //     emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    //     emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    //     def sendTo = emailDetail.infoString
   
    //     if (!sendTo) {
    //         return ServiceUtil.returnError("Email address missing")
    //     }
    //     dispatcher.runAsync("sendEmailNotification", [
    //         userLogin : userLogin,
    //         docId     : docId,
    //         docType   : "Risk",
    //         partyId   : last.nextSender
    //     ])

    (0..<partiesDetails.size()-1).each { i ->

        def parties = partiesDetails[i]

        if (parties instanceof Map) {
            def genId = delegator.getNextSeqId("ChangeMatrixData")
            Map<String, Object> newTable = [
                genId               : genId,
                docId               : docId,
                changeDate          : parties.changeDate ?: UtilDateTime.nowTimestamp(),
                changeMan           : parties.changeMan ?: "",
                changeMachine       : parties.changeMachine ?: "",
                changeMaterial      : parties.changeMaterial ?: "",
                changeMethod        : parties.changeMethod ?: "",
                changeType          : parties.changeType ?: "",
                requestBy           : parties.requestBy ?: "",
                approveBy           : parties.approveBy ?: "",
                custCommunication   : parties.custCommunication ?: "",
                remark              : parties.remark ?: "",
            ]

            delegator.create("ChangeRegisterData", newTable)
        }
    }
}
def updateChangeRegister() {

    logInfo("Update Change Register Service Started")

    List<Map<String, Object>> partiesDetails = parameters.changeRegister
    logInfo("input: " + partiesDetails)

    if (!partiesDetails) {
        logError("No changeRegister data received")
        return
    }

    def last = partiesDetails[-1]
    def docId = String.valueOf(last.docId)

    if (!docId) {
        logError("Missing docId for update")
        return
    }

    // Fetch existing record (same as RiskManagement)
    def changeData = from("ChangeRegisterData")
                        .where("docId", docId)
                        .queryFirst()

    if (!changeData) {
        logError("No existing record found for docId: " + docId)
        return
    }

    def parties = partiesDetails[0]

    // Update fields
    changeData.changeDate        = parties.changeDate ?: UtilDateTime.nowTimestamp()
    changeData.changeMan         = parties.changeMan
    changeData.changeMachine     = parties.changeMachine
    changeData.changeMaterial    = parties.changeMaterial
    changeData.changeMethod      = parties.changeMethod
    changeData.changeType        = parties.changeType
    changeData.requestBy         = parties.requestBy
    changeData.approveBy         = parties.approveBy
    changeData.custCommunication = parties.custCommunication
    changeData.remark            = parties.remark
    changeData.status            =  "Open"

    changeData.store()

    logInfo("output: " + changeData)

    // Audit entry (same as RiskManagement)
    genId = delegator.getNextSeqId("updateDocuments")
    Map<String, Object> newHeader = [
        genId            : genId,
        docId            : docId,
        userLogin        : userLogin,
        dateOfUserChange : UtilDateTime.nowTimestamp()
    ]

    delegator.create("updateDocuments", newHeader)

    return [docId: docId]
}

if (parameters.approver == 'update') {

    def conditions = []

    if (parameters.docId) {
        conditions << EntityCondition.makeCondition(
            "docId", EntityOperator.LIKE, "%" + parameters.docId + "%"
        )
    }

    if (parameters.prepared) {
        conditions << EntityCondition.makeCondition(
            "prepared", EntityOperator.LIKE, "%" + parameters.prepared + "%"
        )
    }

    if (parameters.typer) {
        conditions << EntityCondition.makeCondition(
            "typeHeader", EntityOperator.LIKE, "%" + parameters.typer + "%"
        )
    }

    // DATE FILTER
    if (parameters.date_fld0_value) {
        try {
            def sdf = new SimpleDateFormat("yyyy-MM-dd")
            def utilDate = sdf.parse(parameters.date_fld0_value.trim())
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
            logError("Date parse failed: " + e.message)
        }
    }

    def query = from("ChangeRegister")
    if (conditions) {
        query = query.where(EntityCondition.makeCondition(conditions, EntityOperator.AND))
    }

    context.ramsList = query.queryList()
}






if (parameters.docId && parameters.create) {

    context.userLoginList = from("UserLogin").where('enabled', 'Y').queryList()
    def fematitle = from('ChangeRegister').where('docId', parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle
    context.ramsOutputDetails = from('ChangeRegisterData').where('docId', parameters.docId).queryList()
    context.approvalList = from("DocumentApprovel").where("docId", parameters.docId).queryList()
}
if(parameters.docId && parameters.approved) {
    def fematitle = from('ChangeRegister').where('docId', parameters.docId).queryOne()
    if(!fematitle) return
    context.ramsOutputTitle = fematitle
    stuatsDoc=""
    if(parameters.open && parameters.approved == "ti"){
        fematitle.stuatsDoc="closed"
        stuatsDoc="closed"
        fematitle.store()
    }
    context.date = fematitle?.date
    def documentFlow = from('DocumentApprovel').where('genId', parameters.flowId).queryFirst()
    
    if(parameters.approved == "ti") {  // APPROVE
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
            logInfo("It is working" + status)
            if(status == "Request For Closed"){
                 def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "change"),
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
            
            fematitle.stuatsDoc=status
            fematitle.store()
            if(!parameters.senderApprover){
                
            } else {
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"change",
                levelOfEdit :level,
                docId:parameters.docId,
                statusId     : "Document Send To " + parameters.senderApprover,
                acknoweldge:acknoweldge,
                partyId:parameters.senderApprover,
            ]
            delegator.create("DocumentApprovel",newApproval)
            }
            if(!parameters.role){

            }else{
                Map<String,Object> newDocRole =[
                genId : delegator.getNextSeqId("DocumentRoles"),
                docId:parameters.docId,
                docType   : "change",
                roleType:parameters.role,
                userLogin:parameters.roleName,
            ]
            delegator.create("DocumentRoles",newDocRole)  
            }
        }
    }
    if(parameters.approved == "re"){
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
                docType   : "change",
                roleType:parameters.role,
                userLogin:parameters.roleName,
            ]
            delegator.create("DocumentRoles",newDocRole)  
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
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "change"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved")
    ], EntityOperator.AND)
    approval=from('DocumentApprovel').where(statusCond).queryFirst()
    logInfo("It is working here" + approval)
    context.approval=approval
    approvalList=from('DocumentApprovel').where(["docId":parameters.docId,'docType':"change"]).queryList()
    logInfo("It is working here" + parameters.docId)
    context.approvalList=approvalList
    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
    context.printdoc = fematitle?.date
    context.approvalstate=from('DocumentApprovel').where(statusCloseCond).queryFirst()

    context.closed = fematitle.stuatsDoc
    def roleCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "change"),
    ], EntityOperator.AND)
    context.role=from('DocumentRoles').where(roleCond).queryList()

}
if (parameters.docId && parameters.printdoc) {
    logInfo("Generating report for docId: " + parameters.docId)
    context.docId = parameters.docId

    def fematitle = from('ChangeRegister').where('docId', parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle

    context.ramsOutputDetails = from('ChangeRegisterData').where('docId', parameters.docId).queryList()

    // APPROVAL FLOW
    context.approvalList = from("DocumentApprovel")
        .where([docId: parameters.docId, docType: "change"])
        .queryList()    
    logInfo("Approvals found: " + context.approvalList)

    // CURRENT USER PENDING APPROVAL
    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin?.userLoginId ?: ""),
        shiftCond
    ], EntityOperator.AND)

    context.approval = from('DocumentApprovel').where(statusCond).queryFirst()

    logInfo("Approval found for current user: " + context.approval)

    context.docStatus=fematitle.stuatsDoc 
    partyId=userLogin.partyId
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "change"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    def approvalCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "change"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    // logInfo("tested")
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    logInfo("test"+approvalBox)
    endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
    logInfo("end findeer"+endFinder)
    logInfo("End "+ endFinder)
    closedRequest=null
    if(endFinder){
        closedRequest=endFinder
    }
    logInfo("Tested for the document closed" + userLogin)
    logInfo("Tested for the document closed" + endFinder)
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest
}

if(parameters.list){
    def query = from("ChangeRegister")
    def ramsList = query.queryList()
    outputRiskDatas=[]
    
    ramsList.each{data ->
        outputRiskData=[:]
        riskData=from("ChangeRegisterData").where("docId",data.docId).queryFirst()
        if(riskData){
        outputRiskData.put("changeheader", data)
        outputRiskData.put("changeData", riskData)
        outputRiskDatas.add(outputRiskData)
        }
    }
    logInfo("Risk Data" + outputRiskDatas)
    context.changeRegisterList=outputRiskDatas
}
