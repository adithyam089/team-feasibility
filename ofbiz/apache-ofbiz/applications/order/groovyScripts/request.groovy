
if(parameters.custRequestId){
context.custRequestItem=from('CustRequestItem').where('custRequestId',parameters.custRequestId).queryList()
}

if(parameters.requirementId){
    context.productReqList=from('RequirementProduct').where('requirementId',parameters.requirementId).queryList()
    logInfo("items" + context.productReqList)
    logInfo("Deleiverydate" + parameters.deliverydate_i18n)
}
