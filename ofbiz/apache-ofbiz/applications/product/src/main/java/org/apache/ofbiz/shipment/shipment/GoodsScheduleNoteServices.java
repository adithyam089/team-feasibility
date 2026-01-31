package org.apache.ofbiz.shipment.shipment;

import java.sql.Timestamp;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.ofbiz.base.util.Debug;
import org.apache.ofbiz.base.util.UtilMisc;
import org.apache.ofbiz.base.util.UtilValidate;
import org.apache.ofbiz.entity.Delegator;
import org.apache.ofbiz.entity.GenericValue;
import org.apache.ofbiz.service.DispatchContext;
import org.apache.ofbiz.service.LocalDispatcher;
import org.apache.ofbiz.service.ServiceUtil;

/**
 * Services for managing Goods Schedule Notes.
 */
public class GoodsScheduleNoteServices {

    public static final String MODULE = GoodsScheduleNoteServices.class.getName();

    /**
     * Create or update a Goods Schedule Note.
     */
    public static Map<String, Object> createGoodsScheduleNote(DispatchContext dctx,
                                                              Map<String, ? extends Object> context) {
        Delegator delegator = dctx.getDelegator();
        LocalDispatcher dispatcher = dctx.getDispatcher();
        GenericValue userLogin = (GenericValue) context.get("userLogin");

        HttpServletRequest request = (HttpServletRequest) context.get("request");
        HttpServletResponse response = (HttpServletResponse) context.get("response");

        String orderId = (String) context.get("orderId");
        String partyId = (String) context.get("partyId");

        // Fields coming from form (FTL)
        String orderItemSeqIds = (String) context.get("orderItemSeqId");
        String productIds = (String) context.get("productId");
        String quantities = (String) context.get("quantity");
        String expectedDates = (String) context.get("expectedDeliveryDate");
        String actualDates = (String) context.get("actualDeliveryDate");

        // Requirement fields
        String requirementId = (String) context.get("requirementId");
        String requiredByDateStr = (String) context.get("requiredByDate");
        String requirementStartDateStr = (String) context.get("requirementStartDate"); // NEW
        String statusId = (String) context.get("statusId"); // NEW

        Timestamp requiredByDate = parseTimestamp(requiredByDateStr, "requiredByDate");
        Timestamp requirementStartDate = parseTimestamp(requirementStartDateStr, "requirementStartDate");

        Debug.logInfo("Starting createGoodsScheduleNote service for orderId: " + orderId, MODULE);

        try {
            if (UtilValidate.isNotEmpty(orderItemSeqIds) || UtilValidate.isNotEmpty(requirementId)) {
                String seqId = orderItemSeqIds;
                String prodId = productIds;
                String qty = quantities;

                Timestamp expDate = parseTimestamp(expectedDates, "expectedDeliveryDate");
                Timestamp actDate = parseTimestamp(actualDates, "actualDeliveryDate");

                // Check if GSNote already exists (for PO line items)
                GenericValue existing = null;
                if (UtilValidate.isNotEmpty(orderId) && UtilValidate.isNotEmpty(seqId)) {
                    existing = delegator.findOne("GSNote",
                            UtilMisc.toMap("orderId", orderId, "orderItemSeqId", seqId), false);
                }

                if (existing != null) {
                    Debug.logInfo("Updating existing GSNote for orderItemSeqId: " + seqId, MODULE);
                    existing.set("productId", prodId);
                    existing.set("quantity", qty);  // qty comes from Requirement
                    existing.set("expectedDeliveryDate", expDate);
                    existing.set("actualDeliveryDate", actDate);
                    if (partyId != null) existing.set("partyId", partyId);

                    // Requirement fields
                    if (requirementId != null) existing.set("requirementId", requirementId);
                    if (requiredByDate != null) existing.set("requiredByDate", requiredByDate);
                    if (requirementStartDate != null) existing.set("requirementStartDate", requirementStartDate); // NEW
                    if (statusId != null) existing.set("statusId", statusId); // NEW

                    delegator.store(existing);
                } else {
                    Debug.logInfo("Creating new GSNote", MODULE);
                    GenericValue note = delegator.makeValue("GSNote");
                    note.set("orderId", orderId);
                    note.set("orderItemSeqId", seqId);
                    note.set("productId", prodId);
                    note.set("quantity", qty);
                    note.set("expectedDeliveryDate", expDate);
                    note.set("actualDeliveryDate", actDate);
                    if (partyId != null) note.set("partyId", partyId);

                    // Requirement fields
                    if (requirementId != null) note.set("requirementId", requirementId);
                    if (requiredByDate != null) note.set("requiredByDate", requiredByDate);
                    if (requirementStartDate != null) note.set("requirementStartDate", requirementStartDate); // NEW
                    if (statusId != null) note.set("statusId", statusId); // NEW

                    delegator.create(note);
                }
            }

            // Debug logs
            Debug.logInfo("Saved GoodsScheduleNote successfully", MODULE);
            Debug.logInfo("orderItemSeqId: " + orderItemSeqIds, MODULE);
            Debug.logInfo("productId: " + productIds, MODULE);
            Debug.logInfo("quantity: " + quantities, MODULE);
            Debug.logInfo("expectedDate (raw): " + expectedDates, MODULE);
            Debug.logInfo("actualDate (raw): " + actualDates, MODULE);
            Debug.logInfo("requirementId: " + requirementId, MODULE);
            Debug.logInfo("requiredByDate: " + requiredByDate, MODULE);
            Debug.logInfo("requirementStartDate: " + requirementStartDate, MODULE); // NEW
            Debug.logInfo("statusId: " + statusId, MODULE); // NEW

            // Success message for FTL
            if (request != null) {
                request.setAttribute("responseMessage", "Saved Successfully for Order: " + orderId);
            }

            return ServiceUtil.returnSuccess("Saved successfully!");

        } catch (Exception e) {
            Debug.logError(e, "Error saving Goods Schedule Notes", MODULE);

            if (request != null) {
                request.setAttribute("responseMessage",
                        "Error while saving Goods Schedule Note: " + e.getMessage());
            }

            return ServiceUtil.returnError("Not saved: " + e.getMessage());
        }
    }

    /**
     * Utility: Parse date strings into Timestamp.
     */
    private static Timestamp parseTimestamp(String dateStr, String fieldName) {
        if (UtilValidate.isNotEmpty(dateStr)) {
            try {
                String formatted = dateStr.trim().replace("T", " ");
                if (formatted.length() == 16) {
                    formatted += ":00"; // Add seconds if missing
                }
                return Timestamp.valueOf(formatted);
            } catch (Exception e) {
                Debug.logWarning("Failed to parse " + fieldName + ": " + dateStr, MODULE);
            }
        }
        return null;
    }
}
