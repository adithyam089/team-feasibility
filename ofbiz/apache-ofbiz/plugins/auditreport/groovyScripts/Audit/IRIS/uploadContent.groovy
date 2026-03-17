import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilMisc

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
    def fromEmail = from("SystemProperty")
            .where("systemPropertyId", "mail.smtp.auth.user")
            .queryFirst()

    def sendFromEmail = fromEmail?.systemPropertyValue ?: "noreply@company.com"

    logInfo("From Email: " + sendFromEmail)

    // ---------------- EMAIL CONTEXT ----------------
    Map mailCtx = [
            sendFrom: sendFromEmail,
            sendTo: sendTo,
            subject: "Audit Document Approval",
            bodyScreenUri: "component://AuditReport/widget/AuditReportScreens.xml#defaultEmailTemplate",
            contentType: "text/html",
            userLogin: userLogin,
            bodyParameters: [
                    user: user.partyId,
                    docId: docId,
                    docType: docType
            ]
    ]

    try {

        Map result = dispatcher.runSync("sendMailFromScreen", mailCtx)

        logInfo("Mail Result: " + result)

        if (ServiceUtil.isError(result)) {
            return ServiceUtil.returnError(ServiceUtil.getErrorMessage(result))
        }

    } catch (Exception e) {
        logError("Mail Sending Error: " + e.getMessage())
        return ServiceUtil.returnError(e.getMessage())
    }

    return ServiceUtil.returnSuccess("Email sent successfully")
}