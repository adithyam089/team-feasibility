import javax.servlet.http.HttpServletRequestWrapper
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.order.shoppingcart.ShoppingCartEvents
import org.apache.ofbiz.security.SecurityFactory
import org.apache.ofbiz.service.ServiceUtil

if (parameters.quoteId) {

    def request = context.request
    def response = context.response
    def session = request.getSession()

    // Security and OFBiz references
    request.setAttribute("security", SecurityFactory.getInstance(delegator))
    request.setAttribute("delegator", delegator)
    request.setAttribute("dispatcher", dispatcher)
    session.setAttribute("userLogin", userLogin)

    // Fetch quote header, items, and terms
    def quotationNumber = parameters.quoteId
    logInfo("Processing Quote: ${quotationNumber}")

    def quoteHeader = from('Quote').where('quoteId', quotationNumber).queryOne()
    def quoteItems = from('QuoteItem').select('productId', 'quantity').where('quoteId', quotationNumber).queryList()
    def quoteTerms = from('QuoteTerm').where('quoteId', quotationNumber).queryList()

    if (!quoteHeader) {
        logError("Quote not found: ${quotationNumber}")
        return
    }

    // Prepare parameters for request wrapper
    def paramMap = [
        quoteId: [quotationNumber] as String[],
        orderMode: ["SALES_ORDER"] as String[],
        productStoreId: [quoteHeader.getString("productStoreId")] as String[],
        partyId: [quoteHeader.getString("partyId")] as String[],
        currencyUom: [quoteHeader.getString("currencyUomId")] as String[],
        salesChannelEnumId: [quoteHeader.getString("salesChannelEnumId")] as String[]
    ]

    // Wrap the request so events see proper parameters
    def wrappedRequest = new HttpServletRequestWrapper(request) {
        @Override
        String getParameter(String name) {
            def vals = paramMap[name]
            return vals != null && vals.size() > 0 ? vals[0] : super.getParameter(name)
        }
        @Override
        Map<String, String[]> getParameterMap() {
            return paramMap
        }
        @Override
        String[] getParameterValues(String name) {
            return paramMap[name] ?: super.getParameterValues(name)
        }
    }

    // Initialize order
    try {
        def result = ShoppingCartEvents.initializeOrderEntry(wrappedRequest, response)
        logInfo("initializeOrderEntry result: ${result}")
        if ("error".equals(result)) {
            def errMsg = wrappedRequest.getAttribute("_ERROR_MESSAGE_")
            def errList = wrappedRequest.getAttribute("_ERROR_MESSAGE_LIST_")
            if (errMsg) logError("Error Message: ${errMsg}")
            if (errList) errList.each { logError("Error List: ${it}") }
            return
        }
    } catch (Exception e) {
        logError("initializeOrderEntry threw exception: ${e.message}")
        e.printStackTrace()
        return
    }

    // Set order currency, agreement, and ship dates
    def result2 = ShoppingCartEvents.setOrderCurrencyAgreementShipDates(wrappedRequest, response)
    logInfo("setOrderCurrencyAgreementShipDates result: ${result2}")

    // Add items to cart
    quoteItems.each { item ->
        def productId = item.getString("productId")
        def quantity = item.getBigDecimal("quantity") ?: BigDecimal.ONE

        logInfo("Adding to cart: ProductID = ${productId}, Quantity = ${quantity}")

        wrappedRequest.setAttribute("add_product_id", productId)
        wrappedRequest.setAttribute("quantity", quantity.toString())

        def addResult = ShoppingCartEvents.addToCart(wrappedRequest, response)
        logInfo("addToCart result for ${productId}: ${addResult}")
    }

    // Add quote terms
    quoteTerms.each { term ->
    // Build parameter map for this term
    def termParamMap = [
        termTypeId   : [term.termTypeId ?: ""] as String[],
        termValue    : [term.termValue ?: ""] as String[],
        termDays     : [term.termDays?.toString() ?: ""] as String[],
        textValue    : [term.textValue ?: ""] as String[],
        description  : [term.description ?: ""] as String[]
    ]

    // Wrap the request so addOrderTerm sees parameters
    def termRequest = new HttpServletRequestWrapper(wrappedRequest) {
        @Override
        String getParameter(String name) {
            def vals = termParamMap[name]
            return vals != null && vals.size() > 0 ? vals[0] : super.getParameter(name)
        }
        @Override
        Map<String, String[]> getParameterMap() {
            return termParamMap
        }
        @Override
        String[] getParameterValues(String name) {
            return termParamMap[name] ?: super.getParameterValues(name)
        }
    }

    try {
        def termResult = ShoppingCartEvents.addOrderTerm(termRequest, response)
        logInfo("addOrderTerm result for ${term.termTypeId}: ${termResult}")

        // Log detailed errors if it failed
        if ("error".equals(termResult)) {
            def errMsg = termRequest.getAttribute("_ERROR_MESSAGE_")
            def errList = termRequest.getAttribute("_ERROR_MESSAGE_LIST_")
            if (errMsg) logError("addOrderTerm Error Message: ${errMsg}")
            if (errList) errList.each { logError("addOrderTerm Error List Item: ${it}") }
        }
    } catch (Exception e) {
        logError("addOrderTerm threw exception for ${term.termTypeId}: ${e.message}")
        e.printStackTrace()
    }
}


    // Clear shopping cart from request (optional)
    wrappedRequest.setAttribute("shoppingCart", null)

    logInfo("Quote ${quotationNumber} processed successfully.")
}
