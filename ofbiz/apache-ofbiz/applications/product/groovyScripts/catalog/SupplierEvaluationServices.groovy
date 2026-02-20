import org.apache.ofbiz.entity.Delegator
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.base.util.Debug
import java.sql.Date
def createSupplierEvaluation() {

    Delegator delegator = dctx.delegator
    String module = "createSupplierEvaluation"

    try {

        Debug.logInfo("==== START createSupplierEvaluation ====", module)
        Debug.logInfo("Parameters received: ${parameters}", module)

        // ==============================
        // 1️⃣ VALIDATION
        // ==============================
        if (!parameters.docNo)
            return ServiceUtil.returnError("Document No is required.")

        def existing = delegator.findOne(
                "SupplierEvaluation",
                [docNo: parameters.docNo],
                false
        )

        if (existing)
            return ServiceUtil.returnError("Document No already exists.")

        // ==============================
        // 2️⃣ CREATE HEADER
        // ==============================
        GenericValue evaluation =
                delegator.makeValue("SupplierEvaluation")

        evaluation.set("docNo", parameters.docNo)

        // Revision
        if (parameters.revisionNo)
            evaluation.set("revisionNo",
                    "R_" + parameters.revisionNo)

        if (parameters.revisionDate)
            evaluation.set("revisionDate",
                    Date.valueOf(parameters.revisionDate))

        evaluation.set("companyNameAddress",
                parameters.companyNameAddress ?: "")

        evaluation.set("outcome",
                parameters.outcome ?: "")

        (1..3).each { i ->
            evaluation.set("contactPerson${i}",
                    parameters["contactPerson${i}"] ?: "")

            evaluation.set("designation${i}",
                    parameters["designation${i}"] ?: "")

            evaluation.set("mobile${i}",
                    parameters["mobile${i}"] ?: "")
        }

        evaluation.set("nearestLandmark",
                parameters.nearestLandmark ?: "")

        evaluation.set("createdDate",
                UtilDateTime.nowTimestamp())

        delegator.create(evaluation)

        // ==============================
        // 3️⃣ CREATE CHILD DATA
        // ==============================
        GenericValue data =
                delegator.makeValue("SupplierEvaluationData")

        data.set("supplierEvalDataId",
                delegator.getNextSeqId("SupplierEvaluationData"))

        data.set("docNo", parameters.docNo)

        // Organization Type
        def orgTypes = parameters.organizationType
        if (orgTypes instanceof List)
            data.set("organizationType", orgTypes.join(","))
        else
            data.set("organizationType", orgTypes ?: "")

        // General fields
        data.set("organizationSize",
                parameters.organizationSize ?: "")

        data.set("shiftsPerDay",
                parameters.shiftsPerDay ?
                parameters.shiftsPerDay.toInteger() : 0)

        data.set("supplyPerformance",
                parameters.supplyPerformance ?: "")

        data.set("defenceSupply",
                parameters.defenceSupply ?: "")

        data.set("godownMaterial",
                parameters.godownMaterial ?: "")

        data.set("typicalMaterial",
                parameters.typicalMaterial ?: "")

        // Risk
        data.set("riskInvolved",
                parameters.riskInvolved ?
                parameters.riskInvolved.toUpperCase() : "NO")

        data.set("riskFinancial",
                parameters.riskFinancial ? "Financial" : "")

        data.set("riskCapacity",
                parameters.riskCapacity ? "Capacity" : "")

        data.set("riskQuality",
                parameters.riskQuality ? "Quality" : "")

        data.set("riskDelivery",
                parameters.riskDelivery ? "Delivery" : "")

        // Certifications
        def certifications = []
        if (parameters.iso9001) certifications.add("ISO9001")
        if (parameters.as9120)  certifications.add("AS9120")
        if (parameters.iso14001) certifications.add("ISO14001")

        data.set("certificationAchieved",
                certifications.join(","))

        // Other text fields
        [
                'qualityPolicy','millTc','nablCertificate',
                'complaintAnalysis','storageClean','fifoFollowed',
                'calibrationSystem','scoreRating',
                'selectionCriteria','supplierRiskCriteria',
                'outcome','probability',
                'assessedBy','headPurchase'
        ].each { field ->
            data.set(field, parameters[field] ?: "")
        }

        delegator.create(data)

        // ==============================
        // 4️⃣ SAVE TRIAL ORDER DETAILS
        // ==============================
        def trialDates   = parameters.trialOrderDate ?: []
        def trialDcNos   = parameters.trialDcNo ?: []
        def trialRecQtys = parameters.trialRecQty ?: []
        def trialAccQtys = parameters.trialAccQty ?: []
        def trialRejQtys = parameters.trialRejQty ?: []
        def trialRemarks = parameters.trialRemarks ?: []

        if (!(trialDates instanceof List)) {
            trialDates   = [trialDates]
            trialDcNos   = [trialDcNos]
            trialRecQtys = [trialRecQtys]
            trialAccQtys = [trialAccQtys]
            trialRejQtys = [trialRejQtys]
            trialRemarks = [trialRemarks]
        }

        trialDates.eachWithIndex { d, i ->

            if (!d &&
                !(trialDcNos[i] ?: "").trim() &&
                !(trialRecQtys[i] ?: "").trim())
                return

            GenericValue trial =
                    delegator.makeValue("SupplierTrialOrderDetail")

            trial.set("trialOrderDetailId",
                    delegator.getNextSeqId(
                            "SupplierTrialOrderDetail"))

            trial.set("docNo", parameters.docNo)

            trial.set("trialOrderDate",
                    (d && d != "") ?
                    Date.valueOf(d) : null)

            trial.set("trialDcNo",
                    trialDcNos[i] ?: "")

            trial.set("trialRecQty",
                    (trialRecQtys[i] ?: "0").toBigDecimal())

            trial.set("trialAccQty",
                    (trialAccQtys[i] ?: "0").toBigDecimal())

            trial.set("trialRejQty",
                    (trialRejQtys[i] ?: "0").toBigDecimal())

            trial.set("trialRemarks",
                    trialRemarks[i] ?: "")

            delegator.create(trial)

            Debug.logInfo("Saved Trial Order Row ${i+1}", module)
        }

        Debug.logInfo("Supplier Evaluation Created Successfully", module)
        return ServiceUtil.returnSuccess("Supplier Evaluation Created Successfully")

    } catch (Exception e) {

        e.printStackTrace()

        Debug.logError(
                "Error while creating Supplier Evaluation: ${e.message}",
                module)

        return ServiceUtil.returnError(
                "Error while creating Supplier Evaluation: " +
                        e.getMessage())
    }
}

