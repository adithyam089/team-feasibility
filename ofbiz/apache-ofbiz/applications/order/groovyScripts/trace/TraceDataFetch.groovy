import org.apache.ofbiz.entity.*
import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.base.util.Debug

def module = "TraceDataFetch"

// Input parameters — user can provide any one
def custRequestId = parameters.custRequestId ?: context.custRequestId
def quoteId       = parameters.quoteId ?: context.quoteId
def workOrderId   = parameters.workOrderId ?: context.workOrderId
def orderId       = parameters.orderId ?: context.orderId
def shipmentId    = parameters.shipmentId ?: context.shipmentId
def productionRunId = parameters.productionRunId ?: context.productionRunId
def requirementId = parameters.requirementId ?: context.requirementId
def invoiceId = parameters.invoiceId ?: context.invoiceId
def paymentId = parameters.paymentId ?: context.paymentId
// Output container
def traceResult = [
    custRequest : null,
    quotes      : [],
    orders      : [],
    shipments   : [],
    workOrders  : [],
    production  : [],
    invoice   : [],
    requirement: [],
    payment :[],
    gsn : [],
]

// ---------- Helper Methods ----------
def fetchCustRequest(id) { id ? delegator.findOne("CustRequest", [custRequestId: id], false) : null }
def fetchQuote(id)       { id ? delegator.findOne("Quote", [quoteId: id], false) : null }
def fetchOrder(id)       { id ? delegator.findOne("OrderHeader", [orderId: id], false) : null }
def fetchShipment(id)    { id ? delegator.findOne("Shipment", [shipmentId: id], false) : null }
def fetchWorkOrder(id)   { id ? delegator.findOne("WorkOrderHeader", [workOrderId: id], false) : null }
def fetchProduction(id)   { id ? delegator.findOne("WorkEffort", [workEffortId: id], false) : null }
def fetchProductionWO(id)   { id ? delegator.findOne("partyOrder", [productionRunId: id], false) : null }
def fetchInvoice(id)   { id ? delegator.findOne("Invoice", [invoiceId: id], false) : null }
def fetchRequirement(id)   { id ? delegator.findOne("Requirement", [requirementId: id], false) : null }
def fetchPayment(id)   { id ? delegator.findOne("Payment", [paymentId: id], false) : null }

def getStatusDesc(entity) {
    if (!entity) return "Unknown"
    def statusItem = entity.getRelatedOne("StatusItem", false)
    return statusItem ? statusItem.description : "Unknown"
}

def getStatusDescfromDb(entity) {
        def statusDesc = ""
        if (entity.statusId) {
            statusDesc = from("StatusItem")
                .where("statusId", entity.statusId)
                .queryOne()
        }
    return statusDesc ? statusDesc.description : "Unknown"
}

def fetchWorkOrdersForQuotes(quoteIds) {
    if (UtilValidate.isEmpty(quoteIds)) return []
    def workOrders = from("WorkOrderHeader")
        .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
        .queryList()

    return workOrders.collect { wo ->
        def statusDesc = ""
        if (wo.statusId) {
            statusDesc = from("StatusItem")
                .where("statusId", wo.statusId)
                .queryOne()
        }

        return [
            workOrderId       : wo.workOrderId,
            quoteId           : wo.quoteId,
            workOrderDate     : wo.workOrderDate ?: wo.issueDate,
            statusId          : wo.statusId,
            statusDesc : statusDesc? statusDesc.description : "Unknown"
        ]
    }
}

// ---------- Determine Entry Point ----------

