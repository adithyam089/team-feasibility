if(parameters.custRequestId){
    custRequestDetail=from("CustRequest").where('custRequestId',parameters.custRequestId).queryOne()
    context.custom=custRequestDetail
    context.category=from('CustRequestType').where('custRequestTypeId',custRequestDetail.custRequestTypeId).queryOne()
    context.categoryDes=from('CustRequestCategory').where('custRequestCategoryId',custRequestDetail.custRequestCategoryId).queryOne()
    context.status=from('StatusItem').where('statusId',custRequestDetail.statusId).queryOne()
    context.saleChannel=from('Enumeration').where('enumId',custRequestDetail.salesChannelEnumId).queryOne()
    custRequestItem=from("CustRequestItem").where('custRequestId',parameters.custRequestId).queryList()
    context.itemData=custRequestItem
    logInfo("it is working" +  context.category)
    logInfo("it is working" +  custRequestItem)
    int counter = 1;
custRequestItems?.each { item ->
    item.reservPersons = counter++;
}
context.custRequestItems = custRequestItems;
}

