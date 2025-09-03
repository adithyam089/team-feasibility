
<div id="user-avatar" onclick="showHideUserPref()">

  <!-- Notification Bell with Badge -->
  <div style="position: relative; display: inline-block; cursor: pointer;">
    <svg class="appbar-btn-img" fill="none" stroke="currentColor" viewBox="0 0 24 24"
         xmlns="http://www.w3.org/2000/svg" width="32" height="50" stroke-width="1.5">
      <path stroke-linecap="round" stroke-linejoin="round"
            d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11
               a6.002 6.002 0 00-4-5.659V4a2 2 0 10-4 0v1.341
               C7.67 6.165 6 8.388 6 11v3.159
               c0 .538-.214 1.055-.595 1.436L4 17h5m6 0
               a3 3 0 11-6 0h6z" />
    </svg>

    <!-- Dynamic Badge (red circle with order count) -->
    <#if pendingOrderCount?? && pendingOrderCount gt 0>
      <span style="
        position: absolute;
        top: -2px;
        right: -2px;
        background-color: #e02424;
        color: white;
        font-size: 12px;
        font-weight: bold;
        padding: 3px 6px;
        border-radius: 50%;
        line-height: 1;
      ">
        ${pendingOrderCount}
      </span>
    </#if>
  </div>

  <!-- Dropdown with Order List -->
  <div id="user-details" style="display:none;">
    <#if pendingOrders?? && pendingOrders?size gt 0>
      <#list pendingOrders as order>
        <a href="<@ofbizUrl>orderview?orderId=${order.orderId}</@ofbizUrl>">
          Approval required for Order #${order.orderId}
        </a>
      </#list>
    <#else>
      <span>No pending approvals</span>
    </#if>
  </div>

</div>