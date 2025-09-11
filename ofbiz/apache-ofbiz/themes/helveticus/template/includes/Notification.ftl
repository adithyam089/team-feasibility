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
    <#if pendingOrders?? && pendingOrders?size gt 0>
      <ul id="order-list">
        <#list pendingOrders as order>
          <li>
            <a href="<@ofbizUrl controlPath='/ordermgr/control'>orderview?orderId=${order.orderId}</@ofbizUrl>">
              
              <div class="order-info">
                <strong>Order - ${order.orderId}</strong>
                <span class="order-text">Approval required</span>
              </div>
            </a>
          </li>
        </#list>
        <#list pendingQuote as quote>
          <li>
            <a href="<@ofbizUrl controlPath='/ordermgr/control'>ViewQuote?quoteId=${quote.quoteId}</@ofbizUrl>">
              
              <div class="order-info">
                <strong>Quote - ${quote.quoteId}</strong>
                <span class="order-text">Approval required</span>
              </div>
            </a>
          </li>
        </#list>
      </ul>
      <button id="toggleBtn" onclick="toggleOrders()">Show More</button>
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
    box-shadow: 0 0 5px rgba(0,0,0,0.3);
  }

  /* Dropdown */
  .notification-dropdown {
    display: none;
    position: absolute;
    top: 50px;
    right: 0;
    width: 320px;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    font-family: 'Arial', sans-serif;
    z-index: 100;
    overflow: hidden;
    transition: all 0.3s ease;
  }

  #order-list {
    list-style: none;
    padding: 0;
    margin: 0;
    max-height: 180px;
    overflow-y: auto;
    transition: max-height 0.4s ease;
  }

  #order-list::-webkit-scrollbar {
    width: 6px;
  }
  #order-list::-webkit-scrollbar-thumb {
    background-color: rgba(0,123,255,0.6);
    border-radius: 3px;
  }

  #order-list li {
    border-bottom: 1px solid #f0f0f0;
  }

  #order-list li a {
    display: flex;
    align-items: center;
    padding: 12px 15px;
    text-decoration: none;
    color: #333;
    transition: background 0.2s, transform 0.2s;
  }

  #order-list li a:hover {
    background: linear-gradient(90deg, #f0f8ff, #e6f2ff);
    transform: translateX(2px);
  }

  .order-icon {
    font-size: 20px;
    margin-right: 10px;
  }

  .order-info {
    display: flex;
    flex-direction: column;
  }

  .order-text {
    font-size: 12px;
    color: #666;
  }

  #toggleBtn {
    width: 100%;
    background: #f7f9fc;
    border: none;
    cursor: pointer;
    padding: 10px 0;
    font-size: 14px;
    font-weight: bold;
    color: #007bff;
    transition: background 0.2s;
  }

  #toggleBtn:hover {
    background: #e6f2ff;
  }

  .no-orders {
    display: block;
    padding: 20px;
    text-align: center;
    color: #888;
    font-style: italic;
  }
</style>

<script>
  function toggleNotification() {
    const dropdown = document.getElementById("notification");
    dropdown.style.display = dropdown.style.display === "block" ? "none" : "block";
  }

  function toggleOrders() {
    const list = document.getElementById("order-list");
    const btn = document.getElementById("toggleBtn");

    if (list.style.maxHeight === "400px") {
      list.style.maxHeight = "180px";
      btn.textContent = "Show More";
    } else {
      list.style.maxHeight = "400px";
      btn.textContent = "Show Less";
    }
  }

  document.addEventListener("click", function(event) {
    const dropdown = document.getElementById("notification");
    const bell = document.querySelector(".notification-bell");
    if (!dropdown.contains(event.target) && !bell.contains(event.target)) {
      dropdown.style.display = "none";
    }
  });
  
</script>
