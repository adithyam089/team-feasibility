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
    min-width: max-content; /* important: keeps columns intact for scroll */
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
</style>

<section class="card">
  <h2 class="card-title">Quote Item Details</h2>

  <div class="grid">
    <div class="form-group"><label>Product</label></div>
    <div class="form-group"><label>Quantity</label></div>
    <#list suppliers as sup>
      <div class="form-group"><label>${sup}</label></div>
    </#list> 
  </div>

  <input id="quoteId" type="hidden" value="${quote.quoteId}">

  <#list tableData as row>
  <div class="grid item-list">
    <div class="form-group">${row.productId}</div>
    <div class="form-group">${row.quantity}</div>

    <#list suppliers as sup>
      <#assign cell = row[sup]>
      <div class="form-group">
        <#if cell.frozen?? && cell.frozen>
          <!-- Already frozen → show in green -->
          <span style="color: green; font-weight: bold;">
            <@ofbizCurrency amount=cell.amount isoCode="INR"/> / ${cell.date}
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
                   <#if cell.amount?has_content>
                    <@ofbizCurrency amount=cell.amount isoCode="INR"/> / ${cell.date}
                   
                   </#if>
            
          </label>
        </#if>
      </div>
    </#list>
  </div>
</#list>
</section>

<button id="freezeBtn">Freeze</button>
