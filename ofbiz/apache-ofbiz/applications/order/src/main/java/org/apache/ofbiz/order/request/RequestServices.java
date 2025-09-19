/*******************************************************************************
 * Licensed to the Apache Software Foundation (ASF) under one
 * or more contributor license agreements.  See the NOTICE file
 * distributed with this work for additional information
 * regarding copyright ownership.  The ASF licenses this file
 * to you under the Apache License, Version 2.0 (the
 * "License"); you may not use this file except in compliance
 * with the License.  You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 *******************************************************************************/
package org.apache.ofbiz.order.request;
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
public class RequestServices {
    private static final String MODULE = RequestServices.class.getName();
    private static final String RESOURCE = "OrderUiLabels";
    private static final String RES_ERROR = "OrderErrorUiLabels";
    private static final String RES_PRODUCT = "ProductUiLabels";
    public static Map<String, Object> sendRequestReportMail(DispatchContext dctx, Map<String, ? extends Object> context) {
        LocalDispatcher dispatcher = dctx.getDispatcher();
        Delegator delegator = dctx.getDelegator();
        GenericValue userLogin = (GenericValue) context.get("userLogin");
        Locale locale = (Locale) context.get("locale");
        String emailType = (String) context.get("emailType");
        String custRequestId = (String) context.get("custRequestId");
        String sendTo = (String) context.get("sendTo");
        String sendCc = (String) context.get("sendCc");
        String supplierName = (String) context.get("supplierName");
        // prepare the order information
        Map<String, Object> sendMap = new HashMap<>();
        // get the custRequest and store
        GenericValue custRequest = null;
        try {
            custRequest = EntityQuery.use(delegator).from("CustRequest").where("custRequestId", custRequestId).queryOne();
        } catch (GenericEntityException e) {
            Debug.logError(e, "Problem getting Request", MODULE);
        }
        if (custRequest == null) {
            return ServiceUtil.returnError(UtilProperties.getMessage(RESOURCE,
                    "OrderOrderQuoteCannotBeFound",
                    UtilMisc.toMap("custRequestId", custRequestId), locale));
        }
        String bodyScreenLocation = "component://order/widget/ordermgr/CustRequestScreens.xml#ViewRequestEmail";
        sendMap.put("bodyScreenUri", bodyScreenLocation);
        String xslfoAttachScreenLocation = "component://order/widget/ordermgr/CustRequestScreens.xml#requestPDF";
        sendMap.put("xslfoAttachScreenLocation", xslfoAttachScreenLocation);
        Map<String, Object> bodyParameters = UtilMisc.<String, Object>toMap("custRequestId", custRequestId, "userLogin", userLogin, "locale", locale);
        bodyParameters.put("supplierName", supplierName);
        bodyParameters.put("partyId", custRequest.getString("fromPartyId")); // This is set to trigger the "storeEmailAsCommunication" seca
        sendMap.put("bodyParameters", bodyParameters);
        sendMap.put("userLogin", userLogin);
        String subjectString = "REQUEST FOR QUOTATION";
        sendMap.put("subject", subjectString);
        sendMap.put("contentType", null);
        sendMap.put("sendFrom", "bhavanibala227@gmail.com");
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
