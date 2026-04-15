/*
 * Licensed to the Apache Software Foundation (ASF) under one
 * or more contributor license agreements.  See the NOTICE file
 * distributed with this work for additional information
 * regarding copyright ownership.  The ASF licenses this file
 * to you under the Apache License, Version 2.0 (the
 * "License"); you may not use this file except in compliance
 * with the License.  You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */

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

/**
 * Set the Quote status to ordered.
 */
def checkUpdateQuoteStatus() {
    GenericValue quote = from('Quote').where(parameters).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteDoesNotExists', locale))
    }
    quote.statusId = 'QUO_ORDERED'
    quote.store()
    return success()
}

/**
 * Get new Quote sequence Id.
 */
def getNextQuoteId() {
    // Try to find PartyAcctgPreference for parameters.partyId, see if we need any special quote number sequencing
    GenericValue partyAcctgPreference = from('PartyAcctgPreference').where('partyId', parameters.partyId).queryOne()
    logInfo("In getNextQuoteId partyId is [${parameters.partyId}], partyAcctgPreference: ${partyAcctgPreference}")

    Map customMethod = null
    if (partyAcctgPreference) {
        customMethod = partyAcctgPreference.getRelatedOne('QuoteCustomMethod', false)
    } else {
        logWarning("Acctg preference not defined for partyId [${parameters.partyId}]")
    }

    String customMethodName
    if (customMethod?.customMethodName) {
        customMethodName = customMethod.customMethodName
    } else if (partyAcctgPreference?.oldQuoteSequenceEnumId == 'QTESQ_ENF_SEQ') {
        // Retrieve service from deprecated enumeration
        customMethodName = 'quoteSequenceEnforced'
    }

    String quoteId
    if (customMethodName) {
        Map serviceResult = run service: customMethodName, with: [
            partyId: parameters.partyId,
            partyAcctgPreference: partyAcctgPreference
        ]
        quoteId = serviceResult.quoteId
    } else {
        // Default to the default sequencing: QTESQ_STANDARD
        quoteId = parameters.quoteId
        if (quoteId) {
            GenericValue quote = from('Quote').where('quoteId', quoteId).queryOne()
            if (quote) {
                // Return alert if ID already exists
                return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteIdAlreadyExists', [quoteId: quoteId], locale))
            } else {
                // Check the provided ID
                String errorMessage = UtilValidate.checkValidDatabaseId(quoteId)
                if (errorMessage) {
                    return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteGetNextIdError', locale) + errorMessage)
                }
            }
        } else {
            quoteId = delegator.getNextSeqId("Quote")
        }
    }

    if (partyAcctgPreference) {
        quoteId = "${partyAcctgPreference.quoteIdPrefix?:''}${quoteId}"
    }
    return [successMessage: null, quoteId: quoteId]
}

/**
 * Enforced Sequence (no gaps, per organization).
 */
def quoteSequenceEnforced() {
    logInfo('In getNextQuoteId sequence enum Enforced')
    GenericValue partyAcctgPreference = parameters.partyAcctgPreference
    // This is sequential sequencing, we can't skip a number, also it must be a unique sequence per partyIdFrom

    partyAcctgPreference.lastQuoteNumber = partyAcctgPreference.lastQuoteNumber ? partyAcctgPreference.lastQuoteNumber + 1: new Long('1')

    partyAcctgPreference.store()
    return [successMessage: null, quoteId: partyAcctgPreference.lastQuoteNumber]
}

/**
 * Create a new Quote.
 */def createQuote() {

    if (parameters.partyId
            && parameters.partyId != userLogin.partyId
            && !security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuote', locale))
    }

    // ===============================
    // VALIDATION
    // ===============================
    if (!parameters.seriesComment) {
        return error("Series Comment is required (RM / BO / MS / ASSET / MW / SUB)")
    }

    String inputId = parameters.seriesComment
    logInfo("INPUT genId = '${inputId}'")

    GenericValue newEntity = makeValue('Quote', parameters)
    newEntity.statusId = parameters.statusId ?: 'QUO_CREATED'

    GenericValue numberSeries = from("NumberSeries")
            .where(
                        "seriesType", "QUO",
                        "seriesComment", seriesComment
                )
            .queryFirst()
    logInfo("tested" + numberSeries)
    if (!numberSeries) {
        return error("Invalid Series selection: ${inputId}")
    }

    if (!"QUO".equalsIgnoreCase(numberSeries.seriesType?.toString()?.trim())) {
        return error("Selected Series is not valid for Quote")
    }
    Calendar cal = Calendar.getInstance()
    int year = cal.get(Calendar.YEAR)
    int month = cal.get(Calendar.MONTH) + 1

    int startYear
    int endYear

    if (month >= 4) {
        startYear = year % 100
        endYear = (year + 1) % 100
    } else {
        startYear = (year - 1) % 100
        endYear = year % 100
    }
    String fy = String.format("%02d%02d", startYear, endYear)
    String baseSeries = numberSeries.series ?: "QUO"
    String nsComment  = numberSeries.seriesComment?.toString()?.trim()

    String prefix = baseSeries + "/" + nsComment + "/"
    String suffix = "/" + fy
    nextSeq = numberSeries.seriesSequence
    logInfo("Tested" + numberSeries.seriesSequence)
    newEntity.quoteId = prefix +"0"+nextSeq + suffix
    newEntity.seriesComment = parameters.seriesComment

    logInfo("GENERATED QUOTE ID = " + newEntity.quoteId)
    numberSeries.seriesSequence = nextSeq + 1
    numberSeries.store()
    // ===============================
    // SAVE
    // ===============================
    try {
        newEntity.create()
    } catch (Exception e) {
        logError("QUOTE CREATION FAILED: " + e.getMessage())
        return error("Unable to create Quote. Possible duplicate or DB issue.")
    }

    // ===============================
    // ROLES (UNCHANGED)
    // ===============================
    if (parameters.partyId != userLogin.partyId) {
        run service: 'createQuoteRole', with: [
                quoteId   : newEntity.quoteId,
                partyId   : userLogin.partyId,
                roleTypeId: 'REQ_TAKER'
        ]
    }

    GenericValue productStore
    if (parameters.productStoreId) {
        productStore = from('ProductStore')
                .where('productStoreId', parameters.productStoreId)
                .queryOne()
    }

    if (productStore?.payToPartyId) {
        run service: 'createQuoteRole', with: [
                quoteId   : newEntity.quoteId,
                partyId   : productStore.payToPartyId,
                roleTypeId: 'INTERNAL_ORGANIZATIO'
        ]
    }

    def msg = UtilProperties.getMessage('OrderUiLabels', 'OrderOrderQuoteCreatedSuccessfully', locale)

    return [
            successMessage: msg,
            quoteId      : newEntity.quoteId
    ]
}
/**
 * Update an existing quote.
 * @return quoteId
 */
