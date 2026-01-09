import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.entity.condition.EntityConditionBuilder
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.entity.serialize.XmlSerializer
import org.apache.ofbiz.product.product.KeywordIndex
import org.apache.ofbiz.product.product.ProductWorker
import org.apache.ofbiz.service.*
import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.entity.*
import java.sql.Timestamp
import java.util.List


def createPhysicalAuditCheck(){
    physicalAudit=parameters.PhysicalAuditCheck;
    logInfo("Data" + physicalAudit)
    if(physicalAudit){
        docId= physicalAudit.document[0].formateId
        GenericValue newEntityHeader = makeValue("PhysicalAuditCheckHeader", parameters)
        newEntityHeader.genId = delegator.getNextSeqId("PhysicalAuditCheckHeader")
        newEntityHeader.docId= physicalAudit.document[0].formateId
        newEntityHeader.revision =  physicalAudit.document[0].revision
        newEntityHeader.date =  physicalAudit.document[0].date
        newEntityHeader.configType = "physical"
        newEntityHeader.create()
        
        physicalAudit.versionControl.each{data ->
            def descriptions = data.description
            def statuses = data.status
            def remarksList = data.remarks

            for (int i = 0; i < descriptions.size(); i++) {
                GenericValue newEntity = delegator.makeValue("PhysicalAuditCheckData")
                newEntity.genId = delegator.getNextSeqId("PhysicalAuditCheckData")
                newEntity.docId = docId
                newEntity.fieldType = "versionControl"
                newEntity.status = statuses[i]
                newEntity.congigDescreption = descriptions[i]
                newEntity.Remarks = remarksList[i]
                delegator.create(newEntity)
            }
        }
        physicalAudit.baseline.each{data ->
            def descriptions = data.description
            def statuses = data.status
            def remarksList = data.remarks

            for (int i = 0; i < descriptions.size(); i++) {
                GenericValue newEntity = delegator.makeValue("PhysicalAuditCheckData")
                newEntity.genId = delegator.getNextSeqId("PhysicalAuditCheckData")
                newEntity.docId = docId
                newEntity.fieldType = "baseline"
                newEntity.status = statuses[i]
                newEntity.congigDescreption = descriptions[i]
                newEntity.Remarks = remarksList[i]
                delegator.create(newEntity)
            }
        }
        physicalAudit.configurationStatusReporting.each{data ->
            def descriptions = data.description
            def statuses = data.status
            def remarksList = data.remarks

            for (int i = 0; i < descriptions.size(); i++) {
                GenericValue newEntity = delegator.makeValue("PhysicalAuditCheckData")
                newEntity.genId = delegator.getNextSeqId("PhysicalAuditCheckData")
                newEntity.docId = docId
                newEntity.fieldType = "configurationStatusReporting"
                newEntity.status = statuses[i]
                newEntity.congigDescreption = descriptions[i]
                newEntity.Remarks = remarksList[i]
                delegator.create(newEntity)
            }
        }
        physicalAudit.labelling.each{data ->
            def descriptions = data.description
            def statuses = data.status
            def remarksList = data.remarks

            for (int i = 0; i < descriptions.size(); i++) {
                GenericValue newEntity = delegator.makeValue("PhysicalAuditCheckData")
                newEntity.genId = delegator.getNextSeqId("PhysicalAuditCheckData")
                newEntity.docId = docId
                newEntity.fieldType = "labelling"
                newEntity.status = statuses[i]
                newEntity.congigDescreption = descriptions[i]
                newEntity.Remarks = remarksList[i]
                delegator.create(newEntity)
            }
        }
        physicalAudit.release.each{data ->
            def descriptions = data.description
            def statuses = data.status
            def remarksList = data.remarks

            for (int i = 0; i < descriptions.size(); i++) {
                GenericValue newEntity = delegator.makeValue("PhysicalAuditCheckData")
                newEntity.genId = delegator.getNextSeqId("PhysicalAuditCheckData")
                newEntity.docId = docId
                newEntity.fieldType = "release"
                newEntity.status = statuses[i]
                newEntity.congigDescreption = descriptions[i]
                newEntity.Remarks = remarksList[i]
                delegator.create(newEntity)
            }
        }
    }
}

