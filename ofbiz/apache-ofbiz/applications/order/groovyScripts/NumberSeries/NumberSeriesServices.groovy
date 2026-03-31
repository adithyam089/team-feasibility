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

    // ✅ FIXED HERE
    def number = from('NumberSeries')
        .where([
            seriesType: context.seriesType,
            seriesComment: context.seriesComment
        ])
        .queryFirst()

    if (number) {
        return ServiceUtil.returnError("Already found for this Series Category!")
    }

    String genId = delegator.getNextSeqId("NumberSeries")

    delegator.create("NumberSeries", [
        genId         : genId,
        series        : context.series,
        seriesType    : context.seriesType,
        seriesComment : context.seriesComment
    ])

    Debug.logInfo(">>> NumberSeries created successfully genId=${genId}", "NumberSeries")

    return ServiceUtil.returnSuccess("Number Series created successfully")
}

def getNumberSeriesList() {

    Debug.logError("🔥 SERVICE HIT: getNumberSeriesList", "NumberSeries")

    def delegator = DelegatorFactory.getDelegator("default")
    List seriesList = []
    List resultList = []

    try {

        seriesList = from("NumberSeries")
                        .orderBy("seriesType", "series", "seriesComment")
                        .queryList()

        Debug.logError("🔥 TOTAL RECORDS: ${seriesList.size()}", "NumberSeries")

        // 🔥 CONVERT GenericValue → MAP (VERY IMPORTANT FIX)
        seriesList.eachWithIndex { rec, i ->

            def map = [
                genId        : rec.getString("genId"),
                seriesType   : rec.getString("seriesType"),
                series       : rec.getString("series"),
                seriesComment: rec.getString("seriesComment")
            ]

            resultList.add(map)

            Debug.logError(
                "Record ${i+1} => genId=${map.genId}, seriesType=${map.seriesType}, series=${map.series}, comment=${map.seriesComment}",
                "NumberSeries"
            )
        }

    } catch (Exception e) {
        Debug.logError("❌ ERROR: " + e.getMessage(), "NumberSeries", e)
        return ServiceUtil.returnError("Error fetching Number Series")
    }

    def result = ServiceUtil.returnSuccess()

    // 🔥 IMPORTANT: SEND CLEAN MAP LIST
    result.put("seriesList", resultList)

    return result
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
