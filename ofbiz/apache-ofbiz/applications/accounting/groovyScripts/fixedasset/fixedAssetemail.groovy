import java.util.Date
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.service.ServiceUtil

logInfo('Auto maintenance email script started')

try {
    String fixedAssetId = context.fixedAssetId
    def asset = from('FixedAsset').where('fixedAssetId', fixedAssetId).queryFirst()

    if (!asset || !asset.get("dateNextService")) {
        return error("Next Service Date not found for asset: ${fixedAssetId}")
    }

    logInfo('Asset found, calculating remaining days')
    Date today = UtilDateTime.nowDate()
    Date maintenanceDate = asset.get("dateNextService")

    long millisDiff = maintenanceDate.getTime() - today.getTime()
    long daysRemaining = millisDiff / (1000 * 60 * 60 * 24)

    // Trigger notifications
    if (daysRemaining == 14) {
        sendNotify("Maintenance Reminder: 2 Weeks Left", fixedAssetId, "Maintenance for asset ${fixedAssetId} is due on ${maintenanceDate}.")
        logInfo('2 weeks reminder sent')
    } else if (daysRemaining == 7) {
        sendNotify("Maintenance Reminder: 1 Week Left", fixedAssetId, "Maintenance for asset ${fixedAssetId} is due on ${maintenanceDate}.")
        logInfo('1 week reminder sent')
    }

    return success("Checked asset ${fixedAssetId}. Days remaining: ${daysRemaining}")

} catch (Exception e) {
    logError("Error autoMaintenanceEmailNotify: " + e.getMessage())
    return error("Execution failed.")
}

// Updated sendNotify method
def sendNotify(String subjectTxt, String assetId, String bodyContent) {
    def emailTo = "bhavanibala227@gmail.com" // hardcoded or fetch dynamically
    def subject = subjectTxt
    def body = bodyContent

    logInfo("Sending email to: ${emailTo}, subject: ${subject}")

    try {
        // Use runAsync to prevent screen rollback if email fails
        def result = dispatcher.runAsync("sendMail", [
            userLogin   : userLogin,
            partyId :'Company' ,
            sendTo      : emailTo,
            sendFrom    : "balamuruganb0911@gmail.com",
            subject     : subject,
            body     :  body,
            contentType : "text/html"
        ])

        logInfo("Email dispatched successfully (async) to ${emailTo}")

    } catch (Exception e) {
        logError("Exception while sending email: ${e.message}")
    }
}
