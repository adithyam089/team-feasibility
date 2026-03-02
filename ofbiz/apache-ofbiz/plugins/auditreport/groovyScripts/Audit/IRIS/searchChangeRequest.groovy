import org.apache.ofbiz.entity.condition.*
import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar

/* ===========================
   SEARCH / FIND LOGIC
   =========================== */


if (parameters.approver == 'update') {

    def condition = null
    
    if (parameters.changeRequestId || parameters.docNo || parameters.revNo ||
        parameters.department || parameters.changeType || parameters.originator ||
        parameters.finalRevDate) {

        def conditions = []

        if (parameters.revNo) {
            conditions << EntityCondition.makeCondition("revNo",
                    EntityOperator.LIKE, "%" + parameters.revNo + "%")
        }

        if (parameters.department) {
            conditions << EntityCondition.makeCondition("department",
                    EntityOperator.LIKE, "%" + parameters.department + "%")
        }

        if (parameters.changeType) {
            conditions << EntityCondition.makeCondition("changeType",
                    EntityOperator.LIKE, "%" + parameters.changeType + "%")
        }

        if (parameters.changeRequestId) {
            conditions << EntityCondition.makeCondition("changeRequestId",
                    EntityOperator.LIKE, "%" + parameters.changeRequestId + "%")
        }

        if (parameters.originator) {
            conditions << EntityCondition.makeCondition("originator",
                    EntityOperator.LIKE, "%" + parameters.originator + "%")
        }

        if (parameters.finalRevNo) {
            conditions << EntityCondition.makeCondition("finalRevNo",
                    EntityOperator.LIKE, "%" + parameters.finalRevNo + "%")
        }

        if (parameters.finalRevDate) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                sdf.setLenient(false)

                def utilDate = sdf.parse(parameters.finalRevDate.trim())
                def startTimestamp = new Timestamp(utilDate.getTime())

                Calendar cal = Calendar.getInstance()
                cal.setTime(utilDate)
                cal.add(Calendar.DAY_OF_MONTH, 1)
                def endTimestamp = new Timestamp(cal.getTimeInMillis())

                logInfo("CR Search Date Between: ${startTimestamp} AND ${endTimestamp}")

                conditions << EntityCondition.makeCondition([
                        EntityCondition.makeCondition("finalRevDate",
                                EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                        EntityCondition.makeCondition("finalRevDate",
                                EntityOperator.LESS_THAN, endTimestamp)
                ], EntityOperator.AND)

            } catch (Exception e) {
                logError("Date Parse Failed: ${parameters.finalRevDate} => ${e.message}")
            }
        }

        if (conditions) {
            condition = EntityCondition.makeCondition(conditions, EntityOperator.AND)
        }

        def query = from("ChangeRequest")
        if (condition != null) {
            query = query.where(condition)
        }

        def changeRequestList = query.queryList()
        context.changeRequestList = changeRequestList

        logInfo("CR search executed with conditions -> Records: " + changeRequestList.size())
    }
    else {
        def query = from("ChangeRequest")
        def changeRequestList = query.queryList()
        context.changeRequestList = changeRequestList

        logInfo("CR search executed WITHOUT conditions")
    }
}

/* ===========================
   PRINT VIEW LOGIC
   =========================== */

if (parameters.changeRequestId && parameters.printdoc) {

    crTitle = from("ChangeRequest")
            .where("changeRequestId", parameters.changeRequestId)
            .queryOne()

    context.createdDate = crTitle.createdDate
    context.changeRequestTitle = crTitle

    logInfo("CR Print Title Loaded: " + crTitle)

}

/* ===========================
   CREATE / EDIT VIEW LOGIC
   =========================== */

if (parameters.changeRequestId && parameters.create) {

    crTitle = from("ChangeRequest")
            .where("changeRequestId", parameters.changeRequestId)
            .queryOne()

    context.changeRequestTitle = crTitle

    logInfo("CR Edit Loaded Successfully: " + crTitle)
}


def userLogin = context.userLogin
logInfo("user login" + userLogin)
approveButton=null
if(userLogin.userLoginId == "MR@iyappanengg.com"){
    approveButton="true"
}
context.button=approveButton
