<#assign mergedNotifications = []>
<#assign seenNotificationKeys = []>

<#if pendingAppNotifications?has_content>
  <#list pendingAppNotifications as pendingAppNotification>
    <#assign appStamp = pendingAppNotification.lastUpdatedDate!pendingAppNotification.createdDate!.now>
    <#assign appHref = pendingAppNotification.actionUrl!"/ordermgr/control/main">
    <#assign appNotificationType = pendingAppNotification.notificationType!"notification">
    <#assign appNotificationKey = appNotificationType + ":" + appHref>
    <#if !seenNotificationKeys?seq_contains(appNotificationKey)>
      <#assign mergedNotifications = mergedNotifications + [{
        "notificationType": appNotificationType,
        "notificationId": pendingAppNotification.notificationId!pendingAppNotification.sourceId!"",
        "requestId": (appNotificationType == "request")?then(pendingAppNotification.sourceId!"", ""),
        "quoteId": (appNotificationType == "quote")?then(pendingAppNotification.sourceId!"", ""),
        "title": pendingAppNotification.title!pendingAppNotification.sourceId!"Notification",
        "message": pendingAppNotification.message!"Notification updated",
        "href": appHref,
        "sortStamp": appStamp,
        "stampLabel": appStamp?string("dd/MM/yy, h:mm a")
      }]>
      <#assign seenNotificationKeys = seenNotificationKeys + [appNotificationKey]>
    </#if>
  </#list>
</#if>

<#if pendingRequests?has_content>
  <#list pendingRequests as pendingRequest>
    <#assign requestStamp = pendingRequest.lastUpdatedDate!pendingRequest.createdDate!.now>
    <#assign requestHref = pendingRequest.actionUrl!"/ordermgr/control/FindRequest">
    <#assign requestNotificationType = (pendingRequest.eventType?starts_with("QUOTE_"))?then("quote", "request")>
    <#assign requestNotificationKey = requestNotificationType + ":" + requestHref>
    <#if !seenNotificationKeys?seq_contains(requestNotificationKey)>
      <#assign mergedNotifications = mergedNotifications + [{
        "notificationType": requestNotificationType,
        "notificationId": pendingRequest.notificationId!pendingRequest.custRequestId!"",
        "requestId": pendingRequest.custRequestId!"",
        "quoteId": (requestNotificationType == "quote")?then((pendingRequest.actionUrl!'')?keep_after('quoteId='), ""),
        "title": pendingRequest.title!pendingRequest.custRequestId!"Request Notification",
        "message": pendingRequest.message!"Request updated",
        "href": requestHref,
        "sortStamp": requestStamp,
        "stampLabel": requestStamp?string("dd/MM/yy, h:mm a")
      }]>
      <#assign seenNotificationKeys = seenNotificationKeys + [requestNotificationKey]>
    </#if>
  </#list>
</#if>

<#if pendingOrders?has_content>
  <#list pendingOrders as order>
    <#assign orderStamp = order.orderDate!.now>
    <#assign orderHref><@ofbizUrl controlPath='/ordermgr/control'>orderview?orderId=${order.orderId}</@ofbizUrl></#assign>
    <#assign mergedNotifications = mergedNotifications + [{
      "notificationType": "order",
      "notificationId": order.orderId!"",
      "title": "Order " + (order.orderId!""),
      "message": "Approval required",
      "href": orderHref,
      "sortStamp": orderStamp,
      "stampLabel": orderStamp?string("dd/MM/yy, h:mm a")
    }]>
  </#list>
</#if>

<#if pendingQuote?has_content>
  <#list pendingQuote as quote>
    <#assign quoteStamp = quote.issueDate!.now>
    <#assign quoteHref><@ofbizUrl controlPath='/ordermgr/control'>ViewQuote?quoteId=${quote.quoteId}</@ofbizUrl></#assign>
    <#assign mergedNotifications = mergedNotifications + [{
      "notificationType": "quote",
      "notificationId": quote.quoteId!"",
      "quoteId": quote.quoteId!"",
      "title": "Quote " + (quote.quoteId!""),
      "message": "Approval required",
      "href": quoteHref,
      "sortStamp": quoteStamp,
      "stampLabel": quoteStamp?string("dd/MM/yy, h:mm a")
    }]>
  </#list>
