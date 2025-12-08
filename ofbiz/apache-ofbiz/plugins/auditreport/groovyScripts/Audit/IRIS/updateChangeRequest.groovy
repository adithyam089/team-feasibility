import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.entity.*

delegator = request.getAttribute("delegator")
userLogin = session.getAttribute("userLogin")

cr = delegator.findOne("ChangeRequest",
        [changeRequestId: parameters.changeRequestId], false)

// MR APPROVAL SECTION
cr.set("approvalStatus", parameters.approvalStatus)
cr.set("mrRemarks", parameters.mrRemarks)
cr.set("approvedByMr", userLogin.userLoginId)
cr.set("approvedDate", UtilDateTime.nowTimestamp())

// INCORPORATION SECTION
cr.set("changeIncorporated", parameters.changeIncorporated)
cr.set("finalRevNo", parameters.finalRevNo)
cr.set("finalRevDate", parameters.finalRevDate)

if (parameters.changeIncorporated == "YES") {
    cr.set("masterCopyUpdatedBy", userLogin.userLoginId)
    cr.set("statusId", "CR_IMPLEMENTED")
} else {
    cr.set("statusId", "CR_APPROVED")
}

cr.store()

request.setAttribute("changeRequestId", parameters.changeRequestId)

return "success?changeRequestId=" + parameters.changeRequestId
