
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilMisc
import java.math.BigDecimal
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import org.apache.ofbiz.service.ServiceUtil
import java.text.SimpleDateFormat
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
if(parameters.preFeasibilityId){
context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
def userLogin = context.userLogin
status=feasibility.stuatsDoc
logInfo('test' + status)
context.docStatus=status

if (parameters.approver){
    logInfo("Work Inside the Approver " +parameters.preFeasibilityId)
    doc=parameters.preFeasibilityId
    configDoc=from('PreFeasibilityHeader').where('preFeasibilityId',doc).queryFirst()
    logInfo("Work Inside the Approver " + configDoc)
    logInfo("Work Inside the Approver " + parameters.open)
    stuatsDoc=""
        if(parameters.createApprover){
                logInfo("Work Inside the Approver created")
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docId:parameters.preFeasibilityId,
                docType:"preFeasibility",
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
                //     docType   : "config",
                //     partyId   : parameters.senderApprover
                // ])
            }
    if(parameters.open && parameters.approved == "ti"){
        configDoc.statusDoc="closed"
        stuatsDoc="closed"
        configDoc.store()
        logInfo("update the main closed")
    }
    if(parameters.approved == "ti"){
            if(!parameters.role){

            }else{
                Map<String,Object> newDocRole =[
                genId : delegator.getNextSeqId("DocumentRoles"),
                docId:parameters.preFeasibilityId,
                docType   : "preFeasibility",
                roleType:parameters.role,
                userLogin:parameters.roleName,
            ]
            delegator.create("DocumentRoles",newDocRole)  
            }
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
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.preFeasibilityId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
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
           
            if(parameters.senderApprover){
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"preFeasibility",
                levelOfEdit :level,
                docId:parameters.preFeasibilityId,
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
                    //     docType   : "config",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
                if(!parameters.role){

                }else{
                    Map<String,Object> newDocRole =[
                    genId : delegator.getNextSeqId("DocumentRoles"),
                    docId:parameters.preFeasibilityId,
                    docType   : "preFeasibility",
                    roleType:parameters.role,
                    userLogin:parameters.roleName,
                ]
                delegator.create("DocumentRoles",newDocRole)  
                }
            }

        }
        if(parameters.approved == "re"){
                if(!parameters.role){

                }else{
                    Map<String,Object> newDocRole =[
                    genId : delegator.getNextSeqId("DocumentRoles"),
                    docId:parameters.preFeasibilityId,
                    docType   : "preFeasibility",
                    roleType:parameters.role,
                    userLogin:parameters.roleName,
                ]
                delegator.create("DocumentRoles",newDocRole)  
                }
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                documentFlow.shiftStatusId="Rejected"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                if(parameters.senderApprover){
                    Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docId:parameters.preFeasibilityId,
                    docType:"preFeasibility",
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
                    //     docType   : "config",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
                }
        }
        
}

    def tempformateId=feasibility.preFeasibilityId
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, feasibility.preFeasibilityId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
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
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, feasibility.preFeasibilityId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    // logInfo("tested")
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    logInfo("Approve for view box" + approvalBox)
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest
    context.approver=from("DocumentApprovel").where(["docId":tempformateId,"docType":"preFeasibility"]).queryList()
    def cleanValue = tempformateId?.toString()?.trim()
    cleanValue = cleanValue?.contains("_R")
        ? cleanValue.substring(0, cleanValue.indexOf("_R"))
        : cleanValue    
    def formateId = cleanValue
    context.genId=parameters.genId}
if(parameters.preFeasibilityId){
    tempformateId=parameters.preFeasibilityId
    logInfo("tested id" + tempformateId)
    shiftCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
            ], EntityOperator.OR)
    statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, tempformateId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("statusId", EntityOperator.NOT_EQUAL, "Send For View"),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
        shiftCond
        ], EntityOperator.AND)
    approvals=from('DocumentApprovel').where(statusCond).queryFirst()
    logInfo('test' +approvals )
    context.approvals=approvals
    approvalList=from('DocumentApprovel').where(["docId":parameters.preFeasibilityId,"docType":"cpreFeasibilityonfig"]).queryList()
    context.approvalList=approvalList 
    def roleCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.preFeasibilityId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility")
    ], EntityOperator.AND)
    context.role=from('DocumentRoles').where(roleCond).queryList()
}

def pointsList = EntityQuery.use(delegator)
        .from("PreFeasibilityAddPoints")
        .queryList()

context.points=pointsList
if(parameters.preFeasibilityId){
       def feasibilityFooter = EntityQuery.use(delegator)
       .where("preFeasibilityId",parameters.preFeasibilityId)
        .from("PreFeasibilityFooter")
        .queryFirst() 
        context.feasibilityFooter=feasibilityFooter
        
BigDecimal totalRpn = BigDecimal.ZERO

context.pointsList.each { data ->
    if (data.rpn) {
        totalRpn = totalRpn.add(data.rpn as BigDecimal)
    }
}
logInfo("point" + totalRpn)
context.totalRpn = totalRpn
}


if(parameters.productId){
    context.productId=parameters.productId
    context.custRequestId=parameters.custRequestId
    context.partyId=parameters.partyId
    context.productName=from('Product').where('productId',parameters.productId).queryFirst()
}