def updateQuote() {
    if (!security.hasEntityPermission('ORDERMGR', '_UPDATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunUpdateQuote', locale))
    }
    quoteId = parameters.quoteId
    GenericValue quote = from('Quote').where('quoteId', quoteId).queryOne()

    if (!parameters.statusId) {
        parameters.statusId = quote.statusId
    }
    if(parameters.statusId == "QUO_SUBMITTED" && quote.quoteTypeId == "QUOTE_COMPARSION"){
        String workOrderLabel = quote.quoteName ? "${quote.quoteName} [${quoteId}]" : "Quotation [${quoteId}]"
        String actionUrl = "/ordermgr/control/ViewQuote?quoteId=${quoteId}"
        Map notificationContext = [
                sourceType      : "OrderPurchaseQuote",
                sourceId        : quoteId,
                notificationType: "quote",
                eventType       : "QUOTE_SUBMITTED",
                title           : "Quote is Submitted for Approval",
                message         : "Approval required: ${workOrderLabel}",
                actionUrl       : actionUrl,
                actorUserLoginId: userLogin?.userLoginId
        ]
        def notificationResult = dispatcher.runSync("createAppNotification", [
                *: notificationContext,
                userLogin: userLogin
        ])
        if ("error".equals(notificationResult.responseMessage)) {
            request.setAttribute("_ERROR_MESSAGE_", notificationResult.errorMessage ?: "Unable to send work order notification.")
            context.responseMessage = "error"
            return "error"
        }
        logInfo("Sending centralized work order notification for workOrderId=${quoteId}")
    }
    if(parameters.statusId == "QUO_APPROVED" && quote.quoteTypeId == "QUOTE_COMPARSION") {
        notification=from('AppNotification').where(["sourceType":"OrderPurchaseQuote","sourceId":quoteId]).queryFirst()
        if(notification){
            notification.statusId="Approved"
            notification.store()
        }
    }
    if(parameters.statusId == "QUO_SUBMITTED" && quote.quoteTypeId != "QUOTE_COMPARSION"){
        String workOrderLabel = quote.quoteName ? "${quote.quoteName} [${quoteId}]" : "Quotation [${quoteId}]"
        String actionUrl = "/ordermgr/control/ViewQuote?quoteId=${quoteId}"
        Map notificationContext = [
                sourceType      : "OrderSaleQuote",
                sourceId        : quoteId,
                notificationType: "quote",
                eventType       : "QUOTE_SUBMITTED",
                title           : "Quote is Submitted for Approval",
                message         : "Approval required: ${workOrderLabel}",
                actionUrl       : actionUrl,
                actorUserLoginId: userLogin?.userLoginId
        ]
        def notificationResult = dispatcher.runSync("createAppNotification", [
                *: notificationContext,
                userLogin: userLogin
        ])
        if ("error".equals(notificationResult.responseMessage)) {
            request.setAttribute("_ERROR_MESSAGE_", notificationResult.errorMessage ?: "Unable to send work order notification.")
            context.responseMessage = "error"
            return "error"
        }
        logInfo("Sending centralized work order notification for workOrderId=${quoteId}")
    }
    if(parameters.statusId == "QUO_APPROVED" && quote.quoteTypeId != "QUOTE_COMPARSION") {
        notification=from('AppNotification').where(["sourceType":"OrderSaleQuote","sourceId":quoteId]).queryFirst()
        if(notification){
            notification.statusId="Approved"
            notification.store()
        }
    }
    if (parameters.statusId != quote.statusId) {
        // Check if the status change is a valid change.
        GenericValue validChange = from("StatusValidChange").where('statusId', quote.statusId, 'statusIdTo', parameters.statusId).queryOne()

        if (!validChange) {
            logError("The status change from ${quote.statusId} to ${parameters.statusId} is not a valid change")
            // FIXME : LABEL :D
            return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteStatusChangeIsNotValid', locale))
        }
    }

    quote.setNonPKFields(parameters)
    quote.store()

    return success(UtilProperties.getMessage('OrderUiLabels', 'OrderOrderQuoteUpdatedSuccessfully', locale))
}

/**
 * Copy an existing Quote.
 */
