import org.apache.ofbiz.entity.DelegatorFactory
import org.apache.ofbiz.accounting.invoice.InvoiceWorker
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.Debug

def listYearlyOrders(Map context) {
    def delegator = context.delegator ?: DelegatorFactory.getDelegator("default")
    def invoiceList = []

    try {
        Debug.logInfo("ListYearlyOrders service triggered...", "ListYearlyOrders")

        def invoices = delegator.findList("Invoice", null, null, null, null, false)

        invoices?.each { invoice ->
            String invoiceId = invoice.getString("invoiceId")

            BigDecimal total = InvoiceWorker.getInvoiceTotal(delegator, invoiceId) ?: BigDecimal.ZERO
            BigDecimal amountToApply = InvoiceWorker.getInvoiceNotApplied(delegator, invoiceId) ?: BigDecimal.ZERO

            def invoiceData = [
                invoiceId     : invoiceId,
                invoiceTypeId : invoice.getString("invoiceTypeId"),
                statusId      : invoice.getString("statusId"),
                total         : total,
                amountToApply : amountToApply
            ]

            invoiceList << invoiceData
        }

        def result = ServiceUtil.returnSuccess()
        result.put("data", invoiceList) // ✅ Required by REST JSON response
        return result

    } catch (Exception e) {
        Debug.logError("Error fetching invoice data: ${e.message}", "ListYearlyOrders")
        return ServiceUtil.returnError("Error fetching invoice data: ${e.message}")
    }
}

return listYearlyOrders(context ?: [:])
