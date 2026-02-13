/*
 * Licensed to the Apache Software Foundation (ASF) under one
 * or more contributor license agreements.  See the NOTICE file
 * distributed with this work for additional information
 * regarding copyright ownership.  The ASF licenses this file
 * to you under the Apache License, Version 2.0 (the
 * "License"); you may not use this file except in compliance
 * with the License.  You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */


import org.apache.ofbiz.accounting.invoice.InvoiceWorker
import org.apache.ofbiz.base.util.UtilNumber
import org.apache.ofbiz.party.contact.ContactHelper
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilFormatOut
import org.apache.ofbiz.base.util.UtilMisc
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.util.EntityUtil
import java.text.DateFormat

invoiceId = parameters.get("invoiceId")
context.title=parameters.title

invoice = from('Invoice').where('invoiceId', invoiceId).queryOne()
context.invoice = invoice

currency = parameters.currency // allow the display of the invoice in the original currency, the default is to display the invoice in the default currency
BigDecimal conversionRate = new BigDecimal("1")
decimals = UtilNumber.getBigDecimalScale("invoice.decimals")
rounding = UtilNumber.getBigDecimalRoundingMode("invoice.rounding")

if (invoice) {
    workorder=invoice.referenceNumber
    if(workorder){
        context.workorderdetails=from('WorkOrderHeader').where('workOrderId',workorder).queryFirst()
        logInfo("workOrder" + context.workorderdetails)
    }
    attributes=from('InvoiceAttribute').where('invoiceId',invoiceId).queryList()  
    bankDetails=[:]
    attributes.each { attribute ->
        bankDetails.put(attribute.attrName, attribute.attrDescription)
    }
    context.bankDetail=bankDetails
    logInfo('bankDetail' +bankDetails)
    // each invoice of course has two billing addresses, but the one that is relevant for purchase invoices is the PAYMENT_LOCATION of the invoice
    // (ie Accounts Payable address for the supplier), while the right one for sales invoices is the BILLING_LOCATION (ie Accounts Receivable or
    // home of the customer.)
    if ("PURCHASE_INVOICE".equals(invoice.invoiceTypeId)) {
        billingAddress = InvoiceWorker.getSendFromAddress(invoice)
    } else {
        billingAddress = InvoiceWorker.getBillToAddress(invoice)
    }
    if (billingAddress) {
        context.customerTaxCode=from('PartyTaxAuthInfo').where('partyId',invoice.partyId).queryFirst()
        logInfo("billing address" +context.customerTaxCode)
        context.billingAddress = billingAddress
    }
    billToParty = InvoiceWorker.getBillToParty(invoice)
    context.billToParty = billToParty
    sendingParty = InvoiceWorker.getSendFromParty(invoice)
    context.sendingParty = sendingParty
    shippingAddress = InvoiceWorker.getShippingAddress(invoice)
    context.shippingAddress = shippingAddress
    def partyTo = delegator.findOne("Party", [partyId: invoice.partyId], false)
    if(partyTo){
        def addressConsignee = null
        def contactMechs = ContactHelper.getContactMech(partyTo, "CONSIGNEE_LOCATION", "POSTAL_ADDRESS", false)

        if (contactMechs) {   // ensures not null and not empty
            addressConsignee = EntityUtil.getFirst(contactMechs)

        }

        if (addressConsignee) {
            def toConsignee = addressConsignee.getRelatedOne("PostalAddress", false)
            logInfo("Address: " + toConsignee)
            context.postalAddress = toConsignee
        }

    }
    if (currency && !invoice.getString("currencyUomId").equals(currency)) {
        conversionRate = InvoiceWorker.getInvoiceCurrencyConversionRate(invoice)
        invoice.currencyUomId = currency
        invoice.invoiceMessage = " converted from original with a rate of: " + conversionRate.setScale(8, rounding)
    }

    invoiceItems = invoice.getRelated("InvoiceItem", null, ["invoiceItemSeqId"], false)
    invoiceItemsConv = []
    taxdetails=[]
    itemDetails=[:]
    vatTaxesByType = [:]
    invoiceItems.each { invoiceItem ->
        invoiceItem.amount = invoiceItem.getBigDecimal("amount").multiply(conversionRate).setScale(decimals, rounding)
        invoiceItemsConv.add(invoiceItem)
        productCategoryMemberList=from('ProductCategoryMember').where('productId',invoiceItem.productId).queryFirst()
        
        if(productCategoryMemberList){
            context.taxautority=from('TaxAuthorityRateProduct').where(['productCategoryId':productCategoryMemberList.productCategoryId,taxAuthorityRateTypeId:"SALES_TAX"]).queryFirst()
            logInfo('tax' + context.taxautority)
            def categoryId = productCategoryMemberList.productCategoryId
            if (categoryId) {
                def parts = categoryId.split("_")
                hsnCode = parts.size() > 1 ? parts[1] : categoryId
            } else {
                hsnCode = ""
            }
        itemDetails.put("hsnCode", hsnCode)
        itemDetails.put("productId", invoiceItem.productId)
        taxdetails.add(itemDetails)
        }
        
        // get party tax id for VAT taxes: they are required in invoices by EU
        // also create a map with tax grand total amount by VAT tax: it is also required in invoices by UE
        taxRate = invoiceItem.getRelatedOne("TaxAuthorityRateProduct", false)
        if (taxRate && "VAT_TAX".equals(taxRate.taxAuthorityRateTypeId)) {
            taxInfo = from("PartyTaxAuthInfo")
                .where('partyId', billToParty.partyId, 'taxAuthGeoId', taxRate.taxAuthGeoId, 'taxAuthPartyId', taxRate.taxAuthPartyId)
                .filterByDate(invoice.invoiceDate)
                .queryFirst()
            if (taxInfo) {
                context.billToPartyTaxId = taxInfo.partyTaxId
            }
            taxInfo = from("PartyTaxAuthInfo")
                .where('partyId', sendingParty.partyId, 'taxAuthGeoId', taxRate.taxAuthGeoId, 'taxAuthPartyId', taxRate.taxAuthPartyId)
                .filterByDate(invoice.invoiceDate)
                .queryFirst()
            if (taxInfo) {
                context.sendingPartyTaxId = taxInfo.partyTaxId
            }
            vatTaxesByTypeAmount = vatTaxesByType[taxRate.taxAuthorityRateSeqId]
            if (!vatTaxesByTypeAmount) {
                vatTaxesByTypeAmount = 0.0
            }
            vatTaxesByType.put(taxRate.taxAuthorityRateSeqId, vatTaxesByTypeAmount + invoiceItem.amount)
        }
    }
    if(taxdetails){
        context.taxdetails=taxdetails
    }else{
        context.taxdetails=null
    }
    context.vatTaxesByType = vatTaxesByType
    context.vatTaxIds = vatTaxesByType.keySet().asList()

    context.invoiceItems = invoiceItemsConv

    invoiceTotal = InvoiceWorker.getInvoiceTotal(invoice).multiply(conversionRate).setScale(decimals, rounding)
    invoiceNoTaxTotal = InvoiceWorker.getInvoiceNoTaxTotal(invoice).multiply(conversionRate).setScale(decimals, rounding)
    context.invoiceTotal = invoiceTotal
    context.invoiceNoTaxTotal = invoiceNoTaxTotal

                //*________________this snippet was added for adding Tax ID in invoice header if needed _________________

               sendingTaxInfos = sendingParty.getRelated("PartyTaxAuthInfo", null, null, false)
               billingTaxInfos = billToParty.getRelated("PartyTaxAuthInfo", null, null, false)
               sendingPartyTaxId = null
               billToPartyTaxId = null

               if (billingAddress) {
                   sendingTaxInfos.eachWithIndex { sendingTaxInfo, i ->
                       if (sendingTaxInfo.taxAuthGeoId.equals(billingAddress.countryGeoId)) {
                            sendingPartyTaxId = sendingTaxInfos[i-1].partyTaxId
                       }
                   }
                   billingTaxInfos.eachWithIndex { billingTaxInfo, i ->
                       if (billingTaxInfo.taxAuthGeoId.equals(billingAddress.countryGeoId)) {
                            billToPartyTaxId = billingTaxInfos[i-1].partyTaxId
                       }
                   }
               }
               if (sendingPartyTaxId) {
                   context.sendingPartyTaxId = sendingPartyTaxId
               }
               if (billToPartyTaxId && !context.billToPartyTaxId) {
                   context.billToPartyTaxId = billToPartyTaxId
               }
               //________________this snippet was added for adding Tax ID in invoice header if needed _________________*/


    terms = invoice.getRelated("InvoiceTerm", null, null, false)
    context.terms = terms

    paymentAppls = from("PaymentApplication").where('invoiceId', invoiceId).queryList()
    context.payments = paymentAppls

    orderItemBillings = from("OrderItemBilling").where('invoiceId', invoiceId).orderBy('orderId').queryList()
    logInfo('test')
    orderItemBilling = from("OrderItemBilling").where('invoiceId', invoiceId).orderBy('orderId').queryFirst()
    logInfo('test')
    if(orderItemBilling){
        orderItem=from('OrderItem').where("orderId",orderItemBilling.orderId).queryFirst()
        context.orderHeader=from('OrderHeader').where("orderId",orderItemBilling.orderId).queryFirst()
        context.shipment=from("Shipment").where("primaryOrderId", orderItemBilling.orderId).queryFirst()
        context.customerPo=null
        if(orderItem.quoteId){
        context.customerPo=from('CustomerPurchaseOrderDetail').where("quoteId",orderItem.quoteId).queryFirst()
        }
        

        invoiceTerm = from("InvoiceTerm")
                .where("invoiceId", invoice.invoiceId,
                    "termTypeId", "FIN_PAYMENT_TERM")
                .queryFirst()

        if (invoiceTerm) {
            context.termTypeId = invoiceTerm.termTypeId
            context.dueDate = UtilDateTime.getDayEnd(invoice.invoiceDate, invoiceTerm.termDays)
        } else {
            context.dueDate = UtilDateTime.getDayEnd(invoice.invoiceDate)
        }
    }
    orders = new LinkedHashSet()
    orderItemBillings.each { orderIb ->
        orders.add(orderIb.orderId)
    }
    context.orders = orders

    invoiceStatus = invoice.getRelatedOne("StatusItem", false)
    context.invoiceStatus = invoiceStatus

    edit = parameters.editInvoice
    if ("true".equalsIgnoreCase(edit)) {
        invoiceItemTypes = from("InvoiceItemType").queryList()
        context.invoiceItemTypes = invoiceItemTypes
        context.editInvoice = true
    }

    // format the date
    if (invoice.invoiceDate) {
        invoiceDate = DateFormat.getDateInstance(DateFormat.LONG).format(invoice.invoiceDate)
        context.invoiceDate = invoiceDate
    } else {
        context.invoiceDate = "N/A"
    }
}
def convertNumberToWords = { long number ->
    def units = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
    def tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]

    def convertLessThanThousand = { int num ->
        def str = ""
        if (num % 100 < 20) {
            str = units[num % 100]
            num /= 100
        } else {
            str = units[num % 10]
            num /= 10
            str = tens[num % 10] + (str ? " " + str : "")
            num /= 10
        }
        if (num > 0) {
            str = units[num] + " Hundred" + (str ? " " + str : "")
        }
        return str
    }

    if (number == 0) return "Zero"

    def billions = (number / 1_000_000_000) as int
    def millions = ((number % 1_000_000_000) / 1_000_000) as int
    def thousands = ((number % 1_000_000) / 1_000) as int
    def remainder = (number % 1_000) as int

    def words = []
    if (billions > 0) words << convertLessThanThousand(billions) + " Billion"
    if (millions > 0) words << convertLessThanThousand(millions) + " Million"
    if (thousands > 0) words << convertLessThanThousand(thousands) + " Thousand"
    if (remainder > 0) words << convertLessThanThousand(remainder)

    return words.join(" ")
}


def poAmountLong = invoiceTotal as long

context.amountInWords = convertNumberToWords(poAmountLong)
