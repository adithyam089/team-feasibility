import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.entity.util.EntityUtil
import java.sql.Timestamp
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.math.BigDecimal


    // Delegator / context already available
    def delegator = delegator

    logInfo("selectedMonth"+parameters.startMonth)

    // ==== 1) Read selected month param (1..12). default = current month ====
    Integer selectedMonth = null
    try {
        selectedMonth = (parameters.startMonth as Integer)
    } catch (Exception e) {
        selectedMonth = null
    }
    if (selectedMonth == null || selectedMonth < 1 || selectedMonth > 12) {
        selectedMonth = LocalDate.now().getMonthValue()
    }
    Integer currentYear = null
    try {
        currentYear = (parameters.startYear as Integer)
    } catch (Exception e) {
        currentYear = LocalDate.now().getYear()
    }
    // ==== 2) Compute rolling window: startMonth/startYear  -> endMonth/endYear ====
    // For selectedMonth = 4 (Apr), window = May (prev year) -> Apr (current year)
    Integer endMonth = selectedMonth
    Integer endYear = currentYear
    Integer startMonth = (selectedMonth % 12) + 1
    Integer startYear = (selectedMonth == 12) ? currentYear : (currentYear - 1)

    // Build timestamps
    def pad2 = { n -> n.toString().padLeft(2, '0') }
    Timestamp startTs = Timestamp.valueOf("${startYear}-${pad2(startMonth)}-01 00:00:00")
    // end day safe: use end of month by using 28-31 trick -> use last day by constructing next month - 1 day
    def endMonthNext = (endMonth == 12) ? 1 : (endMonth + 1)
    def endYearNext = (endMonth == 12) ? (endYear + 1) : endYear
    // compute next month first day
    def nextMonthFirst = java.time.LocalDate.parse("${endYearNext}-${pad2(endMonthNext)}-01", DateTimeFormatter.ISO_LOCAL_DATE)
    def endDate = nextMonthFirst.minusDays(1)
    Timestamp endTs = Timestamp.valueOf(endDate.atTime(23,59,59))

    logInfo("startTs"+startTs)
    logInfo("endTs"+endTs)

    // ==== 3) Prepare 12 buckets ====
    // buckets[0] => startMonth/startYear, buckets[11] => endMonth/endYear
    def makeBuckets = { ->
        (0..11).collect { [total: 0, onTime: 0, sales: BigDecimal.ZERO, paidSales   : BigDecimal.ZERO, plan: BigDecimal.ZERO, actual: BigDecimal.ZERO, rejection: BigDecimal.ZERO, rework: BigDecimal.ZERO, complaints: 0] }
    }
    def buckets = makeBuckets()

    // Helper: month/year to index (0..11)
    def toIndex = { month, year ->
        def idx = (year - startYear) * 12 + (month - startMonth)
        return idx
    }

    // Helper to safe BigDecimal addition
    def addBD = { BigDecimal a, val ->
        def b = (val instanceof BigDecimal) ? val : (val != null ? new BigDecimal(val.toString()) : BigDecimal.ZERO)
        return a.add(b)
    }

    // ==== 4) Schedule vs Delivery (OrderItem.estimatedDeliveryDate vs Shipment.actualDeliveryDate) ====
    // Query OrderItem with estimatedDeliveryDate in window
    def estCondition = EntityCondition.makeCondition([
            EntityCondition.makeCondition("estimatedDeliveryDate", EntityOperator.NOT_EQUAL, null),
            EntityCondition.makeCondition("estimatedDeliveryDate", EntityOperator.GREATER_THAN_EQUAL_TO, startTs),
            EntityCondition.makeCondition("estimatedDeliveryDate", EntityOperator.LESS_THAN_EQUAL_TO, endTs)
    ], EntityOperator.AND)

    def orderItems = from("OrderItem").where(estCondition).queryList()
    orderItems?.each { oi ->
        def estTs = oi.estimatedDeliveryDate
        if (!estTs) return
        def estMonth = estTs.toLocalDateTime().monthValue
        def estYear = estTs.toLocalDateTime().year
        def idx = toIndex(estMonth, estYear)
        if (idx < 0 || idx > 11) return

        // find shipment for order
        def shipment = EntityUtil.getFirst(delegator.findByAnd("Shipment", [primaryOrderId: oi.orderId], null, false))
        if (!shipment) return
        if (shipment.statusId != "SHIPMENT_DELIVERED") return
        def actualTs = shipment.lastModifiedDate
        if (!actualTs) return

        buckets[idx].total = buckets[idx].total + 1
        if (actualTs <= estTs) {
            buckets[idx].onTime = buckets[idx].onTime + 1
        }
    }

    // ==== 5) Sales Turnover (sum unitPrice * quantity) grouped by OrderHeader.orderDate month ====
    // We'll iterate OrderItem that belong to OrderHeader with orderDate in window
    // Approach: find OrderHeader in range, then fetch OrderItem for each order
    def ohCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("orderDate", EntityOperator.NOT_EQUAL, null),
            EntityCondition.makeCondition("orderDate", EntityOperator.GREATER_THAN_EQUAL_TO, startTs),
            EntityCondition.makeCondition("orderDate", EntityOperator.LESS_THAN_EQUAL_TO, endTs)
    ], EntityOperator.AND)


    def orderHeaders = from("OrderHeader").where(ohCond).queryList()
    orderHeaders?.each { oh ->
        def od = oh.orderDate
        if (!od) return
        def m = od.toLocalDateTime().monthValue
        def y = od.toLocalDateTime().year
        def idx = toIndex(m, y)
        if (idx < 0 || idx > 11) return

        // fetch order items for this order
        def items = from("OrderItem").where(EntityCondition.makeCondition("orderId", EntityOperator.EQUALS, oh.orderId)).queryList()
        items?.each { it ->
            def qty = (it.quantity != null) ? new BigDecimal(it.quantity.toString()) : BigDecimal.ZERO
            def unit = (it.unitPrice != null) ? new BigDecimal(it.unitPrice.toString()) : BigDecimal.ZERO
            def line = unit.multiply(qty)
            buckets[idx].sales = addBD(buckets[idx].sales, line)
        }
    }

