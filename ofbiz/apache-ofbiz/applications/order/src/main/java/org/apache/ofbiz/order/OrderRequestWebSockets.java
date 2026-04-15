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
package org.apache.ofbiz.order;

import java.io.IOException;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArraySet;

import javax.websocket.OnClose;
import javax.websocket.OnError;
import javax.websocket.OnOpen;
import javax.websocket.Session;
import javax.websocket.server.ServerEndpoint;

import org.apache.ofbiz.base.util.Debug;
import org.apache.ofbiz.base.util.UtilValidate;

@ServerEndpoint("/ws/requestNotifications")
public class OrderRequestWebSockets {

    private static final String MODULE = OrderRequestWebSockets.class.getName();
    private static final Set<Session> CLIENTS = new CopyOnWriteArraySet<>();
    private static final Map<String, Set<Session>> CLIENTS_BY_KEY = new ConcurrentHashMap<>();
    /**
     * On open.
     * @param session the session
     */
    @OnOpen
    public void onOpen(Session session) {
        CLIENTS.add(session);
        Set<String> recipientKeys = getRecipientKeys(session);
        for (String key : recipientKeys) {
            CLIENTS_BY_KEY.computeIfAbsent(key, ignored -> new CopyOnWriteArraySet<>()).add(session);
        }
        Debug.logInfo("Opened request notification websocket session=" + session.getId()
                + ", recipientKeys=" + recipientKeys, MODULE);
    }

    /**
     * On close.
     * @param session the session
     */
    @OnClose
    public void onClose(Session session) {
        removeSession(session);
    }

    /**
     * On error.
     * @param session the session
     */
    @OnError
    public void onError(Session session, Throwable throwable) {
        removeSession(session);
        if (throwable != null) {
            Debug.logError(throwable, "Request notification websocket error", MODULE);
        }
    }

    public static void broadcast(String message) {
        if (UtilValidate.isEmpty(message)) {
            return;
        }
        for (Session client : CLIENTS) {
            sendMessage(client, message);
        }
    }

    public static void broadcastToRecipients(Collection<String> recipientKeys, String message) {
        if (UtilValidate.isEmpty(message)) {
            return;
        }
        if (recipientKeys == null || recipientKeys.isEmpty()) {
            broadcast(message);
            return;
        }

        Set<Session> recipients = new LinkedHashSet<>();
        for (String key : recipientKeys) {
            if (UtilValidate.isEmpty(key)) {
                continue;
            }
            recipients.addAll(CLIENTS_BY_KEY.getOrDefault(key, Collections.emptySet()));
        }

        if (recipients.isEmpty()) {
            Debug.logInfo("No active websocket recipients found for request notification keys=" + recipientKeys, MODULE);
            return;
        }
        Debug.logInfo("Broadcasting request notification to " + recipients.size() + " websocket session(s)", MODULE);
        for (Session client : recipients) {
            sendMessage(client, message);
        }
    }

    private static void sendMessage(Session client, String message) {
        if (client == null || !client.isOpen()) {
            removeSession(client);
            return;
        }
        try {
            client.getBasicRemote().sendText(message);
        } catch (IOException e) {
            removeSession(client);
            Debug.logError(e, "Unable to push request notification message", MODULE);
        }
    }

    private static void removeSession(Session session) {
        if (session == null) {
            return;
        }
        CLIENTS.remove(session);
        for (Set<Session> sessions : CLIENTS_BY_KEY.values()) {
            sessions.remove(session);
        }
        CLIENTS_BY_KEY.entrySet().removeIf(entry -> entry.getValue() == null || entry.getValue().isEmpty());
        Debug.logInfo("Closed request notification websocket session=" + session.getId(), MODULE);
    }

    private static Set<String> getRecipientKeys(Session session) {
        if (session == null) {
            return Collections.emptySet();
        }

        Map<String, java.util.List<String>> requestParams = session.getRequestParameterMap();
        if (requestParams == null || requestParams.isEmpty()) {
            return Collections.emptySet();
        }

        Set<String> keys = new LinkedHashSet<>();
        addKeys(keys, requestParams.get("userLoginId"));
        addKeys(keys, requestParams.get("partyId"));
        return keys;
    }

    private static void addKeys(Set<String> keys, java.util.List<String> values) {
        if (values == null) {
            return;
        }
        for (String value : values) {
            if (UtilValidate.isNotEmpty(value)) {
                keys.add(value.trim());
            }
        }
    }
}