def copyQuote() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCopyQuote', locale))
    }
    GenericValue quote = from('Quote').where(parameters).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteDoesNotExists', locale))
    }
    Map serviceResult = run service: 'createQuote', with: [*:quote, statusId: null]
    String quoteIdTo = serviceResult.quoteId

    // Copy quoteItems.
    if ('Y' == parameters.copyQuoteItems) {
        List quoteItems = quote.getRelated('QuoteItem', null, null, false)
        for (GenericValue quoteItem : quoteItems) {
            Map serviceContext = dctx.makeValidContext('createQuoteItem', ModelService.IN_PARAM, [*: quoteItem, quoteId: quoteIdTo, userLogin: userLogin])
            serviceResult = dispatcher.runSync('createQuoteItem', serviceContext)
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
        }
    }

    // Copy quoteAdjustments.
    if ('Y' == parameters.copyQuoteAdjustments) {
        List quoteAdjustments = quote.getRelated('QuoteAdjustment', null, null, false)
        for (GenericValue quoteAdjustement : quoteAdjustments) {
            if (!quoteAdjustment.quoteItemSeqId) {
                Map serviceContext = dctx.makeValidContext('createQuoteAdjustment', ModelService.IN_PARAM, [*: quoteAdjustement, quoteId: quoteIdTo, userLogin: userLogin])
                serviceResult = dispatcher.runSync('createQuoteAdjustment', serviceContext)
                if (ServiceUtil.isError(serviceResult)) {
                    return serviceResult
                }
            }
        }
    }

    // Copy quoteRoles.
    if ('Y' == parameters.copyQuoteRoles) {
        List quoteRoles = quote.getRelated('QuoteRole', null, null, false)
        for (GenericValue quoteRole : quoteRoles) {
            if (quoteRole.roleTypeId != 'REQ_TAKER') {
                Map serviceContext = dctx.makeValidContext('createQuoteRole', ModelService.IN_PARAM, [*: quoteRole, quoteId: quoteIdTo, userLogin: userLogin])
                serviceResult = dispatcher.runSync('createQuoteRole', serviceContext)
                if (ServiceUtil.isError(serviceResult)) {
                    return serviceResult
                }
            }
        }
    }

    // Copy quoteAttributes.
    if ('Y' == parameters.copyQuoteAttributes) {
        List quoteAttributes = quote.getRelated('QuoteAttribute', null, null, false)
        for (GenericValue quoteAttribute : quoteAttributes) {
            Map serviceContext = dctx.makeValidContext('createQuoteAttribute', ModelService.IN_PARAM, [*: quoteAttribute, quoteId: quoteIdTo, userLogin: userLogin])
            serviceResult = dispatcher.runSync('createQuoteAttribute', serviceContext)
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
        }
    }

    // Copy quoteCoefficients.
    if ('Y' == parameters.copyQuoteCoefficients) {
        List quoteCoefficients = quote.getRelated('QuoteCoefficient', null, null, false)
        for (GenericValue quoteCoefficient : quoteCoefficients) {
            Map serviceContext = dctx.makeValidContext('createQuoteCoefficient', ModelService.IN_PARAM, [*: quoteCoefficient, quoteId: quoteIdTo, userLogin: userLogin])
            serviceResult = dispatcher.runSync('createQuoteCoefficient', serviceContext)
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
        }
    }

    // Copy quoteTerms.
    if ('Y' == parameters.copyQuoteTerms) {
        List quoteTerms = quote.getRelated('QuoteTerm', null, null, false)
        for (GenericValue quoteTerm : quoteTerms) {
            Map serviceContext = dctx.makeValidContext('createQuoteTerm', ModelService.IN_PARAM, [*: quoteTerm, quoteId: quoteIdTo, userLogin: userLogin])
            serviceResult = dispatcher.runSync('createQuoteTerm', serviceContext)
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
        }
    }
    def msg = UtilProperties.getMessage('OrderUiLabels', 'OrderOrderQuoteCreatedSuccessfully', locale);
    return [successMessage: msg, quoteId: quoteIdTo]
}

def ensureWorkEffortAndCreateQuoteWorkEffort() {
    String workEffortId = parameters.workEffortId
    if (!workEffortId) {
        Map serviceResult = run service: 'createWorkEffort', with: parameters
        if (ServiceUtil.isError(serviceResult)) {
            return serviceResult
        }
        workEffortId = serviceResult.workEffortId
    }
    Map createQuoteWorkEffortInMap = [quoteId: parameters.quoteId, workEffortId: workEffortId]
    Map serviceResult
    try {
        serviceResult = run service: 'createQuoteWorkEffort', with: createQuoteWorkEffortInMap
    } catch (ExecutionServiceException e) {
        serviceResult = ServiceUtil.returnError(e.toString())
    }
    serviceResult.workEffortId = workEffortId
    return serviceResult
}
/**
 * Create a new QuoteItem, calculate the quoteUnitPrice from config or productPrice if not given.
 */
def createQuoteItem() {
    GenericValue quote = from('Quote').where(parameters).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteDoesNotExists', locale))
    }
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteItem', locale))
    }
    GenericValue quoteItem = delegator.makeValidValue('QuoteItem', parameters)
    quoteItemTester = from('QuoteItem').where(['productId':parameters.productId,"quoteId":parameters.quoteId]).queryFirst()
     if (quoteItemTester) {
        return
    }
    if (!quoteItem.quoteItemSeqId) {
        delegator.setNextSubSeqId(quoteItem, 'quoteItemSeqId', 5, 1)
    }

    if (!parameters.quoteUnitPrice && parameters.productId) {
        GenericValue product = from('Product').where(parameters).cache().queryOne()
        if (product?.isVirtual == 'Y') {
            return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderCannotAddVirtualProductToQuote', locale))
        }
        if (product?.productTypeId?.startsWith('AGGREGATED')
                && parameters.configId) {
            ProductConfigWrapper configWrapper = ProductConfigWorker.loadProductConfigWrapper(delegator, dispatcher, parameters.configId, product.productId, null, null, null, null, locale, userLogin)
            quoteItem.quoteUnitPrice = configWrapper.getTotalPrice()
        } else {
            Map serviceResult = run service: 'calculateProductPrice', with: [
                product: product,
                quantity: quoteItem.quantity,
                amount: parameters.selectedAmount
            ]
            quoteItem.quoteUnitPrice = serviceResult.price
        }
    }
    quoteItem.create()
    return [successMessage: null, quoteId: quoteItem.quoteId, quoteItemSeqId: quoteItem.quoteItemSeqId]
}

