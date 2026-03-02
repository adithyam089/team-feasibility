import org.apache.ofbiz.base.util.*
import java.sql.Timestamp
import org.apache.ofbiz.service.ServiceUtil
import java.text.SimpleDateFormat
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

context.userLoginList=from("UserLogin").where('enabled','Y').queryList()
def userLogin = context.userLogin


if (parameters.approver){
    logInfo("Work Inside the Approver " + parameters.formateId)
    doc=parameters.formateId 
    configDoc=from('CmAuditHeader').where('formatNo',doc).queryFirst()
    logInfo("Work Inside the Approver " + configDoc)
    logInfo("Work Inside the Approver " + parameters.open)
    stuatsDoc=""
    if(parameters.viewer){
        Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"config",
                docId:parameters.docId,
                statusId     : "Send For View",
                partyId:parameters.senderApprover,
            ]
        delegator.create("DocumentApprovel",newApproval)
        //             user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
        // logInfo("tested email" + user)
        // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
        //  if (!emailpurpose) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
        // def sendTo = emailDetail.infoString
    
        // if (!sendTo) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // dispatcher.runAsync("sendEmailNotification", [
        //     userLogin : userLogin,
        //     docId     : parameters.docId,
        //     docType   : "config",
        //     partyId   : parameters.senderApprover
        // ])
        }
        if(parameters.createApprover){
            logInfo("Work Inside the Approver created")
            Map<String,Object> newApproval =[
            genId : delegator.getNextSeqId("DocumentApprovel"),
            docId:parameters.docId,
            docType:"config",
            statusId     : "Send to review",
            partyId:parameters.senderApprover,
        ]
        delegator.create("DocumentApprovel",newApproval)
        // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
        // logInfo("tested email" + user)
        // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
        // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
        // def sendTo = emailDetail.infoString
    
        // if (!sendTo) {
        //     return ServiceUtil.returnError("Email address missing")
        // }
        // delegator.create("DocumentApprovel",newApproval)
        // dispatcher.runAsync("sendEmailNotification", [
        //     userLogin : userLogin,
        //     docId     : parameters.docId,
        //     docType   : "config",
        //     partyId   : parameters.senderApprover
        // ])
        }
    if(parameters.open && parameters.approved == "ti"){
        configDoc.statusDoc="closed"
        stuatsDoc="closed"
        configDoc.store()
        logInfo("update the main closed")
    }
    if(parameters.approved == "ti"){
            documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
            logInfo("update the main closed")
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
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.docId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "config"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                    EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "Approved"),
                ], EntityOperator.AND)
                endFinder=from('DocumentApprovel').where(completeCond).queryFirst()
                endFinder.levelOfEdit = "N"
                endFinder.store()
                level="Y"
            }
            documentFlow.levelOfEdit = level
            documentFlow.shiftStatusId = status
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()
            logInfo("it is working inside")
           
            if(!parameters.senderApprover){
                
            } else {
                Map<String,Object> newApproval =[
                genId : delegator.getNextSeqId("DocumentApprovel"),
                docType:"config",
                levelOfEdit :level,
                docId:parameters.docId,
                statusId     : "Document Send To " + parameters.senderApprover,
                partyId:parameters.senderApprover,
            ]
            delegator.create("DocumentApprovel",newApproval)
                    // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
                    // logInfo("tested email" + user)
                    // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
                    // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
                    // def sendTo = emailDetail.infoString
                
                    // if (!sendTo) {
                    //     return ServiceUtil.returnError("Email address missing")
                    // }
                    // dispatcher.runAsync("sendEmailNotification", [
                    //     userLogin : userLogin,
                    //     docId     : parameters.docId,
                    //     docType   : "config",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
            }

        }
        if(parameters.approved == "re"){
                documentFlow=from('DocumentApprovel').where('genId',parameters.flowId).queryFirst()
                if(documentFlow){
                documentFlow.shiftStatusId="Rejected"
                documentFlow.dateOfApproval=UtilDateTime.nowTimestamp()
                documentFlow.remarksContent=parameters.remarks
                documentFlow.store()
                if(parameters.senderApprover){
                    Map<String,Object> newApproval =[
                    genId : delegator.getNextSeqId("DocumentApprovel"),
                    docId:parameters.docId,
                    docType:"config",
                    statusId     : "Send Back to review",
                    partyId:parameters.senderApprover,
                ]
                    delegator.create("DocumentApprovel",newApproval)
                    // user=from("UserLogin").where('userLoginId',parameters.senderApprover).queryFirst()
                    // logInfo("tested email" + user)
                    // emailpurpose=from("PartyContactMechPurpose").where(['partyId':user.partyId,contactMechPurposeTypeId:"PRIMARY_EMAIL"]).queryFirst()
                    // emailDetail=from("PartyAndContactMech").where('contactMechId',emailpurpose.contactMechId).queryFirst()
                    // def sendTo = emailDetail.infoString
                
                    // if (!sendTo) {
                    //     return ServiceUtil.returnError("Email address missing")
                    // }
                    // dispatcher.runAsync("sendEmailNotification", [
                    //     userLogin : userLogin,
                    //     docId     : parameters.docId,
                    //     docType   : "config",
                    //     partyId   : parameters.senderApprover
                    // ])
                }
                }
        }
        
}




