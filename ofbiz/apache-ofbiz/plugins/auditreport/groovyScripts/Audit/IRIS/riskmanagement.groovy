import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.security.Security

def security = context.security
def userLogin = context.userLogin

context.showApproveBtn =
        security.hasPermission("DOC_REVIEW", userLogin) ||
        security.hasPermission("DOC_APPROVE", userLogin)

def createRiskManagement(){
    List<Map<String, Object>> partiesDetails = parameters.riskManagement
    def type=partiesDetails[-1].type   
    logInfo('Uploaded file found; processing sub-content'+partiesDetails)
    if(type == "IRIS"){
    def docId=partiesDetails[-1].docId
    Map<String,Object> newHeader =[
        docId:partiesDetails[-1].docId,
        revision:partiesDetails[-1].revision,
        statusId     : "DRAFT",
        date:partiesDetails[-1].saveDate,
        incharge:partiesDetails[-1].incharge,
        prepared:userLogin.userLoginId,
        typeHeader:partiesDetails[-1].type,
    ]
    delegator.create("RiskManagementHeader",newHeader)
    (0..<partiesDetails.size()-1).each{ i ->
        def parties = partiesDetails[i]
    if (parties != null && parties instanceof Map) {
                        def genId = delegator.getNextSeqId("DesignDatas")
                        Map<String, Object> newTable = [
                    genId                : genId,
                    docId                : partiesDetails[-1].docId,
                    serialNo             : parties.serialNo,
                    interestedParties    : parties.interestedParties,
                    riskIdentified       : parties.riskIdentified,
                    consequences         : parties.consequences,
                    opportunities        : parties.opportunities,
                    o1                   : parties.O1,
                    c1                   : parties.C1,
                    rpn1                 : parties.rpn1,
                    controlsMitigation   : parties.controlsAvailable,
                    o2                   : parties.O2,
                    c2                   : parties.C2,
                    rpn2                 : parties.rpn2,
                    riskAcceptability    : parties.riskAcceptance,
                    actionPlan           : parties.actionPlan,
                    responsibility       : parties.responsibility,
                    targetDate           : parties.targetDate
                        ]

                        delegator.create("RiskManagementData", newTable)

        }
    }
    }
    else if(type == "CONTROLMATRIX"){
       def docId=partiesDetails[-1].docId
    Map<String,Object> newHeader =[
        docId:partiesDetails[-1].docId,
        revision:partiesDetails[-1].revision,
        date:partiesDetails[-1].saveDate,
        issueNumber:partiesDetails[-1].issue,
        approve:partiesDetails[-1].approver ,
        previewer:partiesDetails[-1].previewer,
        prepared:partiesDetails[-1].preparer,
        typeHeader:partiesDetails[-1].type,
    ]
    delegator.create("ControlMatrix",newHeader)
    (0..<partiesDetails.size()-1).each{ i ->
        def parties = partiesDetails[i]
    if (parties != null && parties instanceof Map) {
                        def genId = delegator.getNextSeqId("ChangeMatrixData")
                        Map<String, Object> newTable = [
                            genId: genId,
                            docId: partiesDetails[-1].docId,
                            changeInitiated: parties.changeInitiated,
                            changeImpact:parties.changeImpact,
                            methodOfInitiation: parties.methodOfInitiation,
                            reviewed: parties.reviewed,
                            approvalAuthority: parties.approvalAuthority,
                            modeCommunication:parties.modeCommunication,
                            actions: parties.actions,
                            implementation: parties.implementation,
                            status: parties.status,
                        ]

                        delegator.create("ChangeMatrixData", newTable)

        }
    } 
    }
}

def submitRiskForApproval() {

    logInfo("Submitting Risk Management Document for Approval: docId=${parameters.docId}, revision=${parameters.revision}")
    def header = delegator.findOne(
        "RiskManagementHeader",
        [docId: parameters.docId, revision: parameters.revision],
        false
    )

    header.set("statusId", "UNDER_REVIEW")
    delegator.store(header)

    dispatcher.runSync("startApprovalWorkflow", [
        documentId        : header.docId,
        documentVersionId: header.revision.toString(),
        docCategoryId    : "RISK_ASSESSMENT",
        userLogin        : userLogin
    ])

    return success()
}