def findSupplierEvaluation() {

    def delegator = dctx.delegator

    try {

        Debug.logInfo("===== findSupplierEvaluation Service Started =====", "SUPPLIER_EVAL")

        def conditions = []

        if (parameters.docNo) {
            Debug.logInfo("Searching by docNo: ${parameters.docNo}", "SUPPLIER_EVAL")

            conditions.add(EntityCondition.makeCondition(
                    "docNo",
                    EntityOperator.LIKE,
                    "%" + parameters.docNo + "%"))
        }

        if (parameters.companyNameAddress) {
            Debug.logInfo("Searching by companyNameAddress: ${parameters.companyNameAddress}", "SUPPLIER_EVAL")

            conditions.add(EntityCondition.makeCondition(
                    "companyNameAddress",
                    EntityOperator.LIKE,
                    "%" + parameters.companyNameAddress + "%"))
        }

        def condition = conditions ?
                EntityCondition.makeCondition(conditions, EntityOperator.AND)
                : null

        def list = delegator.findList(
                "SupplierEvaluation",
                condition,
                null,
                ["-createdDate"],
                null,
                false)

        Debug.logInfo("Total Records Found: ${list?.size()}", "SUPPLIER_EVAL")

        list?.each {
            Debug.logInfo("Record -> docNo: ${it.docNo}, company: ${it.companyNameAddress}", "SUPPLIER_EVAL")
        }

        Map result = ServiceUtil.returnSuccess()
        result.supplierEvaluationList = list

        return result

    } catch (Exception e) {
        Debug.logError(e, "Error in findSupplierEvaluation", "SUPPLIER_EVAL")
        return ServiceUtil.returnError(e.getMessage())
    }
}

