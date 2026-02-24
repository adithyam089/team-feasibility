import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar

import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.security.Security
import org.apache.ofbiz.base.util.UtilDateTime

def userLogin = context.userLogin
context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
if (parameters.docId ) {
         def shiftCond = EntityCondition.makeCondition([
                EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Document Approved By MR")
                ], EntityOperator.OR)
        def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "plan"),
                    EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Document Approved By MR"),
                ], EntityOperator.AND)
                logInfo("tested")
        
        context.docSender=from('DocumentApprovel').where(completeCond).queryFirst()
        if(!context.docSender){
                planCreatr= from("InternalAuditHeader").where(["docId":parameters.docId,preparedBy:userLogin.userLoginId]).queryOne()
                if(planCreatr){
                        context.docSender=planCreatr
                }
        }
}

if (parameters.docId && parameters.printdoc) {
        def fematitle = from("InternalAuditHeader").where("docId", parameters.docId).queryOne()
        if (parameters.senderApprover){
                def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "plan"),
                    EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For View"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, parameters.senderApprover),
                ], EntityOperator.AND)
                docSender=from('DocumentApprovel').where(completeCond).queryFirst()
                if(!docSender){
                        Map<String,Object> newApproval =[
                                genId : delegator.getNextSeqId("DocumentApprovel"),
                                docType:"plan",
                                docId:parameters.docId,
                                statusId     : "Send For View",
                                partyId:parameters.senderApprover,
                        ]
                        delegator.create("DocumentApprovel",newApproval)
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
                                docId     : parameters.docId,
                                docType   : "plan",
                                partyId   : parameters.senderApprover
                        ])
                }
        }
        if(parameters.approved == "ti"){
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
                documentFlow.shiftStatusId="Rejected By MR"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                fematitle.statusId="Rejected By MR"
                fematitle.store()
                }
        }
        def viewCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
            EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "plan"),
            EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For View")
        ], EntityOperator.AND)
        context.listOfView=from('DocumentApprovel').where(viewCond).queryList()
        logInfo("It is working here" + parameters.docId)
        shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)

        statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
        approval=from('DocumentApprovel').where(statusCond).queryFirst()
        logInfo("It is working here" + approval)
                context.approval=approval
        approvalList=from('DocumentApprovel').where("docId",parameters.docId).queryList()
        logInfo("It is working here" + parameters.docId)
                context.approvalList=approvalList
        
        }
        
        def docId = parameters.docId
        def delegator = delegator
        def security = context.security
        
        def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
        ], EntityOperator.OR)
        def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        shiftCond
        ], EntityOperator.AND)
        approval=from('DocumentApprovel').where(statusCond).queryFirst()
        logInfo("It is working here" + approval)
                context.approval=approval
// Fetch departments for this document
        
        def departments = delegator.findByAnd(
                "InternalAuditDepartment",
                [docId: docId],
                null,
                false
        )?.collect { deptGV ->

        def deptMap = [
                departmentId   : deptGV.departmentId,
                departmentName : deptGV.departmentName,
                planned        : [],
                actual         : []
        ]
        monthList=[]
        context.preparedBy = deptGV.preparedBy
        context.reviewBy = deptGV.reviewBy
        context.approveBy = deptGV.approveBy

        /* ----------------------------------
        * Planned (normalize by month)
        
        * ---------------------------------- */
        
        def planList = delegator.findByAnd(
                "InternalAuditPlan",
                [departmentId: deptGV.departmentId],
                ["planMonth"],
                false
        )

        planList?.each { planGV ->
                deptMap.planned << [
                        year        : planGV.planYear,
                        month       : planGV.planMonth,
                        planId      :   planGV.planId,
                        plannedDate : planGV.planDate
                ]       

                if (!monthList.contains(planGV.planMonth)) {
                logInfo("Department Data (Normalized): ${planGV.planMonth}")
                monthList.add(planGV.planMonth)
        }

        }
        logInfo("Department Data (Normalized): ${monthList}")
        context.year = planList?.getAt(0)?.planYear

        /* ----------------------------------
        * Actual (derive month from date)
        * ---------------------------------- */
        def actualList = delegator.findByAnd(
                "InternalAuditActual",
                [departmentId: deptGV.departmentId],
                null,
                false
        )

        actualList?.each { actualGV ->
                if (actualGV.actualDated) {
                Calendar cal = Calendar.getInstance()

                deptMap.actual << [
                        month      : cal.get(Calendar.MONTH) + 1,
                        actualId     :actualGV.actualId,
                        actualDate : actualGV.actualDated
                ]
                }
        }

        logInfo("Department Data (Normalized): ${deptMap}")
        
        return deptMap

        }
        def monthNames = [
        1:'JAN', 2:'FEB', 3:'MAR', 4:'APR',
        5:'MAY', 6:'JUN', 7:'JUL', 8:'AUG',
        9:'SEP', 10:'OCT', 11:'NOV', 12:'DEC'
]

logInfo("Department Data (Normalized): ${monthList}")

def sortedMonthNames = monthList
        .collect { it as Integer } 
        .unique()
        .sort()
        .collect { monthNames[it] }

logInfo("month ${sortedMonthNames}")
context.months=sortedMonthNames
context.docuData=from('InternalAuditHeader').where("docId",docId).queryFirst()
logInfo("intrnal" + context.docuData)
remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, docId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL, null),
        ], EntityOperator.AND)
        context.remark=from('DocumentApprovel').where(remarksCond).queryFirst()
        logInfo("intrnal" + context.remark)
        context.departments = departments
        context.docId = docId
        return ["departments": departments, "docId": docId]




