<style>
.tax-card {
    background: #ffffff;
    padding: 20px;
    border-radius: 10px;
    max-width: 900px;
    margin: 30px auto;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.tax-title {
    font-size: 20px;
    font-weight: 600;
    margin-bottom: 15px;
}

.tax-table {
    width: 100%;
    border-collapse: collapse;
}

.tax-table th {
    text-align: left;
    font-weight: 600;
    padding: 10px;
    border-bottom: 1px solid #e0e0e0;
}

.tax-table td {
    padding: 12px 10px;
}

.tax-table input,
.tax-table select {
    width: 100%;
    padding: 8px 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

.tax-actions {
    margin-top: 25px;
    text-align: left;
}

.btn-primary {
    background: #0b2a7f;
    color: #fff;
    padding: 10px 22px;
    border-radius: 22px;
    border: none;
    font-size: 14px;
    cursor: pointer;
}

.btn-primary:hover {
    background: #081f5c;
}
</style>

<#if cart?? && cart.size() gt 0>
<form method="post" action="<@ofbizUrl>finalizeOrder</@ofbizUrl>">
    <input type="hidden" name="finalizeMode" value="taxEntry"/>

    <div class="tax-card">
        <div class="tax-title">Tax Details</div>

        <table class="tax-table">
            <tr>
                <th>Product</th>
                <th>Quantity</th>
                <th>Discount %</th>
                <th>GST Type</th>
                <th>GST %</th>
                
            </tr>
            <#assign idx=0/>
            <#list cart.items() as item>
                
                <tr>
                    <td>${item.getProductId()}</td>
                    <td>${item.getQuantity()}</td>
<td>
                        <input type="number"
                               name="discountPercent_${idx}"
                               value="${item.getAttribute('DISCOUNT_PERCENT')!''}"
                               placeholder="e.g. 30"
                               min="0" max="100" step="0.01"/>
                    </td>
                    <td>
                        <select name="gstType_${idx}">
                            <option value="IGST">IGST</option>
                            <option value="GST">CGST + SGST</option>
                        </select>
                    </td>

                    <td>
                        <input type="number"
                               name="gstPercent_${idx}"
                               placeholder="e.g. 18"
                               min="0" max="100" step="0.01"/>
                    </td>
                     
                </tr>
                <#assign idx=idx+1>
            </#list>
        </table>

        <div class="tax-actions">
            <button type="submit" class="btn-primary">
                Continue
            </button>
        </div>
    </div>
</form>
</#if>
