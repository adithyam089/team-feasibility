
 
   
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


