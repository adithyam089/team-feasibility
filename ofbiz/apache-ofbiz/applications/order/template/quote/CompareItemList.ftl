<style>
  .card {
    background: #fff;
    border-radius: 10px;
    padding: 16px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    margin-bottom: 20px;
    max-width: 100%;
    overflow-x: auto; /* enable horizontal scroll if needed */
  }

  .card-title {
    font-size: 1.2rem;
    margin-bottom: 12px;
    font-weight: 600;
  }

  .grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
    gap: 10px;
    min-width: max-content;
  }

  .item-list {
    border-top: 1px solid #ddd;
    padding: 8px 0;
  }

  .form-group {
    display: flex;
    flex-direction: column;
    font-size: 1.2rem;
  }

  .form-group label {
    font-weight: bold;
    margin-bottom: 4px;
  }

  .form-group input[type="radio"] {
    margin-right: 6px;
  }

  #freezeBtn {
    margin-top: 15px;
    padding: 8px 16px;
    background: #007bff;
    border: none;
    color: #fff;
    border-radius: 6px;
    cursor: pointer;
  }

  #freezeBtn:hover {
    background: #0056b3;
  }

  .lowest-price {
    color: blue;
    font-weight: bold;
  }

  .lowest-cell {
    color: green;
    font-weight: bold;
  }
</style>

<section class="card">
  <h2 class="card-title">Quote Item Details</h2>

  <div class="grid">
    <div class="form-group"><label>Product</label></div>
    <div class="form-group"><label>Quantity</label></div>
    <#list suppliers as sup>
      <div class="form-group"><label>${sup}</label></div>
    </#list>
    <div class="form-group"><label>Lowest Price</label></div>
      <div class="form-group"><label>Price History</label></div>
  </div>

  <input id="quoteId" type="hidden" value="${quote.quoteId}">

  <#list tableData as row>
    <div class="grid item-list" data-productid="${row.productId}">
      <div class="form-group">${row.productId}</div>
      <div class="form-group">${row.quantity}</div>

      <#list suppliers as sup>
        <#assign cell = row[sup]>
        <#-- Determine if this supplier has the lowest price -->
        <#assign isLowest = (cell.amount?? && row.lowestPrice?? && cell.amount == row.lowestPrice)>

        <div class="form-group <#if isLowest>lowest-cell</#if>">
          <#if cell.frozen?? && cell.frozen>
            <!-- Already frozen → show in green -->
            <span style="color: green; font-weight: bold;">
              <@ofbizCurrency amount=cell.amount isoCode="INR"/>
              <#if cell.discount?? && cell.discount != 0>
                (discount: <@ofbizCurrency amount=cell.discount isoCode="INR"/>)
              </#if>
              / ${cell.date}
            </span>
          <#else>
            <!-- Not frozen → show radio -->
            <label>
              <input type="radio" 
                     class="price-radio"
                     name="priceOption_${row.productId}" 
                     value="${cell.compItemId}" 
                     data-productid="${row.productId}"
                     data-compitemid="${cell.compItemId}" />
              <#if cell.amount??>
                <@ofbizCurrency amount=cell.amount isoCode="INR"/>
                <#if cell.discount?? && cell.discount != 0>
                  (discount: <@ofbizCurrency amount=cell.discount isoCode="INR"/>)
                </#if>
                / ${cell.date}
              </#if>
            </label>
          </#if>
        </div>
      </#list>

      <!-- Lowest price column -->
      <div class="form-group lowest-price">
        <#if row.lowestPrice??>
          <@ofbizCurrency amount=row.lowestPrice isoCode="INR"/>
        <#else>
          N/A
        </#if>
      </div>
       <div>
        <button onclick="showPriceHistory('${row.productId}')">
          Price History
        </button>
    </div>
    </div>
  </#list>
</section>

<button id="freezeBtn">Freeze</button>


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
