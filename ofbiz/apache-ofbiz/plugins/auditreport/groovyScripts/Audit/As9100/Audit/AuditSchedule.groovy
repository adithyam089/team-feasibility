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
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Document Approved By MR"),
    ], EntityOperator.AND)
    context.docSender=from('DocumentApprovel').where(completeCond).queryFirst()
        if(!context.docSender){
                planCreatr= from("InternalAuditHeader").where(["docId":parameters.docId,preparedBy:userLogin.userLoginId]).queryOne()
                if(planCreatr){
                        context.docSender=planCreatr
                }
        }
}

def viewCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
            EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
            EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For View")
        ], EntityOperator.AND)
        context.listOfView=from('DocumentApprovel').where(viewCond).queryList()
        def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)
        def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
        approval=from('DocumentApprovel').where(statusCond).queryFirst()
        logInfo("It  working here" + approval)
        context.approval=approval
if (parameters.docId && parameters.schedule) {
        logInfo("It is here working Audit schedule" + parameters.docId)
        def fematitle = from("InternalAuditScheduleHeader").where("docId", parameters.docId).queryOne()
        if (parameters.senderApprover){
                def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
                    EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For View"),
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
                }
        }
        if(parameters.approved == "ti"){
                logInfo("It is working capprove condition" + parameters.flowId)
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                documentFlow.shiftStatusId="Document Approved By MR"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                fematitle.statusId="Document Approved By MR"
                fematitle.approveBy="MR"
                fematitle.store()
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
        }
        
        logInfo("It is working here" + parameters.docId)
        shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)

        statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "schedule"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
        approval=from('DocumentApprovel').where(statusCond).queryFirst()
        logInfo("It is working here" + approval)
        remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL, null),
        ], EntityOperator.AND)
        context.remark=from('DocumentApprovel').where(remarksCond).queryFirst()
                context.approval=approval
        approvalList=from('DocumentApprovel').where("docId",parameters.docId).queryList()
        logInfo("It is working here" + parameters.docId)
                context.approvalList=approvalList
        
        }


