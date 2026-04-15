/*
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
 */
package org.apache.ofbiz.order;

import java.net.URL;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import org.apache.ofbiz.base.location.FlexibleLocation;
import org.apache.ofbiz.base.util.Debug;
import org.apache.ofbiz.base.util.UtilDateTime;
import org.apache.ofbiz.base.util.UtilValidate;
import org.apache.ofbiz.base.util.UtilXml;
import org.apache.ofbiz.entity.Delegator;
import org.apache.ofbiz.entity.GenericEntityException;
import org.apache.ofbiz.entity.GenericValue;
import org.apache.ofbiz.entity.condition.EntityCondition;
import org.apache.ofbiz.entity.condition.EntityOperator;
import org.apache.ofbiz.entity.util.EntityQuery;
import org.apache.ofbiz.service.DispatchContext;
import org.apache.ofbiz.service.ServiceUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

public final class AppNotificationServices {

    private static final String MODULE = AppNotificationServices.class.getName();
    private static final String ROUTE_SEED_LOCATION = "component://order/data/AppNotificationRouteData.xml";

    private AppNotificationServices() { }

    public static Map<String, Object> createAppNotification(DispatchContext dctx, Map<String, ? extends Object> context) {
        Delegator delegator = dctx.getDelegator();
        String sourceType = (String) context.get("sourceType");
        String sourceId = (String) context.get("sourceId");
        String eventType = (String) context.get("eventType");
        String notificationType = defaultNotificationType((String) context.get("notificationType"), sourceType);
        String title = (String) context.get("title");
        String message = (String) context.get("message");
        String actionUrl = (String) context.get("actionUrl");
        String actorUserLoginId = (String) context.get("actorUserLoginId");

        Map<String, String> recipients = new LinkedHashMap<>();
        addExplicitRecipients(recipients, delegator, context.get("recipientUserLoginIds"));
        addUserLogin(recipients, (String) context.get("recipientUserLoginId"), (String) context.get("recipientPartyId"));
        if (recipients.isEmpty()) {
            recipients.putAll(resolveRouteUsers(delegator, sourceType, eventType, false));
            recipients.putAll(resolveRouteUsers(delegator, sourceType, eventType, true));
        }

        publishNotification(delegator, sourceType, sourceId, eventType, notificationType,
                title, message, actionUrl, recipients, actorUserLoginId);
        return ServiceUtil.returnSuccess();
    }

    public static void publishNotification(Delegator delegator, String sourceType, String sourceId,
            String eventType, String notificationType, String title, String message, String actionUrl,
            Map<String, String> recipients, String createdByUserLogin) {
        if (delegator == null || UtilValidate.isEmpty(sourceType) || UtilValidate.isEmpty(sourceId)
                || recipients == null || recipients.isEmpty()) {
            Debug.logInfo("Skipping centralized notification because source or recipient data is incomplete: sourceType="
                    + sourceType + ", sourceId=" + sourceId + ", recipients=" + recipients, MODULE);
            return;
        }

        String effectiveType = defaultNotificationType(notificationType, sourceType);
        syncPendingNotifications(delegator, recipients, sourceType, sourceId, eventType,
                effectiveType, title, message, actionUrl, createdByUserLogin);
        Debug.logInfo("Sending centralized notification for sourceType=" + sourceType
                + ", sourceId=" + sourceId + ", eventType=" + eventType + ", recipients=" + recipients, MODULE);
        OrderRequestWebSockets.broadcastToRecipients(buildRecipientKeys(recipients),
                buildPayload(sourceType, sourceId, eventType, effectiveType, title, message, actionUrl));
    }

    private static void addExplicitRecipients(Map<String, String> recipients, Delegator delegator, Object rawRecipients) {
        if (!(rawRecipients instanceof Collection<?>)) {
            return;
        }
        for (Object rawRecipient : (Collection<?>) rawRecipients) {
            if (!(rawRecipient instanceof String)) {
                continue;
            }
            String userLoginId = ((String) rawRecipient).trim();
            if (UtilValidate.isEmpty(userLoginId)) {
                continue;
            }
            try {
                GenericValue userLogin = EntityQuery.use(delegator)
                        .from("UserLogin")
                        .where("userLoginId", userLoginId)
                        .cache()
                        .queryOne();
                addUserLogin(recipients, userLoginId, userLogin != null ? userLogin.getString("partyId") : null);
            } catch (GenericEntityException e) {
                Debug.logWarning(e, "Unable to resolve explicit recipient userLoginId=" + userLoginId, MODULE);
                addUserLogin(recipients, userLoginId, null);
            }
        }
    }