// 🟢 CASE 1: Start from CustRequest
if (UtilValidate.isNotEmpty(custRequestId)) {
    def cr = fetchCustRequest(custRequestId)
    if (cr) {
        traceResult.custRequest = [
            custRequestId   : cr.custRequestId,
            custRequestDate : cr.custRequestDate,
            statusId        : cr.statusId,
            statusDesc      : getStatusDesc(cr)
        ]
       if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
        // CustRequest → QuoteItem → Quote
        def quoteItems = from("QuoteItem").where("custRequestId", custRequestId).queryList()
        def quoteIds = quoteItems.collect { it.quoteId }.unique()
        traceResult.quotes = quoteIds.collect { qid ->
            def q = fetchQuote(qid)
            q ? [
                quoteId   : q.quoteId,
                issueDate : q.issueDate,
                statusId  : q.statusId,
                statusDesc: getStatusDesc(q)
            ] : null
        }.findAll { it }

        // Quotes → Orders
        def orderItems = from("OrderItem")
            .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
            .queryList()
        def orderIds = orderItems.collect { it.orderId }.unique()
        traceResult.orders = orderIds.collect { oid ->
            def o = fetchOrder(oid)
            o ? [
                orderId   : o.orderId,
                orderType : o.orderTypeId,
                orderDate : o.orderDate,
                statusId  : o.statusId,
                statusDesc: getStatusDesc(o)
            ] : null
        }.findAll { it }
        if(orderIds){
           def invoices = from("OrderItemBilling")
                .where(EntityCondition.makeCondition("orderId", EntityOperator.IN, orderIds))
                .queryList()
                .collect { it.invoiceId }
                .unique()
            def invoice = from("Invoice")
        .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
        .queryList()
            if(invoice){
                def papp =from("PaymentApplication")
                .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                .queryList()
                if(papp){
                    papp.each{data ->
                        def py=fetchPayment(data.paymentId)
                        if(py){
                            traceResult.payment << [
                                paymentId           : py.paymentId,
                                paymentDate    : py.createdStamp,
                                statusId             : py.statusId,
                                statusDesc           : getStatusDescfromDb(py)
                            ]
                        }
                    }
                }
            }
            traceResult.invoice = invoice.collect {
                [
                    invoiceId           : it.invoiceId,
                    invoiceDate    : it.invoiceDate,
                    statusId             : it.statusId,
                    statusDesc           : getStatusDescfromDb(it)
                ]
            }
        }
        // Orders → Shipments
        def shipments = from("Shipment")
    .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, orderIds))
    .queryList()
        traceResult.shipments = shipments.collect {
            [
                shipmentId           : it.shipmentId,
                estimatedShipDate    : it.estimatedShipDate,
                estimatedArrivalDate : it.estimatedArrivalDate,
                shipmentTypeId       : it.shipmentTypeId,
                statusId             : it.statusId,
                statusDesc           : getStatusDescfromDb(it)
            ]
        }

order=from('OrderItemBilling').where(EntityCondition.makeCondition("orderId", EntityOperator.IN, orderIds)).queryFirst()
context.customerPo=from('CustomerPurchaseOrderDetail').where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds)).queryFirst()
if (order && order.invoiceId) {
    context.invoice = from('Invoice')
                        .where("invoiceId", order.invoiceId)
                        .queryFirst()
}        
    logInfo("Invoice ${context.invoice} ${context.customerPo}")

        // Quotes → WorkOrders
        traceResult.workOrders = fetchWorkOrdersForQuotes(quoteIds)
    }

