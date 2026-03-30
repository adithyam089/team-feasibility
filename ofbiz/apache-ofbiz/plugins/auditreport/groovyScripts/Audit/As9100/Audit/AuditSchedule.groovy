import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar

import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.security.Security
import org.apache.ofbiz.base.util.UtilDateTime

def docId = parameters.docId
def delegator = delegator
def security = context.security
def userLogin = context.userLogin
context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
if (parameters.docId ) {
    
        planCreatr= from("InternalAuditScheduleHeader").where(["docId":parameters.docId,"stautsId":"Closed"]).queryOne()
        if(planCreatr){
            context.docSender=planCreatr
        }
        context.sender=from('DocumentRoles').where(["docId":parameters.docId,"docType":"schedule"])
    
}



if (parameters.docId && parameters.schedule) {
    logInfo("It is here working Audit schedule" + parameters.docId)
    def fematitle = from("InternalAuditScheduleHeader").where("docId", parameters.docId).queryOne()
    if (parameters.senderApprover){
        def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, parameters.senderApprover),
                ], EntityOperator.AND)
        docSender=from('DocumentApprovel').where(completeCond).queryFirst()
        if(!docSender){
            Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docType:"schedule",
                    docId:parameters.docId,
                    statusId     : "Send For View",
                    partyId:parameters.senderApprover,
                ]
            delegator.create("DocumentApprovel",newApproval)
            //  user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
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
            //     docType   : "schedule",
            //     partyId   : parameters.senderApprover
            // ])
        }
    }
        if(parameters.approved == "ti"){
            logInfo("It is working capprove condition" + parameters.flowId)
            documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
            if(documentFlow){
                documentFlow.shiftStatusId="Document Send"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                fematitle.statusId="Document  Approved"
                fematitle.store()
            }
            if(!parameters.senderApprover){
                fematitle.statusId="Closed"
                fematitle.store()
            } else {
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"schedule",
                docId:parameters.docId,
                statusId     : "Document Send To " + parameters.senderApprover,
                partyId:parameters.senderApprover,
            ]
            delegator.create("DocumentApprovel",newApproval)
            if(!parameters.role){

            }else{
                Map<String,Object> newDocRole =[
                genId : delegator.getNextSeqId("DocumentRoles"),
                docId:parameters.docId,
                docType   : "schedule",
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
                }
                 if(!parameters.senderApprover){
                } else {
                    Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docType:"schedule",
                    docId:parameters.docId,
                    statusId     : "Document Send To " + parameters.senderApprover,
                    partyId:parameters.senderApprover,
                ]
                delegator.create("DocumentApprovel",newApproval)
                }
        }
        
        logInfo("It is working here" + parameters.docId)
        
        remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL, null),
        ], EntityOperator.AND)
        context.remark=from('DocumentApprovel').where(remarksCond).queryFirst()
        }
logInfo("it is working here")
approvalList=from('DocumentApprovel').where(["docId":parameters.docId,"docType":"schedule"]).queryList()
    context.approvalList=approvalList
def viewCond = EntityCondition.makeCondition([
    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
    EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For View")]
    , EntityOperator.AND)
context.listOfView=from('DocumentApprovel').where(viewCond).queryList()
def shiftCond = EntityCondition.makeCondition([
                EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
                EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
                ], EntityOperator.OR)
def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
        EntityCondition.makeCondition("statusId", EntityOperator.NOT_EQUAL, "Send For View"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond], EntityOperator.AND)
approval=from('DocumentApprovel').where(statusCond).queryFirst()
logInfo("It  working here" + approval)
 def roleCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule")
    ], EntityOperator.AND)
    context.role=from('DocumentRoles').where(roleCond).queryList()
context.approval=approval