/**
 * Update an existing QuoteItem.
 */
def updateQuoteItem() {
    if (!security.hasEntityPermission('ORDERMGR', '_UPDATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunUpdateQuoteItem', locale))
    }

    Map pksQuoteItem = [quoteId: parameters.quoteId, quoteItemSeqId: parameters.quoteItemSeqId]
    GenericValue quoteItem = from('QuoteItem').where(pksQuoteItem).queryOne()
    if (!quoteItem) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteItemDoesNotExists', locale))
    }
    quoteItem.setNonPKFields(parameters)
    quoteItem.store()
    return success()
}

/**
 * Remove a QuoteItem.
 */
def removeQuoteItem() {
    Map pksQuoteItem = [quoteId: parameters.quoteId, quoteItemSeqId: parameters.quoteItemSeqId]
    GenericValue quoteItem = from('QuoteItem').where(pksQuoteItem).queryOne()
    if (!quoteItem) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteItemDoesNotExists', locale))
    }
    delegator.removeByAnd('QuoteTerm', pksQuoteItem)
    delegator.removeByAnd('QuoteAdjustment', pksQuoteItem)
    quoteItem.remove()
    return success()
}

/**
 * Copy an existing QuoteItem.
 */
def copyQuoteItem() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCopyQuoteItem', locale))
    }
    GenericValue quoteItem = from('QuoteItem').where(parameters).queryOne()
    if (!quoteItem) {
        return error(UtilProperties.getMessage('OrderUiLabels', 'OrderQuoteItemDoesNotExists', locale))
    }
    Map input = [
        userLogin: userLogin,
        *: quoteItem,
        quoteId: parameters.quoteIdTo,
        quoteItemSeqId: parameters.quoteItemSeqIdTo
    ]
    if (!parameters.quoteIdTo && !parameters.quoteItemSeqIdTo) {
        input.quoteItemSeqId = null
    }
    Map serviceResult = run service: 'createQuoteItem', with: input
    if ('Y' == parameters.copyQuoteAdjustments) {
        List quoteAdjustments = quoteItem.getRelated('QuoteAdjustment', null, null, false)
        for (GenericValue quoteAdjustment : quoteAdjustments) {
            Map serviceContext = dctx.makeValidContext('createQuoteAdjustment', ModelService.IN_PARAM, [*: quoteAdjustment, quoteId: parameters.quoteIdTo, quoteItemSeqId: parameters.quoteItemSeqIdTo, userLogin: userLogin])
            serviceResult = dispatcher.runSync('createQuoteAdjustment', serviceContext)
            if (ServiceUtil.isError(serviceResult)) {
                return serviceResult
            }
        }
    }

    return success()
}

/**
 * Create a new Quote and QuoteItem for a given CustRequest.
 */
def createQuoteAndQuoteItemForRequest() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteAndQuoteItemForRequest', locale))
    }
    GenericValue custRequest = from('CustRequest').where(parameters).queryOne()
    GenericValue custRequestItem = from('CustRequestItem').where(parameters).queryOne()
    if (!custRequest) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderErrorCustRequestWithIdDoesntExist', locale))
    }

    Map input = [
        userLogin: userLogin,
        *: parameters,
        *: custRequest,
        quoteTypeId: 'PROPOSAL',
        partyId: custRequest.fromPartyId,
        quoteName: custRequest.custRequestName,
        currencyUomId: custRequest.maximumAmountUomId
    ]
    if (!input.statusId) {
        input.statusId = 'QUO_CREATED'
    }
    Map serviceResult = run service: 'createQuote', with: input
    String quoteId = serviceResult.quoteId

    serviceResult = run service: 'createQuoteItem', with: [
        *: custRequestItem,
        comments: custRequestItem.story,
        quoteId: quoteId
    ]
    String quoteItemSeqId = serviceResult.quoteItemSeqId

    // copy the roles from the request to the quote
    List custRequestParties = from('CustRequestParty').where(custRequestId: custRequest.custRequestId).queryList()
    custRequestParties?.each { GenericValue custPartyRole ->
        serviceResult = run service: 'createQuoteRole', with: [*: custPartyRole, quoteId: quoteId]
    }

    return [successMessage: null, quoteId: quoteId, quoteItemSeqId: quoteItemSeqId]
}

/**
 * Create a Quote from a ShoppingCart.
 */
