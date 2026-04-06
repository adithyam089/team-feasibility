import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.base.util.UtilMisc
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.party.contact.ContactMechWorker
import groovy.json.JsonOutput
import groovy.json.JsonSlurper  
logInfo("It is working")
if(parameters.orderId){
    logInfo("It is working")
    if(parameters.orderdg){
        if(parameters.orderdg == "Y"){
            dg="Y"
        } else{
            dg="N"
        }
    } else{
        dg = null
    }
    context.dg=dg
    logInfo("dg" + dg )
    context.orderItems=from('OrderItem').where('orderId',parameters.orderId).queryList()
    context.orderItemQuote=from('OrderItem').where('orderId',parameters.orderId).queryFirst()
    context.orderDetails=from('OrderItem').where('orderId',parameters.orderId).queryList()
    context.orderHeader=from('OrderHeader').where('orderId',parameters.orderId).queryFirst()
    context.orderId=parameters.orderId
    formHeader=from('OrderForm').where('orderFormId',parameters.orderId).queryOne()
    context.formheaderDetails=formHeader
    context.formItem=from('OrderFormItem').where('orderFormId',parameters.orderId).queryList()
    if(formHeader){
    context.quoteIdDate=from('CustomerPurchaseOrderDetail').where("quoteId",context.orderItemQuote.quoteId).queryOne()
    logInfo("tested" + context.quoteIdDate)
    context.quoteDate=from('Quote').where("quoteId",context.orderItemQuote.quoteId).queryOne()
    orderId=parameters.orderId
    cmvm = ContactMechWorker.getOrderContactMechValueMaps(delegator, orderId)
    logInfo("contactMech" + cmvm)
    context.orderContactMechValueMaps = cmvm
    }
    logInfo('Items' +  context.orderId)
}
if (parameters.done) {
    Delegator delegator = context.delegator
    logInfo("It is working")

    // Generate and store orderFormId
    String orderFormId = parameters.orderId
    if (orderFormId?.endsWith("/")) {
        orderFormId = orderFormId[0..-2]  // Remove last character
    }
    // Create OrderForm header
    GenericValue orderForm = delegator.makeValue("OrderForm", [
        orderFormId    : orderFormId,
        ponumber       :parameters.ponumber,
        quotationnumber:parameters.quotationnumber,
        taxesQuote     : parameters.taxesQuote,
        taxesOrder     : parameters.taxesOrder,
        taxesRemarks   : parameters.taxesRemarks,
        paymentQuote   : parameters.paymentQuote,
        paymentOrder   : parameters.paymentOrder,
        paymentRemarks : parameters.paymentRemarks,
        despatchQuote  : parameters.despatchQuote,
        despatchOrder  : parameters.despatchOrder,
        despatchRemarks: parameters.despatchRemarks,
        freightQuote   : parameters.freightQuote,
        freightOrder   : parameters.freightOrder,
        freightRemarks : parameters.freightRemarks,
        orderNotes     : parameters.orderNotes,
        createdStamp   : UtilDateTime.nowTimestamp(),
        createdTxStamp : UtilDateTime.nowTimestamp(),
        lastUpdatedStamp  : UtilDateTime.nowTimestamp(),
        lastUpdatedTxStamp: UtilDateTime.nowTimestamp()
    ])
    orderForm.create()

    String allItemsJson = parameters.allItems
if (allItemsJson) {
    def jsonSlurper = new JsonSlurper()
    def allItemsList = jsonSlurper.parseText(allItemsJson) // Parse JSON into a list of maps

    // Iterate through each table's combined object
    allItemsList.each { item ->
        GenericValue orderFormItem = delegator.makeValue("OrderFormItem",
            [
                orderFormItemId      : delegator.getNextSeqId("OrderFormItem"),
                orderFormId          : orderFormId,
                poItemNo             : item.poItemNo,
                itemDescQuote        : item.itemDescQuote,
                itemDescOrder        : item.itemDescOrder,
                itemDescRemarks      : item.itemDescRemarks,
                itemPriceQuote       : item.itemPriceQuote,
                itemPriceOrder       : item.itemPriceOrder,
                itemPriceRemarks     : item.itemPriceRemarks,
                itemQtyQuote         : item.itemQtyQuote,
                itemQtyOrder         : item.itemQtyOrder,
                itemQtyRemarks       : item.itemQtyRemarks,
                itemDeliveryQuote    : item.itemDeliveryQuote,
                itemDeliveryOrder    : item.itemDeliveryOrder,
                itemDeliveryRemarks  : item.itemDeliveryRemarks,
                itemNotes            : item.itemNotes
            ]
        )
        orderFormItem.create() // Save each object into the database
    }

    }
    context.disable="Done"
    formHeader=from('OrderForm').where('orderFormId',orderFormId).queryOne()
    context.formheaderDetails=formHeader
    context.formItem=from('OrderFormItem').where('orderFormId',orderFormId).queryList()
    context.orderId=orderFormId
    return ["responseMessage": "Order Form saved successfully!", "orderFormId": orderFormId]
    
}
