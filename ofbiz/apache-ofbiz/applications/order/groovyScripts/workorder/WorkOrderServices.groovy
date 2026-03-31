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
import java.sql.Timestamp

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
def checkUpdateWorkOrderStatus() {
    GenericValue quote = from('Quote').where(parameters).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderQuoteDoesNotExists', locale))
    }
    quote.statusId = 'QUO_ORDERED'
    quote.store()
    return success()
}
/**
 * Create a new Quote.
 */

def createWorkOrder() {

    if (parameters.partyId
            && parameters.partyId != userLogin.partyId
            && !security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuote', locale))
    }

    if (!parameters.seriesComment) {
        return error("Series Comment is required (RM / BO / MS / ASSET / MW / SUB)")
    }

    String inputId = parameters.seriesComment?.toString()?.trim()
    logInfo("INPUT genId = '${inputId}'")

    GenericValue newEntity = makeValue('WorkOrderHeader', parameters)
    newEntity.statusId = parameters.statusId ?: 'WO_CREATED'

    /* FETCH NumberSeries */
    GenericValue numberSeries = from("NumberSeries")
            .where("genId", inputId)
            .queryFirst()

    if (!numberSeries) {
        return error("Invalid Series selection: ${inputId}")
    }

    if (!"WO".equalsIgnoreCase(numberSeries.seriesType?.toString()?.trim())) {
        return error("Selected Series is not valid for Work Order")
    }

    /* FINANCIAL YEAR */
    Calendar cal = Calendar.getInstance()
    int year = cal.get(Calendar.YEAR)
    int month = cal.get(Calendar.MONTH) + 1

    int startYear = (month >= 4) ? year : year - 1
    int endYear   = (month >= 4) ? year + 1 : year

    String fy = String.format("%02d%02d", startYear % 100, endYear % 100)

    /* PREFIX */
    String baseSeries = numberSeries.series ?: "WO"
    String nsComment  = numberSeries.seriesComment?.toString()?.trim()

    String prefix = baseSeries + "/" + nsComment + "/"
    String suffix = "/" + fy

    /* CUSTOM SEQUENCE */
    def condition = EntityCondition.makeCondition(
            "workOrderId",
            EntityOperator.LIKE,
            prefix + "%" + suffix
    )

    def lastOrder = from("WorkOrderHeader")
            .where(condition)
            .orderBy("-workOrderId")
            .queryFirst()

    int nextNumber = 1

    if (lastOrder && lastOrder.workOrderId) {
        try {
            String lastId = lastOrder.workOrderId
            def parts = lastId.split("/")

            if (parts.size() >= 4) {
                String lastSeq = parts[2]

                // ✅ ONLY allow 1–2 digit numbers (ignore 10007 etc.)
                if (lastSeq ==~ /\d{1,2}/) {
                    nextNumber = Integer.parseInt(lastSeq) + 1
                } else {
                    logInfo("Old large sequence detected (${lastSeq}), resetting to 01")
                    nextNumber = 1
                }
            }
        } catch (Exception e) {
            logInfo("Sequence parse error, defaulting to 1")
            nextNumber = 1
        }
    }

    // ✅ FORMAT: 01, 02, 03...
    String nextSeq = String.format("%02d", nextNumber)

    /* FINAL ID */
    newEntity.workOrderId = prefix + nextSeq + suffix

    logInfo("GENERATED WORK ORDER ID = " + newEntity.workOrderId)

    newEntity.create()

    def msg = UtilProperties.getMessage('OrderUiLabels', 'Work Order Created Successfully', locale)

    return [
        successMessage: msg,
        workOrderId   : newEntity.workOrderId
    ]
}

/**
 * Update an existing QuoteItem.
 */
def updateWorkOrderItem() {
    if (!security.hasEntityPermission('ORDERMGR', '_UPDATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunUpdateQuoteItem', locale))
    }

    Map pksWorkOrderItem = [workOrderId: parameters.workOrderId, workorderItemSeqId: parameters.workorderItemSeqId]
    GenericValue workOrderItem = from('WorkOrderItem').where(pksWorkOrderItem).queryOne()
    if (!workOrderItem) {
        return error(UtilProperties.getMessage('Work Order Item Does Not Exists', locale))
    }
    workOrderItem.setNonPKFields(parameters)
    workOrderItem.store()
    return success()
}

/**
 * Remove a QuoteItem.
 */
