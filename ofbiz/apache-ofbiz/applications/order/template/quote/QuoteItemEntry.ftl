
 
   
      <main class="form-wrapper">
      <!-- Section: Complaint Details -->
      <section class="card">
        <h2 class="card-title">Quotation Details</h2>
        <div class="grid">
          <div class="form-group"><label style="margin-bottom:0.7rem;">Supplier</label> <select name="supplierId" id="supplierId">
                <option value="">-- Select Supplier --</option>
                <#list supplierList as supplier>
                    <option value="${supplier.partyId}">${supplier.partyId}</option>
                </#list>
            </select></div>
          <div class="form-group"><label  style="margin-bottom:0.7rem;">Quotation no</label><input type="text"  id="quotationNo"></div>
          <div class="form-group"><label  style="margin-bottom:0.7rem;">Quotation Date</label><input type="date"  id="quotationDate"></div>
          <div class="form-group"><label  style="margin-bottom:0.7rem;">Expected Delivery Date</label><input type="date"  id="deliveryDate"></div>
        </div>
      </section>

      <!-- Section: Failure Analysis -->
      <section class="card">
  <h2 class="card-title">Quote Item Details</h2>
  <div class="grid">
    <div class="form-group"><label>Part Number</label><input type="hidden"></div>
    <div class="form-group"><label>Quantity</label><input type="hidden"></div>
    <div class="form-group"><label>Price</label><input type="hidden"></div>
    <div class="form-group"><label>Discount(%)</label><input type="hidden"></div>
    <div class="form-group"><label>Final Amount</label><input type="hidden"></div>
  </div>

  <input id="quoteId" type="hidden" value="${quote.quoteId}">

  <#list Itemlist as item>
  <div class="grid item-list">
    <div class="form-group"><input type="text" value="${item.productId!""}" readonly></div>
    <div class="form-group"><input type="text" value="${item.quantity!""}" class="quantity"></div>
    <div class="form-group"><input type="text" class="price"></div>
    <div class="form-group"><input type="text" class="discount"></div>
    <div class="form-group"><input type="text" class="final-amount" readonly></div>
    <div>
        <button onclick="showPriceHistory('${item.productId}')">
          Price History
        </button>
    </div>
  </div>
  </#list>
</section>

<div class="form-actions">
  <input class="btn btn-primary" id="quoteCompareBtn" type="submit"/>
</div>


    </main>
   <script>
document.addEventListener("input", function (e) {
  if (e.target.classList.contains("price") || e.target.classList.contains("discount") || e.target.classList.contains("quantity")) {
    const row = e.target.closest(".item-list");

    const price = parseFloat(row.querySelector(".price")?.value) || 0;
    const discount = parseFloat(row.querySelector(".discount")?.value) || 0;

  
    const finalAmount = price - (price * discount / 100);

    row.querySelector(".final-amount").value = finalAmount.toFixed(2);
  }
});
</script>


<div id="priceModal" class="modern-modal">
    <div class="modal-box">

        <div class="modal-header">
            <h3>Price History</h3>
            <span class="close-icon" onclick="closePriceModal()">X</span>
        </div>

        <!-- FILTER -->
       <div class="filter-bar">
           <select id="partyFilter" onchange="applyFilter()">
    <option value="">All Suppliers</option>
</select>

            <button onclick="clearFilter()">Clear</button>
        </div>

        <!-- TABLE -->
        <div class="table-container">
            <table class="modal-table">
                <thead>
                    <tr>
                        <th>Suppliers</th>
                        <th>Order</th>
                        <th>Date</th>
                        <th>Qty</th>
                        <th>Rate</th>
                        <th>Discount</th>
                        <th>Final</th>
                    </tr>
                </thead>
                <tbody id="priceHistoryBody"></tbody>
            </table>
        </div>

        <div class="modal-footer">
            <button class="btn-close" onclick="closePriceModal()">Close</button>
        </div>

    </div>
</div>

<style>
.basic-table {
    background: white;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}
#priceModal {
    z-index: 9999;
}
#priceModal table th {
    background: #0c2d7c;
    color: white;
}


.basic-table tr:hover {
    background: #eef3ff;
    
}

/* Overlay */
#priceModal {
    display: none;
    position: fixed;
    inset: 0; /* full screen */
    background: rgba(0,0,0,0.5);

    justify-content: center;
    align-items: center;

    z-index: 9999;
}


/* Modal Box */
.modal-box {
    width: 65%;
    max-width: 900px;
    background: #ffffff;
    border-radius: 14px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    animation: slideFade 0.3s ease;
    overflow: hidden;
}

/* Header */
.modal-header {
    background: linear-gradient(135deg, #1a3c8b, #4a6cf7);
    color: white;
    padding: 14px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.modal-header h3 {
    margin: 0;
    font-size: 18px;
}

.close-icon {
    font-size: 22px;
    cursor: pointer;
    transition: 0.2s;
}

.close-icon:hover {
    transform: scale(1.2);
}

/* Table Container */
.table-container {
    max-height: 350px;
    overflow-y: auto;
}

/* Table */
.modal-table {
    width: 100%;
    border-collapse: collapse;
}

.modal-table th {
    background: #f1f4fb;
    padding: 10px;
    font-size: 13px;
    text-align: left;
    color: #333;
    position: sticky;
    top: 0;
}

.modal-table td {
    padding: 10px;
    font-size: 13px;
    border-bottom: 1px solid #eee;
}

/* Hover */
.modal-table tbody tr:hover {
    background: #f5f8ff;
}

/* Footer */
.modal-footer {
    padding: 12px;
    text-align: right;
}

/* Button */
.btn-close {
    background: #d32f2f;
    color: white;
    border: none;
    padding: 8px 16px;
    border-radius: 6px;
    cursor: pointer;
}

.btn-close:hover {
    background: #b71c1c;
}

/* Animation */
@keyframes slideFade {
    from {
        opacity: 0;
        transform: translateY(-20px) scale(0.95);
    }
    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}</style>
