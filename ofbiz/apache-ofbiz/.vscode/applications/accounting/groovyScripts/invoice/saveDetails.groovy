
if(parameters.attr){
    logInfo('it is working')
// The parameters from the form submission
def invoiceId = parameters.invoiceId

// List of field names from the form
def fieldNames = ["Bank","Branch","BranchCode","MICRCode","AccountNo","Address","IFSCCode","AccountType"]

fieldNames.each { fieldName ->
    def value = parameters[fieldName]
    if (value) { // Only call service if value is not null/empty
        def result = dispatcher.runSync("createInvoiceAttribute", [
            invoiceId: invoiceId,
            attrName: fieldName,
            attrDescription: value,
            userLogin: context.userLogin
        ])
        if (result?.errorMessage) {
            logError("Error saving invoice attribute ${fieldName}: ${result.errorMessage}")
        }
    } else {
        logWarning("Skipping ${fieldName} because it is empty or null")
    }
}
}