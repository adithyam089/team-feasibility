package org.apache.ofbiz.shipment.shipment;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Map;

import org.apache.ofbiz.base.util.Debug;
import org.apache.ofbiz.base.util.UtilMisc;
import org.apache.ofbiz.base.util.UtilValidate;
import org.apache.ofbiz.entity.Delegator;
import org.apache.ofbiz.entity.GenericValue;
import org.apache.ofbiz.service.DispatchContext;
import org.apache.ofbiz.service.ServiceUtil;

public class GoodsScheduleNoteServices {

<<<<<<< HEAD
    public static final String MODULE =
            GoodsScheduleNoteServices.class.getName();
=======
    public static final String MODULE = GoodsScheduleNoteServices.class.getName();
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854

    // =========================================================
    // CREATE SERVICE
    // =========================================================
    public static Map<String, Object> createGoodsScheduleNote(
            DispatchContext dctx,
            Map<String, ? extends Object> context) {

        Delegator delegator = dctx.getDelegator();

        try {
            String orderId = (String) context.get("orderId");
            String orderItemSeqId = (String) context.get("orderItemSeqId");
            String productId = (String) context.get("productId");
            String requirementId = (String) context.get("requirementId");
            String quantityStr = (String) context.get("quantity");
            String statusId = (String) context.get("statusId");

            Timestamp expectedDeliveryDate =
<<<<<<< HEAD
                    parseTimestamp(
                            (String) context.get("expectedDeliveryDate"));
            Timestamp actualDeliveryDate =
                    parseTimestamp(
                            (String) context.get("actualDeliveryDate"));
            Timestamp requiredByDate =
                    parseTimestamp(
                            (String) context.get("requiredByDate"));
            Timestamp requirementStartDate =
                    parseTimestamp(
                            (String) context.get("requirementStartDate"));
=======
                    parseTimestamp((String) context.get("expectedDeliveryDate"));
            Timestamp actualDeliveryDate =
                    parseTimestamp((String) context.get("actualDeliveryDate"));
            Timestamp requiredByDate =
                    parseTimestamp((String) context.get("requiredByDate"));
            Timestamp requirementStartDate =
                    parseTimestamp((String) context.get("requirementStartDate"));
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854

            String genId = delegator.getNextSeqId("GSNote");

            GenericValue gsNote = delegator.makeValue("GSNote");
            gsNote.set("genId", genId);
<<<<<<< HEAD
            gsNote.set(
                    "orderId",
                    UtilValidate.isNotEmpty(orderId) ? orderId : "N/A");
            gsNote.set(
                    "orderItemSeqId",
                    UtilValidate.isNotEmpty(orderItemSeqId)
                            ? orderItemSeqId : "N/A");
            gsNote.set(
                    "productId",
                    UtilValidate.isNotEmpty(productId)
                            ? productId : "N/A");
            gsNote.set(
                    "requirementId",
                    UtilValidate.isNotEmpty(requirementId)
                            ? requirementId : "N/A");
            gsNote.set(
                    "quantity",
                    UtilValidate.isNotEmpty(quantityStr)
                            ? new BigDecimal(quantityStr)
                            : BigDecimal.ZERO);

=======
            gsNote.set("orderId",
                    UtilValidate.isNotEmpty(orderId) ? orderId : "N/A");
            gsNote.set("orderItemSeqId",
                    UtilValidate.isNotEmpty(orderItemSeqId) ? orderItemSeqId : "N/A");
            gsNote.set("productId",
                    UtilValidate.isNotEmpty(productId) ? productId : "N/A");
            gsNote.set("requirementId",
                    UtilValidate.isNotEmpty(requirementId) ? requirementId : "N/A");
            gsNote.set("quantity",
                    UtilValidate.isNotEmpty(quantityStr)
                            ? new BigDecimal(quantityStr)
                            : BigDecimal.ZERO);
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            gsNote.set("expectedDeliveryDate", expectedDeliveryDate);
            gsNote.set("actualDeliveryDate", actualDeliveryDate);
            gsNote.set("requiredByDate", requiredByDate);
            gsNote.set("requirementStartDate", requirementStartDate);
<<<<<<< HEAD

            gsNote.set(
                    "statusId",
                    UtilValidate.isNotEmpty(statusId)
                            ? statusId : "Pending");

            delegator.create(gsNote);

            Debug.logInfo("GSNote created genId=" + genId, MODULE);
            return ServiceUtil.returnSuccess(
                    "GSNote created successfully");

        } catch (Exception e) {
            Debug.logError(e, "Error creating GSNote", MODULE);
=======
            gsNote.set("statusId",
                    UtilValidate.isNotEmpty(statusId) ? statusId : "Pending");

            delegator.create(gsNote);

            Debug.logInfo("➕ GSNote created genId=" + genId, MODULE);
            return ServiceUtil.returnSuccess("GSNote created successfully");

        } catch (Exception e) {
            Debug.logError(e, "❌ Error creating GSNote", MODULE);
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            return ServiceUtil.returnError(e.getMessage());
        }
    }

