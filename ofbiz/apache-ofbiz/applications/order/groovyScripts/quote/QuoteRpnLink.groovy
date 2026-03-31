custRequestItem=context.quoteItem
def checker ='Y'
quoteItem.each{data ->
    productId=data.productId
    partyId=quote.partyId
    custRequestId=data.custrequestId
    logInfo("tested"+partyId)
    logInfo("tested"+custRequestId)
    feasibilityData=from('PreFeasibilityHeader').where(['partNo':productId,'partyId':partyId,'enquiryRefNo':custRequestId]).queryFirst()
 
    BigDecimal totalRpn = BigDecimal.ZERO
    if(!feasibilityData){
        pointsList=from('PreFeasibilityPoints').where('preFeasibilityId',feasibilityData.preFeasibilityId).queryList()
        pointsList.each { data ->
        if (data.rpn) {
            totalRpn = totalRpn.add(data.rpn as BigDecimal)
        }
    }
    data.put("rpnNumber", totalRpn ? totalRpn : " ")
    }
}

context.checker = checker


