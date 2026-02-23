
if(parameters.printDoc) {
    logInfo("tets here + ${parameters.formateId}")
    def tempformateId=parameters.formateId
    def cleanValue = tempformateId?.toString()?.trim()
    cleanValue = cleanValue?.contains("_R")
        ? cleanValue.substring(0, cleanValue.indexOf("_R"))
        : cleanValue    
    def formateId = cleanValue
    logInfo("tets here update + ${formateId}")
    auditCheckList=from("AuditCheckList").where('formateId',formateId).queryFirst()
    context.auditCheckList=auditCheckList
    logInfo("tets" + context.auditCheckList)

    physicalauditCheckListHeader=from("PhysicalAuditCheckHeader").where('docId',formateId).queryFirst()
    physicalauditCheckListData=from("PhysicalAuditCheckData").where('docId',physicalauditCheckListHeader.docId).queryList();
    def result = [
        versionControl: [],
        baseline: [],
        configurationStatusReporting: [],
        labelling: [],
        release: []
    ]
    physicalauditCheckListData.each { row ->
            def obj = [
                
                genId:row.genId,
                description: row.congigDescreption,
                status: row.status,
                remarks: row.Remarks
            ]
            
            switch(row.fieldType) {
                case "versionControl":
                    result.versionControl << obj
                    break
                case "baseline":
                    result.baseline << obj
                    break
                case "configurationStatusReporting":
                    result.configurationStatusReporting << obj
                    break
                case "labelling":
                    result.labelling << obj
                    break
                case "release":
                    result.release << obj
                    break
            }
        }
        logInfo("tets" + result)
    context.physicalauditCheckListHeader=physicalauditCheckListHeader
    context.physicalauditCheckListData=result
    logInfo("tets" + physicalauditCheckListHeader)
    logInfo("tets" + context.physicalauditCheckListData)

    def cleaned = formateId.replace(/_R\d+$/, "") // remove _R followed by digits at the end
    def formatNo = cleaned + "_R" + auditCheckList.revision
    logInfo("format no" + formatNo)


    def delegator = context.delegator

    /* ================= HEADER ================= */
    def header = from("CmAuditHeader")
            .where("formatNo", formatNo)
            .queryFirst()

    if (!header) {
        logError("No CM Audit Header found for formatNo=${formatNo}")
        return
    }

    context.cmAuditListTitle = header

    /* ================= TABLE HEADERS ================= */
    def tableHeaders = from("CmAuditTableHeader")
            .where("cmAuditId", header.cmAuditId)
            .queryList()

    def finalRows = []
    def columnSet = new LinkedHashSet()   // preserves order

    tableHeaders.each { rowHdr ->

        def fieldDataList = from("CmAuditTableData")
                .where("tableId", rowHdr.tableId)
                .queryList()
        
        def fieldMap = [:]

        fieldDataList.each { f ->
            columnSet.add(f.fieldName)

            /* ---- Fetch related docs ---- */
            def docList = from("ConfigAuditDoc")
                    .where("genId", f.genId)
                    .queryList()

            def docs = []

            docList.each { d ->
                byte[] bytes =d.fileData
                docs << [
                    docId      : d.docId,
                    fileName   : d.fileName,
                    fileBase64 : Base64.encoder.encodeToString(bytes)
                ]
            }

            fieldMap[f.fieldName] = [
                value     : f.fieldValue,
                documents : docs
            ]
        }

        finalRows << [
            partNo          : rowHdr.partNo,
            partDescription : rowHdr.partDescription,
            fieldMap        : fieldMap
        ]
    }
    logInfo("test" + finalRows)
    context.cmAuditColumns   = columnSet as List
    context.cmAuditListDetail = finalRows
    context.pageLayoutWidth=columnSet.size() + 10 +"in";
    logInfo("width" + context.pageLayoutWidth)
    logInfo("CM Audit loaded. Rows=${finalRows.size()}, Cols=${columnSet.size()}") 

}