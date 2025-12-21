import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.entity.condition.EntityConditionBuilder
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.service.*
import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.entity.*
import java.sql.Timestamp
import java.util.List
import java.sql.Time
import java.text.SimpleDateFormat

def createSkillMatrixTemplate(){
    templateList=parameters.TemplateList;
    logInfo("Data" + templateList)
    if(templateList){
        templateId= delegator.getNextSeqId("SkillMatricTemplate")
        GenericValue template = makeValue("SkillMatricTemplate", parameters)
        template.templateId= templateId
        template.templateName =  templateList[0]
        template.create()
        
        templateList.drop(1).each{data ->
           skillTitleId=delegator.getNextSeqId("SkillMatricTopic")
           GenericValue skillTopic = makeValue("SkillMatricTopic", parameters)
           skillTopic.skillTitleId=skillTitleId
           skillTopic.templateId=templateId
           skillTopic.skillName=data.mainSkill
           skillTopic.create()
           data.subSkills.each{subskill->
            GenericValue skillSubTopic = makeValue("SkillMatricSubTopic", parameters)
            skillSubTopic.skillSubTitleId=delegator.getNextSeqId("SkillMatricSubTopic")
            skillSubTopic.skillTitleId=skillTitleId
            skillSubTopic.subTitleName=subskill
            skillSubTopic.create()
           }
        } 
    }
}
Timestamp toTimestampSafe(def dateStr) {
    if (!dateStr) {
        return null
    }

    dateStr = dateStr.toString().trim()

    if (!dateStr.matches("\\d{4}-\\d{2}-\\d{2}")) {
        Debug.logWarning("Invalid date format received: " + dateStr, "SkillMatrix")
        return null
    }

    return UtilDateTime.toTimestamp(dateStr)
}

def createSkillMatrix() {

    def skillMatrixList = parameters.skillMatrixList
    def header = skillMatrixList.header


    def skillDocId = delegator.getNextSeqId("SkillMatricHeader")

    Timestamp saveTs = toTimestampSafe(header.saveDate)

    GenericValue headerGV = delegator.makeValue("SkillMatricHeader", [
        skillDocId           : skillDocId,
        reviewedOn           : header.review ?: "",
        nextReviewOn         : header.nextreview ?: "",
        updateNo             : saveTs,
        preparedBy           : header.prepare ?: "",
        reviewedBy           : header.prepareview ?: "",
        approvedBy           : header.approve ?: "",
        addtionalDetail      : "",
        additionalPreviewer : "",
        everyQuarter         :header.assement,
    ])

    delegator.create(headerGV)

    /* ================= EMPLOYEES ================= */

    skillMatrixList.employees.each { emp ->

        def emplId = delegator.getNextSeqId("SkillMatricEmployee")

        GenericValue empGV = delegator.makeValue("SkillMatricEmployee", [
            emplId   : emplId,
            empId    : emp.employeeId,
            empName  : emp.employeeName,
            position : emp.designation,
            functionEmp : emp.function,
        ])

        delegator.create(empGV)

        delegator.create(delegator.makeValue("SkillMatricDocAndEmployee", [
            docId      : delegator.getNextSeqId("SkillMatricDocAndEmployee"),
            skillDocId : skillDocId,
            templateId : header.templateId,
            emplId     : emplId
        ]))

        /* ============== SKILLS ================= */

        emp.skills.each { s ->

            delegator.create(delegator.makeValue("EmployeeSkillRecord", [
                skillId      : delegator.getNextSeqId("EmployeeSkillRecord"),
                emplId       : emp.employeeId,
                should       : s.should ?: "0",
                actual       : s.actual ?: "0",
                trainingPlan : s.trainingPlan ?: ""
            ]))
        }
    }
}


templateId=parameters.templateId
if(templateId){
    topics=from("SkillMatricTopic").where('templateId',templateId).queryList()
    logInfo("test" + topics)
    topicDetails=[]
    
    topics.each{topic->
        topicsubDetails=[:]
        subtitle=from('SkillMatricSubTopic').where('skillTitleId',topic.skillTitleId).queryList()
        topicsubDetails.put('Header',topic)
        topicsubDetails.put('SubHeader',subtitle)
        topicDetails.add(topicsubDetails)
    }
    context.templateId=templateId
    context.topicDetails=topicDetails
}