</#if>

<#--  <#if pendingAssFlow?has_content>
  <#list pendingAssFlow as approval>
    <#assign approvalLabel = "Approval">
    <#assign approvalUrl = "#">
    <#if approval.docType == "Risk" || approval.docType == "risk">
      <#assign approvalLabel = "Risk Register">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>viewriskManagement?printdoc=done&docId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "plan">
      <#assign approvalLabel = "Audit Plan">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>ViewAuditPlan?docId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "schedule">
      <#assign approvalLabel = "Audit Schedule">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>ViewAuditSchedule?docId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "obs">
      <#assign approvalLabel = "Audit Observation">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>ViewAuditObservation?printDoc=done&docId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "change">
      <#assign approvalLabel = "Change Register">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>ViewChangeRegister?docId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "NC">
      <#assign approvalLabel = "NC Report">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>ViewAuditNcReport?ncReportId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "skill">
      <#assign approvalLabel = "Skill Matrix">
      <#assign approvalUrl><@ofbizUrl controlPath='/AuditReport/control'>viewSkillMatrix?skillDocId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "preFeasibility">
      <#assign approvalLabel = "Pre Feasibility">
      <#assign approvalUrl><@ofbizUrl controlPath='/ordermgr/control'>ViewPreFeasibility?preFeasibilityId=${approval.docId}</@ofbizUrl></#assign>
    <#elseif approval.docType == "contractReview">
      <#assign approvalLabel = "Contract Review">
      <#assign approvalUrl><@ofbizUrl controlPath='/ordermgr/control'>ViewContractReview?contractReviewId=${approval.docId}</@ofbizUrl></#assign>
    </#if>
    <#assign approvalStamp = approval.entryDate!approval.createdDate!approval.createdStamp!.now>
    <#assign mergedNotifications = mergedNotifications + [{
      "notificationType": "approval",
      "notificationId": approval.docId!"",
      "title": approvalLabel + " " + (approval.docId!""),
      "message": "Approval required",
      "href": approvalUrl?trim,
      "sortStamp": approvalStamp,
      "stampLabel": approvalStamp?string("dd/MM/yy, h:mm a")
    }]>
  </#list>
</#if>  -->

<#if pendingApproval?has_content>
  <#list pendingApproval as communication>
    <#assign communicationStamp = communication.entryDate!.now>
    <#assign communicationHref><@ofbizUrl controlPath='/partymgr/control'>ViewCommunicationEvent?communicationEventId=${communication.communicationEventId}</@ofbizUrl></#assign>
    <#assign mergedNotifications = mergedNotifications + [{
      "notificationType": "communication",
      "notificationId": communication.communicationEventId!"",
      "title": communication.subject!communication.communicationEventId!"Communication Approval",
      "message": "Communication approval required",
      "href": communicationHref,
      "sortStamp": communicationStamp,
      "stampLabel": communicationStamp?string("dd/MM/yy, h:mm a")
    }]>
  </#list>
</#if>

<#assign mergedNotifications = mergedNotifications?sort_by("sortStamp")?reverse>
<#assign totalNotificationCount = mergedNotifications?size>
<#assign latestNotification = mergedNotifications?first!>