// 🟡 CASE 2: Start from Quote
} else if (UtilValidate.isNotEmpty(quoteId)) {
    def q = fetchQuote(quoteId)
    if (q) {
        traceResult.quotes << [
            quoteId   : q.quoteId,
            issueDate : q.issueDate,
            statusId  : q.statusId,
            statusDesc: getStatusDesc(q)
        ]

        // Quote → CustRequest via QuoteItem
        def qi = from("QuoteItem").where("quoteId", quoteId).queryFirst()
        if (qi?.custRequestId) {
            def cr = fetchCustRequest(qi.custRequestId)
            if (cr) traceResult.custRequest = [
                custRequestId   : cr.custRequestId,
                custRequestDate : cr.custRequestDate,
                statusId        : cr.statusId,
                statusDesc      : getStatusDesc(cr)
            ]
            if(cr){
                 if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
            }
        }

        // Quote → Orders
        def orderItems = from("OrderItem").where("quoteId", quoteId).queryList()
        def orderIds = orderItems.collect { it.orderId }.unique()
        traceResult.orders = orderIds.collect { oid ->
            def o = fetchOrder(oid)
            o ? [
                orderId   : o.orderId,
                orderType : o.orderTypeId,
                orderDate : o.orderDate,
                statusId  : o.statusId,
                statusDesc: getStatusDesc(o)
            ] : null
        }.findAll { it }
        if(orderIds){
           def invoices = from("OrderItemBilling")
                .where(EntityCondition.makeCondition("orderId", EntityOperator.IN, orderIds))
                .queryList()
                .collect { it.invoiceId }
                .unique()
            def invoice = from("Invoice")
        .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
        .queryList()
            if(invoice){
                def papp =from("PaymentApplication")
                .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                .queryList()
                if(papp){
                    papp.each{data ->
                        def py=fetchPayment(data.paymentId)
                        if(py){
                            traceResult.payment << [
                                paymentId           : py.paymentId,
                                paymentDate    : py.createdStamp,
                                statusId             : py.statusId,
                                statusDesc           : getStatusDescfromDb(py)
                            ]
                        }
                    }
                }
            }
            traceResult.invoice = invoice.collect {
                [
                    invoiceId           : it.invoiceId,
                    invoiceDate    : it.invoiceDate,
                    statusId             : it.statusId,
                    statusDesc           : getStatusDescfromDb(it)
                ]
            }
        }
        // Orders → Shipments
        def shipments = from("Shipment")
    .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, orderIds))
    .queryList()
        traceResult.shipments = shipments.collect {
            [
                shipmentId           : it.shipmentId,
                estimatedShipDate    : it.estimatedShipDate,
                estimatedArrivalDate : it.estimatedArrivalDate,
                shipmentTypeId       : it.shipmentTypeId,
                statusId             : it.statusId,
                statusDesc           : getStatusDescfromDb(it)
            ]
        }

        // Quote → WorkOrders
        traceResult.workOrders = fetchWorkOrdersForQuotes([quoteId])
    }

} else if (UtilValidate.isNotEmpty(workOrderId)) {
    def wo = fetchWorkOrder(workOrderId)
    if (wo) {
        traceResult.workOrders << [
            workOrderId       : wo.workOrderId,
            quoteId           : wo.quoteId,
            workOrderDate     : wo.workOrderDate ?: wo.issueDate,
            statusId          : wo.statusId,
            statusDesc        : getStatusDescfromDb(wo)
        ]
        def ms = from('partyOrder').where("poNumber",wo.workOrderId).queryList()
        if(ms){
            ms.each{m ->
                def s = fetchProduction(m.productionRunId)
            traceResult.production << [
            workEffortId         : s.workEffortId,
            createDate           : s.createdDate,
        ]
            }  
        }
        context.bo=from("BomWorkOrder").where('workorderNumber',workOrderId).queryList()
        context.requ=from("Requirement").where('description',workOrderId).queryList()
        // WorkOrder → Quote
        if (wo.quoteId) {
            def q = fetchQuote(wo.quoteId)
            if (q) traceResult.quotes << [
                quoteId   : q.quoteId,
                issueDate : q.issueDate,
                statusId  : q.statusId,
                statusDesc: getStatusDesc(q)
            ]

            // Quote → CustRequest
            def qi = from("QuoteItem").where("quoteId", wo.quoteId).queryFirst()
            if (qi?.custRequestId) {
                def cr = fetchCustRequest(qi.custRequestId)
                if (cr) traceResult.custRequest = [
                    custRequestId   : cr.custRequestId,
                    custRequestDate : cr.custRequestDate,
                    statusId        : cr.statusId,
                    statusDesc      : getStatusDesc(cr)
                ]
                 if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
            }

            // Quote → Orders
            def orderItems = from("OrderItem").where("quoteId", wo.quoteId).queryList()
            def orderIds = orderItems.collect { it.orderId }.unique()
            traceResult.orders = orderIds.collect { oid ->
                def o = fetchOrder(oid)
                o ? [
                    orderId   : o.orderId,
                    orderType : o.orderTypeId,
                    orderDate : o.orderDate,
                    statusId  : o.statusId,
                    statusDesc: getStatusDesc(o)
                ] : null
            }.findAll { it }
            if(orderIds){
                def invoices = from("OrderItemBilling")
                        .where(EntityCondition.makeCondition("orderId", EntityOperator.IN, orderIds))
                        .queryList()
                        .collect { it.invoiceId }
                        .unique()
                    def invoice = from("Invoice")
                .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                .queryList()
                    if(invoice){
                        def papp =from("PaymentApplication")
                        .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                        .queryList()
                        if(papp){
                            papp.each{data ->
                                def py=fetchPayment(data.paymentId)
                                if(py){
                                    traceResult.payment << [
                                        paymentId           : py.paymentId,
                                        paymentDate    : py.createdStamp,
                                        statusId             : py.statusId,
                                        statusDesc           : getStatusDescfromDb(py)
                                    ]
                                }
                            }
                        }
                    }
                    traceResult.invoice = invoice.collect {
                        [
                            invoiceId           : it.invoiceId,
                            invoiceDate    : it.invoiceDate,
                            statusId             : it.statusId,
                            statusDesc           : getStatusDescfromDb(it)
                        ]
                    }
                }
            // Orders → Shipments
            def shipments = from("Shipment")
                .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, orderIds))
                .queryList()
                logInfo("shippent" + shipments)
            traceResult.shipments = shipments.collect {
                [
                    shipmentId           : it.shipmentId,
                    estimatedShipDate    : it.estimatedShipDate,
                    estimatedArrivalDate : it.estimatedArrivalDate,
                    shipmentTypeId       : it.shipmentTypeId,
                    statusId             : it.statusId,
                    statusDesc           : getStatusDescfromDb(it)
                ]
            }
        }
    }

