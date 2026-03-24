def supplierList = []

def tempMap = new HashMap()

quoteItems.each { item ->
    if (item.configId && !item.skillTypeId) {

        def supplierId = item.configId

        if (!tempMap.containsKey(supplierId)) {
            tempMap.put(supplierId, [
                supplierId: supplierId,
                items: new ArrayList()
            ])
        }

        tempMap.get(supplierId).items.add(item)
    }
}

// Convert map → list (VERY IMPORTANT for FTL)
supplierList = new ArrayList(tempMap.values())

context.supplierList = supplierList