<div class="header-notification">
  <script>
    window.orderRequestNotificationContext = {
      userLoginId: "${(userLogin.userLoginId!'')?js_string}",
      partyId: "${(userLogin.partyId!'')?js_string}"
    };
  </script>
  <script src="<@ofbizContentUrl>/ordermgr/static/orderRequestNotifications.js</@ofbizContentUrl>" type="application/javascript"></script>
  <div class="notification-bell" onclick="toggleNotificationDropdown(event)">
    <svg class="appbar-btn-img" fill="none" stroke="currentColor" viewBox="0 0 24 24"
         xmlns="http://www.w3.org/2000/svg" width="32" height="50" stroke-width="1.5">
      <path stroke-linecap="round" stroke-linejoin="round"
            d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11
               a6.002 6.002 0 00-4-5.659V4a2 2 0 10-4 0v1.341
               C7.67 6.165 6 8.388 6 11v3.159
               c0 .538-.214 1.055-.595 1.436L4 17h5m6 0
               a3 3 0 11-6 0h6z" />
    </svg>
    <#if totalNotificationCount gt 0>
      <span id="notification-badge" class="notification-badge">${totalNotificationCount}</span>
    </#if>
  </div>

  <div id="notification-dropdown" class="notification-dropdown">
    <div class="notification-header">
      <strong>Notifications</strong>
      <span id="notification-total-count">${totalNotificationCount}</span>
    </div>

    <#if mergedNotifications?has_content>
      <ul id="notification-list">
        <#list mergedNotifications as notification>
          <li data-notification-type="${notification.notificationType}"<#if notification.notificationType == "request"> data-request-id="${notification.requestId!}"<#elseif notification.notificationType == "quote"> data-quote-id="${notification.quoteId!notification.notificationId!}"</#if>>
            <a href="${notification.href!}">
              <div class="notification-icon">
                <#if notification.notificationType == "order">
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M3 7l9-4 9 4-9 4-9-4zm0 4l9 4 9-4m-9 4v9"/>
                  </svg>
                <#elseif notification.notificationType == "communication">
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M3 8l7.89 4.26a2 2 0 002.22 0L21 8m-16 8h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2z"/>
                  </svg>
                <#else>
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M7 8h10M7 12h8M7 16h6M5 3h14a2 2 0 012 2v14l-4-2-4 2-4-2-4 2V5a2 2 0 012-2z"/>
                  </svg>
                </#if>
              </div>
              <div class="notification-info">
                <div class="notification-topline">
                  <span class="notification-chip notification-chip-${notification.notificationType}">${notification.notificationType?cap_first}</span>
                  <small class="notification-meta">${notification.stampLabel!}</small>
                </div>
                <strong>${notification.title!}</strong>
                <span>${notification.message!}</span>
              </div>
              <span class="notification-arrow">&rsaquo;</span>
            </a>
          </li>
        </#list>
      </ul>
    <#else>
      <span id="no-notifications" class="no-notifications">No pending notifications</span>
    </#if>
  </div>

  <div id="notification-toast" class="notification-toast">
    <#if latestNotification?has_content>
      ${latestNotification.title!} - ${latestNotification.message!}
    <#else>
      You have ${totalNotificationCount} pending notifications
    </#if>
  </div>
</div>

