import org.apache.ofbiz.entity.*
import org.apache.ofbiz.service.*
import org.apache.ofbiz.base.util.*

delegator = request.getAttribute("delegator")
dispatcher = request.getAttribute("dispatcher")
userLogin = request.getSession().getAttribute("userLogin")

// Generate Primary Key
changeRequestId = delegator.getNextSeqId("ChangeRequest")

// Create Record
cr = delegator.makeValue("ChangeRequest")
cr.set("changeRequestId", changeRequestId)
cr.set("docNo", parameters.docNo)
cr.set("revNo", parameters.revNo)
cr.set("revDate", parameters.revDate)
cr.set("originator", userLogin.userLoginId)
cr.set("department", parameters.department)
cr.set("changeType", parameters.changeType)
cr.set("changeDescription", parameters.changeDescription)
cr.set("fromRevNo", parameters.fromRevNo)
cr.set("toRevNo", parameters.toRevNo)
cr.set("approvalStatus", "PENDING")
cr.set("originatorDate", parameters.originatorDate)
cr.set("statusId", "CR_SUBMITTED")
cr.set("createdDate", UtilDateTime.nowTimestamp())

delegator.create(cr)

// ============================
// SEND EMAIL TO MANAGEMENT & MR
// ============================

emailCtx = [
    sendFrom : "balamuruganb0911@gmail.com",
    sendTo   : "bhavanibala227@gmail.com",
    sendCc   : "bhavanibala227@gmail.com",
    subject  : "New Change Request Submitted",
    body    : """New Change Request Generated.<br><br>
                Request No: ${changeRequestId}<br>
                Department: ${parameters.department}<br>
                Type: ${parameters.changeType}<br>
                Doc No: ${parameters.docNo}<br>
                Change Description: ${parameters.changeDescription}<br>
                originator: ${userLogin.userLoginId}
                <br><br>""",
    userLogin : userLogin
    ]

dispatcher.runSync("sendMail", emailCtx)

// Success Message
logInfo("MAIL TRIGGERED FOR CR: " + changeRequestId + " CR-MAIL")
request.setAttribute("changeRequestId", changeRequestId)

return "success?changeRequestId=" + changeRequestId
