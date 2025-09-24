
 
   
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
          <div class="form-group "><label>Part Number</label><input  type="hidden" ></div>
          <div class="form-group "><label>Quantity</label><input  type="hidden" ></div>
          <div class="form-group"><label>Price</label><input  type="hidden"></div>
           <div class="form-group"><label>Discount(%)</label><input  type="hidden"></div>
           <div class="form-group"><label>Final Amount</label><input  type="hidden"></div>
        </div>
        <input id="quoteId" type="hidden" value="${quote.quoteId}">
        <#list Itemlist as item>
        <div class="grid item-list">
          <div class="form-group "><input  type="text"  value="${item.productId!""}" readonly></div>
          <div class="form-group "><input  type="text"  value="${item.quantity!""}"></div>
          <div class="form-group"><input  type="text" ></div>
          <div class="form-group"><input  type="text" ></div>
          <div class="form-group"><input  type="text" ></div>
        </div>
        </#list>
      </section>
      <div class="form-actions">
        <input class="btn btn-primary" id="quoteCompareBtn" type="submit"/>
      </div>
    </main>
   


