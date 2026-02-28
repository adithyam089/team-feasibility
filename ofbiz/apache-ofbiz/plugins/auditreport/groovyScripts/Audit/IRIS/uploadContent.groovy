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
    user=from("UserLogin").where('userLoginId',partyId).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    logInfo("tested"  +emailDetail)
    def sendTo = emailDetail.infoString
   context.docId=docId
   context.docType=docType
   context.user=user.partyId
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }

    // -------- EMAIL BODY ----------
    String body = """
        <h3>Config Management - Audit Notification</h3>

        <p>Hello <b>${user.partyId}</b>,</p>

        <p>A document from <b>Config Management</b> has been uploaded successfully.</p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <td><b>Document Number</b></td>
                <td>${docId}</td>
            </tr>
            <tr>
                <td><b>Status</b></td>
                <td>Waiting for Approval</td>
            </tr>
        </table>

        <br/>

        <p>Please review the document in Audit Management System.</p>

        <br/>
        Regards,<br/>
        <b>Iso Team</b>
    """
 fromEmail=from('SystemProperty').where('systemPropertyId','mail.smtp.auth.user').queryFirst()
    logInfo("tested Email" + fromEmail.systemPropertyValue)
    Map mailCtx = [
            sendFrom   : fromEmail.systemPropertyValue,
            sendTo     : sendTo,
            subject    : "Audit Document Approval",
            bodyScreenUri:"component://AuditReport/widget/AuditReportScreens.xml#defaultEmailTemplate",
            contentType: "text/html",
            userLogin  : userLogin,
            bodyParameters : [
            user  : user.partyId,
            docId : docId,
            docType : docType
        ]
    ]

    try {
        Map result = dispatcher.runSync("sendMailFromScreen", mailCtx)

        logInfo("Mail Result: " + result)

        if (ServiceUtil.isError(result)) {
            return ServiceUtil.returnError(ServiceUtil.getErrorMessage(result))
        }

    } catch (Exception e) {
        return ServiceUtil.returnError(e.getMessage())
    }

    return ServiceUtil.returnSuccess("Email sent successfully")
}