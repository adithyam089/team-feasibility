<!-- <a href="javascript:void(0);" onclick="openTracePopup();" class="trace-link">View Trace</a> -->

<style>
  /* Container to ensure proper alignment */
  .trace-container {
      text-align: right; /* Aligns button to the right */
      margin-bottom: 10px; /* Optional spacing */
  }

  .trace-link {
      display: inline-flex;        
      align-items: center;         /* Vertically center */
      padding: 6px 12px;
      background-color: lightgrey;  /* Button color */
      color: black;
      text-decoration: none;
      border-radius: 4px;
      font-size: 14px;
      cursor: pointer;
      transition: background-color 0.3s;
  }

  .trace-link:hover {
      border: 2px solid #ffffff; 
      background-color: #0c2d7c;; 
      color: white;              
  }

/* ===== OVERLAY ===== */
#traceOverlay {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5);
  z-index: 9998;
}

/* ===== POPUP CONTAINER ===== */
#tracePopup {
  display: none;
  position: fixed;
  top: 19%;
  left: 50%;
  transform: translateX(-50%);
  width: 90%;
  max-width: 1200px;
  max-height: 90vh;        /* Limit popup height to viewport */
  overflow-y: auto;        /* Enable vertical scrolling */
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.3);
  padding: 25px;
  z-index: 9999;
  font-family: Arial, sans-serif;
  animation: popupFade 0.3s ease;
  border: 2px solid #0c2d7c;
}

@keyframes popupFade {
  from { opacity: 0; transform: translate(-50%, -20%); }
  to { opacity: 1; transform: translate(-50%, 0); }
}

/* ===== HEADING ===== */
#tracePopup h3 {
  margin-bottom: 20px;
  color: #0c2d7c;
  font-weight: 600;
}

/* ===== HORIZONTAL STEPS CONTAINER ===== */
.steps {
  display: flex;
  gap: 20px;
  overflow-x: auto;
  scroll-behavior: smooth;
}

.steps::-webkit-scrollbar {
  height: 8px;
}
.steps::-webkit-scrollbar-thumb {
  background-color: #ccc;
  border-radius: 10px;
}

/* ===== CARD (each step) ===== */
.step-card {
  background: #fff;
  border: 2px solid #0c2d7c;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  padding: 12px;
  min-width: 200px;
  max-height: 18rem;
  position: relative;
  cursor: pointer;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  margin-right: 5px;
}

.step-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 20px rgba(0,0,0,0.2);
  background: #f4fdf6;
}

.step-card.active {
  border-color: #4CAF50;
  background: #e9f9ee;
}

/* ===== CONTENT INSIDE STEP ===== */
.step-card .title {
  font-weight: bold;
  font-size: 16px;
  color: #0c2d7c;
  margin-bottom: 5px;
}

.step-card .sub-item {
  border-top: 1px solid #e6e6e6;
  padding-top: 6px;
  margin-top: 6px;
}

.step-card .sub-item span {
  display: block;
  font-size: 13px;
  color: #444;
}

.quotes-container {
  display: flex;               /* Makes items horizontal */
  gap: 20px;                   /* Space between cards */
  flex-wrap: wrap;             /* Wrap to next line if needed */
  margin: 10px 0;
}

.pdf-link {
  margin-top: 5px;
}
.pdf-btn {
  color: #007bff;
  font-size: 13px;
  text-decoration: none;
}
.pdf-btn:hover {
  text-decoration: underline;
}

/* ===== ARROWS BETWEEN CARDS ===== */
.arrow {
  width: 10px;
  height: 10px;
  border-right: 2px solid #0c2d7c;
  border-bottom: 2px solid #0c2d7c;
  transform: rotate(-45deg);
  align-self: center;
  margin: 0 -5px;
  flex-shrink: 0;
  transition: transform 0.3s ease;
}

.arrow.flipped {
  transform: rotate(135deg);
}

