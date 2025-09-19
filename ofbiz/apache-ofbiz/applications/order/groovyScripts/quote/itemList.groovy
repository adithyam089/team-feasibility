context.quoteCompareList = from("QuoteComparisionItemNew")
                      .where(["quoteId":parameters.quoteId,"custRequestItemSeqId":"Y"])
                      .queryList()