def removeWorkOrderItem() {
    Map pksWorkOrderItem = [workOrderId: parameters.workOrderId, workorderItemSeqId: parameters.workorderItemSeqId]
    GenericValue workOrderItem = from('WorkOrderItem').where(pksWorkOrderItem).queryOne()
    if (!workOrderItem) {
        return error(UtilProperties.getMessage('Work Order Item Does Not Exists', locale))
    }
    // delegator.removeByAnd('QuoteTerm', pksQuoteItem)
    // delegator.removeByAnd('QuoteAdjustment', pksQuoteItem)
    workOrderItem.remove()
    return success()
}



/**
 * Create a new Quote and QuoteItem for a given CustRequest.
 */
def createWorkOrderAndWorkOrderItemForQuote() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteAndQuoteItemForRequest', locale))
    }
    GenericValue quote = from('Quote').where(parameters).queryOne()
    GenericValue quoteItems = from('QuoteItem').where(parameters).queryOne()
    if (!quote) {
        return error(UtilProperties.getMessage('Quote With Id Doesnt Exist', locale))
    }

    Map input = [
        userLogin: userLogin,
        *: parameters,
        *: quote,
        workOrderTypeId: 'REGULAR',
    ]
    if (!input.statusId) {
        input.statusId = 'WO_CREATED'
    }
    Map serviceResult = run service: 'createWorkOrder', with: input
    String workOrderId = serviceResult.workOrderId

    serviceResult = run service: 'createWorkOrderItem', with: [
        *: quoteItems,
        workOrderId: workOrderId
    ]
    String workorderItemSeqId = serviceResult.workorderItemSeqId

    

    return [successMessage: null, workOrderId: workOrderId, workorderItemSeqId: workorderItemSeqId]
}



/**
 * Create a Quote from a CustRequest.
 */
def createWorkOrderFromQuote() {
    if (!security.hasEntityPermission('ORDERMGR', '_CREATE', userLogin)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderSecurityErrorToRunCreateQuoteFromCustRequest', locale))
    }
    logInfo('parameters.custRequestId')
    GenericValue quote = from('Quote').where('quoteId', parameters.quoteId).queryOne()
    GenericValue customerPO =from('CustomerPurchaseOrderDetail').where('quoteId', parameters.quoteId).queryOne()
    if (!customerPO) {
        return error("Customer Purchase order details not found")
    }
    // Error if request type not equals to RF_QUOTE or RF_PUR_QUOTE
    
    Timestamp nowTimestamp = UtilDateTime.nowTimestamp()
    Map createWorkOrderInMap = [
        partyId: quote.partyId,
        quoteId:quote.quoteId,
        workOrderName: quote.quoteName,
        description: quote.description,
        customerPo:customerPO.customerPONumber,
        customerPoDate:customerPO.poReceiveDate,
        workOrderTypeId : "REGULAR",
        workOrderDate : nowTimestamp,
        seriesComment:quote.seriesComment,
        statusId: 'WO_CREATED',
    ]

    Map serviceResult = run service: 'createWorkOrder', with: createWorkOrderInMap
    String workOrderId = serviceResult.workOrderId

    exprdCond = [
            EntityCondition.makeCondition('quoteId', quote.quoteId),
    ]
    List quoteItems = from('QuoteItem').where(exprdCond).queryList()

    quoteItems.each { GenericValue quoteItem ->
        Map serviceWQResult = run service: 'createWorkOrderItem', with: [*:quoteItem, workOrderId: workOrderId]
    }

    return [successMessage: null, workOrderId: workOrderId]
}


/**
 * Create a new Note associated with a Quote
 */
def createWorkOrderNote() {
    // Passed in field will be noteInfo, which matches entity, but service expects field called note.
    Map serviceContext = dctx.makeValidContext('createNote', ModelService.IN_PARAM, [*: parameters, note: parameters.noteInfo])
    Map serviceResult = dispatcher.runSync('createNote', serviceContext)
    if (ServiceUtil.isError(serviceResult)) {
        return error(UtilProperties.getMessage('OrderErrorUiLabels', 'OrderProblemCreatingTheNoteNoNoteIdReturned', locale))
    }
    GenericValue workOrderNote = makeValue('WorkOrderNote')
    workOrderNote.workOrderId = parameters.workOrderId
    workOrderNote.noteId = serviceResult.noteId
    workOrderNote.create()
    return success()
}
