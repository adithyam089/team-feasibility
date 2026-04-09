<style>
.form-wrapper {
  max-width: 1200px;
  margin: auto;
  padding: 20px;
  font-family: "Segoe UI", Tahoma, sans-serif;
}

/* Card */
.card {
  background: #ffffff;
  border-radius: 14px;
  padding: 22px;
  margin-bottom: 20px;
  box-shadow: 0 6px 18px rgba(0,0,0,0.08);
  border: 1px solid #e6ecf5;
}

.card-title {
  font-size: 18px;
  font-weight: 600;
  color: #0c2d7c;
  margin-bottom: 18px;
}

/* Top Form Grid */
.grid {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 16px;
}

/* Form */
.form-group {
  display: flex;
  flex-direction: column;
}

.form-group label {
  font-size: 13px;
  font-weight: 500;
  margin-bottom: 6px;
  color: #444;
}

/* Inputs */
input, select {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #dcdfe6;
  font-size: 14px;
  transition: 0.2s;
}

input:focus, select:focus {
  border-color: #0c2d7c;
  box-shadow: 0 0 0 2px rgba(12,45,124,0.1);
  outline: none;
}

/* Checkbox */
#sameDeliveryCheck {
  transform: scale(1.2);
  margin-right: 8px;
  cursor: pointer;
}

.form-group label input[type="checkbox"] {
  margin-right: 8px;
}

/* ITEM TABLE STYLE */
.item-list {
  display: grid;
  gap: 12px;
  padding: 12px;
  margin-top: 10px;
  border-radius: 10px;
  background: #f8fbff;
  border: 1px solid #e3ebf6;
  align-items: center;
}

/* When NO delivery column */
.item-list.no-delivery {
  grid-template-columns: repeat(5, 1fr);
}

/* When delivery column present */
.item-list.with-delivery {
  grid-template-columns: repeat(6, 1fr);
}

/* Header Row */
.card .grid:first-child {
  background: #eef3ff;
  padding: 10px;
  border-radius: 8px;
  font-weight: 600;
  color: #0c2d7c;
}

/* Final Amount Highlight */
.final-amount {
  background: #eef3ff;
  font-weight: 600;
  color: #0c2d7c;
}

/* Button */
.form-actions {
  text-align: right;
  margin-top: 20px;
}

.btn-primary {
  background: linear-gradient(135deg, #0c2d7c, #1a4fd1);
  color: white;
  padding: 10px 22px;
  border: none;
  border-radius: 10px;
  font-size: 14px;
  cursor: pointer;
  transition: 0.3s;
}

.btn-primary:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(0,0,0,0.15);
}
</style>
 
   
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
          <div class="form-group"  id="singleDeliveryWrapper"><label  style="margin-bottom:0.7rem;">Expected Delivery Date</label><input type="date"  id="deliveryDate"></div>
          <div class="form-group" style="margin-top:10px;">
            <label>
              <input type="checkbox" id="sameDeliveryCheck" checked>
              Same Expected Delivery Date for all items
            </label>
          </div>
        </div>
      </section>

      <!-- Section: Failure Analysis -->
      <section class="card">
  <h2 class="card-title">Quote Item Details</h2>
  <div class="grid ">
    <div class="form-group"><label>Part Number</label><input type="hidden"></div>
    <div class="form-group"><label>Quantity</label><input type="hidden"></div>
    <div class="form-group"><label>Price</label><input type="hidden"></div>
    <div class="form-group"><label>Discount(%)</label><input type="hidden"></div>
    <div class="form-group item-delivery" style="display:none;"><label>Expexted Delivery Date(%)</label><input type="hidden"></div>
    <div class="form-group"><label>Final Amount</label><input type="hidden"></div>
  </div>

  <input id="quoteId" type="hidden" value="${quote.quoteId}">

  <#list Itemlist as item>
  <div class="grid item-list no-delivery">
   <#assign product = item.getRelatedOne("Product", false)>
    <div class="form-group"><input type="text" value="${product.productId!""}" readonly> ${product.internalName!""}</div>
    <div class="form-group"><input type="text" style="width:5" value="${item.quantity!""}" class="quantity"></div>
    <div class="form-group"><input type="text" class="price"></div>
    <div class="form-group"><input type="text" class="discount"></div>
    <div class="form-group item-delivery" style="display:none;">
      <input type="date" class="item-delivery-date">
    </div>
    <div class="form-group"><input type="text" class="final-amount" readonly></div>
   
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
document.getElementById("sameDeliveryCheck").addEventListener("change", function () {

    const isChecked = this.checked;
    const singleWrapper = document.getElementById("singleDeliveryWrapper");
    const itemDates = document.querySelectorAll(".item-delivery");
    const rows = document.querySelectorAll(".item-list");
    if (isChecked) {
        singleWrapper.style.display = "block";
        itemDates.forEach(el => el.style.display = "none");
         rows.forEach(row => {
            row.classList.remove("with-delivery");
            row.classList.add("no-delivery");
        });

    } else {
        singleWrapper.style.display = "none";
        itemDates.forEach(el => el.style.display = "block");
         rows.forEach(row => {
            row.classList.remove("no-delivery");
            row.classList.add("with-delivery");
        });
    }
});
</script>


