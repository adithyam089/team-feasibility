
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilMisc
import java.math.BigDecimal


def pointsList = EntityQuery.use(delegator)
        .from("PreFeasibilityAddPoints")
        .queryList()

context.points=pointsList
context.userLoginList = from("UserLogin").where("enabled", "Y").queryList()
if(parameters.preFeasibilityId){
       def feasibilityFooter = EntityQuery.use(delegator)
       .where("preFeasibilityId",parameters.preFeasibilityId)
        .from("PreFeasibilityFooter")
        .queryFirst() 
        context.feasibilityFooter=feasibilityFooter
        
BigDecimal totalRpn = BigDecimal.ZERO

context.pointsList.each { data ->
    if (data.rpn) {
        totalRpn = totalRpn.add(data.rpn as BigDecimal)
    }
}
logInfo("point" + totalRpn)
context.totalRpn = totalRpn
}