def getSupplierEvaluationDetail() {

    Delegator delegator = dctx.delegator
    String module = "SUPPLIER_EVALUATION_SERVICE"

    try {

        Debug.logInfo("===== START getSupplierEvaluationDetail =====", module)

        String docNo = parameters.docNo

        // -------------------------------------------------
        // VALIDATION
        // -------------------------------------------------
        if (!docNo) {
            return ServiceUtil.returnError("docNo is required")
        }

        // -------------------------------------------------
        // FETCH HEADER
        // -------------------------------------------------
        GenericValue header = delegator.findOne(
                "SupplierEvaluation",
                [docNo: docNo],
                false
        )

        if (!header) {
            return ServiceUtil.returnError("Supplier Evaluation not found for docNo: ${docNo}")
        }

        // -------------------------------------------------
        // FETCH CHILD (SupplierEvaluationData)
        // -------------------------------------------------
        List<GenericValue> dataList = delegator.findByAnd(
                "SupplierEvaluationData",
                [docNo: docNo],
                null,
                false
        )

        GenericValue supplierEvaluationData =
                (dataList && !dataList.isEmpty()) ? dataList[0] : null

        // -------------------------------------------------
        // FETCH TRIAL ORDER DETAILS
        // -------------------------------------------------
        List<GenericValue> trialOrderList = delegator.findByAnd(
                "SupplierTrialOrderDetail",
                [docNo: docNo],
                ["sequenceNum ASC"],
                false
        ) ?: []

        Debug.logInfo("Header Found: ${header?.getPrimaryKey()}", module)
        Debug.logInfo("Trial Order Count: ${trialOrderList.size()}", module)

        // -------------------------------------------------
        // PREPARE RESULT
        // -------------------------------------------------
        Map<String, Object> result = ServiceUtil.returnSuccess()
        result.put("supplierEvaluation", header)
        result.put("supplierEvaluationData", supplierEvaluationData)
        result.put("trialOrderList", trialOrderList)

        Debug.logInfo("===== END getSupplierEvaluationDetail SUCCESS =====", module)

        return result

    } catch (Exception e) {

        Debug.logError(e, "Error in getSupplierEvaluationDetail", module)
        return ServiceUtil.returnError("Error fetching Supplier Evaluation details")
    }
}