// ==== 5A) PAID Sales Turnover (from PaymentApplication + Payment + Invoice) ====

def cond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("invoiceTypeId", EntityOperator.EQUALS, "SALES_INVOICE"),
        EntityCondition.makeCondition("pmStatusId", EntityOperator.EQUALS, "PMNT_RECEIVED"),
        EntityCondition.makeCondition("pmEffectiveDate", EntityOperator.GREATER_THAN_EQUAL_TO, startTs),
        EntityCondition.makeCondition("pmEffectiveDate", EntityOperator.LESS_THAN_EQUAL_TO, endTs)
], EntityOperator.AND)

def rows = from("InvoiceAndApplAndPayment")
        .where(cond)
        .queryList()

rows?.each { row ->

    // ✅ Timestamp → LocalDateTime (NO ZoneId needed)
    def payTs = row.pmEffectiveDate
    if (!payTs) return

    def ldt = payTs.toLocalDateTime()
    def idx = toIndex(ldt.monthValue, ldt.year)

    if (idx < 0 || idx > 11) return

    def amt = (row.amountApplied != null)
            ? new BigDecimal(row.amountApplied.toString())
            : BigDecimal.ZERO

    buckets[idx].paidSales = addBD(buckets[idx].paidSales, amt)
}



    // ==== 6) Production Plan vs Actual, Rejection, Rework (WorkEffort) ====
    // Use WorkEffort.actualCompletionDate inside window
    def weCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("actualCompletionDate", EntityOperator.NOT_EQUAL, null),
            EntityCondition.makeCondition("actualCompletionDate", EntityOperator.GREATER_THAN_EQUAL_TO, startTs),
            EntityCondition.makeCondition("actualCompletionDate", EntityOperator.LESS_THAN_EQUAL_TO, endTs)
    ], EntityOperator.AND)

    def workEfforts = from("WorkEffort").where(weCond).queryList()
    
    workEfforts?.each { we ->
        def ad = we.actualCompletionDate
        if (!ad) return
        def m = ad.toLocalDateTime().monthValue
        def y = ad.toLocalDateTime().year
        def idx = toIndex(m, y)
        if (idx < 0 || idx > 11) return

        // plan vs actual (quantityToProduce vs quantityProduced)
        def plan = (we.quantityToProduce != null) ? new BigDecimal(we.quantityToProduce.toString()) : BigDecimal.ZERO
        def produced = (we.quantityProduced != null) ? new BigDecimal(we.quantityProduced.toString()) : BigDecimal.ZERO
        buckets[idx].plan = addBD(buckets[idx].plan, plan)
        buckets[idx].actual = addBD(buckets[idx].actual, produced)

        // rejection and rework
        def rej = (we.quantityRejected != null) ? new BigDecimal(we.quantityRejected.toString()) : BigDecimal.ZERO
        def rework = (we.rework != null) ? new BigDecimal(we.rework.toString()) : BigDecimal.ZERO
        buckets[idx].rejection = addBD(buckets[idx].rejection, rej)
        buckets[idx].rework = addBD(buckets[idx].rework, rework)
    }

    // ==== 7) Customer Complaints: try entity CustomerComplaint or Complaint (fallback) ====