// 🔵 CASE 4: Start from Order
} else if (UtilValidate.isNotEmpty(orderId)) {
    def o = fetchOrder(orderId)
    if (o) {
        traceResult.orders << [
            orderId   : o.orderId,
            orderType : o.orderTypeId,
            orderDate : o.orderDate,
            statusId  : o.statusId,
            statusDesc: getStatusDesc(o)
        ]
        if(o.orderId){
           def invoices = from("OrderItemBilling")
                .where("orderId", o.orderId)
                .queryList()
                .collect { it.invoiceId }
                .unique()
                if(invoices){
                    def invoice = from("Invoice")
                .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                .queryList()
                    if(invoice){
                        def papp =from("PaymentApplication")
                        .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                        .queryList()
                        if(papp){
                            papp.each{data ->
                                def py=fetchPayment(data.paymentId)
                                if(py){
                                    traceResult.payment << [
                                        paymentId           : py.paymentId,
                                        paymentDate    : py.createdStamp,
                                        statusId             : py.statusId,
                                        statusDesc           : getStatusDescfromDb(py)
                                    ]
                                }
                            }
                        }
                    }
                    traceResult.invoice = invoice.collect {
                        [
                            invoiceId           : it.invoiceId,
                            invoiceDate    : it.invoiceDate,
                            statusId             : it.statusId,
                            statusDesc           : getStatusDescfromDb(it)
                        ]
                    }
                }
        }
        // Order → Quote
        def orderItems = from("OrderItem").where("orderId", orderId).queryList()
        def quoteIds = orderItems.collect { it.quoteId }.unique()
        traceResult.quotes = quoteIds.collect { qid ->
            def q = fetchQuote(qid)
            q ? [
                quoteId   : q.quoteId,
                issueDate : q.issueDate,
                statusId  : q.statusId,
                statusDesc: getStatusDesc(q)
            ] : null
        }.findAll { it }

        // Quote → CustRequest
        def qi = from("QuoteItem")
    .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
    .queryFirst()
        if (qi?.custRequestId) {
            def cr = fetchCustRequest(qi.custRequestId)
            if (cr) traceResult.custRequest = [
                custRequestId   : cr.custRequestId,
                custRequestDate : cr.custRequestDate,
                statusId        : cr.statusId,
                statusDesc      : getStatusDesc(cr)
            ]
             if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
        }

        // Order → Shipment
        def shipments = from("Shipment")
    .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, [orderId]))
    .queryList()
        traceResult.shipments = shipments.collect {
            [
                shipmentId           : it.shipmentId,
                estimatedShipDate    : it.estimatedShipDate,
                estimatedArrivalDate : it.estimatedArrivalDate,
                shipmentTypeId       : it.shipmentTypeId,
                statusId             : it.statusId,
                statusDesc           : getStatusDescfromDb(it)
            ]
        }

        // Quote → WorkOrders
        traceResult.workOrders = fetchWorkOrdersForQuotes(quoteIds)
    }