    private static Map<String, String> resolveRouteUsers(Delegator delegator, String sourceType, String eventType,
            boolean defaultsOnly) {
        if (UtilValidate.isEmpty(sourceType)) {
            return Collections.emptyMap();
        }

        Map<String, String> recipients = new LinkedHashMap<>();
        try {
            List<GenericValue> routes = EntityQuery.use(delegator)
                    .from("AppNotificationRoute")
                    .where(buildRouteCondition(sourceType, eventType, defaultsOnly))
                    .orderBy("eventType", "routeId")
                    .queryList();

            if (routes.isEmpty()) {
                Debug.logInfo("No AppNotificationRoute rows found for sourceType=" + sourceType
                        + ", eventType=" + eventType + ", defaultsOnly=" + defaultsOnly
                        + "; using seed data fallback.", MODULE);
                addSeedRouteUsers(recipients, delegator, sourceType, eventType, defaultsOnly);
                return recipients;
            }

            for (GenericValue route : routes) {
                addRouteRecipient(recipients, delegator, route.getString("userLoginId"),
                        route.getString("partyId"), route.getString("emailAddress"), route.getString("roleTypeId"));
            }
        } catch (GenericEntityException e) {
            Debug.logWarning(e, "Unable to resolve centralized notification routes for sourceType=" + sourceType
                    + ", eventType=" + eventType, MODULE);
        }
        return recipients;
    }

    private static EntityCondition buildRouteCondition(String sourceType, String eventType, boolean defaultsOnly) {
        List<EntityCondition> conditions = new ArrayList<>();
        conditions.add(EntityCondition.makeCondition("sourceType", EntityOperator.EQUALS, sourceType));
        conditions.add(EntityCondition.makeCondition("isActive", EntityOperator.EQUALS, "Y"));
        conditions.add(EntityCondition.makeCondition("isDefault", EntityOperator.EQUALS, defaultsOnly ? "Y" : "N"));
        if (UtilValidate.isNotEmpty(eventType)) {
            conditions.add(EntityCondition.makeCondition(
                    EntityCondition.makeCondition("eventType", EntityOperator.EQUALS, eventType),
                    EntityOperator.OR,
                    EntityCondition.makeCondition("eventType", EntityOperator.EQUALS, null)));
        }
        return EntityCondition.makeCondition(conditions, EntityOperator.AND);
    }

    private static void addSeedRouteUsers(Map<String, String> recipients, Delegator delegator, String sourceType,
            String eventType, boolean defaultsOnly) {
        try {
            URL routeSeedUrl = FlexibleLocation.resolveLocation(ROUTE_SEED_LOCATION);
            if (routeSeedUrl == null) {
                return;
            }
            Document routeDoc = UtilXml.readXmlDocument(routeSeedUrl, false, true);
            Element rootElement = routeDoc.getDocumentElement();
            for (Element routeElement : UtilXml.childElementList(rootElement, "AppNotificationRoute")) {
                if (!sourceType.equals(routeElement.getAttribute("sourceType"))) {
                    continue;
                }
                String routeEventType = emptyToNull(routeElement.getAttribute("eventType"));
                if (UtilValidate.isNotEmpty(eventType) && UtilValidate.isNotEmpty(routeEventType)
                        && !eventType.equals(routeEventType)) {
                    continue;
                }
                if (!"Y".equals(routeElement.getAttribute("isActive"))) {
                    continue;
                }
                if (!String.valueOf(defaultsOnly ? "Y" : "N").equals(routeElement.getAttribute("isDefault"))) {
                    continue;
                }

                addRouteRecipient(recipients, delegator,
                        emptyToNull(routeElement.getAttribute("userLoginId")),
                        emptyToNull(routeElement.getAttribute("partyId")),
                        emptyToNull(routeElement.getAttribute("emailAddress")),
                        emptyToNull(routeElement.getAttribute("roleTypeId")));
            }
        } catch (Exception e) {
            Debug.logWarning(e, "Unable to read centralized notification route seed fallback from "
                    + ROUTE_SEED_LOCATION, MODULE);
        }
    }

