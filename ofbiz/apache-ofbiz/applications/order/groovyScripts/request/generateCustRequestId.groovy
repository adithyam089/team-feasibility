import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

// INPUT
String genId = parameters.seriesComment

GenericValue numberSeries = from("NumberSeries")
        .where("genId", genId)
        .queryFirst()

if (!numberSeries) {
    return error("Invalid NumberSeries")
}

if (!"RFQ".equalsIgnoreCase(numberSeries.seriesType)) {
    return error("Invalid series type for CustRequest")
}

// FINANCIAL YEAR
Calendar cal = Calendar.getInstance()
int year = cal.get(Calendar.YEAR)
int month = cal.get(Calendar.MONTH) + 1

int startYear = (month >= 4) ? year : year - 1
int endYear   = (month >= 4) ? year + 1 : year

String fy = String.format("%02d%02d", startYear % 100, endYear % 100)

// PREFIX
String prefix = numberSeries.series + "/" + numberSeries.seriesComment + "/"
String suffix = "/" + fy

// FIND LAST
def condition = EntityCondition.makeCondition(
        "custRequestId",
        EntityOperator.LIKE,
        prefix + "%" + suffix
)

def lastRec = from("CustRequest")
        .where(condition)
        .orderBy("-custRequestId")
        .queryFirst()

int nextNumber = 1

if (lastRec && lastRec.custRequestId) {
    try {
        def parts = lastRec.custRequestId.split("/")
        String lastSeq = parts[2]

        if (lastSeq ==~ /\d{1,2}/) {
            nextNumber = Integer.parseInt(lastSeq) + 1
        }
    } catch (Exception e) {
        nextNumber = 1
    }
}

String nextSeq = String.format("%02d", nextNumber)

// OUTPUT
context.generatedId = prefix + nextSeq + suffix

logInfo("GENERATED RFQ ID = " + context.generatedId)