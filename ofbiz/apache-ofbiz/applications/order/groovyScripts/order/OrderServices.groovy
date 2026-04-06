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


import groovy.time.TimeCategory
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.entity.condition.EntityConditionBuilder
import java.sql.Timestamp

/**
 * Service to get the next OrderId
 */
 def getNextOrderId() {
   
    GenericValue partyAcctgPreference
    GenericValue customMethod
    String customMethodName

    /* --------------------------------------------------
     * PARTY ACCOUNTING PREFERENCE
     * -------------------------------------------------- */
    partyAcctgPreference = from('PartyAcctgPreference')
            .where(context)
            .queryOne()

    if (partyAcctgPreference) {
        customMethod = partyAcctgPreference.getRelatedOne('OrderCustomMethod', true)
    }

    if (customMethod) {
        customMethodName = customMethod.customMethodName
    } else if (partyAcctgPreference
            && partyAcctgPreference.oldOrderSequenceEnumId == 'ODRSQ_ENF_SEQ') {
        customMethodName = 'orderSequence_enforced'
    }

    /* --------------------------------------------------
     * GENERATE BASE SEQUENCE
     * -------------------------------------------------- */
    String orderSeq

    if (customMethodName) {
        parameters.partyAcctgPreference = partyAcctgPreference
        Map result = run service: customMethodName, with: parameters
        orderSeq = result.orderId
    } else {
        orderSeq = delegator.getNextSeqIdLong("OrderHeader")
                .toString()
                .padLeft(5, '0')
    }

    /* --------------------------------------------------
     * DETERMINE SERIES TYPE
     * -------------------------------------------------- */
    
    String prefix
    String suffix
    Integer nextSeq
    if(parameters.seriesComment){
    if (parameters.orderTypeId == "SALES_ORDER") {
        seriesType = "SO"
        logInfo("Series" + parameters.seriesComment)
    String seriesComment = parameters.seriesComment
      GenericValue numberSeries = from("NumberSeries")
            .where(
                        "seriesType", "SO",
                        "seriesComment", seriesComment
                )
            .queryFirst()
    logInfo("tested" + numberSeries)
    

    if (!"SO".equalsIgnoreCase(numberSeries.seriesType?.toString()?.trim())) {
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
    String baseSeries = numberSeries.series ?: "PO"
    String nsComment  = numberSeries.seriesComment?.toString()?.trim()

     prefix = baseSeries + "/" + nsComment + "/"
     suffix = "/" + fy
    nextSeq = numberSeries.seriesSequence
    numberSeries.seriesSequence = nextSeq + 1
    numberSeries.store()
    } else if (parameters.orderTypeId == "PURCHASE_ORDER") {
        logInfo("Series" + parameters.seriesComment)
    String seriesComment = parameters.seriesComment
      GenericValue numberSeries = from("NumberSeries")
            .where(
                        "seriesType", "PO",
                        "seriesComment", seriesComment
                )
            .queryFirst()
    logInfo("tested" + numberSeries)
    

    if (!"PO".equalsIgnoreCase(numberSeries.seriesType?.toString()?.trim())) {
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
    String baseSeries = numberSeries.series ?: "PO"
    String nsComment  = numberSeries.seriesComment?.toString()?.trim()

     prefix = baseSeries + "/" + nsComment + "/"
     suffix = "/" + fy
    nextSeq = numberSeries.seriesSequence
 numberSeries.seriesSequence = nextSeq + 1

    numberSeries.store()
    } else {
        return error("Unsupported Order Type: ${parameters.orderTypeId}")
    }

    
    // Example: IY/PO or IY/SO

    /* --------------------------------------------------
     * FINAL ORDER ID
     * -------------------------------------------------- */
     orderId =  prefix + "0" +nextSeq + suffix
 } else {
    String seriesType

    if (parameters.orderTypeId == "SALES_ORDER") {
        seriesType = "SO"
    } else if (parameters.orderTypeId == "PURCHASE_ORDER") {
        seriesType = "PO"
    } else {
        return error("Unsupported Order Type: ${parameters.orderTypeId}")
    }

    /* --------------------------------------------------
     * FETCH NUMBER SERIES
     * -------------------------------------------------- */
    GenericValue numberSeries = from("NumberSeries")
            .where("seriesType", seriesType)
            .queryFirst()
    
    if (!numberSeries) {
        return error("Number Series not configured for " + seriesType)
    }
    logInfo("number is calling")
    
    String seriesPrefix = numberSeries.series
    // Example: IY/PO or IY/SO

    /* --------------------------------------------------
     * FINAL ORDER ID
     * -------------------------------------------------- */
    String orderId = seriesPrefix + "/" + orderSeq
 }
    
    // Example Output: IY/PO/10011

    return success([
            orderId: orderId
    ])
}

/**
 * Service to get Summary Information About Orders for a Customer
 */
def getOrderedSummaryInformation() {
    /*
    // The permission checking is commented out to make this service work also when triggered from ecommerce
    if (!security.hasEntityPermission('ORDERMGR', '_VIEW', session && !parameters.partyId.equals(userLogin.partyId))) {
        Map result = error('To get order summary information you must have the ORDERMGR_VIEW permission, or
        be logged in as the party to get the summary information for.')
        return result
    }
    */
    Timestamp fromDate = null, thruDate = null
    Date now = new Date()
    if (monthsToInclude) {
        use(TimeCategory) {
            thruDate = now.toTimestamp()
            fromDate = (now - monthsToInclude.months).toTimestamp()
        }
    }

    roleTypeId = roleTypeId ?: 'PLACING_CUSTOMER'
    orderTypeId = orderTypeId ?: 'SALES_ORDER'
    statusId = statusId ?: 'ORDER_COMPLETED'

    //find the existing exchange rates
    exprBldr = new EntityConditionBuilder()

    def condition = exprBldr.AND() {
        EQUALS(partyId: partyId)
        EQUALS(roleTypeId: roleTypeId)
        EQUALS(orderTypeId: orderTypeId)
        EQUALS(statusId: statusId)
    }

    if (fromDate) {
        condition = exprBldr.AND(condition) {
            condition
            exprBldr.OR() {
                GREATER_THAN_EQUAL_TO(orderDate: fromDate)
                EQUALS(orderDate: null)
            }
        }
    }

    if (thruDate) {
        condition = exprBldr.AND(condition) {
            condition
            exprBldr.OR() {
                LESS_THAN_EQUAL_TO(orderDate: thruDate)
                EQUALS(orderDate: null)
            }
        }
    }

    orderInfo = select('partyId', 'roleTypeId', 'totalGrandAmount', 'totalSubRemainingAmount', 'totalOrders')
            .from('OrderHeaderAndRoleSummary').where(condition).queryFirst()

    // first set the required OUT fields to zero
    result = success()
    result.totalGrandAmount = orderInfo ? orderInfo.totalGrandAmount : BigDecimal.ZERO
    result.totalSubRemainingAmount = orderInfo ? orderInfo.totalSubRemainingAmount : BigDecimal.ZERO
    result.totalOrders = orderInfo ? orderInfo.totalOrders : 0l

    return result
}