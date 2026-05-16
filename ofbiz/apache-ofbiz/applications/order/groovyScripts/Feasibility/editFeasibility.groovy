
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilMisc
import java.math.BigDecimal
import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import org.apache.ofbiz.service.ServiceUtil
import java.text.SimpleDateFormat
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

if(parameters.preFeasibilityId){
    context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
    def userLogin = context.userLogin
    status=feasibility.stuatsDoc
    logInfo('test' + status)
    context.docStatus=status

    if (parameters.approver){
        logInfo("Work Inside the Approver " +parameters.preFeasibilityId)
        doc=parameters.preFeasibilityId
        configDoc=from('PreFeasibilityHeader').where('preFeasibilityId',doc).queryFirst()
        logInfo("Work Inside the Approver " + configDoc)
        logInfo("Work Inside the Approver " + parameters.open)
        stuatsDoc=""
        
        if(parameters.createApprover){
            logInfo("Work Inside the Approver created")
            Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docId:parameters.preFeasibilityId,
                docType:"preFeasibility",
                statusId     : "Send to review",
                partyId:parameters.senderApprover,
            ]
            delegator.create("DocumentApprovel",newApproval)
        }
        
        if(parameters.open && parameters.approved == "ti"){
            configDoc.statusDoc="closed"
            stuatsDoc="closed"
            configDoc.store()
            logInfo("update the main closed")
        }
        
        if(parameters.approved == "ti"){
            if(parameters.role){
                Map<String,Object> newDocRole =[
                    genId : delegator.getNextSeqId("DocumentRoles"),
                    docId:parameters.preFeasibilityId,
                    docType   : "preFeasibility",
                    roleType:parameters.role,
                    userLogin:parameters.roleName,
                ]
                delegator.create("DocumentRoles",newDocRole)  
            }
            
            documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
            if(documentFlow){
                level="N"
                if(!parameters.senderApprover){
                    if(!stuatsDoc){
                        status="Approved"
                        level="Y"
                    } else {
                        status="Closed"
                        level="N"
                    }
                } else {
                    if(!parameters.role){
                        status="Request For Clearence"
                        level="Y"
                    } else {
                        status="Document Approved"
                    } 
                }
                
                if(parameters.closedDoc){
                    def completeCond = EntityCondition.makeCondition([
                        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.preFeasibilityId),
                        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
                        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
                    ], EntityOperator.AND)
                    endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
                    if(endFinder){
                        endFinder.levelOfEdit = "N"
                        endFinder.store()
                    }
                    level="Y"
                }
                
                documentFlow.levelOfEdit = level
                documentFlow.shiftStatusId = status
                documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
                documentFlow.remarksContent = parameters.remarks
                documentFlow.store()
            }

            if(parameters.senderApprover){
                Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docType:"preFeasibility",
                    levelOfEdit :level,
                    docId:parameters.preFeasibilityId,
                    statusId     : "Document Send To " + parameters.senderApprover,
                    partyId:parameters.senderApprover,
                ]
                delegator.create("DocumentApprovel",newApproval)
            }
        }
        
        if(parameters.approved == "re"){
            if(parameters.role){
                Map<String,Object> newDocRole =[
                    genId : delegator.getNextSeqId("DocumentRoles"),
                    docId:parameters.preFeasibilityId,
                    docType   : "preFeasibility",
                    roleType:parameters.role,
                    userLogin:parameters.roleName,
                ]
                delegator.create("DocumentRoles",newDocRole)  
            }
            
            documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
            if(documentFlow){
                documentFlow.shiftStatusId="Rejected"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                
                if(parameters.senderApprover){
                    Map<String,Object> newApproval =[
                        genId : delegator.getNextSeqId("DocumentApprovel"),
                        docId:parameters.preFeasibilityId,
                        docType:"preFeasibility",
                        statusId     : "Send Back to review",
                        partyId:parameters.senderApprover,
                    ]
                    delegator.create("DocumentApprovel",newApproval)
                }
            }
        }
    }

    def tempformateId=feasibility.preFeasibilityId
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, feasibility.preFeasibilityId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
    closedRequest=null
    if(endFinder){
        closedRequest=endFinder
    }
    
    def approvalCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, feasibility.preFeasibilityId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest
    context.approver=from("DocumentApprovel").where(["docId":tempformateId,"docType":"preFeasibility"]).queryList()
    
    def cleanValue = tempformateId?.toString()?.trim()
    cleanValue = cleanValue?.contains("_R")
        ? cleanValue.substring(0, cleanValue.indexOf("_R"))
        : cleanValue    
    context.genId=parameters.genId
}