def complaintsFound = false
def compEntities = ["fracasDetails"]

// Format for converting timestamp to string (if DB field is string)
def fmt = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss")

// Convert your startTs/endTs to strings (required for string date columns)
def tempstartStr = fmt.format(startTs)
def tempendStr   = fmt.format(endTs)

compEntities.each { en ->
    try {
        def model = delegator.getModelEntity(en)
        if (!model) return

        // Detect date field
        def compDateField =
                model.getField("complaintDate") ? "complaintDate" :
                model.getField("createdDate")   ? "createdDate"   :
                null

        if (!compDateField) return

        // Build condition using STRING values to avoid datatype warnings
        def cCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition(compDateField, EntityOperator.NOT_EQUAL, null),
            EntityCondition.makeCondition(compDateField, EntityOperator.GREATER_THAN_EQUAL_TO, tempstartStr),
            EntityCondition.makeCondition(compDateField, EntityOperator.LESS_THAN_EQUAL_TO, tempendStr)
        ], EntityOperator.AND)

        // Query
        def comps = from(en).where(cCond).queryList()

        comps?.each { c ->
            def dt = c.get(compDateField)
            if (!dt) return

            // Convert STRING → Timestamp if required
            if (dt instanceof String) {
                try {
                    // Try exact pattern
                    dt = java.sql.Timestamp.valueOf(dt)
                } catch (e) {
                    // Try fallback: add time if only date is stored
                    dt = java.sql.Timestamp.valueOf(dt + " 00:00:00")
                }
            }

            // Now dt is a Timestamp -> safe to convert
            def ldt = dt.toLocalDateTime()
            def idx = toIndex(ldt.monthValue, ldt.year)

            if (idx >= 0 && idx <= 11) {
                buckets[idx].complaints = buckets[idx].complaints + 1
            }
        }

        complaintsFound = true
        return   // break out of loop

    } catch (Exception e) {
        Debug.logError("ERROR in complaints fetch (${en}): ${e}", "KPI")
    }
}

if (!complaintsFound) {
    Debug.logInfo("No complaint date field found -> default complaints = 0", "KPI")
}


    // ==== 8) Compute final KPI arrays ====
    def scheduleVsDelivery = (0..11).collect { i ->
        def b = buckets[i]
        if (b.total == 0) return BigDecimal.ZERO.setScale(2)
        def pct = (new BigDecimal(b.onTime).multiply(new BigDecimal(100))).divide(new BigDecimal(b.total), 2, BigDecimal.ROUND_HALF_UP)
        return pct
    }

    def salesTurnover = (0..11).collect { i ->
        buckets[i].sales.setScale(2, BigDecimal.ROUND_HALF_UP)
    }

    def paidSalesTurnover = (0..11).collect { i ->
        buckets[i].paidSales.setScale(2, BigDecimal.ROUND_HALF_UP)
    }

    def productionPlanVsActual = (0..11).collect { i ->
        def b = buckets[i]
        if (b.plan.compareTo(BigDecimal.ZERO) == 0) return BigDecimal.ZERO.setScale(2)
        def pct = b.actual.multiply(new BigDecimal(100)).divide(b.plan, 2, BigDecimal.ROUND_HALF_UP)
        return pct
    }

    def inhouseRejection = (0..11).collect { i -> buckets[i].rejection.setScale(2, BigDecimal.ROUND_HALF_UP) }
    def inhouseRework = (0..11).collect { i -> buckets[i].rework.setScale(2, BigDecimal.ROUND_HALF_UP) }
    def customerComplaints = (0..11).collect { i -> new BigDecimal(buckets[i].complaints) }