    private static void addRouteRecipient(Map<String, String> recipients, Delegator delegator, String userLoginId,
            String partyId, String emailAddress, String roleTypeId) throws GenericEntityException {
        if (UtilValidate.isNotEmpty(userLoginId)) {
            addUserLogin(recipients, userLoginId, partyId);
            return;
        }
        if (UtilValidate.isNotEmpty(partyId)) {
            addUserLoginsForPartyId(recipients, delegator, partyId);
            return;
        }
        if (UtilValidate.isNotEmpty(emailAddress)) {
            addUserLoginsForEmail(recipients, delegator, emailAddress);
            return;
        }
        if (UtilValidate.isNotEmpty(roleTypeId)) {
            Debug.logInfo("Skipping AppNotificationRoute roleTypeId=" + roleTypeId
                    + " because generic centralized routing does not yet resolve source-specific roles.", MODULE);
        }
    }

    private static void syncPendingNotifications(Delegator delegator, Map<String, String> recipients,
            String sourceType, String sourceId, String eventType, String notificationType, String title,
            String message, String actionUrl, String createdByUserLogin) {
        Timestamp now = UtilDateTime.nowTimestamp();
        for (Map.Entry<String, String> recipient : recipients.entrySet()) {
            String recipientUserLoginId = recipient.getKey();
            if (UtilValidate.isEmpty(recipientUserLoginId)) {
                continue;
            }
            try {
                GenericValue notification = EntityQuery.use(delegator)
                        .from("AppNotification")
                        .where("sourceType", sourceType,
                                "sourceId", sourceId,
                                "recipientUserLoginId", recipientUserLoginId,
                                "statusId", "NTF_PENDING")
                        .queryFirst();

                if (notification == null) {
                    notification = delegator.makeValue("AppNotification");
                    notification.set("notificationId", delegator.getNextSeqId("AppNotification"));
                    notification.set("sourceType", sourceType);
                    notification.set("sourceId", sourceId);
                    notification.set("recipientUserLoginId", recipientUserLoginId);
                    notification.set("createdDate", now);
                    notification.set("createdByUserLogin", createdByUserLogin);
                    notification.set("statusId", "NTF_PENDING");
                }

                notification.set("notificationType", notificationType);
                notification.set("eventType", eventType);
                notification.set("title", title);
                notification.set("message", message);
                notification.set("actionUrl", actionUrl);
                notification.set("recipientPartyId", recipient.getValue());
                notification.set("lastUpdatedDate", now);

                if (notification.get("createdDate") == null) {
                    notification.set("createdDate", now);
                }
                if (notification.get("createdByUserLogin") == null) {
                    notification.set("createdByUserLogin", createdByUserLogin);
                }

                if (notification.get("notificationId") != null && EntityQuery.use(delegator)
                        .from("AppNotification")
                        .where("notificationId", notification.getString("notificationId"))
                        .queryOne() != null) {
                    notification.store();
                } else {
                    notification.create();
                }
            } catch (GenericEntityException e) {
                Debug.logError(e, "Unable to sync AppNotification row for sourceType=" + sourceType
                        + ", sourceId=" + sourceId + ", recipientUserLoginId=" + recipientUserLoginId, MODULE);
            }
        }
    }

    private static Set<String> buildRecipientKeys(Map<String, String> recipients) {
        Set<String> recipientKeys = new LinkedHashSet<>();
        for (Map.Entry<String, String> recipient : recipients.entrySet()) {
            addRecipient(recipientKeys, recipient.getKey());
            addRecipient(recipientKeys, recipient.getValue());
        }
        return recipientKeys;
    }

