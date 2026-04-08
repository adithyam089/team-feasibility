import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilMisc
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
def uploadDoumnents() {
    documentDetails=parameters.documentDetails
    if (documentDetails?.file?.base64) {
        byte[] fileBytes = Base64.decoder.decode(documentDetails.file.base64)
        genId=delegator.getNextSeqId("ConfigAuditDoc")
        delegator.create("ConfigAuditDoc", [
            docId    :genId,
            genId       :documentDetails.genId,
            genIdNew:documentDetails.docId,
            docUploadType:    "config",
            docType:documentDetails.genId,
            fileName : documentDetails.file.name,
            additionalDetail:documentDetails.feedback,
            fileData : fileBytes
        ])
    }
}
def sendNotification() {

    def dispatcher = dctx.dispatcher
    def delegator = dctx.delegator
    def userLogin = context.userLogin

    def partyId = context.partyId
    def docType = context.docType
    def docId   = context.docId

    // ---------------- USER ----------------
    def user = from("UserLogin")
            .where("userLoginId", partyId)
            .queryFirst()

    if (!user) {
        return ServiceUtil.returnError("User not found")
    }

    logInfo("User Found: " + user)

    // ---------------- EMAIL PURPOSE ----------------
    def emailpurpose = from("PartyContactMechPurpose")
            .where([
                    partyId: user.partyId,
                    contactMechPurposeTypeId: "PRIMARY_EMAIL"
            ])
            .queryFirst()

    if (!emailpurpose) {
        return ServiceUtil.returnError("Primary email not configured for user")
    }

    // ---------------- EMAIL DETAIL ----------------
    def emailDetail = from("PartyAndContactMech")
            .where("contactMechId", emailpurpose.contactMechId)
            .queryFirst()

    if (!emailDetail) {
        return ServiceUtil.returnError("Email contact mechanism not found")
    }

    def sendTo = emailDetail.infoString

    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }

    logInfo("SendTo Email: " + sendTo)

    // ---------------- FROM EMAIL ----------------
    def fromEmailProp = from('SystemProperty')
        .where('systemPropertyId', 'mail.smtp.auth.user').queryFirst()
        logInfo("tested from upload" + fromEmailProp)
    def sendFrom = fromEmailProp?.systemPropertyValue

    // ---------------- EMAIL CONTEXT ----------------
  
    Map<String, Object> bodyParameters = [
        docId     : docId,
        docType   : docType,
        user   : user.partyId,
        userLogin : userLogin,
        locale    : context.locale,
    ]
    Map<String, Object> sendMap = [:]
    sendMap.put("bodyScreenUri",
        "component://AuditReport/widget/AuditReportScreens.xml#defaultEmailTemplate")
    sendMap.put("bodyParameters", bodyParameters)
    sendMap.put("userLogin",      userLogin)
    sendMap.put("subject",        "Audit Document Approval")
    sendMap.put("sendFrom",       sendFrom)
    sendMap.put("sendTo",         sendTo)
    sendMap.put("sendCc",         null)
    sendMap.put("sendBcc",        null)
    sendMap.put("contentType",    null)
    logInfo("tested" + sendFrom)
    // ---------- SEND EMAIL ----------
    try {
        Map<String, Object> sendResp = dispatcher.runSync("sendMailFromScreen", sendMap)
        logInfo("Mail Result: " + sendResp)

        if (ServiceUtil.isError(sendResp)) {
            return ServiceUtil.returnError(ServiceUtil.getErrorMessage(sendResp))
        }

        return ServiceUtil.returnSuccess("Email with PDF sent successfully to: " + sendTo)

    } catch (Exception e) {
        logError("Failed to send email: " + e.getMessage())
        return ServiceUtil.returnError(e.getMessage())
    }

    return ServiceUtil.returnSuccess("Email sent successfully")
}

