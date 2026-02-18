import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.UtilValidate
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.DelegatorFactory

def createNumberSeries() {

    Debug.logInfo(">>> createNumberSeries context: ${context}", "NumberSeries")

    def delegator = DelegatorFactory.getDelegator("default")

    if (UtilValidate.isEmpty(context.series)) {
        return ServiceUtil.returnError("Series is mandatory")
    }

    if (UtilValidate.isEmpty(context.seriesType)) {
        return ServiceUtil.returnError("Series Type is mandatory")
    }
    number=from('NumberSeries').where([seriesType:parameters.seriesType,seriesComment:parameters.seriesComment]).queryFirst()
    if(number){
        return ServiceUtil.returnError("Already found for this Series Catergory!") 
    }
    String genId = delegator.getNextSeqId("NumberSeries")

    delegator.create("NumberSeries", [
        genId         : genId,
        series        : context.series,   // ✅ STRING
        seriesType    : context.seriesType,
        seriesComment : context.seriesComment
    ])

    Debug.logInfo(">>> NumberSeries created successfully genId=${genId}", "NumberSeries")

    return ServiceUtil.returnSuccess("Number Series created successfully")
}
def getNumberSeriesList() {

    def delegator = DelegatorFactory.getDelegator("default")
    List seriesList = []

    try {
        // Fetch all NumberSeries records
        seriesList = delegator.findList("NumberSeries", null, null, ["seriesType","series"], null, false)
        Debug.logInfo("Fetched ${seriesList.size()} NumberSeries", "NumberSeries")
    } catch (Exception e) {
        Debug.logError("Error fetching NumberSeries: " + e.getMessage(), "NumberSeries", e)
        return ServiceUtil.returnError("Error fetching Number Series: ${e.getMessage()}")
    }

    // Return as context map
    return ServiceUtil.returnSuccess([seriesList: seriesList])
}
def updateNumberSeries() {

    Debug.logInfo(">>> updateNumberSeries context: ${context}", "NumberSeries")

    def delegator = DelegatorFactory.getDelegator("default")

    // -----------------------------
    // Validations
    // -----------------------------
    if (UtilValidate.isEmpty(context.genId)) {
        return ServiceUtil.returnError("Gen ID is mandatory for update")
    }

    if (UtilValidate.isEmpty(context.series)) {
        return ServiceUtil.returnError("Series is mandatory")
    }

    if (UtilValidate.isEmpty(context.seriesType)) {
        return ServiceUtil.returnError("Series Type is mandatory")
    }

    try {
        // -----------------------------
        // Fetch existing record
        // -----------------------------
        def numberSeries = delegator.findOne(
                "NumberSeries",
                [genId: context.genId],
                false
        )

        if (!numberSeries) {
            return ServiceUtil.returnError("Number Series not found for Gen ID: ${context.genId}")
        }

        // -----------------------------
        // Update fields
        // -----------------------------
        numberSeries.set("seriesType", context.seriesType)
        numberSeries.set("series", context.series)
        numberSeries.set("seriesComment", context.seriesComment)

        numberSeries.store()

        Debug.logInfo(
            ">>> NumberSeries updated successfully genId=${context.genId}",
            "NumberSeries"
        )

        return ServiceUtil.returnSuccess("Number Series updated successfully")

    } catch (Exception e) {
        Debug.logError(
            "Error updating NumberSeries: ${e.getMessage()}",
            "NumberSeries",
            e
        )
        return ServiceUtil.returnError("Error updating Number Series")
    }
}

def deleteNumberSeries() {

    Debug.logInfo(">>> deleteNumberSeries context: ${context}", "NumberSeries")

    def delegator = DelegatorFactory.getDelegator("default")

    // -----------------------------
    // Validation
    // -----------------------------
    if (UtilValidate.isEmpty(context.genId)) {
        return ServiceUtil.returnError("Gen ID is mandatory for delete")
    }

    try {
        // -----------------------------
        // Fetch existing record
        // -----------------------------
        def numberSeries = delegator.findOne(
                "NumberSeries",
                [genId: context.genId],
                false
        )

        if (!numberSeries) {
            return ServiceUtil.returnError("Number Series not found for Gen ID: ${context.genId}")
        }

        // -----------------------------
        // Delete record
        // -----------------------------
        numberSeries.remove()

        Debug.logInfo(
            ">>> NumberSeries deleted successfully genId=${context.genId}",
            "NumberSeries"
        )

        return ServiceUtil.returnSuccess("Number Series deleted successfully")

    } catch (Exception e) {
        Debug.logError(
            "Error deleting NumberSeries: ${e.getMessage()}",
            "NumberSeries",
            e
        )
        return ServiceUtil.returnError("Error deleting Number Series")
    }
}
