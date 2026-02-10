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
        logInfo("It is working here" + approval)
        context.approval=approval
if (parameters.docId && parameters.schedule) {
        logInfo("It is working here" + parameters.docId)
        def fematitle = from("InternalAuditScheduleHeader").where("docId", parameters.docId).queryOne()
        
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


