<div class="table-container">
<table class="basic-table hover-bar" style="width:100%; border-collapse: collapse;">
    
    <thead>
        <tr>
            <th>S.No</th>
            <th>Part No</th>
            <th>Part Name</th>
            <th>Quantity</th>
            <th>Estimated Delivery Date</th>
            <th>Lead Time (Days)</th>
            <th>Request</th>
            <th>Unit Price</th>
            <th>Edit</th>
            <th>Remove</th>
        </tr>
    </thead>

    <tbody>
    <#if quoteItems?has_content>
        <#list quoteItems as item>
            <tr>
                
                <!-- S.No -->
                <td>${item_index + 1}</td>
                 <#assign product = item.getRelatedOne("Product", false)>
                <td>
                    ${product.productId!""}
                </td>
                <!-- Quantity -->
                <td>${product.internalName!""}</td>
                <td>${item.quantity!""}</td>

                <!-- Estimated Delivery Date -->
                <td>
                    <#if item.estimatedDeliveryDate??>
                        ${item.estimatedDeliveryDate?string("yyyy-MM-dd")}
                    </#if>
                </td>

                <!-- Lead Time -->
                <td>${item.leadTimeDays!""}</td>

                <!-- Cust Request Link -->
                <td><#if item.custRequestId?has_content>
                    <a href="requestitem?custRequestId=${item.custRequestId}&custRequestItemSeqId=${item.custRequestItemSeqId}">
                        ${item.custRequestId!""}-${item.custRequestItemSeqId!""}
                    </a>
                    </#if>
                </td>

                <!-- Product -->
                

                <!-- Unit Price -->
                <td>
                    <#if item.quoteUnitPrice??>
                        ${item.quoteUnitPrice}
                    </#if>
                </td>
                
                <!-- Edit -->
                <td>
                    <a href="EditQuoteItem?quoteId=${item.quoteId}&quoteItemSeqId=${item.quoteItemSeqId}">
                        Edit
                    </a>
                </td>

                <!-- Delete -->
                <td>
                    <a href="removeQuoteItem?quoteId=${item.quoteId}&quoteItemSeqId=${item.quoteItemSeqId}"
                       onclick="return confirm('Are you sure?')">
                        Remove
                    </a>
                </td>
                <td>
                    <button onclick="showPriceHistory('${item.productId}', '${quote.partyId!""}')">
                        Price History
                    </button>
                </td>

            </tr>
        </#list>
    <#else>
        <tr>
            <td colspan="10" style="text-align:center;">No Records Found</td>
        </tr>
    </#if>
    </tbody>

</table>
</div>
</div> 
<div id="priceModal" class="modern-modal">
    <div class="modal-box">

        <div class="modal-header">
            <h3>Price History</h3>
            <span class="close-icon" onclick="closePriceModal()">X</span>
        </div>

        <!-- FILTER -->
       <div class="filter-bar">
           <select id="partyFilter" onchange="applyFilter()">
    <option value="">All Customers</option>
</select>

            <button onclick="clearFilter()">Clear</button>
        </div>

        <!-- TABLE -->
        <div class="table-container">
            <table class="modal-table">
                <thead>
                    <tr>
                        <th>Customer</th>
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
