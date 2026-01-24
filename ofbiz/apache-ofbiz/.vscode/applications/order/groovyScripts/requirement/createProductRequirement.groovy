import org.apache.ofbiz.service.ServiceUtil
def createRequirementProductSingle(){
requireProductId = delegator.getNextSeqId("RequirementProduct")
parameters.RequireProductId=requireProductId
parameters.userLogin= userLogin

Map result = dispatcher.runSync("createRequirementProduct", parameters)
if (ServiceUtil.isError(result)) {
    return "error"
}
return "success"
}