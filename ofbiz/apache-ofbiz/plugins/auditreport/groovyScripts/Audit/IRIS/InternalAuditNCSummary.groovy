import org.apache.ofbiz.entity.*
import org.apache.ofbiz.service.*
import org.apache.ofbiz.entity.condition.EntityCondition

    Delegator delegator = delegator

    // Fetch all NC Reports
    List<GenericValue> ncReports = delegator.findList(
        "InternalAuditNCReport",
        null,
        null,
        null,
        null,
        false
    )

    logInfo("Nc Reports List: ${ncReports}")

    List summaryList = []
    int slNo = 1

    ncReports.each { nc ->

        Map row = [:]
        row.slNo = slNo++
        row.recNo = nc.recNo
        row.recDate = nc.recDate
        row.process = nc.process
        row.department = nc.department
        row.clause = nc.clause
        row.ncDesc = nc.auditFinding
        row.correctiveAction = nc.correctiveAction
        row.who = nc.correctiveWho
        row.targetDate = nc.correctiveTargetDate

        // STATUS
        row.status = nc.correctiveCompletionDate ? "CLOSED" : "OPEN"

        // ROOT CAUSE (WHY ANALYSIS)
        List<GenericValue> whyList = delegator.findList(
            "InternalAuditNCWhy",
            EntityCondition.makeCondition("ncReportId", nc.ncReportId),
            null,
            ["whyLevel"],
            null,
            false
        )

        logInfo("Nc Reports Why List: ${whyList}")

        String rootCause = ""
        whyList.each { why ->
            rootCause += "Why ${why.whyLevel}: ${why.whyText}\n"
        }

        row.rootCause = rootCause
        summaryList << row
    }

    context.summaryList = summaryList
    context.totalNC = summaryList.size()

    // Header fields
    if (ncReports) {
        context.recNo = ncReports[0].recNo
        context.auditDate = ncReports[0].recDate
    }

    logInfo("Summary List: ${summaryList} context.totalNC: ${context.totalNC}")

    return "success"

