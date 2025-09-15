context.workorder=from('WorkOrderHeader').where('quoteId',parameters.quoteId).queryFirst()
context.custRequestId=from('QuoteItem').where('quoteId',parameters.quoteId).queryFirst()

logInfo('It is Info'+ context.custRequestId)