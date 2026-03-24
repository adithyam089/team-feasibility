Set supplierSet = new HashSet()

quoteItems.each { item ->
    if (item.configId) {
        supplierSet.add(item.configId)
    }
}
logInfo("tested" + quoteItems)
context.supplierList = supplierSet
context.quoteItems = quoteItems