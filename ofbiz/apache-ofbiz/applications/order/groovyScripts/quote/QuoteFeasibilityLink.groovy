
def checker ='Y'
headerCheaker='N'
if(custRequest.custRequestCategoryId){
custRequestItem=context.custRequestItems
 checker ='Y'
checkerContent=[]
custRequestItem.each{data ->
    productId=data.productId
    partyId=custRequest.fromPartyId
    custRequestId=parameters.custRequestId
    logInfo("tested"+partyId)
    logInfo("tested"+custRequestId)
    BigDecimal totalRpn = BigDecimal.ZERO
    feasibilityData=from('PreFeasibilityHeader').where(['partNo':productId,'partyId':partyId,'enquiryRefNo':custRequestId]).queryFirst()
    if(feasibilityData){
          def pointsList = from('PreFeasibilityPoints')
                .where('preFeasibilityId', feasibilityData.preFeasibilityId)
                .queryList()

            pointsList.each { point ->
                if (point.rpn) {
                    totalRpn = totalRpn.add(point.rpn as BigDecimal)
                }
            }
    feasibilityFooter=from('PreFeasibilityFooter').where('preFeasibilityId', feasibilityData.preFeasibilityId).queryFirst()

    data.put("rpnNumber", totalRpn ? totalRpn : " ")
    data.rpnNumber=totalRpn ? totalRpn : " "
    data.put("rpnCommand", feasibilityFooter.conclusion ? feasibilityFooter.conclusion : " ")
    logInfo("tested" + totalRpn)
    data.rpnCommand=feasibilityFooter.conclusion ? feasibilityFooter.conclusion : " "
    data.put("feasibilityChecker", feasibilityData ? "Y" : "N") 
    
    data.store()
        data.put("feasibilityId", feasibilityData.preFeasibilityId ? feasibilityData.preFeasibilityId : " ") 
 
    logInfo("tested" + checker)
    } 
    checker=feasibilityData ?"Y" : "N"
}
logInfo("tested" + checker)
headerCheaker='Y'
context.checker = checker
}
context.checker= checker
context.headerCheaker=headerCheaker


