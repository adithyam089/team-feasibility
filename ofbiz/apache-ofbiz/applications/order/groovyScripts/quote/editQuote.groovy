if(parameters.quoteId && parameters.amend){
            Map serviceCtx = [
                quoteId: parameters.quoteId,
                statusId: "QUO_REVISED",
                userLogin: userLogin
        ]
        Map serviceResult = dispatcher.runSync("updateQuote", serviceCtx)
}
// ===============================
// ROOT QUOTE DETECTION
// ===============================
String currentQuoteId = context.quote?.quoteId

if (currentQuoteId) {
    if (currentQuoteId.contains("_")) {
        context.rootQuoteId = currentQuoteId.substring(0, currentQuoteId.indexOf("_"))
    } else {
        context.rootQuoteId = currentQuoteId
    }
}

// ===============================
// FETCH ROOT QUOTE
// ===============================
if (context.rootQuoteId) {
    context.rootQuote = from("Quote")
            .where("quoteId", context.rootQuoteId)
            .queryOne()
}

// ===============================
// FETCH AMENDMENTS
// ===============================
if (context.rootQuoteId) {
    context.amendments = from("QuoteAmendment")
            .where("quoteId", context.rootQuoteId)
            .queryList()
}