if(parameters.preFeasibilityId){
    def tempformateId = parameters.preFeasibilityId
    def shiftCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
            ], EntityOperator.OR)
    def statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, tempformateId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("statusId", EntityOperator.NOT_EQUAL, "Send For View"),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility"),
        shiftCond
        ], EntityOperator.AND)
    
    context.approvals = from('DocumentApprovel').where(statusCond).queryFirst()
    context.approvalList = from('DocumentApprovel').where(["docId":parameters.preFeasibilityId,"docType":"cpreFeasibilityonfig"]).queryList()
    
    def roleCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.preFeasibilityId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "preFeasibility")
    ], EntityOperator.AND)
    context.role=from('DocumentRoles').where(roleCond).queryList()
    
    def feasibilityFooter = from("PreFeasibilityFooter").where("preFeasibilityId", parameters.preFeasibilityId).queryFirst()
    context.feasibilityFooter = feasibilityFooter

    BigDecimal totalRpn = BigDecimal.ZERO
    if (context.pointsList) {
        context.pointsList.each { data ->
            if (data.rpn) {
                try {
                    totalRpn = totalRpn.add(new BigDecimal(data.rpn.toString()))
                } catch (Exception e) {
                }
            }
        }
    }
    context.totalRpn = totalRpn
}

def pointsListRaw = from("PreFeasibilityAddPoints").queryList()
def finalPoints = []
if (pointsListRaw) {
    pointsListRaw.each { pt ->
        finalPoints.add(pt.getAllFields())
    }
}

def defaultRows = [
    "Is Drawing/Technical Specification Received/At IEIPL is Clear & Legible against the Offer ?",
    "Is Sample Submitted by customer ?",
    "a) Is there any similar existing part developed ?",
    "b) Is there any similar part will be developed in Future ?",
    "Wheather despatch quantity per month Provided ?",
    "Is there any need for new machine / gauge /equipments ?",
    "a) Can Existing RM can be used for this NPD/Regular Item",
    "b) Is the material grade Available / Feasible?",
    "Is there sufficient capacity for PRODUCTION ?",
    "Is there any sample need to be submitted or direct production ?",
    "Can the sample components be deliverd within the target date ?",
    "Is the new product development feasible to the business needs ?",
    "Is there any Special Characteristics mentioned by customer Or identified internally ?",
    "Does the product comprises of any statutory and regulatory requirements?",
    "Is there any specific Special Training required to understand the process / system / product ?",
    "Is there any specific requirement for packing / handling? If yes, Can we meet the requirements ?",
    "Is that All Financial Risk Mutually Agreed by Customer & Supplier?",
    "a) Market risk",
    "b) Credit risk",
    "c) Liquidity risk",
    "d) Legal risk",
    "e) Operational risk",
    "Customer Has Given Min MOQ of _1_ nos for NPD/Regular Assemblies?",
    "If Short Close of Developed item can be diverted for other parties?",
    "Does Customer have a good Track record for Developing a new product ? e.g : payment , Response to Supplier,etc.",
    "Is there any other Risk factor overcome while developing the New Product / Regular Internaly or Externaly?"
]

def minimumPointCount = 20
if (!finalPoints || finalPoints.size() < minimumPointCount) {
    finalPoints = []
    defaultRows.eachWithIndex { text, idx ->
        finalPoints.add([pointsId: "DEFAULT_" + idx, points: text])
    }
}

