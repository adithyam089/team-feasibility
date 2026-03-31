import org.apache.ofbiz.base.util.*
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.service.ServiceUtil
def tester(){
def custRequestId = context.custRequestId
def statusId = context.statusId

// ✅ Only validate when accepting
if (statusId != "CRQ_ACCEPTED") {
    return ServiceUtil.returnSuccess()
}

def delegator = dctx.delegator

def items = EntityQuery.use(delegator)
        .from("CustRequestItem")
        .where("custRequestId", custRequestId)
        .queryList()

if (!items) {
    return ServiceUtil.returnSuccess()
}

for (item in items) {
    BigDecimal rpn = item.rpnNumber ? new BigDecimal(item.rpnNumber.toString()) : BigDecimal.ZERO

    def checker = item.rpnChecker

    Debug.logInfo("Checking RPN: ${rpn} for product ${item.productId}", "RPN_CHECK")

    if (rpn > 200 && !checker) {

        return ServiceUtil.returnError(
            "RPN value is greater than 200 for product ${item.productId}. Need Management Approvl."
        )
    }
}

return ServiceUtil.returnSuccess()
}