/* ===== CLOSE BUTTON ===== */
.close-btn {
  text-align: center;
  margin-top: 25px;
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



<!-- ===== POPUP ===== -->
<div id="traceOverlay"></div>
<div id="tracePopup">
  <h3>Document Trace</h3>
  <div class="steps">
    <#if traceResult.requirement?has_content>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Requirement</div>
        <div class="sub-item">
          <#if traceResult.requirement.requirementId??>
            <span>${traceResult.requirement.requirementId}</span>
          </#if>
          <#if traceResult.requirement.requirementStartDate??>
            <span>${traceResult.requirement.requirementStartDate?string("dd/MM/yyyy")}</span>
          </#if>
          <#if traceResult.requirement.statusDesc??>
            <span>${traceResult.requirement.statusDesc}</span>
          </#if>
        </div>
          <a href="<@ofbizUrl>EditRequirement?requirementId=${traceResult.requirement.requirementId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>
      </div>
    </#if>
    <!-- REQUEST -->
    <#if traceResult.custRequest??>
    <div class="arrow"></div>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Request</div>
        <div class="sub-item">
          <#if traceResult.custRequest.custRequestId??>
            <span>${traceResult.custRequest.custRequestId}</span>
          </#if>
          <#if traceResult.custRequest.custRequestDate??>
            <span>${traceResult.custRequest.custRequestDate?string("dd/MM/yyyy")}</span>
          </#if>
          <#if traceResult.custRequest.statusDesc??>
            <span>${traceResult.custRequest.statusDesc}</span>
          </#if>
        </div>
          <a href="<@ofbizUrl>ViewRequest?custRequestId=${traceResult.custRequest.custRequestId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>
      </div>
    </#if>

    <!-- QUOTES -->
    <#if traceResult.quotes?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list traceResult.quotes as quote>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Quotes</div>
          <div class="sub-item">
            <#if quote.quoteId??>
              <span>${quote.quoteId}</span>
            </#if>
            <#if quote.issueDate??>
              <span>${quote.issueDate?string("dd/MM/yyyy")}</span>
            </#if>
            <#if quote.statusDesc??>
              <span>${quote.statusDesc}</span>
            </#if>
             <#if quote.correspondingPoId??>
              <span>${quote.correspondingPoId}</span>
            </#if> 
             <#if traceResult.orders.correspondingPoId??>
              <span>${traceResult.orders.correspondingPoId}</span>
            </#if>                      
          </div>
          <a href="<@ofbizUrl>ViewQuote?quoteId=${quote.quoteId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>
      </div>
       </#list>
      </div>
    </#if>

    <!-- WORK ORDERS -->
    <#if traceResult.workOrders?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list traceResult.workOrders as workorder>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Work Orders</div>
          <div class="sub-item">
            <#if workorder.workOrderId??>
              <span>${workorder.workOrderId}</span>
            </#if>
            <#if workorder.workOrderDate??>
              <span>${workorder.workOrderDate?string("dd/MM/yyyy")}</span>
            </#if>
            <#if workorder.statusDesc??>
              <span>${workorder.statusDesc}</span>
            </#if>
          </div>
          <a href="<@ofbizUrl>ViewWorkOrder?workOrderId=${workorder.workOrderId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>          
      </div>
        </#list>
          </div>
    </#if>
    <#if bo?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list bo as production>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">BOM</div>
          <div class="sub-item">
            <#if production.bomId??>
              <span>${production.bomId}</span>
            </#if>
            <#if production.productId??>
              <span>${production.productId}</span>
            </#if>
          </div>
          <a href="<@ofbizUrl controlPath="/manufacturing/control">runBomSimulation?lookupFlag=Y&amp;productId=${production.productId}&amp;quantity=${production.quantity}&amp;bomType=MANUF_COMPONENT&amp;type=0&amp;facilityId=${production.facilityId}&amp;workOrderNumber=${production.workorderNumber}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>          
      </div>
        </#list>
          </div>
    </#if>
    <#if requ?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list requ as production>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Manufacturing Requirement</div>
          <div class="sub-item">
            <#if production.requirementId??>
              <span>${production.requirementId}</span>
            </#if>
            <#if production.requirementTypeId??>
              <span>${production.requirementTypeId}</span>
            </#if>
            <#if production.requiredByDate??>
              <span>${production.requiredByDate}</span>
            </#if>
          </div>
          <a href="<@ofbizUrl >EditRequirement?requirementId=${production.requirementId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>          
      </div>
        </#list>
          </div>
    </#if>
    <#if traceResult.production?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list traceResult.production as production>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Production</div>
          <div class="sub-item">
            <#if production.workEffortId??>
              <span>${production.workEffortId}</span>
            </#if>
            <#if production.createDate??>
              <span>${production.createDate?string("dd/MM/yyyy")}</span>
            </#if>
          </div>
          <a href="<@ofbizUrl controlPath="/manufacturing/control">ShowProductionRun?productionRunId=${production.workEffortId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>          
      </div>
        </#list>
          </div>
    </#if>
    <!-- ORDERS -->
    <#if traceResult.orders?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list traceResult.orders as orderdetail>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Orders</div>
          <div class="sub-item">
            <#if orderdetail.orderId??>
              <span>${orderdetail.orderId}</span>
            </#if>
            <#if orderdetail.orderDate??>
              <span>${orderdetail.orderDate?string("dd/MM/yyyy")}</span>
            </#if>
            <#if orderdetail.statusDesc??>
              <span>${orderdetail.statusDesc}</span>
            </#if>
          </div>
          <a href="<@ofbizUrl controlPath="/ordermgr/control">orderview?orderId=${orderdetail.orderId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>            
     </div>
        </#list>
                      </div>
    </#if>
    <#if traceResult.orders?has_content>
        <#list traceResult.orders as orderdetail>
        <#if (orderdetail.statusId?? && orderdetail.statusId == "ORDER_APPROVED") && (orderdetail.orderType?? && orderdetail.orderType == "SALES_ORDER")>
      <div class="arrow"></div>
      <div class="quotes-container">
        <div class="step-card" onclick="selectStep(this)">
         <div class="title">Pick Sheet</div>
          <div class="pdf-link">
            <a href="javascript:document.PrintOrderPickSheet_${orderdetail.orderId}.submit()"
               class="pdf-btn">
              ${orderdetail.orderId}(PDF)
            </a>
            <form name="PrintOrderPickSheet_${orderdetail.orderId}"
                  method="post"
                  action="<@ofbizUrl>orderPickSheet.pdf</@ofbizUrl>"
                  target="_BLANK"
                  style="display:none;">
              <input type="hidden" name="facilityId" value="${storeFacilityId!}"/>
              <input type="hidden" name="orderId" value="${orderdetail.orderId!}"/>
              <input type="hidden" name="maxNumberOfOrdersToPrint" value="1"/>
            </form>
          </div>
        </div>
        </div>
        </#if>
        </#list>
    </#if>

    <!-- SHIPMENTS -->
    <#if traceResult.shipments?has_content>
      <div class="arrow"></div>
      <div class="quotes-container">
        <#list traceResult.shipments as shipmentdetail>
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Shipments</div>
          <div class="sub-item">
            <#if shipmentdetail.shipmentId??>
              <span>${shipmentdetail.shipmentId}</span>
            </#if>
            <#if shipmentdetail.estimatedReadyDate??>
              <span>${shipmentdetail.estimatedReadyDate?string("dd/MM/yyyy")}</span>
            </#if>
            <#if shipmentdetail.statusId??>
              <span>${shipmentdetail.statusId}</span>
            </#if>
          </div>
          <a href="<@ofbizUrl>ViewShipment?shipmentId=${shipmentdetail.shipmentId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              Open this
          </a>           
          </div>
        </#list>
      </div>

    <#list traceResult.shipments as shipmentdetail>
    <#if (shipmentdetail.shipmentTypeId?? && shipmentdetail.shipmentTypeId == "SALES_SHIPMENT")>    
    <div class="arrow"></div>
  <div class="quotes-container">
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Packing Slip</div>
        <!-- ✅ Add Packing Slip PDF link here -->
        <#if shipmentdetail.shipmentId??>
          <div class="pdf-link">
            <a href="<@ofbizUrl>PackingSlip.pdf?shipmentId=${shipmentdetail.shipmentId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              ${shipmentdetail.shipmentId}(PDF)
            </a>
          </div>
        </#if>
      </div>
  </div>
  
    </#if>  
    </#list>


    <#list traceResult.shipments as shipmentdetail>
    <#if (shipmentdetail.shipmentTypeId?? && shipmentdetail.shipmentTypeId == "SALES_SHIPMENT")> 
    <div class="arrow"></div>
  <div class="quotes-container">
      <div class="step-card" onclick="selectStep(this)">
        <div class="title">Delivery Challan</div>
        <!-- ✅ Add Packing Slip PDF link here -->
        <#if shipmentdetail.shipmentId??>
          <div class="pdf-link">
            <a href="<@ofbizUrl>ShipmentManifest.pdf?shipmentId=${shipmentdetail.shipmentId}</@ofbizUrl>"
               target="_BLANK"
               class="pdf-btn">
              ${shipmentdetail.shipmentId}(PDF)
            </a>
          </div>
        </#if>
      </div>
  </div>
    </#if>
    </#list>

</#if>
<#--  invoice  -->
    <#if traceResult.invoice?has_content>
        <div class="arrow"></div>
        <div class="quotes-container">
          <#list traceResult.invoice as orderdetail>
        <div class="step-card" onclick="selectStep(this)">
          <div class="title">Invoice</div>
            <div class="sub-item">
              <#if orderdetail.invoiceId??>
                <span>${orderdetail.invoiceId}</span>
              </#if>
              <#if orderdetail.invoiceDate??>
                <span>${orderdetail.invoiceDate?string("dd/MM/yyyy")}</span>
              </#if>
              <#if orderdetail.statusDesc??>
                <span>${orderdetail.statusDesc}</span>
              </#if>
            </div>
            <a href="<@ofbizUrl controlPath="/accounting/control">invoiceOverview?invoiceId=${orderdetail.invoiceId}</@ofbizUrl>"
                target="_BLANK"
                class="pdf-btn">
                Open this
            </a>            
        </div>
          </#list>
        </div>
    </#if>
    <#--  payment  -->
     <#if traceResult.payment?has_content>
        <div class="arrow"></div>
        <div class="quotes-container">
          <#list traceResult.payment as orderdetail>
        <div class="step-card" onclick="selectStep(this)">
          <div class="title">Payment</div>
            <div class="sub-item">
              <#if orderdetail.paymentId??>
                <span>${orderdetail.paymentId}</span>
              </#if>
              <#if orderdetail.invoiceDate??>
                <span>${orderdetail.paymentDate?string("dd/MM/yyyy")}</span>
              </#if>
              <#if orderdetail.statusDesc??>
                <span>${orderdetail.statusDesc}</span>
              </#if>
            </div>
            <a href="<@ofbizUrl controlPath="/accounting/control">paymentOverview?paymentId=${orderdetail.paymentId}</@ofbizUrl>"
                target="_BLANK"
                class="pdf-btn">
                Open this
            </a>
            <a href="<@ofbizUrl controlPath="/accounting/control">PrintPaymentReceipt?paymentId=${orderdetail.paymentId}</@ofbizUrl>"
                target="_BLANK"
                class="pdf-btn">
                View PDF
            </a>        
        </div>
          </#list>
        </div>
    </#if>

  </div>



  <div class="close-btn">
    <button onclick="closeTracePopup()">Close</button>
  </div>
</div>

<script>
document.querySelectorAll('a.buttonchange.new').forEach(function (el) {
        el.addEventListener("click", function (e) {
            e.preventDefault();   // stop page refresh
            openTracePopup();     // call function
        });
    });
function openTracePopup() {
  document.getElementById('traceOverlay').style.display = 'block';
  document.getElementById('tracePopup').style.display = 'block';
}
function closeTracePopup() {
  document.getElementById('traceOverlay').style.display = 'none';
  document.getElementById('tracePopup').style.display = 'none';
}

/* === Selection and Arrow Flip === */
function selectStep(el) {
  const allSteps = document.querySelectorAll('.step-card');
  const arrows = document.querySelectorAll('.arrow');
  allSteps.forEach(s => s.classList.remove('active'));
  arrows.forEach(a => a.classList.remove('flipped'));
  el.classList.add('active');
  const index = Array.from(allSteps).indexOf(el);
  if (index > 0 && arrows[index - 1]) {
    arrows[index - 1].classList.add('flipped');
  }
}
</script>