def createQuoteFromCart() {
    ShoppingCart cart = (ShoppingCart) parameters.cart

    Map createQuoteInMap = parameters
    createQuoteInMap.partyId = cart.getPartyId()

    if (createQuoteInMap.partyId
            && createQuoteInMap.partyId != userLogin.partyId
            && !security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteFromCart', locale))
    }

    createQuoteInMap.currencyUomId = cart.getCurrency()
    createQuoteInMap.salesChannelEnumId = cart.getChannelType()

    String orderType = cart.getOrderType()
    if (orderType && orderType == 'SALES_ORDER') {
        createQuoteInMap.productStoreId = cart.getProductStoreId()
        createQuoteInMap.quoteTypeId = 'PRODUCT_QUOTE'
    }
    if (orderType && orderType == 'PURCHASE_ORDER') {
        createQuoteInMap.quoteTypeId = 'PURCHASE_QUOTE'
    }

    createQuoteInMap.statusId = 'QUO_CREATED'

    Map serviceResult = run service: 'createQuote', with: createQuoteInMap
    GenericValue quote = from('Quote').where('quoteId', serviceResult.quoteId).queryOne()

    cart.items()?.each { ShoppingCartItem item ->
        Map createQuoteItemInMap = [userLogin: userLogin, locale: locale]
        if (item.getIsPromo()) {
            createQuoteItemInMap.isPromo = 'Y'
        }
        if (item.getConfigWrapper()) {
            createQuoteItemInMap.configId = item.getConfigWrapper().getConfigId()
        }

        if (parameters.applyStorePromotions != 'N' || createQuoteItemInMap.isPromo != 'Y') {
            createQuoteItemInMap.quoteId = quote.quoteId
            createQuoteItemInMap.productId = item.getProductId()
            createQuoteItemInMap.quantity = item.getQuantity()
            createQuoteItemInMap.selectedAmount = item.getSelectedAmount()
            createQuoteItemInMap.quoteUnitPrice = item.getBasePrice()
            createQuoteItemInMap.comments = item.getItemComment()
            createQuoteItemInMap.reservStart = item.getReservStart()
            createQuoteItemInMap.reservLength = item.getReservLength()
            createQuoteItemInMap.reservPersons = item.getReservPersons()

            Map serviceQuoteItemResult = run service: 'createQuoteItem', with: createQuoteItemInMap
            //and the quoteItemSeqId is assigned to the shopping cart item (as orderItemSeqId)
            item.setOrderItemSeqId(serviceQuoteItemResult.quoteItemSeqId)
        }
        if (parameters.applyStorePromotions != 'N') {
            cart.makeAllQuoteAdjustments()?.each { GenericValue adjustment ->
                adjustment.quoteId = quote.quoteId
                adjustment.quoteAdjustmentId = delegator.getNextSeqId('QuoteAdjustment')
                adjustment.create()
            }
        }
    }
    return [successMessage: null, quoteId: quote.quoteId]
}

/**
 * Create a Quote from a Shopping List.
 */
def createQuoteFromShoppingList() {
    Map serviceResult = run service: 'loadCartFromShoppingList', with: parameters
    serviceResult = run service: 'createQuoteFromCart', with: [
        cart: serviceResult.shoppingCart,
        applyStorePromotions: parameters.applyStorePromotions
    ]
    return [successMessage: null, quoteId: serviceResult.quoteId]
}

/**
 * Auto update a QuoteItem price.
 */
def autoUpdateQuotePrice() {
    if (!security.hasEntityPermission('ORDERMGR', '_UPDATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunAutoUpdateQuotePrice', locale))
    }
    GenericValue quoteItem = from('QuoteItem').where(parameters).queryOne()
    if (!quoteItem) {
        return error(UtilProperties.getMessage('OrderUiLabels', 'OrderQuoteItemDoesNotExists', locale))
    }
    if (parameters.manualQuoteUnitPrice) {
        quoteItem.quoteUnitPrice = parameters.manualQuoteUnitPrice
    } else if (parameters.defaultQuoteUnitPrice) {
        quoteItem.quoteUnitPrice = parameters.defaultQuoteUnitPrice
    }
    quoteItem.store()
    return success()
}

/**
 * Create a Quote from a CustRequest.
 */
def createQuoteFromCustRequest() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteFromCustRequest', locale))
    }
    logInfo('parameters.custRequestId')
    GenericValue custRequest = from('CustRequest').where('custRequestId', parameters.custRequestId).queryOne()

    // Error if request type not equals to RF_QUOTE or RF_PUR_QUOTE
    

    Map createQuoteInMap = [
        partyId: custRequest.fromPartyId,
        productStoreId: custRequest.productStoreId,
        salesChannelEnumId: custRequest.salesChannelEnumId,
        quoteName: custRequest.custRequestName,
        description: custRequest.description,
        currencyUomId: custRequest.maximumAmountUomId,
        referenceDate:custRequest.referenceDate,
        referenceId:custRequest.referenceId,
        seriesComment:custRequest.seriesComment,
        statusId: 'QUO_CREATED'
    ]

    // Set the quoteType (product or purchase)
    if (parameters.quoteTypeId) {
        createQuoteInMap.quoteTypeId = parameters.quoteTypeId
    } else if (custRequest.custRequestTypeId == 'RF_QUOTE') {
        createQuoteInMap.quoteTypeId = 'QUOTATION'
    } else {
        createQuoteInMap.quoteTypeId = 'QUOTATION'
    }
    quoteItem = from("QuoteItem").where('custRequestId',custRequest.custRequestId).queryList()
    if(quoteItem){
        return error("Already Quote create Against this Customer Enquiry")
    }
    Map serviceResult = run service: 'createQuote', with: createQuoteInMap
    String quoteId = serviceResult.quoteId

    exprdCond = [
            EntityCondition.makeCondition('custRequestId', custRequest.custRequestId),
            EntityCondition.makeCondition('statusId', EntityOperator.NOT_EQUAL, 'CRQ_CANCELLED'),
            EntityCondition.makeCondition('statusId', EntityOperator.NOT_EQUAL, 'CRQ_REJECTED')
    ]
    custRequestItems = from('CustRequestItem').where(exprdCond).queryList()

    custRequestItems.each { GenericValue custRequestItem ->

    BigDecimal rpn = custRequestItem.rpnNumber ? 
        new BigDecimal(custRequestItem.rpnNumber.toString()) : null

    String checker = custRequestItem.rpnChecker
    if (rpn != null && rpn > 200) {
        if (checker == "Y") {
            logInfo("work Here" + custRequestItem)
             Map serviceCQIResult = run service: 'createQuoteItem', with: [*:custRequestItem, quoteId: quoteId]
        } else {
            logInfo("Skipping QuoteItem for product ${custRequestItem.productId} due to high RPN and no approval", "QUOTE_CREATE")
        }

    } else {
        Map serviceCQIResult = run service: 'createQuoteItem', with: [*:custRequestItem, quoteId: quoteId]
    }
}

    // Roles
    custRequest.getRelated('CustRequestParty', null, null, false)?.each { GenericValue custRequestParty ->
        run service: 'createQuoteRole', with: [
                quoteId: quoteId,
                partyId: custRequestParty.partyId,
                roleTypeId: custRequestParty.roleTypeId
        ]
    }

    return [successMessage: "Quote Is Created Successfuly ", quoteId: quoteId]
}