// 🔵 CASE 4: Start from Shipment
} else if (UtilValidate.isNotEmpty(invoiceId)) {
    def it=fetchInvoice(invoiceId)
    if (it) {
        traceResult.invoice << [
                        invoiceId           : it.invoiceId,
                        invoiceDate    : it.invoiceDate,
                        statusId             : it.statusId,
                        statusDesc           : getStatusDescfromDb(it)
                    ]
        papp=from("PaymentApplication").where("invoiceId",invoiceId).queryFirst()
        if(papp){
            def py=fetchPayment(papp.paymentId)
             if(py){
            traceResult.payment << [
                            paymentId           : py.paymentId,
                            paymentDate    : py.createdStamp,
                            statusId             : py.statusId,
                            statusDesc           : getStatusDescfromDb(py)
                        ]}}
        vi=from("OrderItemBilling").where('invoiceId',invoiceId).queryFirst();
        if(vi){
            def o = fetchOrder(vi.orderId)
            traceResult.orders << [
                orderId   : o.orderId,
                orderType : o.orderTypeId,
                orderDate : o.orderDate,
                statusId  : o.statusId,
                statusDesc: getStatusDesc(o)
            ]
        
        // Order → Quote
            def orderItems = from("OrderItem").where("orderId", orderId).queryList()
            def quoteIds = orderItems.collect { it.quoteId }.unique()
            traceResult.quotes = quoteIds.collect { qid ->
                def q = fetchQuote(qid)
                q ? [
                    quoteId   : q.quoteId,
                    issueDate : q.issueDate,
                    statusId  : q.statusId,
                    statusDesc: getStatusDesc(q)
                ] : null
            }.findAll { it }

        // Quote → CustRequest
            def qi = from("QuoteItem")
                .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
                .queryFirst()
        if (qi?.custRequestId) {
            def cr = fetchCustRequest(qi.custRequestId)
            if (cr) traceResult.custRequest = [
                custRequestId   : cr.custRequestId,
                custRequestDate : cr.custRequestDate,
                statusId        : cr.statusId,
                statusDesc      : getStatusDesc(cr)
            ]
             if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
        }

        // Order → Shipment
        def shipments = from("Shipment")
    .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, [orderId]))
    .queryList()
        traceResult.shipments = shipments.collect {
            [
                shipmentId           : it.shipmentId,
                estimatedShipDate    : it.estimatedShipDate,
                estimatedArrivalDate : it.estimatedArrivalDate,
                shipmentTypeId       : it.shipmentTypeId,
                statusId             : it.statusId,
                statusDesc           : getStatusDescfromDb(it)
            ]
        }

        // Quote → WorkOrders
        traceResult.workOrders = fetchWorkOrdersForQuotes(quoteIds)
    }
    }

