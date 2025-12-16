
import org.apache.ofbiz.entity.util.EntityQuery
import org.apache.ofbiz.entity.GenericValue
import org.apache.ofbiz.base.util.UtilMisc
import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.UUID

// NOTE: This script expects 'parameters', 'context', 'delegator', 'dispatcher', and 'request' to be in scope
// Typical usage: called from a controller event in OFBiz (run as a groovy event).

logInfo("MRM Controller invoked with parameters: ${parameters.mrmRefNo}")

/* Helper to generate an id (if you use UUIDs) */
def genId() {
    return UUID.randomUUID().toString()
}

/* --- LOAD MODE: View / Edit / Print / Create --- */
if ((parameters.mrmRefNo || parameters.mrmId) && parameters.printdoc) {
    def condField = parameters.mrmId ? ["mrmId": parameters.mrmId] : ["mrmRefNo": parameters.mrmRefNo]
    GenericValue header = EntityQuery.use(delegator).from("MRM_HEADER").where(condField).queryOne()
    if (header) {
        context.mrmHeader = header

        // Load children (all lists)
        context.circulatedList = EntityQuery.use(delegator).from("MRM_CIRCULATED").where("mrmId", header.mrmId).orderBy("mrmCirId").queryList()
        context.discussionList = EntityQuery.use(delegator).from("MRM_DISCUSSION").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.externalIssuesList = EntityQuery.use(delegator).from("MRM_EXTERNAL_ISSUES").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.reviewList = EntityQuery.use(delegator).from("MRM_REVIEW").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.preventiveList = EntityQuery.use(delegator).from("MRM_PREVENTIVE_ACTIONS").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.ncList = EntityQuery.use(delegator).from("MRM_NON_CONFORMANCE").where("mrmId", header.mrmId).orderBy("ncNo").queryList()
        context.auditList = EntityQuery.use(delegator).from("MRM_AUDIT_REVIEW").where("mrmId", header.mrmId).orderBy("mrmAuditId").queryList()
        context.resourcesList = EntityQuery.use(delegator).from("MRM_RESOURCES").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.riskList = EntityQuery.use(delegator).from("MRM_RISK_OPPORTUNITY").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.warrantyList = EntityQuery.use(delegator).from("MRM_WARRANTY").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.improvementList = EntityQuery.use(delegator).from("MRM_IMPROVEMENT").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.nextPlanList = EntityQuery.use(delegator).from("MRM_NEXT_PLAN").where("mrmId", header.mrmId).orderBy("slNo").queryList()
        context.kpiList = EntityQuery.use(delegator).from("MRM_QMS_KPI").where("mrmId", header.mrmId).orderBy("parameterName").queryList()
    } else {
        logInfo("MRM header not found for ${condField}")
    }
}