    private static String buildPayload(String sourceType, String sourceId, String eventType, String notificationType,
            String title, String message, String actionUrl) {
        StringBuilder builder = new StringBuilder(384);
        builder.append('{');
        appendJsonField(builder, "type", notificationType, true);
        appendJsonField(builder, "sourceType", sourceType, false);
        appendJsonField(builder, "sourceId", sourceId, false);
        appendJsonField(builder, "eventType", eventType, false);
        if ("quote".equals(notificationType)) {
            appendJsonField(builder, "quoteId", sourceId, false);
        } else if ("request".equals(notificationType)) {
            appendJsonField(builder, "custRequestId", sourceId, false);
        } else if ("workorder".equals(notificationType)) {
            appendJsonField(builder, "workOrderId", sourceId, false);
        }
        appendJsonField(builder, "title", title, false);
        appendJsonField(builder, "message", message, false);
        appendJsonField(builder, "url", actionUrl, false);
        appendJsonField(builder, "updatedStamp", UtilDateTime.nowTimestamp().toString(), false);
        builder.append('}');
        return builder.toString();
    }

    private static String defaultNotificationType(String notificationType, String sourceType) {
        if (UtilValidate.isNotEmpty(notificationType)) {
            return notificationType;
        }
        if ("OrderQuote".equals(sourceType)) {
            return "quote";
        }
        if ("OrderRequest".equals(sourceType)) {
            return "request";
        }
        if ("OrderWorkOrder".equals(sourceType)) {
            return "workorder";
        }
        return "notification";
    }

    private static void addUserLoginsForEmail(Map<String, String> recipients, Delegator delegator, String emailAddress)
            throws GenericEntityException {
        if (UtilValidate.isEmpty(emailAddress)) {
            return;
        }
        for (GenericValue partyContactMech : EntityQuery.use(delegator)
                .from("PartyAndContactMech")
                .where("contactMechTypeId", "EMAIL_ADDRESS", "infoString", emailAddress)
                .queryList()) {
            addUserLoginsForPartyId(recipients, delegator, partyContactMech.getString("partyId"));
        }
    }

    private static void addUserLoginsForPartyId(Map<String, String> recipients, Delegator delegator, String partyId)
            throws GenericEntityException {
        if (UtilValidate.isEmpty(partyId)) {
            return;
        }
        for (GenericValue userLogin : EntityQuery.use(delegator)
                .from("UserLogin")
                .where("partyId", partyId)
                .queryList()) {
            addUserLogin(recipients, userLogin.getString("userLoginId"), partyId);
        }
    }

    private static void addUserLogin(Map<String, String> recipients, String userLoginId, String partyId) {
        if (UtilValidate.isNotEmpty(userLoginId)) {
            recipients.put(userLoginId.trim(), UtilValidate.isNotEmpty(partyId) ? partyId.trim() : null);
        }
    }

    private static String emptyToNull(String value) {
        return UtilValidate.isNotEmpty(value) ? value : null;
    }

    private static void addRecipient(Set<String> recipients, String recipient) {
        if (UtilValidate.isNotEmpty(recipient)) {
            recipients.add(recipient.trim());
        }
    }

    private static void appendJsonField(StringBuilder builder, String name, String value, boolean first) {
        if (!first) {
            builder.append(',');
        }
        builder.append('"').append(escapeJson(name)).append('"').append(':');
        if (value == null) {
            builder.append("null");
        } else {
            builder.append('"').append(escapeJson(value)).append('"');
        }
    }

    private static String escapeJson(String value) {
        if (value == null) {
            return "";
        }
        StringBuilder escaped = new StringBuilder(value.length() + 16);
        for (int i = 0; i < value.length(); i++) {
            char ch = value.charAt(i);
            switch (ch) {
            case '\\':
                escaped.append("\\\\");
                break;
            case '"':
                escaped.append("\\\"");
                break;
            case '\b':
                escaped.append("\\b");
                break;
            case '\f':
                escaped.append("\\f");
                break;
            case '\n':
                escaped.append("\\n");
                break;
            case '\r':
                escaped.append("\\r");
                break;
            case '\t':
                escaped.append("\\t");
                break;
            default:
                if (ch < 0x20) {
                    escaped.append(String.format("\\u%04x", (int) ch));
                } else {
                    escaped.append(ch);
                }
                break;
            }
        }
        return escaped.toString();
    }
}