// 🔵 CASE 4: Start from Shipment
}
else if (UtilValidate.isNotEmpty(paymentId)) {
    def py=fetchPayment(paymentId)
    if(py){
        traceResult.payment << [
                        paymentId           : py.paymentId,
                        paymentDate    : py.createdStamp,
                        statusId             : py.statusId,
                        statusDesc           : getStatusDescfromDb(py)
                    ]
        papp=from("PaymentApplication").where("paymentId",paymentId).queryFirst()
        if(papp){
            def it=fetchInvoice(papp.invoiceId)
    if (it) {
        traceResult.invoice << [
                        invoiceId           : it.invoiceId,
                        invoiceDate    : it.invoiceDate,
                        statusId             : it.statusId,
                        statusDesc           : getStatusDescfromDb(it)
                    ]
                
        vi=from("OrderItemBilling").where('invoiceId',it.invoiceId).queryFirst();
        logInfo("test" + vi)
        if(vi){
            def o = fetchOrder(vi.orderId)
            traceResult.orders << [
                orderId   : o.orderId,
                orderType : o.orderTypeId,
                orderDate : o.orderDate,
                statusId  : o.statusId,
                statusDesc: getStatusDesc(o)
            ]
        
        // Order → Quote
            def orderItems = from("OrderItem").where("orderId", orderId).queryList()
            def quoteIds = orderItems.collect { it.quoteId }.unique()
            traceResult.quotes = quoteIds.collect { qid ->
                def q = fetchQuote(qid)
                q ? [
                    quoteId   : q.quoteId,
                    issueDate : q.issueDate,
                    statusId  : q.statusId,
                    statusDesc: getStatusDesc(q)
                ] : null
            }.findAll { it }

        // Quote → CustRequest
            def qi = from("QuoteItem")
                .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
                .queryFirst()
        if (qi?.custRequestId) {
            def cr = fetchCustRequest(qi.custRequestId)
            if (cr) traceResult.custRequest = [
                custRequestId   : cr.custRequestId,
                custRequestDate : cr.custRequestDate,
                statusId        : cr.statusId,
                statusDesc      : getStatusDesc(cr)
            ]
             if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
        }

        // Order → Shipment
        def shipments = from("Shipment")
    .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, [orderId]))
    .queryList()
        traceResult.shipments = shipments.collect {
            [
                shipmentId           : it.shipmentId,
                estimatedShipDate    : it.estimatedShipDate,
                estimatedArrivalDate : it.estimatedArrivalDate,
                shipmentTypeId       : it.shipmentTypeId,
                statusId             : it.statusId,
                statusDesc           : getStatusDescfromDb(it)
            ]
        }

        // Quote → WorkOrders
        traceResult.workOrders = fetchWorkOrdersForQuotes(quoteIds)
    }
    }}}

