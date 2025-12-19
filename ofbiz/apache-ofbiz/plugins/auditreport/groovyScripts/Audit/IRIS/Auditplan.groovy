def docId = parameters.docId
def delegator = delegator

// Fetch departments for this document
def departments = delegator.findByAnd(
        "InternalAuditDepartment",
        [docId: docId],
        null,
        false
)?.collect { deptGV ->

    def deptMap = [
            departmentId   : deptGV.departmentId,
            departmentName : deptGV.departmentName,
            planned        : [],
            actual         : []
    ]

    context.preparedBy = deptGV.preparedBy
    context.reviewBy = deptGV.reviewBy
    context.approveBy = deptGV.approveBy

    /* ----------------------------------
     * Planned (normalize by month)
     * ---------------------------------- */
    def planList = delegator.findByAnd(
            "InternalAuditPlan",
            [departmentId: deptGV.departmentId],
            ["planMonth"],
            false
    )

    planList?.each { planGV ->
        deptMap.planned << [
                year        : planGV.planYear,
                month       : planGV.planMonth,
                plannedDate : planGV.plannedDate?.toString()?.substring(0,10)
        ]
    }

    context.year = planList?.getAt(0)?.planYear

    /* ----------------------------------
     * Actual (derive month from date)
     * ---------------------------------- */
    def actualList = delegator.findByAnd(
            "InternalAuditActual",
            [departmentId: deptGV.departmentId],
            null,
            false
    )

    actualList?.each { actualGV ->
        if (actualGV.actualDate) {
            Calendar cal = Calendar.getInstance()
            cal.setTime(actualGV.actualDate)

            deptMap.actual << [
                    month      : cal.get(Calendar.MONTH) + 1,
                    actualDate : actualGV.actualDate.toString().substring(0,10)
            ]
        }
    }

    logInfo("Department Data (Normalized): ${deptMap}")

    return deptMap
}

context.departments = departments
context.docId = docId
return ["departments": departments, "docId": docId]