/** Create a Quote Comparsion from request */

def createQuoteComparsionFromCustRequest() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteFromCustRequest', locale))
    }
    logInfo('parameters.custRequestId')
    GenericValue custRequest = from('CustRequest').where('custRequestId', parameters.custRequestId).queryOne()

    // Error if request type not equals to RF_QUOTE or RF_PUR_QUOTE
    

    Map createQuoteInMap = [
        partyId: custRequest.fromPartyId,
        productStoreId: custRequest.productStoreId,
        salesChannelEnumId: custRequest.salesChannelEnumId,
        quoteName: custRequest.custRequestName,
        description: custRequest.description,
        currencyUomId: "INR",
        referenceDate:custRequest.referenceDate,
        referenceId:custRequest.referenceId,
        seriesComment:custRequest.seriesComment,
        statusId: 'QUO_CREATED'
    ]

    // Set the quoteType (product or purchase)
    if (parameters.quoteTypeId) {
        createQuoteInMap.quoteTypeId = parameters.quoteTypeId
    } else if (custRequest.custRequestTypeId == 'RF_QUOTE') {
        createQuoteInMap.quoteTypeId = 'QUOTATION'
    } else {
        createQuoteInMap.quoteTypeId = 'PURCHASE_QUOTE'
    }
    quoteItem = from("QuoteItem").where('custRequestId',custRequest.custRequestId).queryList()
    if(quoteItem){
        return error("Already Quote compare created Against this Request for Product Purchase")
    }
    Map serviceResult = run service: 'createQuote', with: createQuoteInMap
    String quoteId = serviceResult.quoteId

    exprdCond = [
            EntityCondition.makeCondition('custRequestId', custRequest.custRequestId),
            EntityCondition.makeCondition('statusId', EntityOperator.NOT_EQUAL, 'CRQ_CANCELLED'),
            EntityCondition.makeCondition('statusId', EntityOperator.NOT_EQUAL, 'CRQ_REJECTED')
    ]
    

    List custRequestItems = from('CustRequestItem').where(exprdCond).queryList()

    custRequestItems.each { GenericValue custRequestItem ->
        if(custRequestItem.productId != null){
            Map serviceCQIResult = run service: 'createQuoteItem', with: [*:custRequestItem, quoteId: quoteId]
        }
    }

    // Roles
    custRequest.getRelated('CustRequestParty', null, null, false)?.each { GenericValue custRequestParty ->
        run service: 'createQuoteRole', with: [
                quoteId: quoteId,
                partyId: custRequestParty.partyId,
                roleTypeId: custRequestParty.roleTypeId
        ]
    }
   
    return [successMessage: null, quoteId: quoteId]
}
def extractQuoteData(){
    quoteItemData=parameters.supplierQuoteData
    
    quoteitem=quoteItemData.items
    logInfo('Supplier items' + quoteitem)
  quoteitem.each { item ->
    logInfo('list: ' + item)
    def quoteItemParams = [
        quoteId            : quoteItemData.quoteId,
        quoteReceiveDateDate: quoteItemData.quotationDate,
        supplierId         : quoteItemData.supplierId,
        customerQuote           : quoteItemData.quotationNo,
        productId          : item.productId,
        quantity           : item.quantity,
        discount            :item.discount,
        estimatedDeliveryDate:item.deliveryDate,
        selectedAmount              : item.price
    ]

    GenericValue quoteItemGV = delegator.makeValidValue('QuoteComparisionItemNew', quoteItemParams)
    delegator.setNextSubSeqId(quoteItemGV, 'compItemId', 3, 1)
    quoteItemGV.create()

    logInfo('Supplier: ' + quoteItemParams)
}
}
def QuoteFinalService(){
    listOfItemIds=parameters.finalPriceListIds
    (0..<listOfItemIds.size()-1).each{ i ->
    def data = listOfItemIds[i]
         def quoteItemParams = [
        compItemId: data
    ]
    quoteCompareList = from("QuoteComparisionItemNew")
                      .where("compItemId", data)
                      .queryFirst()
    quoteCompareList.custRequestItemSeqId="Y"  

    quoteCompareList.store()         
    logInfo('Supplier: working')
    GenericValue quoteItemGV = delegator.makeValidValue('FinalPriceCollector', quoteItemParams)
    delegator.setNextSubSeqId(quoteItemGV, 'finalId', 3, 1)
    quoteItemGV.create()
    def discountPct = (quoteCompareList.discount ? new BigDecimal(quoteCompareList.discount) : BigDecimal.ZERO)
            def discountAmount = quoteCompareList.selectedAmount * discountPct / 100
            def finalAmount = quoteCompareList.selectedAmount ? (
                quoteCompareList.selectedAmount - discountAmount
            ) : null
    def quoteItem=from('QuoteItem').where(["quoteId":quoteCompareList.quoteId,"productId":quoteCompareList.productId]).queryFirst()
    // supplier stored
    quoteItem.configId=quoteCompareList.supplierId
    // amount for individual item
    quoteItem.quoteUnitPrice = quoteCompareList.selectedAmount
    // discount store in this variable only foe the quote compare
    quoteItem.leadTimeDays = discountPct
    quoteItem.store()
    // logInfo("It is working" + quoteItem)
    // def serviceContext = [
    //             productId            : quoteCompareList.productId,
    //             partyId              : quoteCompareList.supplierId,
    //             currencyUomId        : "INR", // default if null
    //             lastPrice            : finalAmount ?: 0,
    //             discount             : discountPct ,
    //             lastOrderQuantity : quoteCompareList.quantity ?: 1,
    //              userLogin: userLogin,
    //              availableFromDate:UtilDateTime.nowTimestamp(),
    //              supplierProductId:quoteCompareList.productId,
    //         ]
    // logInfo("It is working" + serviceContext)
            // Call the createSupplierProduct service
    //         Map serviceResult = dispatcher.runSync("createSupplierProduct", serviceContext)

    //         if (ServiceUtil.isError(serviceResult)) {
    //             logError("Failed to create SupplierProduct for compItemId  ${serviceResult}")
    //         } else {
    //             logInfo("SupplierProduct created successfully for compItemId ")
    //         }
    }
    context.quoteId=listOfItemIds[-1]
}
def createQuoteComparsionItem() {

    GenericValue quote = from('Quote').where(parameters).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteDoesNotExists', locale))
    }
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteItem', locale))
    }
    GenericValue quoteItem = delegator.makeValidValue('QuoteComparisionItemNew', parameters)

    logInfo("supplier Id" + quoteItem.supplierId)
    delegator.setNextSubSeqId(quoteItem, 'compItemId', 3, 1)
    quoteItem.create()
    return [successMessage: null, quoteId: quoteItem.quoteId, quoteCompItem: quoteItem.compItemId]
}
/**
 * Auto create QuoteAdjustments.
 */