<style>
  .header-notification {
    position: relative;
    display: inline-flex;
    align-items: center;
  }

  .notification-bell {
    position: relative;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
  }

  .notification-bell.ring {
    animation: bellRing 0.6s ease;
  }

  @keyframes bellRing {
    0% { transform: rotate(0); }
    25% { transform: rotate(15deg); }
    50% { transform: rotate(-10deg); }
    75% { transform: rotate(8deg); }
    100% { transform: rotate(0); }
  }

  .notification-badge {
    position: absolute;
    top: -4px;
    right: -6px;
    min-width: 18px;
    height: 18px;
    padding: 0 5px;
    border-radius: 999px;
    background-color: #e02424;
    color: #fff;
    font-size: 11px;
    font-weight: 700;
    line-height: 18px;
    text-align: center;
    box-shadow: 0 0 6px rgba(0, 0, 0, 0.2);
  }

  .notification-dropdown {
    display: none;
    position: absolute;
    top: 54px;
    right: 0;
    width: 380px;
    background: #ffffff;
    border: 1px solid rgba(12, 45, 124, 0.12);
    border-radius: 14px;
    box-shadow: 0 18px 44px rgba(15, 23, 42, 0.28);
    z-index: 300;
    overflow: hidden;
  }

  .notification-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 14px 16px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.14);
    font-size: 14px;
    background: linear-gradient(135deg, #163a88 0%, #0b2150 100%);
    color: #ffffff;
  }

  .notification-header strong {
    color: #ffffff;
    font-size: 15px;
    font-weight: 700;
  }

  .notification-header span {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 28px;
    height: 28px;
    padding: 0 9px;
    border-radius: 999px;
    background: rgba(255, 255, 255, 0.18);
    color: #ffffff;
    font-size: 12px;
    font-weight: 700;
  }

  #notification-list {
    list-style: none;
    margin: 0;
    padding: 0;
    max-height: 380px;
    overflow-y: auto;
  }

  #notification-list li {
    border-bottom: 1px solid #e5edf8;
  }

  #notification-list li:last-child {
    border-bottom: 0;
  }

  #notification-list li a {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 15px 16px;
    color: #0f172a;
    text-decoration: none;
    transition: background 0.2s ease, transform 0.2s ease;
  }

  #notification-list li a:hover {
    background: linear-gradient(90deg, #eef4ff 0%, #f8fbff 100%);
    transform: translateX(1px);
  }

  .notification-icon {
    flex-shrink: 0;
    width: 36px;
    height: 36px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    color: #123b93;
    background: #edf4ff;
    border: 1px solid #d8e5fb;
    border-radius: 10px;
    margin-top: 1px;
  }

  .notification-info {
    display: flex;
    flex-direction: column;
    min-width: 0;
    line-height: 1.35;
    flex: 1;
  }

  .notification-topline {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    margin-bottom: 6px;
  }

  .notification-chip {
    display: inline-flex;
    align-items: center;
    padding: 2px 8px;
    border-radius: 999px;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 0.05em;
    text-transform: uppercase;
    border: 1px solid transparent;
  }

  .notification-chip-request {
    background: #dbeafe;
    color: #1e40af;
    border-color: #bfdbfe;
  }

  .notification-chip-notification {
    background: #e2e8f0;
    color: #334155;
    border-color: #cbd5e1;
  }

  .notification-chip-order {
    background: #dcfce7;
    color: #166534;
    border-color: #bbf7d0;
  }

  .notification-chip-quote {
    background: #ede9fe;
    color: #6d28d9;
    border-color: #ddd6fe;
  }

  .notification-chip-approval {
    background: #fee2e2;
    color: #b91c1c;
    border-color: #fecaca;
  }

  .notification-chip-communication {
    background: #fef3c7;
    color: #92400e;
    border-color: #fde68a;
  }

  .notification-info strong {
    font-size: 15px;
    font-weight: 700;
    color: #0f172a;
  }

  .notification-info span {
    font-size: 13px;
    color: #334155;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    -webkit-line-clamp: 2;
    overflow: hidden;
  }

  .notification-meta {
    font-size: 12px;
    font-weight: 600;
    color: #64748b;
    white-space: nowrap;
  }

  .notification-arrow {
    color: #64748b;
    font-size: 22px;
    line-height: 1;
    margin-top: 10px;
    font-weight: 700;
  }

  .no-notifications {
    display: block;
    padding: 24px;
    text-align: center;
    color: #64748b;
    font-style: italic;
  }

  .notification-toast {
    position: fixed;
    top: 88px;
    right: 24px;
    max-width: 360px;
    padding: 12px 16px;
    border-radius: 10px;
    background: #0c2d7c;
    color: #fff;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    opacity: 0;
    transform: translateY(-8px);
    pointer-events: none;
    transition: opacity 0.2s ease, transform 0.2s ease;
    z-index: 400;
  }

  .notification-toast.show {
    opacity: 1;
    transform: translateY(0);
  }

  @media (max-width: 767px) {
    .notification-dropdown {
      width: min(92vw, 380px);
      right: -8px;
    }

    .notification-toast {
      right: 12px;
      left: 12px;
      max-width: none;
    }
  }
</style>

