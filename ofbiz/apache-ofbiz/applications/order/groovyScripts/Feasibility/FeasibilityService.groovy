import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilMisc
import groovy.json.JsonSlurper


def createPreFeasibility(){
    List<Map<String, Object>> data = parameters.PreFeasibility
    def preFeasibilityId = delegator.getNextSeqId("PreFeasibilityHeader")
    def headers = data.header
    
    headers.each{header ->
   logInfo("test"+header)
    delegator.create("PreFeasibilityHeader", [
        preFeasibilityId : preFeasibilityId,
        docId            : header.docId,
        revNo            : header.revision,
        enquiryRefNo     : header.enquiryRefNo,
        partNo           : header.partNumber,
        partName         : header.partName,
        drgRevNo         : header.drgRevNo,
        partyId      : header.customerName,
        preparedBy      :header.preparedBy,
        stuatsDoc       :'Open',
    ])
 }
    /* ================= POINTS ================= */
    pointsData=data.points
    pointsData.each { points->
        logInfo("test"+ points)
        points.each { point->
        logInfo("test"+ point)
        def pointId = delegator.getNextSeqId("PreFeasibilityPoints")

        delegator.create("PreFeasibilityPoints", [
            preFeasibilitypointId : pointId,
            preFeasibilityId      : preFeasibilityId,
            evaluationPoint       : point.checkPoint,
            status                : point.status,
            occurence             : point.occurrence,
            consequence           : point.consequence,
            rpn                   : point.rpn,
            criteria              : point.criteria,
            responsibility        : point.responsibility
        ])
        }
    }

    /* ================= FOOTER ================= */
    def footers = data.footer
   footers.each{footer ->
    delegator.create("PreFeasibilityFooter", [
        preFeasibilityFooterId : delegator.getNextSeqId("PreFeasibilityFooter"),
        preFeasibilityId    : preFeasibilityId,
        conclusion          : footer.conclusion,
        letter              : footer.letterDate,
        training            :footer.training,
        reason              :footer.reason
    ])
}
    return success([preFeasibilityId: preFeasibilityId])
}


def updatePreFeasibility(){
    List<Map<String, Object>> data = parameters.PreFeasibility
    preFeasibilityId=data.genIdData
     pointsData=data.points
    pointsData.each { points->
        points.each { point->
        logInfo("test"+ point)
        def feasibilityPoint=from('PreFeasibilityPoints').where("preFeasibilitypointId",point.preFeasibilitypointId).queryFirst()
        if(feasibilityPoint){
            feasibilityPoint.status=point.status
            feasibilityPoint.responsibility=point.responsibility
            feasibilityPoint.remarks=point.remark
            feasibilityPoint.clarification=point.clarification
            feasibilityPoint.store()
        }
        }
    }

    /* ================= FOOTER ================= */
    def footers = data.footer
   footers.each{footer ->
        def feasibilityFooter=from('PreFeasibilityFooter').where("preFeasibilityId",preFeasibilityId).queryFirst()
         if(feasibilityFooter){
        feasibilityFooter.conclusion =footer.conclusion
        feasibilityFooter.letter  = footer.letterDate
        feasibilityFooter.training =footer.training
        feasibilityFooter.reason =footer.reason
        feasibilityFooter.store()
}
}
return success([preFeasibilityId: preFeasibilityId])
}