def updateSupplierEvaluation() {

    Delegator delegator = dctx.delegator
    String module = "updateSupplierEvaluation"

    try {

        Debug.logInfo("==== START updateSupplierEvaluation ====", module)
        Debug.logInfo("Parameters received: ${parameters}", module)

        // ============================== 1️⃣ VALIDATION ==============================
        String docNo = parameters.docNo
        if (!docNo)
            return ServiceUtil.returnError("Document No is required.")

        def existing = delegator.findOne("SupplierEvaluation",
                [docNo: docNo], false)

        if (!existing)
            return ServiceUtil.returnError("Document not found.")

        // ============================== 2️⃣ UPDATE HEADER ==============================

        // Safe header fields (update only if present)
        [
                "companyNameAddress",
                "revisionNo",
                "nearestLandmark",
                "outcome"
        ].each { field ->
            if (parameters.containsKey(field)) {
                existing.set(field, parameters.get(field))
            }
        }

        // Safe revision date
        if (parameters.containsKey("revisionDate") &&
                parameters.revisionDate) {
            existing.set("revisionDate",
                    Date.valueOf(parameters.revisionDate))
        }

        // Safe contact persons (DO NOT overwrite if missing)
        (1..3).each { i ->
            ["contactPerson", "designation", "mobile"].each { field ->
                String paramName = "${field}${i}"
                if (parameters.containsKey(paramName)) {
                    existing.set(paramName,
                            parameters.get(paramName))
                }
            }
        }

        existing.store()
        Debug.logInfo("Header Updated Successfully", module)

        // ============================== 3️⃣ UPDATE CHILD DATA ==============================

        def dataList = delegator.findByAnd(
                "SupplierEvaluationData",
                [docNo: docNo],
                null,
                false
        )

        if (dataList && dataList.size() > 0) {

            def data = dataList.first()

            // Organization Type
            if (parameters.containsKey("organizationType")) {
                def orgTypes = parameters.organizationType
                if (orgTypes instanceof List) {
                    data.set("organizationType",
                            orgTypes.join(","))
                } else {
                    data.set("organizationType",
                            orgTypes ?: "")
                }
            }

            // General fields (safe update)
            [
                    "organizationSize",
                    "supplyPerformance",
                    "defenceSupply",
                    "godownMaterial",
                    "typicalMaterial",
                    "qualityPolicy",
                    "millTc",
                    "nablCertificate",
                    "complaintAnalysis",
                    "storageClean",
                    "fifoFollowed",
                    "calibrationSystem",
                    "scoreRating",
                    "selectionCriteria",
                    "supplierRiskCriteria",
                    "outcome",
                    "probability",
                    "assessedBy",
                    "headPurchase"
            ].each { field ->
                if (parameters.containsKey(field)) {
                    data.set(field,
                            parameters.get(field))
                }
            }

            // shiftsPerDay
            if (parameters.containsKey("shiftsPerDay")) {
                data.set("shiftsPerDay",
                        parameters.shiftsPerDay ?
                        parameters.shiftsPerDay.toInteger() : 0)
            }

            // Risk Involved
            if (parameters.containsKey("riskInvolved")) {
                data.set("riskInvolved",
                        parameters.riskInvolved ?
                        parameters.riskInvolved.toUpperCase() : "NO")
            }

            // Risk Types
            data.set("riskFinancial",
                    parameters.get("riskFinancial") ? "Financial" : "")
            data.set("riskCapacity",
                    parameters.get("riskCapacity") ? "Capacity" : "")
            data.set("riskQuality",
                    parameters.get("riskQuality") ? "Quality" : "")
            data.set("riskDelivery",
                    parameters.get("riskDelivery") ? "Delivery" : "")

            // Certifications
            def certifications = []
            if (parameters.get("iso9001")) certifications.add("ISO9001")
            if (parameters.get("as9120")) certifications.add("AS9120")
            if (parameters.get("iso14001")) certifications.add("ISO14001")

            data.set("certificationAchieved",
                    certifications.join(","))

            data.store()
            Debug.logInfo("Child Data Updated Successfully", module)
        }

      // ============================== 4️⃣ UPDATE TRIAL ORDER DETAILS ==============================

def trialIds      = parameters.trialOrderDetailId ?: []
def trialDates    = parameters.trialOrderDate ?: []
def trialDcNos    = parameters.trialDcNo ?: []
def trialRecQtys  = parameters.trialRecQty ?: []
def trialAccQtys  = parameters.trialAccQty ?: []
def trialRejQtys  = parameters.trialRejQty ?: []
def trialRemarks  = parameters.trialRemarks ?: []

// Ensure all are Lists
if (!(trialDates instanceof List)) {
    trialIds      = [trialIds]
    trialDates    = [trialDates]
    trialDcNos    = [trialDcNos]
    trialRecQtys  = [trialRecQtys]
    trialAccQtys  = [trialAccQtys]
    trialRejQtys  = [trialRejQtys]
    trialRemarks  = [trialRemarks]
}

// Fetch existing DB rows
def existingTrials = delegator.findByAnd(
        "SupplierTrialOrderDetail",
        [docNo: docNo],
        null,
        false
)

def existingIdSet = existingTrials*.trialOrderDetailId as Set
def incomingIdSet = trialIds.findAll { it } as Set

// 1️⃣ DELETE removed rows
existingTrials.each { oldRow ->
    if (!incomingIdSet.contains(oldRow.trialOrderDetailId)) {
        oldRow.remove()
        Debug.logInfo("Deleted Trial Row: ${oldRow.trialOrderDetailId}", module)
    }
}

// 2️⃣ INSERT / UPDATE
trialDates.eachWithIndex { d, i ->

    if (!d &&
        !(trialDcNos[i] ?: "").trim() &&
        !(trialRecQtys[i] ?: "").trim())
        return

    GenericValue trial

    if (trialIds[i]) {
        // UPDATE
        trial = delegator.findOne("SupplierTrialOrderDetail",
                [trialOrderDetailId: trialIds[i]],
                false)
    } else {
        // INSERT
        trial = delegator.makeValue("SupplierTrialOrderDetail")
        trial.set("trialOrderDetailId",
                delegator.getNextSeqId("SupplierTrialOrderDetail"))
        trial.set("docNo", docNo)
    }

    trial.set("trialOrderDate",
            (d && d != "") ? Date.valueOf(d) : null)

    trial.set("trialDcNo", trialDcNos[i] ?: "")
    trial.set("trialRecQty", (trialRecQtys[i] ?: "0").toBigDecimal())
    trial.set("trialAccQty", (trialAccQtys[i] ?: "0").toBigDecimal())
    trial.set("trialRejQty", (trialRejQtys[i] ?: "0").toBigDecimal())
    trial.set("trialRemarks", trialRemarks[i] ?: "")

    if (trialIds[i]) {
        trial.store()
        Debug.logInfo("Updated Trial Row ${i+1}", module)
    } else {
        delegator.create(trial)
        Debug.logInfo("Inserted Trial Row ${i+1}", module)
    }
}

        Debug.logInfo(
                "Supplier Evaluation Updated Successfully",
                module)

        return ServiceUtil.returnSuccess(
                "Supplier Evaluation Updated Successfully")

    } catch (Exception e) {

        e.printStackTrace()

        Debug.logError(
                "Error while updating Supplier Evaluation: ${e.message}",
                module)

        return ServiceUtil.returnError(
                "Error while updating Supplier Evaluation: " +
                        e.getMessage())
    }
}
