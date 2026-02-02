import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.DelegatorFactory
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.service.ServiceUtil

def fetchInvoiceWithPayments() {
    def delegator = DelegatorFactory.getDelegator("default")

    try {
        // ✅ Condition to fetch only PURCHASE_INVOICE
        def invoiceCondition = EntityCondition.makeCondition(
                "invoiceTypeId",
                "PURCHASE_INVOICE"
        )

        // Fetch only PURCHASE invoices
        def invoices = delegator.findList(
                "Invoice",
                invoiceCondition,
                null,
                null,
                null,
                false
        )

        def resultList = invoices.collect { invoice ->

            // Condition for PaymentApplication
            def paymentCondition = EntityCondition.makeCondition(
                    "invoiceId",
                    invoice.invoiceId
            )

            def paymentApps = delegator.findList(
                    "PaymentApplication",
                    paymentCondition,
                    null,
                    null,
                    null,
                    false
            )

            [
                invoiceId     : invoice.invoiceId,
                invoiceTypeId : invoice.invoiceTypeId,
                invoiceDate   : invoice.invoiceDate,
                partyId       : invoice.partyId,
                statusId      : invoice.statusId,
                dueDate       : invoice.dueDate,
                payments      : paymentApps.collect { pa ->
                    [
                        paymentId     : pa.paymentId,
                        amountApplied : pa.amountApplied
                    ]
                }
            ]
        }

        def result = ServiceUtil.returnSuccess()
        result.invoicePaymentList = resultList
        return result

    } catch (Exception e) {
        Debug.logError(e, "Error fetching Invoice with Payments", "FetchInvoiceWithPayments")
        return ServiceUtil.returnError("Error fetching invoice data: ${e.message}")
    }
}
