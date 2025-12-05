import org.apache.ofbiz.entity.util.EntityQuery

Map department = [
    "1"  : "PURCHASE",
    "2"  : "MARKETING",
    "3"  : "STORES",
    "4"  : "PRODUCTION",
    "5"  : "QUALITY",
    "6"  : "MAINTENANCE",
    "7"  : "HR",
    "8"  : "OUTSOURCING (SUBCONTRACT)",
    "9"  : "MATERIAL PLANNING",
    "10" : "New Product Development"
]

def deptId = parameters.selectedDept

def dept = department[deptId] ?: ""

def qspList = EntityQuery.use(delegator)
        .from("QspMaster")
        .where("department", dept,
               "status", "APPROVED")
        .queryList()

Map qspMap = [:]

qspList.each { row ->
    if (row.subSection) {
        qspMap[row.sectionType + "_" + row.subSection] = row.content
    } else {
        qspMap[row.sectionType] = row.content
    }
}

logInfo("QSP Map: " + qspMap)

context.qspMap = qspMap
return "success"