<script>
  function toggleNotificationDropdown(event) {
    event.stopPropagation();
    const dropdown = document.getElementById("notification-dropdown");
    dropdown.style.display = dropdown.style.display === "block" ? "none" : "block";
  }

  document.addEventListener("click", function(event) {
    const dropdown = document.getElementById("notification-dropdown");
    const bell = document.querySelector(".notification-bell");
    if (!dropdown || !bell) {
      return;
    }
    if (!dropdown.contains(event.target) && !bell.contains(event.target)) {
      dropdown.style.display = "none";
    }
  });

  document.addEventListener("DOMContentLoaded", function() {
    const toast = document.getElementById("notification-toast");
    const totalCount = ${totalNotificationCount?c};
    const userKey = "ofbiz.pending.notifications:${userLogin.userLoginId!''}";
    if (!toast || totalCount <= 0) {
      return;
    }
    if (window.sessionStorage.getItem(userKey) === String(totalCount)) {
      return;
    }
    window.sessionStorage.setItem(userKey, String(totalCount));
    toast.classList.add("show");
    window.setTimeout(function() {
      toast.classList.remove("show");
    }, 3500);
  });
  (function (window, jQuery) {
    if (!window.WebSocket || !jQuery || window.orderRequestNotificationsInitialized) {
        return;
    }

    window.orderRequestNotificationsInitialized = true;

    var protocol = window.location.protocol === "https:" ? "wss://" : "ws://";
    var notificationContext = window.orderRequestNotificationContext || {};
    var queryParts = [];
    if (notificationContext.userLoginId) {
        queryParts.push("userLoginId=" + encodeURIComponent(notificationContext.userLoginId));
    }
    if (notificationContext.partyId) {
        queryParts.push("partyId=" + encodeURIComponent(notificationContext.partyId));
    }
    var socketUrl = protocol + window.location.host + "/ordermgr/ws/requestNotifications";
    if (queryParts.length) {
        socketUrl += "?" + queryParts.join("&");
    }
    var notificationSelector = ".order-request-push-notification";
    var autoCloseTimer = null;
    var audioContext = null;
    var audioUnlocked = false;

    function removeNotification() {
        if (autoCloseTimer) {
            window.clearTimeout(autoCloseTimer);
            autoCloseTimer = null;
        }
        jQuery(notificationSelector).remove();
    }

    function parsePayload(rawPayload) {
        if (typeof rawPayload !== "string" || !rawPayload.length) {
            return {
                title: "Notification",
                message: "An item was updated"
            };
        }

        try {
            var parsed = JSON.parse(rawPayload);
            if (parsed && typeof parsed === "object") {
                return parsed;
            }
        } catch (ignored) {
            return {
                title: "Notification",
                message: rawPayload
            };
        }

        return {
            title: "Notification",
            message: rawPayload
        };
    }

    function formatStamp(stamp) {
        if (!stamp) {
            return "Just now";
        }

        var normalized = String(stamp).replace(" ", "T");
        var parsedDate = new Date(normalized);
        if (window.isNaN(parsedDate.getTime())) {
            return "Just now";
        }

        return parsedDate.toLocaleString([], {
            day: "2-digit",
            month: "2-digit",
            year: "2-digit",
            hour: "numeric",
            minute: "2-digit"
        });
    }

    function ensureAudioContext() {
        if (!window.AudioContext && !window.webkitAudioContext) {
            return null;
        }
        if (!audioContext) {
            var AudioContextRef = window.AudioContext || window.webkitAudioContext;
            audioContext = new AudioContextRef();
        }
        return audioContext;
    }

    function unlockAudio() {
        var context = ensureAudioContext();
        if (!context || audioUnlocked) {
            return;
        }
        var resumeResult = context.resume ? context.resume() : null;
        if (resumeResult && typeof resumeResult.then === "function") {
            resumeResult.then(function () {
                audioUnlocked = context.state === "running";
            }).catch(function () {
                audioUnlocked = false;
            });
            return;
        }
        audioUnlocked = context.state === "running";
    }

    var notificationAudio = null;

  function initNotificationSound() {
      if (!notificationAudio) {
          notificationAudio = new Audio(
              "/ordermgr/static/sound/Notification.mp3"
          );
          notificationAudio.volume = 0.8; // adjust if needed
      }
  }

  function playNotificationSound() {
      try {
          initNotificationSound();
          notificationAudio.currentTime = 0; // restart sound
          notificationAudio.play().catch(function () {
              // autoplay blocked - ignore
          });
      } catch (e) {
          console.log("Sound error:", e);
      }
  }

    function ensureNotificationList() {
        var dropdown = document.getElementById("notification-dropdown");
        if (!dropdown) {
            return null;
        }

        var list = document.getElementById("notification-list");
        if (!list) {
            list = document.createElement("ul");
            list.id = "notification-list";
            dropdown.appendChild(list);
        }

        var noNotifications = document.getElementById("no-notifications");
        if (noNotifications) {
            noNotifications.remove();
        }
        return list;
    }

    function updateNotificationCount(delta) {
        var headerCount = document.getElementById("notification-total-count");
        var bell = document.querySelector(".notification-bell");
        if (!headerCount || !bell) {
            return;
        }

        var currentCount = parseInt(headerCount.textContent || "0", 10);
        if (window.isNaN(currentCount)) {
            currentCount = 0;
        }
        var nextCount = Math.max(currentCount + delta, 0);
        headerCount.textContent = String(nextCount);

        var badge = document.getElementById("notification-badge");
        if (nextCount <= 0) {
            if (badge) {
                badge.remove();
            }
            return;
        }

        if (!badge) {
            badge = document.createElement("span");
            badge.id = "notification-badge";
            badge.className = "notification-badge";
            bell.appendChild(badge);
        }
        badge.textContent = String(nextCount);
    }

    function getNotificationType(payload) {
        if (!payload || !payload.type) {
            return "notification";
        }
        if (payload.type === "quote" || payload.type === "request" || payload.type === "workorder") {
            return payload.type;
        }
        return "notification";
    }

    function getNotificationId(payload, notificationType) {
        if (!payload) {
            return "";
        }
        if (notificationType === "quote") {
            return payload.quoteId || payload.sourceId || "";
        }
        if (notificationType === "request") {
            return payload.custRequestId || payload.sourceId || "";
        }
        if (notificationType === "workorder") {
            return payload.workOrderId || payload.sourceId || "";
        }
        return payload.sourceId || payload.url || payload.title || "";
    }

    function getNotificationTitle(payload, notificationType) {
        if (payload && payload.title) {
            return payload.title;
        }
        if (notificationType === "quote") {
            return "Quote Notification";
        }
        if (notificationType === "request") {
            return "Request Notification";
        }
        if (notificationType === "workorder") {
            return "Work Order Notification";
        }
        return "Notification";
    }

    function getNotificationMessage(payload, notificationType) {
        if (payload && payload.message) {
            return payload.message;
        }
        if (notificationType === "quote") {
            return "Quote updated";
        }
        if (notificationType === "request") {
            return "Request updated";
        }
        if (notificationType === "workorder") {
            return "Work order updated";
        }
        return "An item was updated";
    }

    function getNotificationUrl(payload, notificationType) {
        if (payload && payload.url) {
            return payload.url;
        }
        if (notificationType === "quote") {
            return "/ordermgr/control/FindQuote";
        }
        if (notificationType === "request") {
            return "/ordermgr/control/FindRequest";
        }
        if (notificationType === "workorder") {
            return "/ordermgr/control/FindWorkOrder";
        }
        return "";
    }

    function getNotificationChipLabel(notificationType) {
        if (notificationType === "quote") {
            return "Quote";
        }
        if (notificationType === "request") {
            return "Request";
        }
        if (notificationType === "workorder") {
            return "Work Order";
        }
        return "Notice";
    }

    function getNotificationToastLabel(notificationType) {
        if (notificationType === "quote") {
            return "Quote Notification";
        }
        if (notificationType === "request") {
            return "Request Notification";
        }
        if (notificationType === "workorder") {
            return "Work Order Notification";
        }
        return "Notification";
    }

    function getNotificationActionLabel(notificationType) {
        if (notificationType === "quote") {
            return "Open quote";
        }
        if (notificationType === "request") {
            return "Open request";
        }
        if (notificationType === "workorder") {
            return "Open work order";
        }
        return "Open";
    }

    function findExistingItem(list, notificationType, entityId) {
        if (!list || !entityId) {
            return null;
        }

        var items = list.querySelectorAll('li[data-notification-type="' + notificationType + '"]');
        for (var i = 0; i < items.length; i++) {
            if (items[i].getAttribute("data-entity-id") === entityId) {
                return items[i];
            }
        }
        return null;
    }

    function buildNotificationListItem(payload) {
        var notificationType = getNotificationType(payload);
        var entityId = getNotificationId(payload, notificationType);
        var item = document.createElement("li");
        item.setAttribute("data-notification-type", notificationType);
        item.setAttribute("data-entity-id", entityId);

        var link = document.createElement("a");
        link.href = getNotificationUrl(payload, notificationType);

        var icon = document.createElement("div");
        icon.className = "notification-icon";
        if (notificationType === "quote") {
            icon.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M4 7.5A2.5 2.5 0 016.5 5h11A2.5 2.5 0 0120 7.5v9A2.5 2.5 0 0117.5 19h-11A2.5 2.5 0 014 16.5v-9zm3 1.5h10m-10 4h7m-7 4h5"/></svg>';
        } else if (notificationType === "workorder") {
            icon.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 3h6m-7 4h8a2 2 0 012 2v10a2 2 0 01-2 2H8a2 2 0 01-2-2V9a2 2 0 012-2zm1 4h4m-4 4h6"/></svg>';
        } else if (notificationType === "request") {
            icon.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M7 8h10M7 12h8M7 16h6M5 3h14a2 2 0 012 2v14l-4-2-4 2-4-2-4 2V5a2 2 0 012-2z"/></svg>';
        } else {
            icon.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M15 17h5l-1.4-1.4A2 2 0 0118 14.2V11a6 6 0 10-12 0v3.2c0 .5-.2 1-.6 1.4L4 17h5m6 0a3 3 0 11-6 0h6z"/></svg>';
        }

        var info = document.createElement("div");
        info.className = "notification-info";

        var topLine = document.createElement("div");
        topLine.className = "notification-topline";

        var chip = document.createElement("span");
        chip.className = "notification-chip notification-chip-" + notificationType;
        chip.textContent = getNotificationChipLabel(notificationType);

        var meta = document.createElement("small");
        meta.className = "notification-meta";
        meta.textContent = formatStamp(payload.updatedStamp);

        var strong = document.createElement("strong");
        strong.textContent = getNotificationTitle(payload, notificationType);

        var subText = document.createElement("span");
        subText.textContent = getNotificationMessage(payload, notificationType);

        var arrow = document.createElement("span");
        arrow.className = "notification-arrow";
        arrow.innerHTML = "&rsaquo;";

        topLine.appendChild(chip);
        topLine.appendChild(meta);
        info.appendChild(topLine);
        info.appendChild(strong);
        info.appendChild(subText);
        link.appendChild(icon);
        link.appendChild(info);
        link.appendChild(arrow);
        item.appendChild(link);
        return item;
    }

    function upsertNotification(payload) {
        var notificationType = getNotificationType(payload);
        var entityId = getNotificationId(payload, notificationType);
        if (!entityId) {
            return;
        }

        var list = ensureNotificationList();
        if (!list) {
            return;
        }

        var existingItem = findExistingItem(list, notificationType, entityId);
        var newItem = buildNotificationListItem(payload);
        if (existingItem) {
            list.replaceChild(newItem, existingItem);
            list.insertBefore(newItem, list.firstChild);
            return;
        }

        list.insertBefore(newItem, list.firstChild);
        updateNotificationCount(1);
    }

    function showNotification(payload) {
        var notificationType = getNotificationType(payload);
        removeNotification();

        var notification = jQuery("<div/>")
            .addClass("order-request-push-notification")
            .css({
                position: "fixed",
                top: "24px",
                right: "24px",
                width: "360px",
                maxWidth: "calc(100vw - 32px)",
                padding: "16px 18px 18px",
                background: "linear-gradient(180deg, #13357f 0%, #0f2758 100%)",
                color: "#ffffff",
                borderRadius: "14px",
                border: "1px solid rgba(255, 255, 255, 0.15)",
                boxShadow: "0 16px 36px rgba(2, 6, 23, 0.35)",
                zIndex: "9999",
                display: "none"
            });

        var chip = jQuery("<div/>")
            .text(getNotificationToastLabel(notificationType))
            .css({
                display: "inline-flex",
                alignItems: "center",
                padding: "3px 10px",
                borderRadius: "999px",
                background: "rgba(255, 255, 255, 0.14)",
                color: "#dbeafe",
                fontSize: "10px",
                fontWeight: "700",
                letterSpacing: "0.05em",
                textTransform: "uppercase",
                marginBottom: "10px"
            });

        var title = jQuery("<div/>")
            .text(getNotificationTitle(payload, notificationType))
            .css({
                fontSize: "16px",
                fontWeight: "700",
                marginBottom: "6px",
                paddingRight: "24px"
            });

        var closeButton = jQuery("<button/>")
            .attr("type", "button")
            .html("&times;")
            .css({
                position: "absolute",
                top: "8px",
                right: "10px",
                border: "0",
                background: "transparent",
                color: "#ffffff",
                fontSize: "22px",
                cursor: "pointer",
                lineHeight: "1"
            })
            .on("click", removeNotification);

        var body = jQuery("<div/>")
            .text(getNotificationMessage(payload, notificationType))
            .css({
                fontSize: "14px",
                lineHeight: "1.45",
                color: "rgba(255, 255, 255, 0.88)",
                paddingRight: "18px"
            });

        var footer = jQuery("<div/>")
            .css({
                display: "flex",
                alignItems: "center",
                justifyContent: "space-between",
                gap: "12px",
                marginTop: "12px",
                fontSize: "12px",
                color: "rgba(255, 255, 255, 0.7)"
            });

        var timeLabel = jQuery("<span/>").text(formatStamp(payload.updatedStamp));
        var actionLabel = jQuery("<span/>")
            .text(getNotificationActionLabel(notificationType))
            .css({
                color: "#bfdbfe",
                fontWeight: "600"
            });
        footer.append(timeLabel).append(actionLabel);

        notification.append(chip).append(title).append(closeButton).append(body).append(footer);
        if (getNotificationUrl(payload, notificationType)) {
            notification.css({
                cursor: "pointer"
            }).on("click", function (event) {
                if (event.target && event.target.tagName === "BUTTON") {
                    return;
                }
                window.location.href = getNotificationUrl(payload, notificationType);
            });
        }
        jQuery("body").append(notification);
        notification.fadeIn(150);
        playNotificationSound();
        var bell = document.querySelector(".notification-bell");
        if (bell) {
            bell.classList.add("ring");
            setTimeout(() => bell.classList.remove("ring"), 700);
        }
        autoCloseTimer = window.setTimeout(removeNotification, 6000);
    }

    function handleIncomingMessage(rawPayload) {
        var payload = parsePayload(rawPayload);
        upsertNotification(payload);
        showNotification(payload);
    }

    document.addEventListener("pointerdown", unlockAudio, true);
    document.addEventListener("keydown", unlockAudio, true);

    try {
        var socket = new window.WebSocket(socketUrl);
        socket.onmessage = function (event) {
            if (event && event.data) {
                handleIncomingMessage(event.data);
            }
        };
    } catch (ignored) {
        window.orderRequestNotificationsInitialized = false;
    }
}(window, window.jQuery));
</script>