/* --- SEARCH / FILTER mode (if 'mode' == 'update' as in your original) --- */
if (parameters.approver == 'update') {
    def conditions = []
    if (parameters.mrmRefNo) {
        conditions << EntityQuery.use(delegator).from("MRM_HEADER").where("mrmRefNo", EntityQuery.makeCondition("mrmRefNo", EntityQuery.Operation.LIKE, "%${parameters.mrmRefNo}%"))
    }
    // Simpler: do basic EntityQuery searching
    def query = EntityQuery.use(delegator).from("MRM_HEADER")
    if (parameters.mrmRefNo) query = query.where(EntityQuery.makeCondition("mrmRefNo", EntityQuery.Operation.LIKE, "%${parameters.mrmRefNo}%"))
    if (parameters.mrmDate) query = query.where(EntityQuery.makeCondition("mrmDate", EntityQuery.Operation.LIKE, "%${parameters.mrmDate}%"))
    if (parameters.preparedBy) query = query.where(EntityQuery.makeCondition("preparedBy", EntityQuery.Operation.LIKE, "%${parameters.preparedBy}%"))
    if (parameters.approvedBy) query = query.where(EntityQuery.makeCondition("approvedBy", EntityQuery.Operation.LIKE, "%${parameters.approvedBy}%"))
    // date_fld0_value filter (if provided)
    if (parameters.date_fld0_value) {
        try {
            def sdf = new SimpleDateFormat("yyyy-MM-dd")
            sdf.setLenient(false)
            def utilDate = sdf.parse(parameters.date_fld0_value.trim())
            def startTS = new Timestamp(utilDate.getTime())
            def cal = Calendar.getInstance()
            cal.setTime(utilDate)
            cal.add(Calendar.DAY_OF_MONTH, 1)
            def endTS = new Timestamp(cal.getTimeInMillis())
            query = query.where(EntityQuery.makeCondition("lastUpdatedStamp", EntityQuery.Operation.GREATER_THAN_EQUAL_TO, startTS))
                         .where(EntityQuery.makeCondition("lastUpdatedStamp", EntityQuery.Operation.LESS_THAN, endTS))
        } catch(Exception e) {
            logError("Invalid date filter: ${e.message}")
        }
    }
    def mrmList = query.queryList()
    context.mrmList = mrmList
    logInfo("MRM FILTER RESULTS: ${mrmList?.size() ?: 0} rows")
    logInfo("MRM FILTER RESULTS: ${mrmList} rows")
}

