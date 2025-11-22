import org.apache.ofbiz.base.util.UtilDateTime
import org.apache.ofbiz.entity.*
import java.text.SimpleDateFormat

def saveMRM() {

    Map<String, Object> partiesDetails =
            (parameters.mrmData instanceof List ? parameters.mrmData[0] : parameters.mrmData)

    // Normalizer for values (extract from lists, trim blanks)
    def normalize = { val ->
        if (val instanceof List) return val ? val[0] : null
        if (val != null && val.toString().trim() == "") return null
        return val
    }

    // Convert dd/MM/yyyy to Timestamp
    def toTimestamp = { val ->
        val = normalize(val)
        if (!val) return null
        try {
            return new java.sql.Timestamp(new SimpleDateFormat("dd/MM/yyyy").parse(val).getTime())
        } catch (Exception e) {
            return null
        }
    }

    // Generate next sequence ID
    def nextId = { entityName ->
        return delegator.getNextSeqId(entityName)
    }

    // ============================================================================
    // 1) CREATE MRM_HEADER
    // ============================================================================

    def header = [:]
    header.mrmId = nextId('MRM_HEADER')

    header.mrmRefNo      = normalize(partiesDetails.mrmHeader_mrmRefNo)
    header.mrmDate       = toTimestamp(partiesDetails.mrmHeader_mrmDate)
    header.reviewPeriod  = normalize(partiesDetails.mrmHeader_reviewPeriod)
    header.time          = normalize(partiesDetails.mrmHeader_time)
    header.venue         = normalize(partiesDetails.mrmHeader_venue)

    header.createdStamp  = new java.util.Date()
    header.createdTxStamp = new java.util.Date()

    delegator.create("MRM_HEADER", header)

    // ============================================================================
    // 2) Generic processing for all child sections
    // ============================================================================

    def processSection = { sectionName, entityName, fieldMap ->

        // Pattern for: section_index_fieldname
        def pattern = ~/^${sectionName}_(\d+)_(.+)$/
        def rows = [:]

        partiesDetails.each { key, val ->
            def m = (key =~ pattern)
            if (m) {
                def idx = Integer.parseInt(m[0][1])
                def field = m[0][2]

                rows[idx] = rows.get(idx, [:])
                rows[idx][field] = normalize(val)
            }
        }

        rows.keySet().sort().each { idx ->
            def row = rows[idx]

            // If row is fully empty → skip
            if (row.values().every { it == null }) return

            def ent = [:]

            // Always include mrmId foreign key
            ent[(fieldMap['mrmId'] ?: 'mrmId')] = header.mrmId

            // Generate primary key
            def pkField = fieldMap['pk'] ?: (entityName.toLowerCase() + "Id")
            ent[pkField] = nextId(entityName)

            // Map fields
            row.each { fldName, value ->
                if (fieldMap.containsKey(fldName)) {
                    def col = fieldMap[fldName]

                    // Timestamp auto-detect (fields like date, target, etc.)
                    if (col.toLowerCase().contains("date")) {
                        value = toTimestamp(value)
                    }

                    ent[col] = value
                }
            }

            delegator.create(entityName, ent)
        }
    }

    // ============================================================================
    // 3) CHILD TABLE HANDLING
    // ============================================================================

    processSection('circulated', 'MRM_CIRCULATED', [
            pk:'mrmCirId', mrmId:'mrmId',
            name:'name', designation:'designation', signature:'signature'
    ])

    processSection('discussion', 'MRM_DISCUSSION', [
            pk:'mrmDiscId', mrmId:'mrmId',
            slNo:'slNo', points:'points', totalPendingNo:'totalPendingNo',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('extIss', 'MRM_EXTERNAL_ISSUES', [
            pk:'mrmExtId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('review', 'MRM_REVIEW', [
            pk:'mrmReviewId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status',
            iaMonth1:'iaMonth1', iaMonth2:'iaMonth2',
            mrmMonth1:'mrmMonth1', mrmMonth2:'mrmMonth2'
    ])

    processSection('prevAct', 'MRM_PREVENTIVE_ACTIONS', [
            pk:'mrmPrevId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('nc', 'MRM_NON_CONFORMANCE', [
            pk:'mrmNcId', mrmId:'mrmId',
            ncNo:'ncNo', details:'details', corrective:'corrective',
            status:'status', responsibility:'responsibility',
            target:'target', fieldStatus:'fieldStatus'
    ])

    processSection('audit', 'MRM_AUDIT_REVIEW', [
            pk:'mrmAuditId', mrmId:'mrmId',
            party:'party', auditDate:'date',
            ncRaised:'ncRaised', ncClosed:'ncClosed', ncPending:'ncPending',
            responsibility:'responsibility', target:'target', status:'status'
    ])

    processSection('resr', 'MRM_RESOURCES', [
            pk:'mrmRessId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('addrRisk', 'MRM_RISK_OPPORTUNITY', [
            pk:'mrmRiskId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('warr', 'MRM_WARRANTY', [
            pk:'mrmWarrId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('opprImp', 'MRM_IMPROVEMENT', [
            pk:'mrmImpId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

    processSection('nxtMrm', 'MRM_NEXT_PLAN', [
            pk:'mrmNxtId', mrmId:'mrmId',
            slNo:'slNo', points:'points',
            actions:'actions', responsibility:'responsibility',
            target:'target', status:'status'
    ])

// ============================================================================
// 4) QMS KPI PROCESSING (All 12-month tables)
// ============================================================================

def processQmsKpi = { entityName ->

    // pattern supports bracket style: scheduleVsDelivery[0]
    def pattern = ~/^(.+?)\[(\d+)\]$/

    logInfo("partiesDetails=" + partiesDetails)

    partiesDetails.each { key, value ->

        def m = (key =~ pattern)
        if (m) {
            def paramName = m[0][1]
            def monthNo   = Integer.parseInt(m[0][2]) + 1  // optional: convert 0-based => 1-based
            def val       = normalize(value)

            if (val) {
                delegator.create(entityName, [
                        kpiId         : nextId(entityName),
                        mrmId         : header.mrmId,
                        parameterName : paramName,
                        monthNo       : monthNo,
                        value         : val
                ])
            }
        }
    }
}

// Save all KPI rows
processQmsKpi('MRM_QMS_KPI')

    // Final output
    context.mrmId = header.mrmId
    return org.apache.ofbiz.service.ServiceUtil.returnSuccess("MRM saved successfully")
}