def autoCreateQuoteAdjustments() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunAutoCreateQuoteAdjustments', locale))
    }
    String quoteId = parameters.quoteId
    GenericValue quote = from('Quote').where('quoteId', quoteId).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteDoesNotExists', locale))
    }

    // All existing promo quote items are removed.
    quote.getRelated('QuoteItem', [isPromo: 'Y'], null, false)?.each { GenericValue quoteItem ->
        run service: 'removeQuoteItem', with: [*: quoteItem]
    }

    // All existing auto quote adjustments are removed.
    quote.getRelated('QuoteAdjustment', null, null, false)?.each { GenericValue quoteAdjustment ->
        // Make sure this is not a manual adjustments
        if (quoteAdjustment.productPromoId) {
            run service: 'removeQuoteAdjustment', with: [*: quoteAdjustment]
        }
    }

    Map serviceResult = run service: 'loadCartFromQuote', with: [*: parameters, applyQuoteAdjustments: false]
    ShoppingCart shoppingCart = (ShoppingCart) serviceResult.shoppingCart

    shoppingCart.items()?.each { ShoppingCartItem item ->
        String orderItemSeqId = item.getOrderItemSeqId()
        if (!orderItemSeqId) {
            // This is a new (promo) item, a new quote item is created
            serviceResult = run service: 'createQuoteItem', with: [
                quoteId: quoteId,
                quantity: item.getQuantity(),
                productId: item.getProductId(),
                isPromo: 'Y'
            ]
            // and the quoteItemSeqId is assigned to the shopping cart item (as orderItemSeqId).
            item.setOrderItemSeqId(serviceResult.quoteItemSeqId)
        }
    }

    // Set the quoteUnitPrice from the item basePrice.
    quote.getRelated('QuoteItem', null, null, false)?.each { GenericValue quoteItem ->
        if (!quoteItem.quoteUnitPrice || quoteItem.quoteUnitPrice == 0) {
            ShoppingCartItem item = shoppingCart.findCartItem(quoteItem.quoteItemSeqId)
            if (item) {
                quoteItem.quoteUnitPrice = item.getBasePrice()
                run service: 'updateQuoteItem', with: [*: quoteItem]
            }
        }
    }
    shoppingCart.makeAllQuoteAdjustments()?.each { GenericValue adjustment ->
        adjustment.quoteId = quoteId
        run service: 'createQuoteAdjustment', with: [*: adjustment]
    }
    return success()
}

/**
 * Create a new Note associated with a Quote
 */
def createQuoteNote() {
    // Passed in field will be noteInfo, which matches entity, but service expects field called note.
    Map serviceContext = dctx.makeValidContext('createNote', ModelService.IN_PARAM, [*: parameters, note: parameters.noteInfo])
    Map serviceResult = dispatcher.runSync('createNote', serviceContext)
    if (ServiceUtil.isError(serviceResult)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderProblemCreatingTheNoteNoNoteIdReturned', locale))
    }
    GenericValue quoteNote = makeValue('QuoteNote')
    quoteNote.quoteId = parameters.quoteId
    quoteNote.noteId = serviceResult.noteId
    quoteNote.create()
    return success()
}

/**
 * Create a Quote adjustment
 */
def createQuoteAdjustment() {
    GenericValue quoteAdjustment = makeValue('QuoteAdjustment', parameters)
    quoteAdjustment.quoteAdjustmentId = delegator.getNextSeqId("QuoteAdjustment")
    quoteAdjustment.createdByUserLogin = userLogin.userLoginId
    quoteAdjustment.createdDate = UtilDateTime.nowTimestamp()
    quoteAdjustment.create()
    return [successMessage: null, quoteAdjustmentId: quoteAdjustment.quoteAdjustmentId]
}