/* --- SAVE / UPDATE handler --- */
if (parameters.save || parameters.action == "save") {
    try {
        // header fields from parameters - ensure keys match FTL names
        // if mrmId provided -> update else create
        def mrmId = parameters.mrmId ?: null
        GenericValue header
        if (mrmId) {
            header = EntityQuery.use(delegator).from("MRM_HEADER").where("mrmId", mrmId).queryOne()
            if (!header) {
                header = delegator.makeValue("MRM_HEADER")
                header.set("mrmId", mrmId)
            }
        } else {
            header = delegator.makeValue("MRM_HEADER")
            header.set("mrmId", genId())
        }

        // populate header attributes (fallback safely)
        header.setString("mrmRefNo", parameters["mrmHeader.mrmRefNo"] ?: parameters.mrmRefNo ?: header.mrmRefNo)
        if (parameters["mrmHeader.mrmDate"]) {
            try {
                def sdf = new SimpleDateFormat("yyyy-MM-dd")
                def dt = sdf.parse(parameters["mrmHeader.mrmDate"])
                header.setTimestamp("mrmDate", new Timestamp(dt.getTime()))
            } catch (e) {
                // leave as-is if invalid
            }
        }
        header.setString("reviewPeriod", parameters["mrmHeader.reviewPeriod"] ?: header.reviewPeriod)
        header.setString("time", parameters["mrmHeader.time"] ?: header.time)
        header.setString("venue", parameters["mrmHeader.venue"] ?: header.venue)
        header.setTimestamp("createdStamp", header.createdStamp ?: new Timestamp(System.currentTimeMillis()))

        // persist header
        if (EntityQuery.use(delegator).from("MRM_HEADER").where("mrmId", header.mrmId).queryOne()) {
            delegator.store(header)
        } else {
            delegator.create(header)
        }

        // helper to upsert child lists. pattern: parameter names like name="circulated[0].name"
        def upsertChildList = { String entityName, String paramPrefix, List fieldNames, String parentKeyName = "mrmId" ->
            // Build index list from parameter keys
            def indices = []
            parameters.keySet().each { k ->
                if (k.startsWith(paramPrefix + "[")) {
                    def idxPart = k.substring(paramPrefix.length()+1, k.indexOf("]"))
                    try { indices << Integer.parseInt(idxPart) } catch (ignored) {}
                }
            }
            indices = indices.unique().sort()

            // We'll delete existing child rows for this mrmId and recreate from parameters for simplicity
            delegator.removeByAnd(entityName, UtilMisc.toMap(parentKeyName, header.mrmId))

            indices.each { idx ->
                def gv = delegator.makeValue(entityName)
                gv.set(parentKeyName, header.mrmId)
                // primary key; try keep if provided, otherwise generate
                def pkName = null
                // simple mapping pk detection
                if (entityName == "MRM_CIRCULATED") pkName = "mrmCirId"
                else if (entityName == "MRM_DISCUSSION") pkName = "mrmDiscId"
                else if (entityName == "MRM_EXTERNAL_ISSUES") pkName = "mrmExtId"
                else if (entityName == "MRM_REVIEW") pkName = "mrmReviewId"
                else if (entityName == "MRM_PREVENTIVE_ACTIONS") pkName = "mrmPrevId"
                else if (entityName == "MRM_NON_CONFORMANCE") pkName = "mrmNcId"
                else if (entityName == "MRM_AUDIT_REVIEW") pkName = "mrmAuditId"
                else if (entityName == "MRM_RESOURCES") pkName = "mrmRessId"
                else if (entityName == "MRM_RISK_OPPORTUNITY") pkName = "mrmRiskId"
                else if (entityName == "MRM_WARRANTY") pkName = "mrmWarrId"
                else if (entityName == "MRM_IMPROVEMENT") pkName = "mrmImpId"
                else if (entityName == "MRM_NEXT_PLAN") pkName = "mrmNxtId"
                else if (entityName == "MRM_QMS_KPI") pkName = "kpiId"

                if (pkName) {
                    def pkParam = parameters["${paramPrefix}[${idx}].${pkName}"]
                    if (pkParam) gv.set(pkName, pkParam) else gv.set(pkName, genId())
                } else {
                    // fallback
                    gv.set("id", genId())
                }

                // set fields
                fieldNames.each { fname ->
                    def pKey = "${paramPrefix}[${idx}].${fname}"
                    if (parameters[pKey] != null) {
                        gv.setString(fname, parameters[pKey])
                    }
                }
                delegator.create(gv)
            }

        } // end closure

        // Now call upsert for each child entity using the expected parameter names and field lists
        upsertChildList("MRM_CIRCULATED", "circulated", ["name","designation","signature"])
        upsertChildList("MRM_DISCUSSION", "discussion", ["slNo","points","totalPendingNo","actions","responsibility","target","status"])
        upsertChildList("MRM_EXTERNAL_ISSUES", "extIss", ["slNo","points","actions","responsibility","target","status"])
        upsertChildList("MRM_REVIEW", "review", ["slNo","points","actions","responsibility","target","status","iaMonth1","iaMonth2","mrmMonth1","mrmMonth2"])
        upsertChildList("MRM_PREVENTIVE_ACTIONS", "prevAct", ["slNo","points","actions","responsibility","target","status"])
        upsertChildList("MRM_NON_CONFORMANCE", "nc", ["ncNo","details","corrective","status","responsibility","target","fieldStatus"])
        upsertChildList("MRM_AUDIT_REVIEW", "audit", ["party","date","ncRaised","ncClosed","ncPending","responsibility","target","status"])
        upsertChildList("MRM_RESOURCES", "resr", ["slNo","points","actions","responsibility","target","status"])
        upsertChildList("MRM_RISK_OPPORTUNITY", "addrRisk", ["slNo","points","actions","responsibility","target","status"])
        upsertChildList("MRM_WARRANTY", "warr", ["slNo","points","actions","responsibility","target","status"])
        upsertChildList("MRM_IMPROVEMENT", "opprImp", ["slNo","points","actions","responsibility","target","status"])
        upsertChildList("MRM_NEXT_PLAN", "nxtMrm", ["slNo","points","actions","responsibility","target","status"])
        // KPIs: keyed by parameterName and monthNo and value
        upsertChildList("MRM_QMS_KPI", "kpi", ["parameterName","monthNo","value","target","trend"])

        context.message = "Saved successfully"
        context.savedMrmId = header.mrmId
        logInfo("MRM saved: ${header.mrmId}")
    } catch (Exception e) {
        logError("Error saving MRM: ${e.message}", e)
        context.errorMessage = "Error saving MRM: ${e.message}"
    }
}
