import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

// ===============================
// INPUT
// ===============================
String seriesComment = parameters.seriesComment

if (!seriesComment) {
    return error("Series selection is required")
}

logInfo("INPUT seriesComment = " + seriesComment)

// ===============================
// FETCH NUMBER SERIES
// ===============================
GenericValue numberSeries = from("NumberSeries")
        .where(
            "seriesType", "RFQ",
            "seriesComment", seriesComment
        )
        .queryFirst()

logInfo("Fetched NumberSeries = " + numberSeries)

if (!numberSeries) {
    return error("Invalid NumberSeries")
}

// ===============================
// DYNAMIC FINANCIAL YEAR (India)
// ===============================
Calendar cal = Calendar.getInstance()
int year = cal.get(Calendar.YEAR)
int month = cal.get(Calendar.MONTH) + 1

int startYear
int endYear

if (month >= 4) {
    startYear = year % 100
    endYear = (year + 1) % 100
} else {
    startYear = (year - 1) % 100
    endYear = year % 100
}

// Format: 26-27
String fy = String.format("%02d%02d", startYear, endYear)

// ===============================
// PREFIX / SUFFIX
// ===============================
String baseSeries = numberSeries.series ?: "RFQ"
String nsComment  = numberSeries.seriesComment?.toString()?.trim()

String prefix = baseSeries + "/" + nsComment + "/"
String suffix = "/" + fy

// ===============================
// FIND LAST RECORD
// ===============================
def condition = EntityCondition.makeCondition(
        "custRequestId",
        EntityOperator.LIKE,
        prefix + "%" + suffix
)

GenericValue lastRec = from("CustRequest")
        .where(condition)
        .orderBy("-custRequestId")
        .queryFirst()

int nextNumber = 1

if (lastRec?.custRequestId) {
    try {
        def parts = lastRec.custRequestId.split("/")

        // Expected: RFQ/RM/01/26-27
        if (parts.size() >= 3) {
            String lastSeq = parts[2]

            if (lastSeq ==~ /\d{1,2}/) {
                nextNumber = Integer.parseInt(lastSeq) + 1
            }
        }
    } catch (Exception e) {
        logWarning("Sequence parse failed, resetting to 1")
        nextNumber = 1
    }
}

// ===============================
// FINAL SEQUENCE (2 DIGIT)
// ===============================
String nextSeq = String.format("%02d", nextNumber)

// ===============================
// OUTPUT
// ===============================
context.generatedId = prefix + nextSeq + suffix

logInfo("GENERATED RFQ ID = " + context.generatedId)