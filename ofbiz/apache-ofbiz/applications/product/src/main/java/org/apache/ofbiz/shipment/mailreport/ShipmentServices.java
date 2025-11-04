package org.apache.ofbiz.shipment.mailreport;

import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

import org.apache.ofbiz.base.util.Debug;
import org.apache.ofbiz.base.util.UtilMisc;
import org.apache.ofbiz.base.util.UtilProperties;
import org.apache.ofbiz.entity.Delegator;
import org.apache.ofbiz.entity.GenericEntityException;
import org.apache.ofbiz.entity.GenericValue;
import org.apache.ofbiz.entity.util.EntityQuery;
import org.apache.ofbiz.service.DispatchContext;
import org.apache.ofbiz.service.GenericServiceException;
import org.apache.ofbiz.service.LocalDispatcher;
import org.apache.ofbiz.service.ServiceUtil;


public class ShipmentServices {

    private static final String MODULE = ShipmentServices.class.getName();
    private static final String RESOURCE = "OrderUiLabels";
    private static final String RES_ERROR = "OrderErrorUiLabels";
    private static final String RES_PRODUCT = "ProductUiLabels";

    public static Map<String, Object> sendShipmentMail(DispatchContext dctx, Map<String, ? extends Object> context) {
        LocalDispatcher dispatcher = dctx.getDispatcher();
        Delegator delegator = dctx.getDelegator();
        GenericValue userLogin = (GenericValue) context.get("userLogin");
        Locale locale = (Locale) context.get("locale");
        String emailType = (String) context.get("emailType");
        String shipmentId = (String) context.get("shipmentId");
        String sendTo = (String) context.get("sendTo");
        String sendCc = (String) context.get("sendCc");
        String note = (String) context.get("note");

        // prepare the order information
        Map<String, Object> sendMap = new HashMap<>();

        // get the shipment and store
        GenericValue shipment = null;
        try {
            shipment = EntityQuery.use(delegator).from("Shipment").where("shipmentId", shipmentId).queryOne();
        } catch (GenericEntityException e) {
            Debug.logError(e, "Problem getting Shipment", MODULE);
        }

        if (shipment == null) {
            return ServiceUtil.returnError(UtilProperties.getMessage(RESOURCE,
                    "OrderOrderQuoteCannotBeFound",
                    UtilMisc.toMap("shipmentId", shipmentId), locale));
        }

        String bodyScreenLocation = "component://product/widget/facility/ShipmentScreens.xml#ViewShipmentEmail";
        sendMap.put("bodyScreenUri", bodyScreenLocation);
        String xslfoAttachScreenLocation = "component://product/widget/facility/ShipmentScreens.xml#ShipmentManifest.fo";
        sendMap.put("xslfoAttachScreenLocation", xslfoAttachScreenLocation);

        Map<String, Object> bodyParameters = UtilMisc.<String, Object>toMap("shipmentId", shipmentId, "userLogin", userLogin, "locale", locale);
        bodyParameters.put("note", note);
        bodyParameters.put("partyIdTo", shipment.getString("partyIdTo")); // This is set to trigger the "storeEmailAsCommunication" seca
        sendMap.put("bodyParameters", bodyParameters);
        sendMap.put("userLogin", userLogin);

        Timestamp createdDate = shipment.getTimestamp("createdDate");
        SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        String formattedDate = dateFormat.format(createdDate);        
        String subjectString = "Delivery Challan of DC No. " + shipmentId + " dated " + formattedDate;
        sendMap.put("subject", subjectString);

        sendMap.put("contentType", null);
        sendMap.put("sendFrom", "contact@pangun.tech");
        sendMap.put("sendCc", null);
        sendMap.put("sendBcc", null);
        sendMap.put("sendTo", sendTo);


        // send the notification
        Map<String, Object> sendResp = null;
        try {
            sendResp = dispatcher.runSync("sendMailFromScreen", sendMap);
            if (ServiceUtil.isError(sendResp)) {
                return ServiceUtil.returnError(ServiceUtil.getErrorMessage(sendResp));
            }
        } catch (GenericServiceException e) {
            Debug.logError(e, MODULE);
            return ServiceUtil.returnError(UtilProperties.getMessage(RES_ERROR, "OrderServiceExceptionSeeLogs", locale));
        }

        // check for errors
        if (sendResp != null && ServiceUtil.isSuccess(sendResp)) {
            sendResp.put("emailType", emailType);
        }
        return sendResp;
    }
}
