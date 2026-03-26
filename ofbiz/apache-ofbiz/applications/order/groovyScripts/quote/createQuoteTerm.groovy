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
logInfo("quoteId: ${order}")
def statusCloseCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("termType", EntityOperator.NOT_EQUAL, "BOITEMS"),
        EntityCondition.makeCondition("termType", EntityOperator.NOT_EQUAL, "RAW_MATERIAL"),
        EntityCondition.makeCondition("termType", EntityOperator.NOT_EQUAL, "CASTING1"),
        EntityCondition.makeCondition("termType", EntityOperator.NOT_EQUAL, "CASTING"),
         EntityCondition.makeCondition("termType", EntityOperator.NOT_EQUAL, "FORGINGS"),
    ], EntityOperator.AND)
if (parameters.quoteId) {
    logInfo("quoteId: ${parameters.quoteId}")
    
    if (parameters.sender) {  
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where(statusCloseCond).queryList()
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

    if (parameters.sender) {   
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where(statusCloseCond).queryList()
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


if (parameters.orderId) {
    logInfo("orderId: ${parameters.orderId}")
    logInfo("It is working Here")
    if (parameters.termType == "forging") {   
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where("termType","FORGINGS").queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                orderId: parameters.orderId,
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createOrderTerm", serviceCtx)
        }
        logInfo("It is working Here forging")
    } else if(parameters.termType == "casting1") {
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where("termType","CASTING").queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                orderId: parameters.orderId,
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createOrderTerm", serviceCtx)
             
        }
        logInfo("It is working Here forging")
    } else if(parameters.termType == "casting2") {
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where("termType","CASTING1").queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                orderId: parameters.orderId,
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createOrderTerm", serviceCtx)
        }
         logInfo("It is working Here forging")
    } else if(parameters.termType == "rawMaterial") {
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where("termType","RAW_MATERIAL").queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                orderId: parameters.orderId,
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createOrderTerm", serviceCtx)
        }
    } else if (parameters.termType == "boItems"){
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where("termType","BOITEMS").queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                orderId: parameters.orderId,
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createOrderTerm", serviceCtx)
        }
    } else if (parameters.termType == "saleOrder"){
        List<GenericValue> defaultTerms = from("QuoteDefaultTerm").where(statusCloseCond).queryList()
        defaultTerms.each { term ->
            Map serviceCtx = [
                orderId: parameters.orderId,
                termTypeId: term.get("termTypeId"),
                description: term.get("description"),
                userLogin: userLogin
            ]
            dispatcher.runSync("createOrderTerm", serviceCtx)
        }
    }
}
