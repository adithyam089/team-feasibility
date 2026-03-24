<form method="post" action="loadCartFromQuote">

    <!-- Hidden Fields -->
    <input type="hidden" name="quoteId" value="${parameters.quoteId}" />

    <!-- Supplier Selection -->
    <div>
        <label><b>Select Supplier</b></label><br/>

        <#list supplierList as supplier>
            <div>
                <input type="radio" name="partyId" value="${supplier}" required />
                ${supplier}
            </div>
        </#list>
    </div>

    <br/>

    <!-- Submit Button -->
    <div>
        <button type="submit">Create Purchase Order</button>
    </div>

</form>