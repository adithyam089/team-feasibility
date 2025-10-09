
<a href="javascript:void(0);" onclick="openTracePopup();" class="trace-link">View Trace</a>
<style>
/* ===== BACKDROP OVERLAY ===== */
#traceOverlay {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5); /* semi-transparent black */
  z-index: 9998;
}

/* ===== POPUP CARD ===== */
#tracePopup {
  display: none;
  position: fixed;
  top: 20%;
  left: 50%;
  transform: translateX(-50%);
  width: 80%;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.3);
  padding: 20px;
  z-index: 9999;
  font-family: Arial, sans-serif;
  animation: popupFade 0.3s ease;
}

/* Popup fade-in animation */
@keyframes popupFade {
  from { opacity: 0; transform: translate(-50%, -30%); }
  to { opacity: 1; transform: translate(-50%, 0); }
}

/* Title */
#tracePopup h3 {
  text-align: center;
  margin-bottom: 20px;
  color: #333;
}

/* Horizontal step container */
.steps {
  display: flex;
  align-items: center;
  justify-content: flex-start;
  list-style: none;
  padding: 0;
  gap: 20px; /* space between cards */
  overflow-x: auto;
}

/* Each card step */
.steps li {
  background: #fff;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  padding: 20px;
  min-width: 120px;
  text-align: center;
  position: relative;
  cursor: pointer;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

/* Step ID */
.steps li span.id {
  display: block;
  font-weight: bold;
  margin-bottom: 5px;
  font-size: 16px;
  color: #333;
}

/* Step status */
.steps li span.status {
  display: block;
  font-size: 14px;
  color: #777;
}

/* Hover effect for cards */
.steps li:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 20px rgba(0,0,0,0.2);
  background: #f4fdf6;
}

/* Arrow using CSS */
.steps li:not(:last-child)::after {
  content: "";
  position: absolute;
  right: -15px;
  top: 50%;
  transform: translateY(-50%);
  border-top: 10px solid transparent;
  border-bottom: 10px solid transparent;
  border-left: 15px solid #999;
  transition: border-left-color 0.3s ease, transform 0.3s ease;
}

/* Arrow hover effect */
.steps li:hover::after {
  color: #4CAF50;
  transform: translateY(-50%) scale(1.2);
}

/* Close button */
.close-btn {
  text-align: right;
  margin-top: 20px;
}

.close-btn button {
  padding: 8px 15px;
  border: none;
  background: #e74c3c;
  color: #fff;
  border-radius: 5px;
  cursor: pointer;
  transition: background 0.3s ease;
}

.close-btn button:hover {
  background: #c0392b;
}
</style>

<!-- ===== OVERLAY ===== -->
<div id="traceOverlay"></div>

<div id="tracePopup">
  <h3 style="text-align:left">Document Trace</h3>
  <ul class="steps">
    <li>
      <span class="status">Request</span>    
      <span class="id">
      <#if custRequestId??>
           ${custRequestId}
      <#else>
         RequestId is not available in this context</p>
      </#if>
      </span>
      <span class="date">
      <#if custRequestDate??>
           ${custRequestDate?string("dd/MM/yyyy")}
      <#else>
         RequestId is not available in this context</p>
      </#if>
      </span>
      <span class="status">
      <#if statusDescription??>
           ${statusDescription}
      <#else>
         RequestId is not available in this context</p>
      </#if>
      </span>            
    </li>
    <#if linkedQuotes?has_content>
    <#list linkedQuotes as quote>    
    <li>
      <span class="status">Quote</span>
      <span class="id">
      <#if quote.quoteId??>
           ${quote.quoteId}
      </#if>
      </span>
      <span class="date">
      <#if quote.issueDate??>
           ${(quote.issueDate)?string("dd/MM/yyyy")}
      </#if>
      </span> 
      <span class="status">
      <#if quote.statusDescription??>
           ${quote.statusDescription}
      </#if>
      </span>
    </li>
       </#list>
       </#if>
    <#if workOrders?has_content>
    <#list workOrders as workorder>    
    <li>
      <span class="status">Work Order</span>
      <span class="id">
      <#if workorder.workOrderId??>
           ${workorder.workOrderId}
      </#if>
      </span>
      <span class="date">
      <#if workorder.workOrderDate??>
           ${(workorder.workOrderDate)?string("dd/MM/yyyy")}
      </#if>
      </span> 
      <span class="status">
      <#if workorder.statusDescription??>
           ${workorder.statusDescription}
      </#if>
      </span>
    </li>
       </#list>
       </#if>
    <#if orderDetails?has_content>
    <#list orderDetails as orderdetail>    
    <li>
      <span class="status">${orderdetail.orderTypeDesc}</span>
      <span class="id">
      <#if orderdetail.orderId??>
           ${orderdetail.orderId}
      </#if>
      </span>
      <span class="date">
      <#if orderdetail.orderDate??>
           ${(orderdetail.orderDate)?string("dd/MM/yyyy")}
      </#if>
      </span> 
      <span class="status">
      <#if orderdetail.statusDescription??>
           ${orderdetail.statusDescription}
      </#if>
      </span>
    </li>
       </#list>
       </#if>             
    <li>
      <span class="id">ORD3001</span>
      <span class="status">Order</span>
    </li>
    <li>
      <span class="id">SHP4001</span>
      <span class="status">Shipment</span>
    </li>
  </ul>
  <div class="close-btn">
    <button onclick="closeTracePopup()">Close</button>
  </div>
</div>


<script>
function openTracePopup() {
  document.getElementById('traceOverlay').style.display = 'block';
  document.getElementById('tracePopup').style.display = 'block';
}
function closeTracePopup() {
  document.getElementById('traceOverlay').style.display = 'none';
  document.getElementById('tracePopup').style.display = 'none';
}
</script>