if(parameters.createNext && parameters.createNext == "print") {
    formateId=parameters.formateId
    context.auditCheckList=from("AuditCheckList").where('formateId',formateId).queryFirst()
    logInfo("tets" + context.auditCheckList)
}

if(parameters.printDoc) {
    logInfo("tets here")
    formateId=parameters.formateId
    context.auditCheckList=from("AuditCheckList").where('formateId',formateId).queryFirst()
    logInfo("tets" + context.auditCheckList)
}
if(parameters.genId) {
    logInfo("tets there")
    genId=parameters.genId
    context.auditCheckList=from("AuditCheckList").where('genId',genId).queryFirst()
    logInfo("tets" + context.auditCheckList)
}

if(parameters.printDocPhysical) {
    genId=parameters.genId
    physicalauditCheckListHeader=from("PhysicalAuditCheckHeader").where('genId',genId).queryFirst()
    physicalauditCheckListData=from("PhysicalAuditCheckData").where('docId',physicalauditCheckListHeader.docId).queryList();
    def result = [
        versionControl: [],
        baseline: [],
        configurationStatusReporting: [],
        labelling: [],
        release: []
    ]
    physicalauditCheckListData.each { row ->
            def obj = [
                description: row.congigDescreption,
                status: row.status,
                remarks: row.Remarks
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
        logInfo("tets" + result)
    context.physicalauditCheckListHeader=physicalauditCheckListHeader
    context.physicalauditCheckListData=result
    logInfo("tets" + physicalauditCheckListHeader)
    logInfo("tets" + context.physicalauditCheckListData)
}
if(parameters.docId) {
    docId=parameters.docId
    physicalauditCheckListHeader=from("PhysicalAuditCheckHeader").where('docId',docId).queryFirst()
    physicalauditCheckListData=from("PhysicalAuditCheckData").where('docId',physicalauditCheckListHeader.docId).queryList();
    def result = [
        versionControl: [],
        baseline: [],
        configurationStatusReporting: [],
        labelling: [],
        release: []
    ]
    physicalauditCheckListData.each { row ->
            def obj = [
                description: row.congigDescreption,
                status: row.status,
                remarks: row.Remarks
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
        logInfo("tets" + result)
    context.physicalauditCheckListHeader=physicalauditCheckListHeader
    context.physicalauditCheckListData=result
    logInfo("tets" + physicalauditCheckListHeader)
    logInfo("tets" + context.physicalauditCheckListData)
}


// def createAuditSchedule(){
//     auditScheduleDatas=parameters.auditScheduleList;
//     logInfo("Data" + auditScheduleDatas)
//     if(auditScheduleDatas){
//        docId= auditScheduleDatas.document[0].docId
//         GenericValue newEntityHeader = makeValue("InternalAuditScheduleHeader", parameters)
//         newEntityHeader.docId= auditScheduleDatas.document[0].docId
//         newEntityHeader.scheduleDate =  auditScheduleDatas.document[0].date
//         newEntityHeader.iqaNo =  auditScheduleDatas.document[0].iqa
//         newEntityHeader.reviewBy = auditScheduleDatas.document[0].review
//         newEntityHeader.preparedBy = auditScheduleDatas.document[0].prepare
//         newEntityHeader.approveBy = auditScheduleDatas.document[0].approve
//         newEntityHeader.addtionalDetail = auditScheduleDatas.document[0].management
//         newEntityHeader.additionalPreviewer = auditScheduleDatas.document[0].acknowledge
//         newEntityHeader.create()
        
//         auditScheduleDatas.versionControl.each{data ->
//             def process = data.process
//             def auditDate = data.auditDate
//             def auditTime = data.auditTime
//             def auditName = data.auditName
//             def auditeeName = data.auditeeName
//             def scope = data.scope

//             for (int i = 0; i < process.size(); i++) {
//                 GenericValue newEntity = delegator.makeValue("InternalAuditScheduleNotes")
//                 newEntityHeader.noteId = delegator.getNextSeqId("InternalAuditScheduleNotes")
//                 newEntity.docId = docId
//                 newEntity.department = process[i]
//                 newEntity.auditDate = auditDate[i]
//                 newEntity.time = auditTime[i]
//                 newEntity.auditeeName = auditName[i]
//                 newEntity.auditorName = auditeeName[i]
//                 newEntity.scopeAudit = scope[i]
//                 delegator.create(newEntity)
//             }
//         } 
//     }
// }