facilityId = parameters.facilityId
workOrder=parameters.workOrderNumber
productId=parameters.productId
quantity=parameters.quantity
logInfo("it is working")

dhecker=from("BomWorkOrder").where([workorderNumber:workOrder,productId:productId,quantity:quantity]).queryFirst()
if(dhecker){
    context.bomId=dhecker.bomId
}
logInfo("BOM" + dhecker)
if(dhecker || (facilityId == null)){
logInfo("it is working")
}else{
    String bomId = delegator.getNextSeqId("BomWorkOrder")
    delegator.create("BomWorkOrder", [
        bomId            : bomId,
        productId        : productId,   // or INTERNAL_REQUIREMENT / PURCHASE_REQUIREMENT
        facilityId         :facilityId,
        workorderNumber:workOrder,
        quantity:quantity
    ])
    logInfo("New Bom Id Created")
}

