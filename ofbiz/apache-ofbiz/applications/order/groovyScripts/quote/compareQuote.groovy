import java.text.SimpleDateFormat

quoteCompareList = from("QuoteComparisionItemNew")
                      .where("quoteId", parameters.quoteId)
                      .queryList()

def suppliers = quoteCompareList*.supplierId.unique()
context.quoteId=parameters.quoteId
// Group by productId
def grouped = quoteCompareList.groupBy { it.productId }

def df = new SimpleDateFormat("yyyy-MM-dd")

def tableData = grouped.collect { productId, rows ->
    def row = [productId: productId, quantity: rows[0].quantity]
    suppliers.each { sup ->
        def match = rows.find { it.supplierId == sup }
        row[sup] = match ? [
            compItemId: match.compItemId,
            amount    : match.selectedAmount ? String.format("%.2f", match.selectedAmount) : "",
            date      : match.estimatedDeliveryDate ? df.format(match.estimatedDeliveryDate) : "",
            frozen    : (match.custRequestItemSeqId == "Y")  // ✅ add frozen flag
        ] : [
            compItemId: "",
            amount    : "",
            date      : "",
            frozen    : false
        ]
    }
    return row
}
context.tableData = tableData

context.suppliers = suppliers
context.tableData = tableData

logInfo("Suppliers: " + suppliers)
logInfo("TableData: " + tableData)