if(parameters.printDoc) {

    def tempformateId=parameters.formateId
    def completeCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.formateId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "config"),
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
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, parameters.formateId),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "config"),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("levelOfEdit", EntityOperator.EQUALS, "Y"),
    ], EntityOperator.AND)
    // logInfo("tested")
    approvalBox=from('DocumentApprovel').where(approvalCond).queryFirst()
    logInfo("Approve for view box" + approvalBox)
    context.approvalBox=approvalBox
    context.closedRequest=closedRequest
    context.approver=from("DocumentApprovel").where(["docId":tempformateId,"docType":"config"]).queryList()
    def cleanValue = tempformateId?.toString()?.trim()
    cleanValue = cleanValue?.contains("_R")
        ? cleanValue.substring(0, cleanValue.indexOf("_R"))
        : cleanValue    
    def formateId = cleanValue
    auditCheckList=from("AuditCheckList").where('formateId',formateId).queryFirst()
    context.auditCheckList=auditCheckList
    context.genId=parameters.genId
    physicalauditCheckListHeader=from("PhysicalAuditCheckHeader").where('docId',formateId).queryFirst()
    
    physicalauditCheckListData=from("PhysicalAuditCheckData").where('docId',physicalauditCheckListHeader.docId).queryList();
    def result = [
        versionControl: [],
        baseline: [],
        configurationStatusReporting: [],
        labelling: [],
        release: []
    ]
    physicalauditCheckListData.each { row ->
            feedback=from("ConfigAuditDoc").where(['genIdNew':tempformateId,"docUploadType":"config","docType":row.genId]).queryList()
            def docs = []

            feedback.each { d ->
                byte[] bytes =d.fileData
                docs << [
                    docId      : d.docId,
                    fileName   : d.fileName,
                    fileBase64 : Base64.encoder.encodeToString(bytes)
                ]
            }
            def obj = [
                
                genId:row.genId,
                description: row.congigDescreption,
                status: row.status,
                remarks: row.Remarks,
                feedback:feedback,
                docs:docs,
            ]
            
            switch(row.fieldType) {
                case "versionControl":
                    result.versionControl << obj
                    break
                case "baseline":
                    result.baseline << obj
                    break
                case "configurationStatusReporting":
                    result.configurationStatusReporting << obj
                    break
                case "labelling":
                    result.labelling << obj
                    break
                case "release":
                    result.release << obj
                    break
            }
        }
    context.physicalauditCheckListHeader=physicalauditCheckListHeader
    context.physicalauditCheckListData=result

    def cleaned = formateId // remove _R followed by digits at the end
    def formatNo = cleaned 


    def delegator = context.delegator

    /* ================= HEADER ================= */
    def header = from("CmAuditHeader")
            .where("formatNo", formatNo)
            .queryFirst()

    if (!header) {
        logError("No CM Audit Header found for formatNo=${formatNo}")
        return
    }

    context.cmAuditListTitle = header
    /* ================= TABLE HEADERS ================= */
    def tableHeaders = from("CmAuditTableHeader")
            .where("cmAuditId", header.cmAuditId)
            .queryList()

    def finalRows = []
    def columnSet = new LinkedHashSet()   // preserves order

    tableHeaders.each { rowHdr ->

        def fieldDataList = from("CmAuditTableData")
                .where("tableId", rowHdr.tableId)
                .queryList()
        
        def fieldMap = [:]

        fieldDataList.each { f ->
            columnSet.add(f.fieldName)

            /* ---- Fetch related docs ---- */
            def docList = from("ConfigAuditDoc")
                    .where("genId", f.genId)
                    .queryList()

            def docs = []

            docList.each { d ->
                byte[] bytes =d.fileData
                docs << [
                    docId      : d.docId,
                    fileName   : d.fileName,
                    fileBase64 : Base64.encoder.encodeToString(bytes)
                ]
            }

            fieldMap[f.fieldName] = [
                value     : f.fieldValue,
                documents : docs
            ]
        }

        finalRows << [
            partNo          : rowHdr.partNo,
            partDescription : rowHdr.partDescription,
            fieldMap        : fieldMap
        ]
    }
   
    context.cmAuditColumns   = columnSet as List
    logInfo("Test data" + finalRows)
    context.cmAuditListDetail = finalRows
    context.pageLayoutWidth=columnSet.size() + 10 +"in";
    context.docStatus=header.statusDoc
}

if(parameters.formateId){
    tempformateId=parameters.formateId
    def completeCond = EntityCondition.makeCondition([
                    EntityCondition.makeCondition("docId", EntityOperator.EQUALS, tempformateId),
                    EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "config"),
                    EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
                ], EntityOperator.AND)
    context.docSender=from('DocumentApprovel').where(completeCond).queryFirst()
    shiftCond = EntityCondition.makeCondition([
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
            EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
            ], EntityOperator.OR)
    statusCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId", EntityOperator.EQUALS, tempformateId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin.userLoginId),
        EntityCondition.makeCondition("statusId", EntityOperator.NOT_EQUAL, "Send For View"),
        EntityCondition.makeCondition("docType", EntityOperator.EQUALS, "config"),
        shiftCond
        ], EntityOperator.AND)
    approvals=from('DocumentApprovel').where(statusCond).queryFirst()
    context.approvals=approvals
    approvalList=from('DocumentApprovel').where(["docId":parameters.formateId,"docType":"config"]).queryList()
    context.approvalList=approvalList 
}