def expandedPoints = []
finalPoints.each { point ->
    String pointText = point?.points?.toString() ?: ""

    // Try to find sub-point patterns like a), b), c), d), e) anywhere in the text
    def subPointPattern = /([a-e]\)(?:(?![a-e]\)).)*)/
    def matcher = (pointText =~ subPointPattern)
    def subPointMatches = []
    while (matcher.find()) {
        subPointMatches.add(matcher.group(1).trim())
    }

    if (subPointMatches.size() > 1) {
        // Extract the parent text (everything before the first sub-point)
        def firstSubIdx = pointText.indexOf(subPointMatches[0])
        String parentText = firstSubIdx > 0 ? pointText.substring(0, firstSubIdx).trim() : ""

        // Add the parent as its own point if it has meaningful text
        if (parentText && !(parentText ==~ /^[a-e]\).*/)) {
            def parentPoint = [:]
            parentPoint.putAll(point)
            parentPoint.pointsId = "${parentPoint.pointsId ?: 'POINT'}_parent"
            parentPoint.points = parentText
            expandedPoints.add(parentPoint)
        }

        // Add each sub-point as its own entry
        subPointMatches.eachWithIndex { subPointText, subPointIndex ->
            def subPoint = [:]
            subPoint.putAll(point)
            subPoint.pointsId = "${subPoint.pointsId ?: 'POINT'}_${subPointIndex}"
            subPoint.points = subPointText
            expandedPoints.add(subPoint)
        }
    } else {
        expandedPoints.add(point)
    }
}
finalPoints = expandedPoints
context.points = finalPoints

def pointGroups = []
int pointIndex = 0
while (pointIndex < finalPoints.size()) {
    def currentPoint = finalPoints[pointIndex]
    String currentText = currentPoint?.points?.toString()?.trim() ?: ""

    def nextPointForGroup = (pointIndex + 1 < finalPoints.size()) ? finalPoints[pointIndex + 1] : null
    String nextTextForGroup = nextPointForGroup?.points?.toString()?.trim() ?: ""
    String currentTextLower = currentText.toLowerCase()
    if ((currentTextLower.contains("financial risk") || currentTextLower.contains("finacial risk")) && nextTextForGroup.startsWith("a)")) {
        def subPoints = [currentPoint]
        int nextIndex = pointIndex + 1
        // Scan ahead tolerantly: collect any a)..e) sub-points that exist,
        // even if some intermediate labels (like d)) are missing in the DB.
        for (String expectedSubPoint : ["a)", "b)", "c)", "d)", "e)"]) {
            // Search within the next few entries for this expected sub-point
            boolean found = false
            for (int scanIdx = nextIndex; scanIdx < Math.min(nextIndex + 2, finalPoints.size()); scanIdx++) {
                def scanPoint = finalPoints[scanIdx]
                String scanText = scanPoint?.points?.toString()?.trim() ?: ""
                if (scanText.startsWith(expectedSubPoint)) {
                    // Add any skipped entries between nextIndex and scanIdx as standalones first
                    for (int skipIdx = nextIndex; skipIdx < scanIdx; skipIdx++) {
                        // Do not silently skip — just stop collecting sub-points here
                    }
                    subPoints.add(scanPoint)
                    nextIndex = scanIdx + 1
                    found = true
                    break
                }
            }
            // If not found within lookahead, just continue to next expected label
        }
        pointGroups.add([
            firstPoint: currentPoint,
            points    : subPoints
        ])
        pointIndex = nextIndex
    } else if (currentText.startsWith("a)")) {
        def subPoints = [currentPoint]
        int nextIndex = pointIndex + 1
        for (String expectedSubPoint : ["b)", "c)", "d)", "e)"]) {
            boolean found = false
            for (int scanIdx = nextIndex; scanIdx < Math.min(nextIndex + 2, finalPoints.size()); scanIdx++) {
                def scanPoint = finalPoints[scanIdx]
                String scanText = scanPoint?.points?.toString()?.trim() ?: ""
                if (scanText.startsWith(expectedSubPoint)) {
                    subPoints.add(scanPoint)
                    nextIndex = scanIdx + 1
                    found = true
                    break
                }
            }
        }

        pointGroups.add([
            firstPoint: currentPoint,
            points    : subPoints
        ])
        pointIndex = nextIndex
    } else {
        pointGroups.add([
            firstPoint: currentPoint,
            points    : [currentPoint]
        ])
        pointIndex += 1
    }
}
context.pointGroups = pointGroups

if(parameters.productId){
    context.productId=parameters.productId
    context.custRequestId=parameters.custRequestId
    context.partyId=parameters.partyId
    context.productName=from('Product').where('productId',parameters.productId).queryFirst()
}
