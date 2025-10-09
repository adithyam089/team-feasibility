import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.base.util.Debug

// Debug log prefix
def module = "TraceDataFetch"

// Input parameters
def custRequestId = parameters.custRequestId ?: context.custRequestId
def quotes = []
def quoteItemList = []
def workOrders = []
def orderDetails = [:]

// Validate input
if (UtilValidate.isNotEmpty(custRequestId)) {
    def custRequest = delegator.findOne("CustRequest", [custRequestId: custRequestId], false)

    if (custRequest) {
        // Basic CustRequest fields
        def statusId = custRequest.get("statusId")
        def custRequestDate = custRequest.get("custRequestDate")

        // Related StatusItem
        def statusItem = custRequest.getRelatedOne("StatusItem", false)
        def statusDescription = statusItem ? statusItem.get("description") : "Unknown"

        // Add to context
        context.statusId = statusId
        context.custRequestDate = custRequestDate
        context.statusDescription = statusDescription

        logInfo("CustRequest [${custRequestId}] -> Status: ${statusId} (${statusDescription}), Date: ${custRequestDate}")

        // Find related QuoteItem records
        quoteItemList = delegator.findByAnd("QuoteItem", [custRequestId: custRequestId], null, false)

        if (UtilValidate.isNotEmpty(quoteItemList)) {
            quoteItemList.each { item ->
                def quote = item.getRelatedOne("Quote", false)

                if (quote) {
                    def quoteData = [
                        quoteId   : quote.quoteId,
                        issueDate : quote.issueDate,
                        statusId  : quote.statusId
                    ]

                    // Quote Status
                    def tempStatusItem = quote.getRelatedOne("StatusItem", false)
                    quoteData.statusDescription = tempStatusItem ? tempStatusItem.get("description") : "Unknown"

                    // Linked OrderItem
                    def orderItem = from("OrderItem")
                        .where("quoteId", quote.quoteId)
                        .queryFirst()

                    logInfo("OrderItem for Quote [${quote.quoteId}]: ${orderItem}")

                    if (orderItem) {
                        quoteData.correspondingPoId = orderItem.correspondingPoId
                        quoteData.orderId = orderItem.orderId
                    }

                    // Linked OrderHeader (if present)
                    if (orderItem && orderItem.orderId) {
                        def orderHeader = from("OrderHeader")
                            .where("orderId", orderItem.orderId)
                            .queryOne()

                        if (orderHeader) {
                            def orderType = orderHeader.getRelatedOne("OrderType", false)
                            def orderTypeDesc = orderType ? orderType.get("description") : "Unknown"

                            def orderStatusItem = orderHeader.getRelatedOne("StatusItem", false)
                            def statusDesc = orderStatusItem ? orderStatusItem.get("description") : "Unknown"

                            orderDetails = [
                                orderId          : orderHeader.orderId,
                                orderTypeId      : orderHeader.orderTypeId,
                                orderTypeDesc    : orderTypeDesc,
                                orderDate        : orderHeader.orderDate,
                                statusId         : orderHeader.statusId,
                                statusDescription: statusDesc
                            ]

                            context.orderDetails = orderDetails
                            logInfo("Order [${orderHeader.orderId}] -> ${orderDetails}")
                        } else {
                            logWarning("No OrderHeader found for orderId: ${orderItem.orderId}")
                        }
                    }

                    // Linked WorkOrderHeader(s)
                    workOrders = []
                    def workOrderHeaders = from("WorkOrderHeader")
                        .where("quoteId", quote.quoteId)
                        .queryList()

                    if (UtilValidate.isNotEmpty(workOrderHeaders)) {
                        workOrderHeaders.each { workOrderHeader ->
                            def workOrderStatusItem = from("StatusItem")
                                .where("statusId", workOrderHeader.statusId)
                                .queryOne()

                            def workOrderData = [
                                workOrderId       : workOrderHeader.workOrderId,
                                workOrderDate     : workOrderHeader.workOrderDate ?: workOrderHeader.issueDate,
                                statusId          : workOrderHeader.statusId,
                                statusDescription : workOrderStatusItem ? workOrderStatusItem.description : "Unknown"
                            ]

                            workOrders.add(workOrderData)
                        }

                        context.workOrders = workOrders
                        logInfo("WorkOrders for Quote [${quote.quoteId}]: ${workOrders}")
                    } else {
                        logInfo("No WorkOrderHeader found for Quote [${quote.quoteId}]")
                    }

                    // Add complete quote data to list
                    quotes.add(quoteData)
                } else {
                    logWarning("No Quote found for QuoteItem [${item.quoteItemSeqId}]")
                }
            }

            context.linkedQuotes = quotes
            logInfo("CustRequest [${custRequestId}] linked to Quotes: ${quotes*.quoteId} -> ${quotes}")
        } else {
            logInfo("No QuoteItems found for CustRequest [${custRequestId}]")
        }

    } else {
        logWarning("No CustRequest found for ID: ${custRequestId}")
    }

} else {
    logWarning("Missing custRequestId parameter!")
}