if (parameters.approver == 'update') {
    if (parameters.docId || parameters.revision || parameters.approve || parameters.incharge || 
        parameters.date_fld0_value || parameters.prepared || parameters.typer || parameters.hod) {

        def conditions = []

        if (parameters.revision) {
            conditions << EntityCondition.makeCondition("revision", EntityOperator.LIKE, "%" + parameters.revision + "%")
        }
        if (parameters.approve) {
            conditions << EntityCondition.makeCondition("approve", EntityOperator.LIKE, "%" + parameters.approve + "%")
        }
        if (parameters.incharge) {
            conditions << EntityCondition.makeCondition("incharge", EntityOperator.LIKE, "%" + parameters.incharge + "%")
        }
        if (parameters.docId) {
            conditions << EntityCondition.makeCondition("docId", EntityOperator.LIKE, "%" + parameters.docId + "%")
        }
        if (parameters.prepared) {
            conditions << EntityCondition.makeCondition("prepared", EntityOperator.LIKE, "%" + parameters.prepared + "%")
        }
        if (parameters.typer) {
            conditions << EntityCondition.makeCondition("typeHeader", EntityOperator.LIKE, "%" + parameters.typer + "%")
        }
        if (parameters.hod) {
            conditions << EntityCondition.makeCondition("hod", EntityOperator.LIKE, "%" + parameters.hod + "%")
        }        

        // --- DATE FILTER ---
        if (parameters.date_fld0_value) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                sdf.setLenient(false)
                def utilDate = sdf.parse(parameters.date_fld0_value.trim())
                def startTimestamp = new Timestamp(utilDate.getTime())

                Calendar cal = Calendar.getInstance()
                cal.setTime(utilDate)
                cal.add(Calendar.DAY_OF_MONTH, 1)
                def endTimestamp = new Timestamp(cal.getTimeInMillis())

                logInfo("Searching between: ${startTimestamp} and ${endTimestamp}")

                conditions << EntityCondition.makeCondition([
                    EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                    EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.LESS_THAN, endTimestamp)
                ], EntityOperator.AND)
            } catch (Exception e) {
                logError("Failed to parse date_fld0_value: ${parameters.date_fld0_value}, Error: ${e.message}")
            }
        }

        def condition = null
        if (conditions) {
            condition = EntityCondition.makeCondition(conditions, EntityOperator.AND)
        }

        def query = from("RiskManagementHeader")
        if (condition != null) {
            query = query.where(condition)
        }

        def ramsList = query.queryList()
        context.ramsList = ramsList
        logInfo("Filtered RiskManagementHeader records found: ${ramsList?.size()}")
    } else {
        def query = from("RiskManagementHeader")
        def ramsList = query.queryList()
        context.ramsList = ramsList
        logInfo("No filter applied. Loaded all RiskManagementHeader records.")
    }
}

// --- FOR PRINT DOCUMENT (PDF GENERATION) ---
if (parameters.docId && parameters.printdoc) {
    logInfo("It is working here" + parameters.docId)
    def fematitle = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle
    context.date = fematitle?.date

    def femaDetail = from("RiskManagementData").where("docId", parameters.docId).queryList()

    context.ramsOutputDetails = femaDetail.collect { record ->
        return [
            serialNo: record.serialNo,
            interestedParties: record.interestedParties,
            riskIdentified: record.riskIdentified,
            consequences: record.consequences,
            opportunities: record.opportunities,
            O1: record.o1, // O1
            C1: record.c1, // C1
            rpn1: record.rpn1,
            controlsMitigation: record.controlsMitigation,
            O2: record.o2, // O2
            C2: record.c2, // C2
            rpn2: record.rpn2,
            riskAcceptability: record.riskAcceptability,
            actionPlan: record.actionPlan,
            responsibility: record.responsibility,
            targetDate: record.targetDate
        ]
    }
    logInfo("Print document loaded: ${context.ramsOutputDetails}")

    context.printdoc = fematitle?.date
    logInfo("Print document loaded for docId: ${parameters.docId}")
}

// --- FOR CREATE / VIEW ---
if (parameters.docId && parameters.create) {
    def fematitle = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
    def femaDetail = from("RiskManagementData").where("docId", parameters.docId).queryList()

    context.ramsOutputTitle = fematitle
    context.ramsOutputDetails = femaDetail
    logInfo("Create/View data loaded for docId: ${parameters.docId}")
}

// --- FOR APPROVE ---
if (context.approveDoc) {

    def partyId = userLogin?.partyId
    if (!partyId) {
        logError("No logged-in user")
        return
    }

    def userRoles = delegator.findList(
        "PartyRole",
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, partyId),
        null,
        null,
        null,
        false
    )*.roleTypeId

    logInfo("Logged-in user roles: ${userRoles}")

    if (!userRoles) {
        context.approvalTasks = []
        return
    }

    def pendingSteps = delegator.findList(
        "AsWorkflowStep",
        EntityCondition.makeCondition("stepStatus", EntityOperator.EQUALS, "PENDING"),
        null,
        ["stepSeqId"],
        null,
        false
    )

    def approvalTasks = []

    pendingSteps.each { step ->

    if (!userRoles.contains(step.roleTypeId)) {
        return
    }

    def instance = delegator.findOne(
        "AsWorkflowInstance",
        [workflowInstanceId: step.workflowInstanceId],
        false
    )

    if (!instance) return

    approvalTasks << [
        workflowStepId: step.workflowStepId,
        documentId: instance.documentId,
        documentVersionId: instance.documentVersionId,
        stepTypeId: step.roleTypeId,
        createdStamp: instance.createdDate,
        statusId: instance.statusId
    ]
    }

    context.approvalTasks = approvalTasks 
    logInfo("Approve data loaded: ${approvalTasks}")
}

