<div id="user-avatar">

  <!-- Notification Bell with Badge -->
  <div class="notification-bell" onclick="toggleNotification()">
    <svg class="appbar-btn-img" fill="none" stroke="currentColor" viewBox="0 0 24 24"
         xmlns="http://www.w3.org/2000/svg" width="32" height="50" stroke-width="1.5">
      <path stroke-linecap="round" stroke-linejoin="round"
            d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11
               a6.002 6.002 0 00-4-5.659V4a2 2 0 10-4 0v1.341
               C7.67 6.165 6 8.388 6 11v3.159
               c0 .538-.214 1.055-.595 1.436L4 17h5m6 0
               a3 3 0 11-6 0h6z" />
    </svg>

    <#if pendingOrderCount?? && pendingOrderCount gt 0>
      <span class="badge">${pendingOrderCount}</span>
    </#if>
  </div>

  <!-- Notification Dropdown -->
  <div id="notification" class="notification-dropdown">
    <#if (pendingOrders?? && pendingOrders?size gt 0) || (pendingQuote?? && pendingQuote?size gt 0)>
      <ul id="order-list">
        
        <!-- Orders -->
        <#if pendingOrders?? && pendingOrders?size gt 0>
          <#list pendingOrders as order>
            <li>
              <a href="<@ofbizUrl controlPath='/ordermgr/control'>orderview?orderId=${order.orderId}</@ofbizUrl>">
                <div class="order-icon">
                  <!-- Box icon -->
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M3 7l9-4 9 4-9 4-9-4zm0 4l9 4 9-4m-9 4v9"/>
                  </svg>
                </div>
                <div class="order-info">
                  <strong>Order - ${order.orderId}</strong>
                  <span class="order-text">Approval required</span>
                </div>
              </a>
            </li>
          </#list>
        </#if>

        <!-- Quotes -->
        <#if pendingQuote?? && pendingQuote?size gt 0>
          <#list pendingQuote as quote>
            <li>
              <a href="<@ofbizUrl controlPath='/ordermgr/control'>ViewQuote?quoteId=${quote.quoteId}</@ofbizUrl>">
                <div class="order-icon">
                  <!-- Chat icon -->
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" width="22" height="22">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M7 8h10M7 12h6m-9 8l-2-2V6a2 2 0 012-2h14a2 2 0 012 2v12a2 2 0 01-2 2H7z"/>
                  </svg>
                </div>
                <div class="order-info">
                  <strong>Quote - ${quote.quoteId}</strong>
                  <span class="order-text">Approval required</span>
                </div>
              </a>
            </li>
          </#list>
        </#if>

        <!-- Approval -->
      <#if pendingApproval?? && pendingApproval?size gt 0>
        <#list pendingApproval as approval>
          <li>
          <#if (approval.docType == "Risk")>
                    <a href="<@ofbizUrl controlPath='/AuditReport/control'>viewriskManagement?printdoc=done&docId=${approval.docId}</@ofbizUrl>">
          <#elseif approval.docType == "plan">
            <a href="<@ofbizUrl controlPath='/AuditReport/control'>ViewAuditPlan?docId=${approval.docId}</@ofbizUrl>">
          <#elseif approval.docType == "schedule">
            <a href="<@ofbizUrl controlPath='/AuditReport/control'>ViewAuditSchedule?docId=${approval.docId}</@ofbizUrl>">
          <#elseif approval.docType == "obs">
            <a href="<@ofbizUrl controlPath='/AuditReport/control'>ViewAuditObservation?printDoc=done&docId=${approval.docId}</@ofbizUrl>">
          </#if>

              <div class="order-icon">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none"
                    viewBox="0 0 24 24" stroke="currentColor"
                    width="22" height="22">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                        d="M7 8h10M7 12h6m-9 8l-2-2V6
                          a2 2 0 012-2h14a2 2 0 012 2
                          v12a2 2 0 01-2 2H7z"/>
                </svg>
              </div>

              <div class="order-info">
              <#if approval.docId??>
                <strong>Document ${approval.docId}</strong> Request for Approve
              </#if>
                
              </div>
            </a>
          </li>
        </#list>
      </#if>

      </ul>
    <#else>
      <span class="no-orders">No pending approvals</span>
    </#if>
  </div>

</div>

<style>
  /* Notification Bell */
  .notification-bell {
    position: relative;
    display: inline-block;
    cursor: pointer;
  }

  .badge {
    position: absolute;
    top: -6px;
    right: -6px;
    background-color: #e02424;
    color: white;
    font-size: 12px;
    font-weight: bold;
    padding: 4px 7px;
    border-radius: 50%;
    box-shadow: 0 0 6px rgba(0,0,0,0.25);
  }

  /* Dropdown */
  .notification-dropdown {
    display: none;
    position: absolute;
    top: 55px;
    right: 0;
    width: 340px;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 10px 35px rgba(0,0,0,0.25);
    font-family: 'Arial', sans-serif;
    z-index: 200;
    overflow: hidden;
    animation: fadeIn 0.2s ease-in-out;
  }

  #order-list {
    list-style: none;
    padding: 0;
    margin: 0;
    max-height: 320px;
    overflow-y: auto;
  }

  /* Custom scrollbar */
  #order-list::-webkit-scrollbar {
    width: 6px;
  }
  #order-list::-webkit-scrollbar-thumb {
    background-color: rgba(0,0,0,0.2);
    border-radius: 3px;
  }

  /* Each notification item */
  #order-list li {
    border-bottom: 1px solid #f2f2f2;
  }

  #order-list li a {
    display: flex;
    align-items: center;
    padding: 14px 16px;
    text-decoration: none;
    color: #222;
    transition: background 0.2s ease, box-shadow 0.2s ease;
  }

  #order-list li a:hover {
    background: #f9f9f9;
    box-shadow: inset 3px 0 #007bff;
  }

  .order-icon {
    flex-shrink: 0;
    width: 28px;
    height: 28px;
    margin-right: 12px;
    color: #007bff;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .order-info {
    display: flex;
    flex-direction: column;
    line-height: 1.3;
  }

  .order-info strong {
    font-size: 14px;
    color: #111;
  }

  .order-text {
    font-size: 12px;
    color: #666;
  }

  .no-orders {
    display: block;
    padding: 24px;
    text-align: center;
    color: #999;
    font-style: italic;
  }

  /* Fade-in animation */
  @keyframes fadeIn {
    from {opacity: 0; transform: translateY(-5px);}
    to {opacity: 1; transform: translateY(0);}
  }
</style>

<script>
  function toggleNotification() {
    const dropdown = document.getElementById("notification");
    dropdown.style.display = dropdown.style.display === "block" ? "none" : "block";
  }

  document.addEventListener("click", function(event) {
    const dropdown = document.getElementById("notification");
    const bell = document.querySelector(".notification-bell");
    if (!dropdown.contains(event.target) && !bell.contains(event.target)) {
      dropdown.style.display = "none";
    }
  });
</script>
