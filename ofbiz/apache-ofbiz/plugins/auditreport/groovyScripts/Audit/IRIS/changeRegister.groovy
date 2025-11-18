
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.UtilProperties
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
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
import java.text.SimpleDateFormat

def createChangeRegister(){
    List<Map<String, Object>> partiesDetails = parameters.changeRegister
    def type=partiesDetails[-1].type   
    logInfo('Uploaded file found; processing sub-content'+partiesDetails)
       def docId=partiesDetails[-1].docId
    Map<String,Object> newHeader =[
        docId:partiesDetails[-1].docId,
        revision:partiesDetails[-1].revision,
        date:partiesDetails[-1].saveDate,
        approve:partiesDetails[-1].approver ,
        reviewer:partiesDetails[-1].reviewer,
        prepared:partiesDetails[-1].preparer,
        typeHeader:partiesDetails[-1].type,
    ]
    delegator.create("ChangeRegister",newHeader)
    (0..<partiesDetails.size()-1).each{ i ->
        def parties = partiesDetails[i]
    if (parties != null && parties instanceof Map) {
                        def genId = delegator.getNextSeqId("ChangeMatrixData")
                        Map<String, Object> newTable = [
                            genId: genId,
                            docId: partiesDetails[-1].docId,
                            changeDate: parties.changeDate,
                            changeMan:parties.changeMan,
                            changeMachine: parties.changeMachine,
                            changeMaterial: parties.changeMaterial,
                            changeMethod: parties.changeMethod,
                            changeType:parties.changeType,
                            requestBy: parties.requestBy,
                            approveBy: parties.approveBy,
                            custCommunication: parties.custCommunication,
                            remark: parties.remark,
                        ]

                        delegator.create("ChangeRegisterData", newTable)

        }
    } 
    
}

if(parameters.approver == 'update'){
if(parameters.docId || parameters.revision||parameters.approve||parameters.reviewer||parameters.date_fld0_value || parameters.prepared || parameters.typer){
    def conditions = []

        if (parameters.revision) {
            conditions << EntityCondition.makeCondition("system", EntityOperator.LIKE,"%" + parameters.revision+ "%")
        }
        if (parameters.approve) {
            conditions << EntityCondition.makeCondition("subsystem", EntityOperator.LIKE,"%" + parameters.approve+ "%")
        }
        if (parameters.reviewer) {
            conditions << EntityCondition.makeCondition("subsubsystem", EntityOperator.LIKE,"%" + parameters.reviewer+ "%")
        }
        if (parameters.docId) {
            conditions << EntityCondition.makeCondition("docId", EntityOperator.LIKE, "%" + parameters.docId + "%")
        }
        if (parameters.prepared) {
            conditions << EntityCondition.makeCondition("prepared", EntityOperator.LIKE, "%" + parameters.prepared + "%")
        }
        if(parameters.typer){
            conditions << EntityCondition.makeCondition("typeHeader", EntityOperator.LIKE, "%" + parameters.typer + "%")
        }
        if (parameters.date_fld0_value) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                sdf.setLenient(false) // enforce strict format parsing
                def utilDate = sdf.parse(parameters.date_fld0_value.trim())
                def startTimestamp = new Timestamp(utilDate.getTime())
                Calendar cal = Calendar.getInstance()
                cal.setTime(utilDate)
                cal.add(Calendar.DAY_OF_MONTH, 1)
                def endTimestamp = new Timestamp(cal.getTimeInMillis())

                logInfo("Searching between: ${startTimestamp} and ${endTimestamp}")
                
                // Add to query condition
                conditions << EntityCondition.makeCondition([
                    EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.GREATER_THAN_EQUAL_TO, startTimestamp),
                    EntityCondition.makeCondition("lastUpdatedStamp", EntityOperator.LESS_THAN, endTimestamp)
                ], EntityOperator.AND)
            } catch (Exception e) {
                logError("Failed to parse date_fld0_value: ${parameters.date_fld0_value}, Error: ${e.message}")
            }
        }

        if (conditions) {
            condition = EntityCondition.makeCondition(conditions, EntityOperator.AND)
    }

// Now query only with .where(condition) if condition is not null:

    def query = from("ChangeRegister")
    if (condition != null) {
        query = query.where(condition)
    }
    def ramsList = query.queryList()
    context.ramsList = ramsList
    logInfo("It will run on the condition" +ramsList )
}
else{
    def query = from("ChangeRegisterData")
    def ramsList = query.queryList()
    context.ramsList = ramsList
    logInfo("It will run out of condition")
}
}

if(parameters.docId && parameters.printdoc){
    fematitle=from( 'ChangeRegister').where('docId',parameters.docId).queryOne()
    context.date=fematitle.date
    logInfo("Work 2")
    logInfo("dt"+ context.date)
    context.ramsOutputTitle=fematitle
    femaDetail=from('ChangeRegisterData').where('docId',parameters.docId).queryList()
    logInfo("dt"+ femaDetail)
    context.ramsOutputDetails=femaDetail
    context.printdoc=fematitle.date
}
if(parameters.docId && parameters.create){
    fematitle=from( 'ChangeRegister').where('docId',parameters.docId).queryOne()
    logInfo("Work 1")
    logInfo("dt"+ context.date)
    context.ramsOutputTitle=fematitle
    femaDetail=from('ChangeRegisterData').where('docId',parameters.docId).queryList()
    context.ramsOutputDetails=femaDetail
    logInfo('It is working Fine' + fematitle)
    logInfo('It is working Fine' + femaDetail)
}