// --- FOR PRINT DOCUMENT (PDF GENERATION) ---
if (parameters.docId && parameters.workflowStepId) {
    def fematitle = from("RiskManagementHeader").where("docId", parameters.docId).queryOne()
    context.ramsOutputTitle = fematitle
    context.date = fematitle?.date

    def femaDetail = from("RiskManagementData").where("docId", parameters.docId).queryList()

    // ✅ ensure data fields match new table columns
    context.ramsOutputDetails = femaDetail.collect { record ->
        return [
            serialNo: record.serialNo,
            interestedParties: record.interestedParties,
            riskIdentified: record.riskIdentified,
            consequences: record.consequences,
            opportunities: record.opportunities,
            O1: record.o1, // O1
            C1: record.c1, // C1
            rpn1: record.rpn1,
            controlsMitigation: record.controlsMitigation,
            O2: record.o2, // O2
            C2: record.c2, // C2
            rpn2: record.rpn2,
            riskAcceptability: record.riskAcceptability,
            actionPlan: record.actionPlan,
            responsibility: record.responsibility,
            targetDate: record.targetDate
        ]
    }
    
    context.step = from("AsWorkflowStep")
        .where("workflowStepId", parameters.workflowStepId)
        .queryOne()
    logInfo("Risk document loaded for approval: ${context.ramsOutputDetails} with step ${context.step}")
}

// --- FOR TURTLE DIAGRAM ---
if (parameters.docId && parameters.turtle) {
    def fematitle = from("RiskHeader").where("docId", parameters.docId).queryOne()
    def femaDetail = from("TurtleData").where("docId", parameters.docId).queryList()

    context.ramsOutputTitle = fematitle
    context.ramsOutputDetails = femaDetail
    context.date = fematitle?.date
    context.printdoc = fematitle?.date

    logInfo("Turtle data loaded for docId: ${parameters.docId}")
}


// def createAuditSchedule(){
//     List<Map<String, Object>> partiesDetails = parameters.scheduleManagement
//     def type=partiesDetails[-1].type   
//     logInfo('Uploaded file found; processing sub-content'+partiesDetails)
//     if(type == "IRIS"){
//     def docId=partiesDetails[-1].docId
//     Map<String,Object> newHeader =[
//         docId:partiesDetails[-1].docId,
//         date:partiesDetails[-1].saveDate,
//         approve:partiesDetails[-1].approver ,
//         incharge:partiesDetails[-1].incharge,
//         prepared:partiesDetails[-1].preparer,
//         hod:partiesDetails[-1].hod,
//         doctype:partiesDetails[-1].type,
//     ]
//     delegator.create("RiskManagementHeader",newHeader)
//     (0..<partiesDetails.size()-1).each{ i ->
//         def parties = partiesDetails[i]
//     if (parties != null && parties instanceof Map) {
//                         def genId = delegator.getNextSeqId("DesignDatas")
//                         Map<String, Object> newTable = [
//                     genId                : genId,
//                     docId                : partiesDetails[-1].docId,
//                     serialNo             : parties.serialNo,
//                     interestedParties    : parties.interestedParties,
//                     riskIdentified       : parties.riskIdentified,
//                     consequences         : parties.consequences,
//                     opportunities        : parties.opportunities,
//                     o1                   : parties.O1,
//                     c1                   : parties.C1,
//                     rpn1                 : parties.rpn1,
//                     controlsMitigation   : parties.controlsAvailable,
//                     o2                   : parties.O2,
//                     c2                   : parties.C2,
//                     rpn2                 : parties.rpn2,
//                     riskAcceptability    : parties.riskAcceptance,
//                     actionPlan           : parties.actionPlan,
//                     responsibility       : parties.responsibility,
//                     targetDate           : parties.targetDate
//                         ]

//                         delegator.create("RiskManagementData", newTable)

//         }
//     }
//     }
//     else if(type == "CONTROLMATRIX"){
//        def docId=partiesDetails[-1].docId
//     Map<String,Object> newHeader =[
//         docId:partiesDetails[-1].docId,
//         revision:partiesDetails[-1].revision,
//         date:partiesDetails[-1].saveDate,
//         issueNumber:partiesDetails[-1].issue,
//         approve:partiesDetails[-1].approver ,
//         previewer:partiesDetails[-1].previewer,
//         prepared:partiesDetails[-1].preparer,
//         typeHeader:partiesDetails[-1].type,
//     ]
//     delegator.create("ControlMatrix",newHeader)
//     (0..<partiesDetails.size()-1).each{ i ->
//         def parties = partiesDetails[i]
//     if (parties != null && parties instanceof Map) {
//                         def genId = delegator.getNextSeqId("ChangeMatrixData")
//                         Map<String, Object> newTable = [
//                             genId: genId,
//                             docId: partiesDetails[-1].docId,
//                             changeInitiated: parties.changeInitiated,
//                             changeImpact:parties.changeImpact,
//                             methodOfInitiation: parties.methodOfInitiation,
//                             reviewed: parties.reviewed,
//                             approvalAuthority: parties.approvalAuthority,
//                             modeCommunication:parties.modeCommunication,
//                             actions: parties.actions,
//                             implementation: parties.implementation,
//                             status: parties.status,
//                         ]

//                         delegator.create("ChangeMatrixData", newTable)

//         }
//     } 
//     }
// }