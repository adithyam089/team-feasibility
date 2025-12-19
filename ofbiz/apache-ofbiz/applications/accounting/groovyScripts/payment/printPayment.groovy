import org.apache.ofbiz.accounting.invoice.InvoiceWorker

paymentId=parameters.paymentId

payment=from("Payment").where('paymentId',paymentId).queryOne()

paymentApplication=from("PaymentApplication").where("paymentId",paymentId).queryList()
invoiceTotalAmount=0;
paymentTotal=0;

invoices=[]

    paymentApplication.each{data ->
    invoiceDetail=[:]
        invoiceDetail.put("invoiceId", data.invoiceId)
        invoice=from('Invoice').where('invoiceId',data.invoiceId).queryOne()
        invoiceTotal = InvoiceWorker.getInvoiceTotal(invoice)
        invoiceDetail.put("data", invoice.invoiceDate)
        invoiceDetail.put("invoiceTotal", invoiceTotal)
        invoiceDetail.put("settledAmount", data.amountApplied)
        invoiceTotalAmount=invoiceTotalAmount + invoiceTotal
        paymentTotal = paymentTotal + data.amountApplied
        invoices.add(invoiceDetail)
}
logInfo("test" + invoiceTotalAmount)
logInfo("test" + paymentTotal)
context.invoiceTotalAmount=invoiceTotalAmount
context.paymentTotal=paymentTotal
context.payment=payment
context.invoices=invoices
    
