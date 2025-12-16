import org.apache.ofbiz.base.util.UtilDateTime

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

def resolveYear(finYear, month) {
    def y1 = finYear.substring(0,4).toInteger()
    def y2 = finYear.substring(5,9).toInteger()
    return ["Jan","Feb","Mar"].contains(month) ? y2 : y1
}

def saveMop(dctx, context) {

    def delegator = dctx.delegator
    def userLogin = context.userLogin
    def finYear = context.financialYear

    // ===== CREATE HEADER =====
    def mopId = delegator.getNextSeqId("MopHeader")

    delegator.create([
      mopId:mopId,
      financialYear:finYear,
      statusId:"CREATED",
      createdDate:UtilDateTime.nowTimestamp(),
      createdByUserLogin:userLogin.userLoginId
    ])

    // ===== CREATE DETAILS =====
    context.each { k,v ->
        if (k.contains("[") && v) {

            def param = k.substring(0,k.indexOf("["))
            def idx = k.substring(k.indexOf("[")+1,k.indexOf("]")).toInteger()
            def month = months[idx]
            def year = resolveYear(finYear, month)

            delegator.create([
              mopDetailId:delegator.getNextSeqId("MopDetail"),
              mopId:mopId,
              processName:processMap[param],
              parameterCode:param,
              parameterName:param,
              mopMonth:month,
              mopYear:year,
              actualValue:new BigDecimal(v),
              createdDate:UtilDateTime.nowTimestamp()
            ])
        }
    }

    logInfo("MOP Saved with ID: ${mopId}")

    return [mopId:mopId]
}
