import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.base.util.UtilDateTime

// SUBMIT
def submitNcReport() {
    def nc = EntityQuery.use(context.delegator)
            .from("NcReport")
            .where("recNo", context.recNo)
            .queryOne()

    nc.status = "PENDING"
    nc.store()

    dispatcher.runAsync("sendNcSubmittedMail", [recNo: context.recNo])
    return success()
}

// APPROVE
def approveNcReport() {
    def nc = EntityQuery.use(context.delegator)
            .from("NcReport")
            .where("recNo", context.recNo)
            .queryOne()

    nc.status = "APPROVED"
    nc.remarks = context.remarks
    nc.approvedBy = context.userLogin.userLoginId
    nc.approvedDate = UtilDateTime.nowTimestamp()
    nc.store()

    dispatcher.runAsync("sendNcApprovedMail", [recNo: context.recNo])
    return success()
}

// REJECT
def rejectNcReport() {
    def nc = EntityQuery.use(context.delegator)
            .from("NcReport")
            .where("recNo", context.recNo)
            .queryOne()

    nc.status = "REJECTED"
    nc.remarks = context.remarks
    nc.store()

    dispatcher.runAsync("sendNcRejectedMail", [recNo: context.recNo])
    return success()
}
