if(parameters.quoteId && parameters.amend){
            Map serviceCtx = [
                quoteId: parameters.quoteId,
                statusId: "QUO_REVISED",
                userLogin: userLogin
        ]
        Map serviceResult = dispatcher.runSync("updateQuote", serviceCtx)
}