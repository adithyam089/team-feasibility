def docId = parameters.docId
def delegator = delegator

// Fetch departments for this document
def departments = delegator.findByAnd("InternalAuditDepartment", [docId: docId], null, false)?.collect { deptGV ->
    def deptMap = [
        departmentId: deptGV.departmentId,
        departmentName: deptGV.departmentName,
        planned: [],
        actual: []
    ]

    // Fetch planned dates
    delegator.findByAnd("InternalAuditPlan", [departmentId: deptGV.departmentId], null, false)?.each { planGV ->
    deptMap.planned << [
        year : planGV.planYear,
        month: planGV.planMonth,
        plannedDate: planGV.plannedDate?.toString()
    ]
}

    // Fetch actual dates
    delegator.findByAnd("InternalAuditActual", [departmentId: deptGV.departmentId], null, false)?.each { actualGV ->
        deptMap.actual << [
            actualDate: actualGV.actualDate?.toString()
        ]
    }

    return deptMap
}

return ["departments": departments, "docId": docId]
