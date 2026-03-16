
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilMisc

if(parameters.preFeasibilityId){
    logInfo("logItem List" + context.pointsList)
    if(context.pointsList){}
    else{
        def pointsList = EntityQuery.use(delegator)
        .from("PreFeasibilityAddPoints")
        .queryList()

pointsList.each { point ->

    def value = delegator.makeValue("PreFeasibilityPoints", [
            preFeasibilitypointId : delegator.getNextSeqId('PreFeasibilityPoints'),
            preFeasibilityId      : parameters.preFeasibilityId,
            evaluationPoint       : point.points,
            
    ])

    delegator.create(value)
}
    }
}