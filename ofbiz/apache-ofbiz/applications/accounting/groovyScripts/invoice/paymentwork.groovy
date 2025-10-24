import org.apache.ofbiz.accounting.invoice.InvoiceWorker

payment=parameters.paymentId

if(payment){
    paymentdetail=from('Payment').where('paymentId',payment).queryFirst()
    paymentandinvoice=from('PaymentAndApplication').where('paymentId',payment).queryFirst()
    invoiceData=[:]
    listPaymentAndInvoice=[]
    if(paymentandinvoice){
        listPaymentandinvoice=from('PaymentAndApplication').where('invoiceId',paymentandinvoice.invoiceId).queryList()
        invoiceApplied = InvoiceWorker.getInvoiceApplied(invoice)
            
        listPaymentandinvoice.each{data ->
            invoice=from('Invoice').where('invoiceId',data.invoiceId).queryFirst()
            
            listPaymentAndInvoice.add(invoice)
        }
    }
    logInfo('payment' + paymentdetail)
    logInfo('application' + paymentandinvoice)
    logInfo('application' + listPaymentandinvoice)
    context.paymentdetail=paymentdetail
    context.paymentandinvoice=listPaymentAndInvoice
    
}