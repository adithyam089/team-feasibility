workOrderId=parameters.workOrderId

checker=from('BomWorkOrder').where('workorderNumber',workOrderId).queryList()

context.bom=checker
requirement=from("Requirement").where('description',workOrderId).queryList()
logInfo("test" + requirement)
context.requirement=requirement

context.productions=from("partyOrder").where("poNumber",workOrderId).queryList()
logInfo("test" + context.productions)