def sendDocumentNotification() {
def partyId  = context.partyId
def docType  = context.docType
def docId    = context.docId

// ---------- FETCH USER ----------
def user = from("UserLogin").where('userLoginId', partyId).queryFirst()
if (!user) {
    return ServiceUtil.returnError("User not found: " + partyId)
}
logInfo("Sending document notification to: " + user)

// ---------- FETCH EMAIL ----------
def emailPurpose = from("PartyContactMechPurpose").where([
    'partyId'                : user.partyId,
    contactMechPurposeTypeId : "PRIMARY_EMAIL"
]).queryFirst()

def emailDetail = from("PartyAndContactMech")
    .where('contactMechId', emailPurpose.contactMechId).queryFirst()

def sendTo = emailDetail?.infoString
if (!sendTo) {
    return ServiceUtil.returnError("Email address missing for user: " + partyId)
}

// ---------- FETCH FROM EMAIL ----------
def fromEmailProp = from('SystemProperty')
    .where('systemPropertyId', 'mail.smtp.auth.user').queryFirst()
    logInfo("tested from upload" + fromEmailProp)
def sendFrom = fromEmailProp?.systemPropertyValue
logInfo("tested email" + sendFrom)
// ---------- BUILD BODY PARAMETERS ----------
// These are passed into both the email body screen and the .fo.ftl screen
Map<String, Object> bodyParameters = [
    docId     : docId,
    docType   : docType,
    partyId   : user.partyId,
    userLogin : userLogin,
    locale    : context.locale,
]
def viewCond = EntityCondition.makeCondition([
                EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                EntityCondition.makeCondition("docType", EntityOperator.EQUALS, docType),
                EntityCondition.makeCondition("statusId", EntityOperator.EQUALS, "Send For Email"),
                EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, partyId)]
                , EntityOperator.AND)
listOfView=from('DocumentApprovel').where(viewCond).queryFirst()
logInfo("Tested for "+listOfView)
if(listOfView){
    return
}
delegator.create("DocumentApprovel", [
            genId    : delegator.getNextSeqId("DocumentApprovel"),
            docType  : docType,
            docId    : docId,
            statusId : "Send For Email",
            partyId  : partyId,
        ])
Map<String, Object> sendMap = [:]
if(docType == "plan"){
sendMap.put("bodyScreenUri",
    "component://AuditReport/widget/AuditReportScreens.xml#auditPlanEmailTemplate")

sendMap.put("subject",        "Audit Plan Document - " + docId)
sendMap.put("xslfoAttachScreenLocation",
    "component://AuditReport/widget/AuditReportScreens.xml#AuditPlanReport")
} else {
    sendMap.put("bodyScreenUri",
    "component://AuditReport/widget/AuditReportScreens.xml#auditScheduleEmailTemplate")

    sendMap.put("xslfoAttachScreenLocation",
        "component://AuditReport/widget/AuditReportScreens.xml#AuditScheduleReport")
        sendMap.put("subject",        "Audit Schedule Document - " + docId)
}


sendMap.put("bodyParameters", bodyParameters)
sendMap.put("userLogin",      userLogin)

sendMap.put("sendFrom",       sendFrom)
sendMap.put("sendTo",         sendTo)
sendMap.put("sendCc",         null)
sendMap.put("sendBcc",        null)
sendMap.put("contentType",    null)

// ---------- SEND EMAIL ----------
try {
    Map<String, Object> sendResp = dispatcher.runSync("sendMailFromScreen", sendMap)
    logInfo("Mail Result: " + sendResp)

    if (ServiceUtil.isError(sendResp)) {
        return ServiceUtil.returnError(ServiceUtil.getErrorMessage(sendResp))
    }

    return ServiceUtil.returnSuccess("Email with PDF sent successfully to: " + sendTo)

} catch (Exception e) {
    logError("Failed to send email: " + e.getMessage())
    return ServiceUtil.returnError(e.getMessage())
}
}