def sendReminderNotification() {

    def dispatcher = dctx.dispatcher
    def delegator = dctx.delegator

    def userLogin = context.userLogin

    def partyId = userLogin.userLoginId
    logInfo("tested partyId" + partyId)
    def quoteId = context.quoteId
    user=from("UserLogin").where('userLoginId',partyId).queryFirst()
    logInfo("tested email" + user)
    emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
    emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
    logInfo("tested"  +emailDetail)
    def sendTo = context.sendTo
   context.quoteId=quoteId
   context.user=user.partyId
    if (!sendTo) {
        return ServiceUtil.returnError("Email address missing")
    }

    // -------- EMAIL BODY ----------
    String body = """
        <h3>Quote Approval Reminder</h3>

        <p>Hello,</p>

        <p>This is a reminder to approve the following quote:</p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <td><b>Quote ID</b></td>
                <td>${quoteId}</td>
            </tr>
            <tr>
                <td><b>Status</b></td>
                <td>${context.statusId}</td>
            </tr>
        </table>

        <br/>

        <p>Please review and approve the quote in the system.</p>

        <br/>
        Regards,<br/>
        <b>Sales Team</b>
    """

    Map mailCtx = [
            sendFrom     : "contact@pangun.tech",
            sendTo       : sendTo,
            sendCc       : context.sendCc,
            subject      : "Reminder: Quote Approval Required (${quoteId})",
            body         : body,
            contentType  : "text/html",
            userLogin    : userLogin
    ]

    try {
        Map result = dispatcher.runSync("sendMail", mailCtx)
        result.body = body

        logInfo("Mail Result: " + result)

        if (ServiceUtil.isError(result)) {
            return ServiceUtil.returnError(ServiceUtil.getErrorMessage(result))
        }

    } catch (Exception e) {
        return ServiceUtil.returnError(e.getMessage())
    }

    return ServiceUtil.returnSuccess("Email sent successfully")
}

def amendQuote() {

    String inputQuoteId = parameters.quoteId

    // ===============================
    // GET ROOT QUOTE ID
    // ===============================
    String rootQuoteId
    if (inputQuoteId && inputQuoteId.contains("_")) {
        rootQuoteId = inputQuoteId.substring(0, inputQuoteId.indexOf("_"))
    } else {
        rootQuoteId = inputQuoteId
    }

    // ===============================
    // VALIDATION
    // ===============================
    if (!rootQuoteId) {
        return error("Invalid Quote ID")
    }

    // ===============================
    // GET ROOT QUOTE
    // ===============================
    GenericValue rootQuote = from("Quote")
            .where("quoteId", rootQuoteId)
            .queryOne()

    if (!rootQuote) {
        return error("Original Quote not found")
    }

    // ===============================
    // FIND NEXT VERSION NUMBER
    // ===============================
    List amends = from("QuoteAmendment")
            .where("quoteId", rootQuoteId)
            .queryList()

    int maxVersion = 0

    amends.each { a ->
        if (a.amendedQuoteId && a.amendedQuoteId.contains("_")) {
            String versionPart = a.amendedQuoteId.substring(a.amendedQuoteId.lastIndexOf("_") + 1)
            try {
                int v = Integer.parseInt(versionPart)
                if (v > maxVersion) {
                    maxVersion = v
                }
            } catch (Exception e) {
                // ignore invalid values
            }
        }
    }

    int nextVersion = maxVersion + 1
    String newQuoteId = rootQuoteId + "_" + nextVersion

    logInfo("Creating amendment version: " + newQuoteId)

    // ===============================
    // GET CURRENT QUOTE (TO COPY DATA)
    // ===============================
    GenericValue currentQuote = from("Quote")
            .where("quoteId", inputQuoteId)
            .queryOne()

    if (!currentQuote) {
        return error("Current Quote not found")
    }

    // ===============================
    // CLONE QUOTE HEADER
    // ===============================
    GenericValue newQuote = delegator.makeValue("Quote")
    newQuote.putAll(currentQuote)

    newQuote.quoteId = newQuoteId
    newQuote.statusId = "QUO_CREATED"
    newQuote.issueDate = UtilDateTime.nowTimestamp()

    try {
        newQuote.create()
    } catch (Exception e) {
        logError("QUOTE CREATE FAILED: " + e.getMessage())
        return error("Failed to create amended quote")
    }

    // ===============================
    // COPY QUOTE ITEMS
    // ===============================
    List items = from("QuoteItem")
            .where("quoteId", inputQuoteId)
            .queryList()

    items.each { item ->
        GenericValue newItem = delegator.makeValue("QuoteItem")
        newItem.putAll(item)

        newItem.quoteId = newQuoteId
        newItem.quoteItemSeqId = delegator.getNextSeqId("QuoteItem")

        newItem.create()
    }

    // ===============================
    // COPY QUOTE ADJUSTMENTS
    // ===============================
    List adjustments = from("QuoteAdjustment")
            .where("quoteId", inputQuoteId)
            .queryList()

    adjustments.each { adj ->
        GenericValue newAdj = delegator.makeValue("QuoteAdjustment")
        newAdj.putAll(adj)

        newAdj.quoteId = newQuoteId
        newAdj.quoteAdjustmentId = delegator.getNextSeqId("QuoteAdjustment")

        newAdj.create()
    }

    // ===============================
    // COPY QUOTE ROLES
    // ===============================
    List roles = from("QuoteRole")
            .where("quoteId", inputQuoteId)
            .queryList()

    roles.each { role ->
        GenericValue newRole = delegator.makeValue("QuoteRole")
        newRole.putAll(role)

        newRole.quoteId = newQuoteId
        newRole.create()
    }

    // ===============================
    // UPDATE CURRENT QUOTE STATUS
    // ===============================
    try {
        currentQuote.statusId = "QUO_AMENDED"
        currentQuote.store()
    } catch (Exception e) {
        logError("FAILED TO UPDATE CURRENT STATUS: " + e.getMessage())
    }

    // ===============================
    // STORE AMENDMENT HISTORY
    // ===============================
    GenericValue amend = delegator.makeValue("QuoteAmendment", [
            amendmentId    : delegator.getNextSeqId("QuoteAmendment"),
            quoteId        : rootQuoteId,   // ALWAYS ROOT
            amendedQuoteId : newQuoteId,
            remarks        : parameters.remarks,
            author         : userLogin.userLoginId,
            createdDate    : UtilDateTime.nowTimestamp()
    ])

    amend.create()

    return success([
            newQuoteId: newQuoteId,
            successMessage: "Quote amended successfully"
    ])
}
