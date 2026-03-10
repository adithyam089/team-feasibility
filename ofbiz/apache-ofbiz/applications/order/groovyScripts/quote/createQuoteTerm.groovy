import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.order.shoppingcart.ShoppingCart
import org.apache.ofbiz.order.shoppingcart.ShoppingCartItem
import org.apache.ofbiz.product.config.ProductConfigWorker
import org.apache.ofbiz.product.config.ProductConfigWrapper
import org.apache.ofbiz.service.ExecutionServiceException
import org.apache.ofbiz.service.ModelService
import org.apache.ofbiz.service.ServiceUtil

if (parameters.quoteId) {
    logInfo("quoteId: ${parameters.quoteId}")
    
    if (parameters.sender) {   // ✅ fixed here
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").queryList()
        defaultTerms.each { GenericValue defaultItem ->
            Map serviceCtx = [:]
            serviceCtx.putAll(defaultItem)        // copy GenericValue fields
            serviceCtx.quoteId = parameters.quoteId
            serviceCtx.userLogin = userLogin      // required for services

            Map result = run service: "createQuoteTerm", with: serviceCtx
            if (ServiceUtil.isError(result)) {
                logError("createQuoteTerm failed: ${ServiceUtil.getErrorMessage(result)}")
            }
        }
    }
}

if (parameters.workOrderId) {
    logInfo("quoteId: ${parameters.workOrderId}")

    if (parameters.sender) {   // ✅ fixed here
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                workOrderId: parameters.workOrderId,
                workOrderItemSeqId: term.get("quoteTermId"), // will be "111"
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createWorkOrderTerm", serviceCtx)
        }
    }
}
