import org.apache.ofbiz.entity.*
import org.apache.ofbiz.service.*
import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.widget.model.ScreenFactory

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
cr.set("docName", parameters.docName)
cr.set("dcaNO", parameters.dcaNo)
cr.set("revDate", parameters.revDate)
cr.set("originator", userLogin.userLoginId)
cr.set("department", parameters.department)
cr.set("changeType", parameters.changeType)
cr.set("changeDescription", parameters.changeDescription)
cr.set("fromRevNo", parameters.fromRevNo)
cr.set("toRevNo", parameters.toRevNo)
cr.set("docStatus", parameters.docStatus)
cr.set("approvalStatus", "PENDING")
cr.set("originatorDate", parameters.originatorDate)
cr.set("statusId", "CR_SUBMITTED")
cr.set("createdDate", UtilDateTime.nowTimestamp())

delegator.create(cr)

// ============================
// SEND EMAIL TO MANAGEMENT & MR WITH PDF ATTACHMENT
// ============================

// FO parameters
def foParams = [
    changeRequestId : changeRequestId,
    printdoc        : "done"
]

def emailBody = """New Change Request Generated.<br><br>
Request No: ${changeRequestId}<br>
Department: ${parameters.department}<br>
Type: ${parameters.changeType}<br>
Doc No: ${parameters.docNo}<br>
Change Description: ${parameters.changeDescription}<br>
Originator: ${userLogin.userLoginId}<br><br>"""

def emailCtx = [
    sendFrom : parameters.emailFrom,
    sendTo   : parameters.emailTo,
    sendCc   : parameters.emailCc,
    subject  : "New Change Request Submitted",
    body     : emailBody,
    bodyParameters     : foParams,
    // PDF attachment settings
    xslfoAttachScreenLocation : "component://AuditReport/widget/IRISReportScreens.xml#printChangeRequest",
    xslfoAttachFormat        : "PDF",
    xslfoAttachFileName      : "ChangeRequest_${changeRequestId}.pdf",
    userLogin : userLogin
]

Map emailResult = [:]

try {
    emailResult = dispatcher.runSync("sendMail", emailCtx)

    // Ensure required OUT parameter 'body' exists to pass OFBiz validation
    if (!emailResult.containsKey("body")) {
        emailResult.body = emailBody
    }

    logInfo("MAIL SENT SUCCESSFULLY for CR: ${changeRequestId}")
} catch (Exception e) {
    logError("Failed to send email with attachment: ${e.message}", e)
    request.setAttribute("emailError", e.message)
}

// Set CR ID for frontend
request.setAttribute("changeRequestId", changeRequestId)

return "success?changeRequestId=" + changeRequestId
