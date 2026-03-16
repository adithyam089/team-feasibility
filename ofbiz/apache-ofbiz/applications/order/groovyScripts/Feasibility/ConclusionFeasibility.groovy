import java.math.BigDecimal

BigDecimal totalRpn = BigDecimal.ZERO

context.pointsList.each { data ->
    if (data.rpn) {
        totalRpn = totalRpn.add(data.rpn as BigDecimal)
    }
}

context.totalRpn = totalRpn

if(parameters.preFeasibilityId){
    if(context.conclusionList){

    }else{
        def headers = [
    "Conclusion",
    "Reason if Not Feasible",
    "Regret Letter to Customer sent on",
    "Training"
]

headers.each { header ->

    def value = delegator.makeValue("PreFeasibilityAddDetails", [
        preFeasibilityConId : delegator.getNextSeqId("PreFeasibilityAddDetails"),
        preFeasibilityId    : parameters.preFeasibilityId,
        AttrHeader          : header
    ])

    delegator.create(value)
}
    }
}