def kpi_target = [
        scheduleVsDelivery        : 90,            // 90%
        productionPlanVsActual    : 90,            // 90%
        salesTurnover             : 10000000,      // 1 Crore
        customerComplaints        : 0              // Zero complaints
]

    // ==== 9) Trend calculations (simple first-nonzero vs last-nonzero) ====
    def calcTrend = { list ->
        def nonzero = list.findAll { v -> (v instanceof Number ? (new BigDecimal(v.toString())).compareTo(BigDecimal.ZERO) > 0 : false) }
        if (!nonzero || nonzero.isEmpty()) return "Neutral"
        def first = new BigDecimal(nonzero.first().toString())
        def last = new BigDecimal(nonzero.last().toString())
        return last >= first ? "Positive" : "Negative"
    }

def calcTrendByTarget = { list, target, isHigherBetter = true ->

    if (!list || list.isEmpty()) return "Neutral"

    // get last non-zero OR last recorded value
    def last = list.reverse().find { it != null && it != "" } ?: 0
    def lastVal = new BigDecimal(last.toString())

    def targetVal = new BigDecimal(target.toString())

    if (isHigherBetter) {
        return lastVal >= targetVal ? "Positive" : "Negative"
    } else {
        return lastVal <= targetVal ? "Positive" : "Negative"
    }
}    

def scheduleTrend = calcTrendByTarget(scheduleVsDelivery, kpi_target.scheduleVsDelivery, true)
def productionTrend = calcTrendByTarget(productionPlanVsActual, kpi_target.productionPlanVsActual, true)
def salesTrend = calcTrendByTarget(salesTurnover, kpi_target.salesTurnover, true)
def complaintsTrend = calcTrendByTarget(customerComplaints, kpi_target.customerComplaints, false)
    def rejectionTrend = calcTrend(inhouseRejection)
    def reworkTrend = calcTrend(inhouseRework)

    // ==== 10) Put everything into context and return success ====
    context.selectedMonth = selectedMonth
    context.startMonth = startMonth
    context.startYear = startYear

    context.scheduleVsDelivery = scheduleVsDelivery
    context.scheduleTrend = scheduleTrend

    context.salesTurnover = salesTurnover
    context.salesTrend = salesTrend

    context.paidSalesTurnover = paidSalesTurnover

    context.productionPlanVsActual = productionPlanVsActual
    context.productionTrend = productionTrend

    context.inhouseRejection = inhouseRejection
    context.rejectionTrend = rejectionTrend

    context.inhouseRework = inhouseRework
    context.reworkTrend = reworkTrend

    context.customerComplaints = customerComplaints
    context.complaintsTrend = complaintsTrend

    // provide raw buckets for debugging if needed
    context.buckets = buckets
    logInfo("provide raw buckets for debugging if needed"+customerComplaints)

    return "success"



def uploadDoumnents() {
    documentDetails=parameters.documentDetails
    if (documentDetails?.file?.base64) {
        byte[] fileBytes = Base64.decoder.decode(documentDetails.file.base64)
        delegator.create("ConfigAuditDoc", [
            docId    :documentDetails.docId,
            genId    :  delegator.getNextSeqId("ConfigAuditDoc"),
            docType:    documentDetails.doctype,
            fileName : documentDetails.file.name,
            fileData : fileBytes
        ])
    }
}
