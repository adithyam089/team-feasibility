import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.condition.*
import java.text.SimpleDateFormat
import java.sql.Timestamp
import java.util.Calendar
import java.time.Year


def resolveYear(String finYear, String month) {
    Integer y1 = finYear.substring(0,4).toInteger()
    Integer y2 = finYear.substring(5,9).toInteger()
    return ["Jan","Feb","Mar"].contains(month) ? y2 : y1
}

def getCurrentFinancialYear() {
    Calendar cal = Calendar.getInstance()
    int year = cal.get(Calendar.YEAR)
    int month = cal.get(Calendar.MONTH) + 1   // Jan = 1

    if (month >= 4) {
        return "${year}-${year + 1}"
    } else {
        return "${year - 1}-${year}"
    }
}

def saveMop() {

    def delegator = dctx.delegator
    def userLogin = context.userLogin
    def mopData = context.mopData as Map

    def months = ["Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec","Jan","Feb","Mar"]


    def processMap = [
    "absenteeism":"HR & Training",
    "accident":"HR & Training",
    "training":"HR & Training",
    "sp":"Supplier",
    "inventryTurover":"Supplier",
    "productionPlanVsActual":"Production",
    "capacity":"Production",
    "oeeCalc":"Production",
    "inhouseRejection":"Quality",
    "customerComplaints":"Quality",
    "salesTurnover":"Marketing",
    "scheduleVsDelivery":"Marketing"
    ]

    if (!mopData) {
        return [
            responseMessage: "error",
            errorMessage: "No MOP data received"
        ]
    }

    def finYear = mopData.financialYear
    if (!finYear) {
      finYear = getCurrentFinancialYear()
      logInfo("Financial Year not provided. Using current FY: ${finYear}")
    }

    logInfo("Saving MOP for Financial Year: ${finYear} of Mop Data: ${mopData}")

    // ================= HEADER =================
    def mopId = delegator.getNextSeqId("MopHeader")

    delegator.create("MopHeader", [
        mopId                : mopId,
        financialYear        : finYear,
        statusId             : "CREATED",
        createdDate          : UtilDateTime.nowTimestamp(),
        createdByUserLogin   : userLogin.userLoginId
    ])

    // ================= DETAILS =================
    mopData.each { k, v ->

        if (!(k instanceof String)) return
        if (!k.contains("[") || !v) return

        try {
            def param = k.substring(0, k.indexOf("["))
            def idx = k.substring(k.indexOf("[") + 1, k.indexOf("]")).toInteger()

            if (idx < 0 || idx >= months.size()) return

            def month = months[idx]
            def year = resolveYear(finYear, month)

            delegator.create("MopDetail", [
                mopDetailId  : delegator.getNextSeqId("MopDetail"),
                mopId        : mopId,
                processName  : processMap.get(param, "UNKNOWN"),
                parameterCode: param,
                parameterName: param,
                mopMonth     : month,
                mopYear      : year,
                actualValue  : new BigDecimal(v.toString()),
                createdDate  : UtilDateTime.nowTimestamp()
            ])

        } catch (Exception e) {
            logError(e, "Error processing MOP key: ${k}")
        }
    }

    logInfo("MOP Saved successfully with ID: ${mopId}")

    return [
        responseMessage: "success",
        mopId: mopId
    ]
}

if (parameters.approver == 'update') {

    if (parameters.mopId || parameters.financialYear || parameters.statusId ||
        parameters.createdByUserLogin || parameters.date_fld0_value ||
        parameters.processName || parameters.mopMonth || parameters.mopYear) {

        def conditions = []

        // ===== MopHeader conditions =====
        if (parameters.mopId) {
            conditions << EntityCondition.makeCondition(
                    "mopId", EntityOperator.LIKE, "%" + parameters.mopId + "%")
        }

        if (parameters.financialYear) {
            conditions << EntityCondition.makeCondition(
                    "financialYear", EntityOperator.LIKE, "%" + parameters.financialYear + "%")
        }

        if (parameters.statusId) {
            conditions << EntityCondition.makeCondition(
                    "statusId", EntityOperator.EQUALS, parameters.statusId)
        }

        if (parameters.createdByUserLogin) {
            conditions << EntityCondition.makeCondition(
                    "createdByUserLogin", EntityOperator.LIKE, "%" + parameters.createdByUserLogin + "%")
        }

        // ===== Date filter =====
if (parameters.date_fld0_value) {
    try {
        def startTs = UtilDateTime.toTimestamp(parameters.date_fld0_value)
        def endTs = UtilDateTime.addDaysToTimestamp(startTs, 1)

        conditions << EntityCondition.makeCondition([
                EntityCondition.makeCondition("createdDate",
                        EntityOperator.GREATER_THAN_EQUAL_TO, startTs),
                EntityCondition.makeCondition("createdDate",
                        EntityOperator.LESS_THAN, endTs)
        ], EntityOperator.AND)

    } catch (Exception e) {
        logError("Invalid date value: ${parameters.date_fld0_value}")
    }
}

        def headerCondition = conditions ?
                EntityCondition.makeCondition(conditions, EntityOperator.AND) : null

        // ===== Query with optional MopDetail join =====
        def query = from("MopHeader").distinct(true)

        if (parameters.processName || parameters.mopMonth || parameters.mopYear) {
            query = query.join("MopDetail")

            def detailConditions = []

            if (parameters.processName) {
                detailConditions << EntityCondition.makeCondition(
                        "processName", EntityOperator.LIKE, "%" + parameters.processName + "%")
            }

            if (parameters.mopMonth) {
                detailConditions << EntityCondition.makeCondition(
                        "mopMonth", EntityOperator.EQUALS, parameters.mopMonth)
            }

            if (parameters.mopYear) {
                detailConditions << EntityCondition.makeCondition(
                        "mopYear", EntityOperator.EQUALS, parameters.mopYear.toInteger())
            }

            if (detailConditions) {
                query = query.where(EntityCondition.makeCondition(detailConditions, EntityOperator.AND))
            }
        }

        if (headerCondition) {
            query = query.where(headerCondition)
        }

        def mopList = query.queryList()
        context.mopList = mopList

        logInfo("MOP search with conditions executed, count: ${mopList.size()}")

    } else {
        // ===== No filter =====
        def mopList = from("MopHeader").queryList()
        context.mopList = mopList
        logInfo("MOP search without conditions")
    }
}

if (parameters.mopId && parameters.printdoc) {

    def mopHeader = from("MopHeader")
            .where("mopId", parameters.mopId)
            .queryOne()

    def mopDetails = from("MopDetail")
            .where("mopId", parameters.mopId)
            .queryList()

    context.mopHeader = mopHeader
    context.mopDetails = mopDetails
    context.printdoc = mopHeader.createdDate
    logInfo("mopHeader=${mopHeader}")
    logInfo("mopDetails =${mopDetails}")

    logInfo("Print MOP executed for mopId=${parameters.mopId}")

Map<String, Map<String, String>> mopMap = [:]

// Safety check
if (mopDetails) {
    mopDetails.each { d ->

        if (!d.parameterCode || !d.mopMonth) {
            return
        }

        String param = d.parameterCode.trim()
        String month = d.mopMonth
        String value = d.actualValue ?: ""

        // Initialize inner map if missing
        if (!mopMap.containsKey(param)) {
            mopMap[param] = [:]
        }

        // Set month value
        mopMap[param][month] = value
    }
}

// Put into context for FTL
context.mopMap = mopMap

}