// 🔵 CASE 4: Start from Shipment
}
else if (UtilValidate.isNotEmpty(shipmentId)) {
    def s = fetchShipment(shipmentId)
    if (s) {
        traceResult.shipments << [
            shipmentId           : s.shipmentId,
            estimatedShipDate    : s.estimatedShipDate,
            estimatedArrivalDate : s.estimatedArrivalDate,
            shipmentTypeId       : s.shipmentTypeId,
            statusId             : s.statusId,
            statusDesc           : getStatusDescfromDb(s)
        ]

        // Shipment → Order
        def o = fetchOrder(s.primaryOrderId)
        if (o) traceResult.orders << [
            orderId   : o.orderId,
            orderType : o.orderTypeId,
            orderDate : o.orderDate,
            statusId  : o.statusId,
            statusDesc: getStatusDesc(o)
        ]
        if(s.primaryOrderId){
           def invoices = from("OrderItemBilling")
                .where("orderId", s.primaryOrderId)
                .queryList()
                .collect { it.invoiceId }
                .unique()
                if(invoices){
                    def invoice = from("Invoice")
                .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
                .queryList()
                    traceResult.invoice = invoice.collect {
                        [
                            invoiceId           : it.invoiceId,
                            invoiceDate           : it.invoiceDate,
                            statusId             : it.statusId,
                            statusDesc           : getStatusDescfromDb(it)
                        ]
                    }
                }
        }
        // Order → Quote
        def orderItems = from("OrderItem").where("orderId", s.primaryOrderId).queryList()
        def quoteIds = orderItems.collect { it.quoteId }.unique()
        traceResult.quotes = quoteIds.collect { qid ->
            def q = fetchQuote(qid)
            q ? [
                quoteId   : q.quoteId,
                issueDate : q.issueDate,
                statusId  : q.statusId,
                statusDesc: getStatusDesc(q)
            ] : null
        }.findAll { it }

        // Quote → CustRequest
        def qi = from("QuoteItem")
    .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
    .queryFirst()
        if (qi?.custRequestId) {
            def cr = fetchCustRequest(qi.custRequestId)
            if (cr) traceResult.custRequest = [
                custRequestId   : cr.custRequestId,
                custRequestDate : cr.custRequestDate,
                statusId        : cr.statusId,
                statusDesc      : getStatusDesc(cr)
            ]
             if (cr?.requirementId) {
    def pr = fetchRequirement(cr.requirementId)

    if (pr) {
        traceResult.requirement = [
            requirementId         : pr.requirementId,
            requirementStartDate  : pr.createdDate,
            statusId              : pr.statusId,
            statusDesc            : getStatusDesc(pr)
        ]
        logInfo("requirement " + traceResult.requirement)
    } else {
        logWarning("Requirement not found for ID: " + cr.requirementId)
    }
}
        }

        // Quote → WorkOrders
        traceResult.workOrders = fetchWorkOrdersForQuotes(quoteIds)
    }

}  else if(UtilValidate.isNotEmpty(requirementId)) {
        def pr = fetchRequirement(requirementId)
        if (pr) {
            traceResult.requirement = [
                requirementId   : pr.requirementId,
                requirementStartDate : pr.requirementStartDate,
                statusId        : pr.statusId,
                statusDesc      : getStatusDesc(pr)
            ]
            workOrderId=pr.description
            logInfo("wo orders" + workOrderId)
            if(workOrderId){
                def ms = from('partyOrder').where("poNumber",workOrderId).queryList()
                if(ms){
                    ms.each{m ->
                        def s = fetchProduction(m.productionRunId)
                    traceResult.production << [
                    workEffortId         : s.workEffortId,
                    createDate           : s.createdDate,
                ]
                    }  
                }
                context.bo=from("BomWorkOrder").where('workorderNumber',workOrderId).queryList()
                context.requ=null
            }
            cr=from("CustRequest").where("requirementId",pr.requirementId).queryFirst()
            if (cr) {
            traceResult.custRequest = [
                custRequestId   : cr.custRequestId,
                custRequestDate : cr.custRequestDate,
                statusId        : cr.statusId,
                statusDesc      : getStatusDesc(cr)
            ]

            // CustRequest → QuoteItem → Quote
            def quoteItems = from("QuoteItem").where("custRequestId", cr.custRequestId).queryList()
            def quoteIds = quoteItems.collect { it.quoteId }.unique()
            traceResult.quotes = quoteIds.collect { qid ->
                def q = fetchQuote(qid)
                q ? [
                    quoteId   : q.quoteId,
                    issueDate : q.issueDate,
                    statusId  : q.statusId,
                    statusDesc: getStatusDesc(q)
                ] : null
            }.findAll { it }

            // Quotes → Orders
            def orderItems = from("OrderItem")
                .where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds))
                .queryList()
            def orderIds = orderItems.collect { it.orderId }.unique()
            traceResult.orders = orderIds.collect { oid ->
                def o = fetchOrder(oid)
                o ? [
                    orderId   : o.orderId,
                    orderType : o.orderTypeId,
                    orderDate : o.orderDate,
                    statusId  : o.statusId,
                    statusDesc: getStatusDesc(o)
                ] : null
            }.findAll { it }
            if(orderIds){
            def invoices = from("OrderItemBilling")
                    .where(EntityCondition.makeCondition("orderId", EntityOperator.IN, orderIds))
                    .queryList()
                    .collect { it.invoiceId }
                    .unique()
                def invoice = from("Invoice")
            .where(EntityCondition.makeCondition("invoiceId", EntityOperator.IN, invoices))
            .queryList()
                traceResult.invoice = invoice.collect {
                    [
                        invoiceId           : it.invoiceId,
                        invoiceDate    : it.invoiceDate,
                        statusId             : it.statusId,
                        statusDesc           : getStatusDescfromDb(it)
                    ]
                }
            }
            // Orders → Shipments
            def shipments = from("Shipment")
        .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, orderIds))
        .queryList()
            traceResult.shipments = shipments.collect {
                [
                    shipmentId           : it.shipmentId,
                    estimatedShipDate    : it.estimatedShipDate,
                    estimatedArrivalDate : it.estimatedArrivalDate,
                    shipmentTypeId       : it.shipmentTypeId,
                    statusId             : it.statusId,
                    statusDesc           : getStatusDescfromDb(it)
                ]
            }

    order=from('OrderItemBilling').where(EntityCondition.makeCondition("orderId", EntityOperator.IN, orderIds)).queryFirst()
    context.customerPo=from('CustomerPurchaseOrderDetail').where(EntityCondition.makeCondition("quoteId", EntityOperator.IN, quoteIds)).queryFirst()
    if (order && order.invoiceId) {
        context.invoice = from('Invoice')
                            .where("invoiceId", order.invoiceId)
                            .queryFirst()
    }        
        logInfo("Invoice ${context.invoice} ${context.customerPo}")
            
            // Quotes → WorkOrders
            traceResult.workOrders = fetchWorkOrdersForQuotes(quoteIds)
            if(traceResult.workOrders == null){
                def wo = fetchWorkOrder(workOrderId)
                traceResult.workOrders << [
                workOrderId       : wo.workOrderId,
                quoteId           : wo.quoteId,
                workOrderDate     : wo.workOrderDate ?: wo.issueDate,
                statusId          : wo.statusId,
                statusDesc        : getStatusDescfromDb(wo)
            ]
            }
            }
            logInfo("trace" + traceResult)
        }
} else if (UtilValidate.isNotEmpty(productionRunId)) {
    def s = fetchProduction(productionRunId)
    def m = from('partyOrder').where("productionRunId",productionRunId).queryFirst()
    logInfo("po" + m)
    if (s) {
        
        traceResult.production << [
            workEffortId         : s.workEffortId,
            createDate           : s.createdDate,
        ]
        if(m){
        def wo = fetchWorkOrder(m.poNumber)
            traceResult.workOrders << [
                workOrderId       : wo.workOrderId,
                quoteId           : wo.quoteId,
                workOrderDate     : wo.workOrderDate ?: wo.issueDate,
                statusId          : wo.statusId,
                statusDesc        : getStatusDescfromDb(wo)
            ]
        context.bo=from("BomWorkOrder").where('workorderNumber',m.poNumber).queryList()
        context.requ=from("Requirement").where('description',workOrderId).queryList()
        
        // WorkOrder → Quote
        if (wo.quoteId) {
            def q = fetchQuote(wo.quoteId)
            if (q) traceResult.quotes << [
                quoteId   : q.quoteId,
                issueDate : q.issueDate,
                statusId  : q.statusId,
                statusDesc: getStatusDesc(q)
            ]

            // Quote → CustRequest
            def qi = from("QuoteItem").where("quoteId", wo.quoteId).queryFirst()
            if (qi?.custRequestId) {
                def cr = fetchCustRequest(qi.custRequestId)
                if (cr) traceResult.custRequest = [
                    custRequestId   : cr.custRequestId,
                    custRequestDate : cr.custRequestDate,
                    statusId        : cr.statusId,
                    statusDesc      : getStatusDesc(cr)
                ]
            }

            // Quote → Orders
            def orderItems = from("OrderItem").where("quoteId", wo.quoteId).queryList()
            def orderIds = orderItems.collect { it.orderId }.unique()
            traceResult.orders = orderIds.collect { oid ->
                def o = fetchOrder(oid)
                o ? [
                    orderId   : o.orderId,
                    orderType : o.orderTypeId,
                    orderDate : o.orderDate,
                    statusId  : o.statusId,
                    statusDesc: getStatusDesc(o)
                ] : null
            }.findAll { it }

            // Orders → Shipments
            def shipments = from("Shipment")
                .where(EntityCondition.makeCondition("primaryOrderId", EntityOperator.IN, orderIds))
                .queryList()
            traceResult.shipments = shipments.collect {
                [
                    shipmentId           : it.shipmentId,
                    estimatedShipDate    : it.estimatedShipDate,
                    estimatedArrivalDate : it.estimatedArrivalDate,
                    shipmentTypeId       : it.shipmentTypeId,
                    statusId             : it.statusId,
                    statusDesc           : getStatusDescfromDb(it)
                ]
            }
        }}
    }

} 
else {
    logWarning("No valid parameter! Expected one of: custRequestId, quoteId, orderId, shipmentId")
}

// ---------- Final Output ----------
context.traceResult = traceResult
logInfo("TraceResult => ${traceResult}")