    // =========================================================
    // UPDATE SERVICE
    // =========================================================
    public static Map<String, Object> updateGoodsScheduleNote(
            DispatchContext dctx,
            Map<String, ? extends Object> context) {

        Delegator delegator = dctx.getDelegator();

        try {
            Debug.logInfo("UPDATE GSNOTE CONTEXT = " + context, MODULE);

            String genId = (String) context.get("genId");
            if (UtilValidate.isEmpty(genId)) {
                return ServiceUtil.returnError("genId is required");
            }

            GenericValue gsNote = delegator.findOne(
<<<<<<< HEAD
                    "GSNotes",
=======
                    "GSNote",
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
                    UtilMisc.toMap("genId", genId),
                    false);

            if (gsNote == null) {
<<<<<<< HEAD
                return ServiceUtil.returnError(
                        "GSNote not found: " + genId);
=======
                return ServiceUtil.returnError("GSNote not found: " + genId);
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            }

            if (context.get("statusId") != null) {
                gsNote.set("statusId", context.get("statusId"));
            }

            if (context.get("quantity") != null) {
<<<<<<< HEAD
                gsNote.set(
                        "quantity",
                        new BigDecimal(
                                (String) context.get("quantity")));
=======
                gsNote.set("quantity",
                        new BigDecimal((String) context.get("quantity")));
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            }

            if (context.get("actualDeliveryDate") != null) {
                gsNote.set(
                        "actualDeliveryDate",
<<<<<<< HEAD
                        parseTimestamp(
                                (String) context.get(
                                        "actualDeliveryDate")));
=======
                        parseTimestamp((String) context.get("actualDeliveryDate")));
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            }

            gsNote.store();

<<<<<<< HEAD
            Debug.logInfo(" GSNote UPDATED genId=" + genId, MODULE);
            return ServiceUtil.returnSuccess();

        } catch (Exception e) {
            Debug.logError(e, " GSNote update failed", MODULE);
=======
            Debug.logInfo("✅ GSNote UPDATED genId=" + genId, MODULE);
            return ServiceUtil.returnSuccess();

        } catch (Exception e) {
            Debug.logError(e, "❌ GSNote update failed", MODULE);
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            return ServiceUtil.returnError(e.getMessage());
        }
    }

    // =========================================================
    // DELETE SERVICE
    // =========================================================
    public static Map<String, Object> deleteGoodsScheduleNote(
            DispatchContext dctx,
            Map<String, ? extends Object> context) {

        Delegator delegator = dctx.getDelegator();
        String genId = (String) context.get("genId");

        Debug.logInfo("🗑 DELETE GSNOTE CONTEXT = " + context, MODULE);

        if (UtilValidate.isEmpty(genId)) {
            return ServiceUtil.returnError("genId is required");
        }

        try {
            GenericValue gsNote = delegator.findOne(
<<<<<<< HEAD
                    "GSNotes",
=======
                    "GSNote",
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
                    UtilMisc.toMap("genId", genId),
                    false);

            if (gsNote == null) {
<<<<<<< HEAD
                return ServiceUtil.returnError(
                        "GSNote not found: " + genId);
            }

            gsNote.remove();
            Debug.logInfo("GSNote deleted genId=" + genId, MODULE);

            return ServiceUtil.returnSuccess(
                    "GSNote deleted successfully");

        } catch (Exception e) {
            Debug.logError(e, "Error deleting GSNote", MODULE);
=======
                return ServiceUtil.returnError("GSNote not found: " + genId);
            }

            gsNote.remove();
            Debug.logInfo("✅ GSNote deleted genId=" + genId, MODULE);

            return ServiceUtil.returnSuccess("GSNote deleted successfully");

        } catch (Exception e) {
            Debug.logError(e, "❌ Error deleting GSNote", MODULE);
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            return ServiceUtil.returnError(e.getMessage());
        }
    }

    // =========================================================
    // COMMON TIMESTAMP PARSER
    // =========================================================
    private static Timestamp parseTimestamp(String value) {
        if (UtilValidate.isNotEmpty(value)) {
            try {
                String formatted = value.replace("T", " ");
                if (formatted.length() == 16) {
                    formatted += ":00";
                }
                return Timestamp.valueOf(formatted);
            } catch (Exception e) {
<<<<<<< HEAD
                Debug.logWarning(
                        "Invalid timestamp: " + value,
                        MODULE);
=======
                Debug.logWarning("⚠ Invalid timestamp: " + value, MODULE);
>>>>>>> b91c4d6902fe82e4ef77c8c23b376865dd119854
            }
        }
        return null;
    }
}
