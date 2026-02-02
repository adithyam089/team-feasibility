import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.DelegatorFactory
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.accounting.payment.PaymentWorker

def fetchInvoiceWithPayments3() {

    def delegator = DelegatorFactory.getDelegator("default")

    try {
        // 🔹 Fetch all payments
        def payments = delegator.findList("Payment", null, null, null, null, false)

        def resultList = payments.collect { payment ->

            BigDecimal paymentAmount = payment.amount ?: 0
            BigDecimal appliedAmount = PaymentWorker.getPaymentApplied(payment) ?: 0
            BigDecimal notAppliedAmount = PaymentWorker.getPaymentNotApplied(payment) ?: 0
            notAppliedAmount = notAppliedAmount.abs()

            BigDecimal advanceAmount = 0
            BigDecimal excessAmount = 0
            BigDecimal outstandingAmount = 0
            BigDecimal netBalance = 0

            // 🔹 ADVANCE / EXCESS / NORMAL logic
            if (appliedAmount == 0) {
                advanceAmount = paymentAmount
                outstandingAmount = 0
            } else if (appliedAmount > paymentAmount) {
                excessAmount = appliedAmount - paymentAmount
                outstandingAmount = 0
            } else {
                outstandingAmount = paymentAmount - appliedAmount
            }

            netBalance = outstandingAmount - advanceAmount

            // 🔹 Fetch all PaymentApplications for this payment
            def paymentApps = delegator.findList(
                "PaymentApplication",
                EntityCondition.makeCondition("paymentId", payment.paymentId),
                null,
                null,
                null,
                false
            )

            // 🔹 Map invoice info (only SALES_INVOICE)
            def invoiceInfoList = paymentApps.collect { pa ->
                def invoice = delegator.findOne("Invoice", [invoiceId: pa.invoiceId], false)
                if (invoice && invoice.invoiceTypeId == "PURCHASE_INVOICE") [
                    invoiceId: invoice.invoiceId,
                    partyId: invoice.partyId,
                    invoiceTypeId: invoice.invoiceTypeId
                ] else null
            }.findAll { it != null } // remove nulls

            [
                paymentId           : payment.paymentId,
                paymentTypeId       : payment.paymentTypeId,
                paymentDate         : payment.effectiveDate,
                paymentAmount       : paymentAmount,
                appliedAmount       : appliedAmount,
                notAppliedAmount    : notAppliedAmount,
                advanceAmount       : advanceAmount,
                excessAmount        : excessAmount,
                outstandingAmount   : outstandingAmount,
                netBalance          : netBalance,
                statusId            : payment.statusId,
                invoices            : invoiceInfoList // linked invoices (only PURCHASE_INVOICE)
            ]
        }

        def result = ServiceUtil.returnSuccess()
        result.invoicePaymentList = resultList
        return result

    } catch (Exception e) {
        Debug.logError(e, "Error fetching Payments with Invoice info", "FetchInvoiceWithPayments3")
        return ServiceUtil.returnError("Error fetching payment data: ${e.message}")
    }
}
