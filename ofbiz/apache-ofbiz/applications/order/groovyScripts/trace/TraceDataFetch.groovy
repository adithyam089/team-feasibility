import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.base.util.UtilValidate

def custRequestId = parameters.custRequestId ?: context.custRequestId
def quotes = []
def orderItemsWithPo = []
def quoteItem = []

if (UtilValidate.isNotEmpty(custRequestId)) {
    def custRequest = delegator.findOne("CustRequest", [custRequestId: custRequestId], false)
    
    if (custRequest) {
        // Get basic fields
        def statusId = custRequest.get("statusId")
        def custRequestDate = custRequest.get("custRequestDate")

        // Fetch related StatusItem using the relation
        def statusItem = custRequest.getRelatedOne("StatusItem", false)
        def statusDescription = statusItem ? statusItem.get("description") : "Unknown"

        // Add to context (to use in screens, FTL, or service response)
        context.statusId = statusId
        context.custRequestDate = custRequestDate
        context.statusDescription = statusDescription

        logInfo("CustRequest [${custRequestId}] -> Status: ${statusId} (${statusDescription}), Date: ${custRequestDate}")

        // Find related QuoteItem records
        quoteItem = delegator.findByAnd("QuoteItem", [custRequestId: custRequestId], null, false)

        if (quoteItem) {
            // Collect linked quotes
            quoteItem.each { item ->
                def quote = item.getRelatedOne("Quote", false)
                if (quote) {
                    def quoteData = [
                        quoteId       : quote.quoteId,
                        issueDate     : quote.issueDate,
                        statusId      : quote.statusId
                    ]

                    def tempStatusItem = quote.getRelatedOne("StatusItem", false)
                    quoteData.statusDescription = tempStatusItem ? tempStatusItem.get("description") : "Unknown"

                    def orderItem = from("OrderItem")
                        .where("quoteId", quote.quoteId)
                        .queryFirst()
                    logInfo("OrderItem ${orderItem}")

                    if (orderItem) {
                        quoteData.correspondingPoId = orderItem.correspondingPoId
                    }

                    quotes.add(quoteData)
                }
            }

            context.linkedQuotes = quotes
            logInfo("CustRequest ${custRequestId} linked to Quotes: ${quotes*.quoteId} - ${quotes}")
        } else {
            logInfo("No linked quotes found for CustRequest ${custRequestId}")
        }

    } else {
        logWarning("No CustRequest found for ID: ${custRequestId}")
    }

} else {
    logWarning("Missing custRequestId parameter!")
}
