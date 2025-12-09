import java.sql.Timestamp
import java.util.Calendar


def now = new Timestamp(System.currentTimeMillis())


Calendar cal = Calendar.getInstance()
cal.setTime(now)
cal.add(Calendar.MINUTE, -1)
def oneMinAgo = new Timestamp(cal.getTimeInMillis())


def results = delegator.findList(
        "SubcontractDetector",
        EntityCondition.makeCondition("createdStamp", 
            EntityOperator.GREATER_THAN_EQUAL, oneMinAgo),
        null, null, null, false
)


results.each { r ->
    println("Record: " + r)
}

context.subcontractDetails = results