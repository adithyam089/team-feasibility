def uploadDoumnents() {
    documentDetails=parameters.documentDetails
    if (documentDetails?.file?.base64) {
        byte[] fileBytes = Base64.decoder.decode(documentDetails.file.base64)
        delegator.create("ConfigAuditDoc", [
            docId    :documentDetails.docId,
            genId    :  delegator.getNextSeqId("ConfigAuditDoc"),
            docUploadType:    "config",
            docType:documentDetails.genId,
            fileName : documentDetails.file.name,
            additionalDetail:documentDetails.feedback,
            fileData : fileBytes
        ])
    }
}