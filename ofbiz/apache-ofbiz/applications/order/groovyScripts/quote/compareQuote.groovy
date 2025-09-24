import java.text.SimpleDateFormat

quoteCompareList = from("QuoteComparisionItemNew")
                      .where("quoteId", parameters.quoteId)
                      .queryList()

def suppliers = quoteCompareList*.supplierId.unique()
context.quoteId = parameters.quoteId

// Group by productId
def grouped = quoteCompareList.groupBy { it.productId }

def df = new SimpleDateFormat("yyyy-MM-dd")

def tableData = grouped.collect { productId, rows ->
    def row = [productId: productId, quantity: rows[0].quantity]
    def amounts = []  // collect all final amounts for lowest price

    suppliers.each { sup ->
        def match = rows.find { it.supplierId == sup }
        if (match) {
            def discountPct = (match.discount ? new BigDecimal(match.discount) : BigDecimal.ZERO)
            def discountAmount = match.selectedAmount * discountPct / 100
            def finalAmount = match.selectedAmount ? (
                match.selectedAmount - discountAmount
            ) : null

            if (finalAmount != null) {
                amounts << finalAmount
            }

            row[sup] = [
                compItemId: match.compItemId,
                amount    : finalAmount,         // keep as number (not String.format)
                discount  : discountAmount,      // keep as number
                date      : match.estimatedDeliveryDate ? df.format(match.estimatedDeliveryDate) : "",
                frozen    : (match.custRequestItemSeqId == "Y")
            ]
        } else {
            row[sup] = [
                compItemId: "",
                amount    : null,
                discount  : BigDecimal.ZERO,
                date      : "",
                frozen    : false
            ]
        }
    }

    // add lowest price for this product row
    row.lowestPrice = amounts ? amounts.min() : null

    return row
}

context.suppliers = suppliers
context.tableData = tableData

logInfo("Suppliers: " + suppliers)
logInfo("TableData: " + tableData)
