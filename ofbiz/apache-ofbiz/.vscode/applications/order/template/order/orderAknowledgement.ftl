<#-- Styled Order Form FTL -->
<style>
   

    form {
        max-width: 900px;
        margin: auto;
        background: #fff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h3 {
        background-color: #007BFF;
        color: #fff;
        padding: 10px 15px;
        border-radius: 5px;
        margin-top: 0;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    th, td {
        padding: 10px;
        text-align: left;
        border: 1px solid #ddd;
    }

    th {
        background-color: #f2f2f2;
        font-weight: bold;
    }

    tr:hover {
        background-color: #f1f1f1;
    }

    input[type="text"], textarea {
        width: 100%;
        padding: 7px 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
        transition: border 0.2s;
    }

    input[type="text"]:focus, textarea:focus {
        border-color: #007BFF;
        outline: none;
    }

    textarea {
        resize: vertical;
        min-height: 60px;
    }

    input[type="submit"] {
        background-color: #28a745;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 7px;
        cursor: pointer;
        font-size: 16px;
        transition: background-color 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }

    /* Optional: Make table headers sticky on scroll */
    thead th {
        position: sticky;
        top: 0;
        background: #f2f2f2;
        z-index: 2;
    }
</style>
<a href="<@ofbizUrl>orderview?orderId=${orderId}</@ofbizUrl>" class="buttontext">Back</a> 

<form id="test" method="post" action="<@ofbizUrl>storeAcknowledgement?done=Itiswork</@ofbizUrl>">
<#if formheaderDetails?has_content>
    <table>
        <tr>
            <td>Customer PO Number</td>
            <td><input type="text" name="ponumber" value="${formheaderDetails.ponumber!""}"/></td>
           
        </tr>
        <tr>
            <th>Quotataion NO</th>
            <td><input type="text" name="quotationnumber" value="${formheaderDetails.quotationnumber!""}"/></td>
        </tr>
    </table>
<#else>
 <table>
        <tr>
            <td>Customer PO Number</td>
            <td><input type="text" name="ponumber" value="${orderItemQuote.correspondingPoId!""}"/></td>
           
        </tr>
        <tr>
            <th>Quotataion NO</th>
            <td><input type="text" name="quotationnumber" value="${orderItemQuote.quoteId!""}"/></td>
        </tr>
    </table>
</#if>
    <h3>Order Details</h3>
<#if formheaderDetails?has_content>
    <table>
        <tr>
            <th>Field</th>
            <th>Our Quote</th>
            <th>Your Order</th>
            <th>Remarks</th>
        </tr>
        <tr>
            <td>Taxes</td>
            <td><input type="text" name="taxesQuote" value="${formheaderDetails.taxesQuote!""}"/></td>
            <td><input type="text" name="taxesOrder" value="${formheaderDetails.taxesOrder!""}"/></td>
            <td><input type="text" name="taxesRemarks" value="${formheaderDetails.taxesRemarks!""}"/></td>
        </tr>
        <tr>
            <td>Payment Terms</td>
            <td><input type="text" name="paymentQuote" value="${formheaderDetails.paymentQuote!""}"/></td>
            <td><input type="text" name="paymentOrder" value="${formheaderDetails.paymentOrder!""}"/></td>
            <td><input type="text" name="paymentRemarks" value="${formheaderDetails.paymentRemarks!""}"/></td>
        </tr>
        <tr>
            <td>Mode Of Despatch</td>
            <td><input type="text" name="despatchQuote" value="${formheaderDetails.despatchQuote!""}"/></td>
            <td><input type="text" name="despatchOrder" value="${formheaderDetails.despatchOrder!""}"/></td>
            <td><input type="text" name="despatchRemarks" value="${formheaderDetails.despatchRemarks!""}"/></td>
        </tr>
        <tr>
            <td>Freight</td>
            <td><input type="text" name="freightQuote" value="${formheaderDetails.freightQuote!""}"/></td>
            <td><input type="text" name="freightOrder" value="${formheaderDetails.freightOrder!""}"/></td>
            <td><input type="text" name="freightRemarks" value="${formheaderDetails.freightRemarks!""}"/></td>
        </tr>
        <tr>
            <td>Notes</td>
            <td colspan="3"><textarea name="orderNotes" >${formheaderDetails.orderNotes!""}</textarea></td>
        </tr>
    </table>
    <#else>
    <table>
        <tr>
            <th>Field</th>
            <th>Our Quote</th>
            <th>Your Order</th>
            <th>Remarks</th>
        </tr>
        <tr>
            <td>Taxes</td>
            <td><input type="text" name="taxesQuote" value="Output"/></td>
            <td><input type="text" name="taxesOrder" value="IGST @ 18%"/></td>
            <td><input type="text" name="taxesRemarks"/></td>
        </tr>
        <tr>
            <td>Payment Terms</td>
            <td><input type="text" name="paymentQuote" value="IN 30 DAYS"/></td>
            <td><input type="text" name="paymentOrder" value="IN 30 DAYS"/></td>
            <td><input type="text" name="paymentRemarks"/></td>
        </tr>
        <tr>
            <td>Mode Of Despatch</td>
            <td><input type="text" name="despatchQuote"/></td>
            <td><input type="text" name="despatchOrder"/></td>
            <td><input type="text" name="despatchRemarks"/></td>
        </tr>
        <tr>
            <td>Freight</td>
            <td><input type="text" name="freightQuote"/></td>
            <td><input type="text" name="freightOrder"/></td>
            <td><input type="text" name="freightRemarks"/></td>
        </tr>
        <tr>
            <td>Notes</td>
            <td colspan="3"><textarea name="orderNotes"></textarea></td>
        </tr>
    </table>
</#if>

<h3>Item Details</h3>
<#if orderItems?has_content>
<#list orderItems as item>
        <#if item.productId??>
            <#assign product = item.getRelatedOne("Product", false)>
        </#if>  
        <#assign quoteItemAmount = item.unitPrice?default(0) * item.quantity?default(0)>
    <table class="itemTable" border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>Field</th>
                <th>Our Quote</th>
                <th>Your Quote</th>
                <th>Remarks</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Item Description</td>
                <td><input type="text" value="${(product.internalName)!} [${item.productId!}]"/></td>
                <td><input type="text" value=""/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Price</td>
                <td><input type="text" value="${quoteItemAmount!""}"/></td>
                <td><input type="text" value=""/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Quantity</td>
                <td><input type="text" value="${item.quantity!""}"/></td>
                <td><input type="text" value=""/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Delivery Date</td>
                <td><input type="text" value="${item.estimatedDeliveryDate!""}"/></td>
                <td><input type="text" value=""/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Notes</td>
                <td colspan="3"><input type="text" value=""/></td>
            </tr>
        </tbody>
    </table>
</#list>
<#elseif formItem?has_content>
<#list formItem as data>
    <table class="itemTable" border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>Field</th>
                <th>Our Quote</th>
                <th>Your Quote</th>
                <th>Remarks</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Item Description</td>
                <td><input type="text" value="${data.itemDescQuote!""}"/></td>
                <td><input type="text" value="${data.itemDescOrder!""}"/></td>
                <td><input type="text" value="${data.itemPriceQuote!""}"/></td>
            </tr>
            <tr>
                <td>Price</td>
                <td><input type="text" value="${data.itemPriceQuote!""}"/></td>
                <td><input type="text" value="${data.itemPriceOrder!""}"/></td>
                <td><input type="text" value="${data.itemPriceRemarks!""}"/></td>
            </tr>
            <tr>
                <td>Quantity</td>
                <td><input type="text" value="${data.itemQtyQuote!""}"/></td>
                <td><input type="text" value="${data.itemQtyOrder!""}"/></td>
                <td><input type="text" value="${data.itemQtyRemarks!""}"/></td>
            </tr>
            <tr>
                <td>Delivery Date</td>
                <td><input type="text" value="${data.itemDeliveryQuote!""}"/></td>
                <td><input type="text" value="${data.itemDeliveryOrder!""}"/></td>
                <td><input type="text" value="${data.itemDeliveryRemarks!""}"/></td>
            </tr>
            <tr>
                <td>Notes</td>
                <td colspan="3"><input type="text" value="${data.itemNotes!""}"/></td>
            </tr>
        </tbody>
    </table>
</#list>
<#else>
<table class="itemTable" border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>Field</th>
                <th>Our Quote</th>
                <th>Your Quote</th>
                <th>Remarks</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Item Description</td>
                <td><input type="text" value="DIAPHRAGM - MTL:VITON"/></td>
                <td><input type="text" value="DIAPHRAGM - MTL:VITON"/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Price</td>
                <td><input type="text" value="375"/></td>
                <td><input type="text" value="412"/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Quantity</td>
                <td><input type="text" value="8"/></td>
                <td><input type="text" value="5"/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Delivery Date</td>
                <td><input type="text" value="31/7/2025"/></td>
                <td><input type="text" value="31/7/2025"/></td>
                <td><input type="text" value=""/></td>
            </tr>
            <tr>
                <td>Notes</td>
                <td colspan="3"><input type="text" value=""/></td>
            </tr>
        </tbody>
    </table>
</#if>
    </table>

    <input type="hidden" name="allItems" id="allItems"/>
    <input type="hidden" name="orderId" value=${orderId}/>

   <#if formheaderDetails?has_content>
    
   <#else>
        <button type="submit">Submit</button>
   </#if>
   


</form>
<script>
document.getElementById("test").addEventListener("submit", function(event){
   

    const tables = document.querySelectorAll("table.itemTable");
    const allItems = []; // Array to store each table's combined object

    tables.forEach((table, tableIndex) => {
        const combined = {
            poItemNo: tableIndex + 1,
            itemDescQuote: "",
            itemDescOrder: "",
            itemDescRemarks: "",
            itemPriceQuote: "",
            itemPriceOrder: "",
            itemPriceRemarks: "",
            itemQtyQuote: "",
            itemQtyOrder: "",
            itemQtyRemarks: "",
            itemDeliveryQuote: "",
            itemDeliveryOrder: "",
            itemDeliveryRemarks: "",
            itemNotes: ""
        };

        const rows = table.querySelectorAll("tbody tr");
        rows.forEach(row => {
            const fieldName = row.cells[0].innerText.trim();
            const inputs = row.querySelectorAll("input");
            const value0 = inputs[0]?.value || "";
            const value1 = inputs[1]?.value || "";
            const value2 = inputs[2]?.value || "";

            switch(fieldName){
                case "Item Description":
                    combined.itemDescQuote += (combined.itemDescQuote ? "," : "") + value0;
                    combined.itemDescOrder += (combined.itemDescOrder ? "," : "") + value1;
                    combined.itemDescRemarks += (combined.itemDescRemarks ? "," : "") + value2;
                    break;
                case "Price":
                    combined.itemPriceQuote += (combined.itemPriceQuote ? "," : "") + value0;
                    combined.itemPriceOrder += (combined.itemPriceOrder ? "," : "") + value1;
                    combined.itemPriceRemarks += (combined.itemPriceRemarks ? "," : "") + value2;
                    break;
                case "Quantity":
                    combined.itemQtyQuote += (combined.itemQtyQuote ? "," : "") + value0;
                    combined.itemQtyOrder += (combined.itemQtyOrder ? "," : "") + value1;
                    combined.itemQtyRemarks += (combined.itemQtyRemarks ? "," : "") + value2;
                    break;
                case "Delivery Date":
                    combined.itemDeliveryQuote += (combined.itemDeliveryQuote ? "," : "") + value0;
                    combined.itemDeliveryOrder += (combined.itemDeliveryOrder ? "," : "") + value1;
                    combined.itemDeliveryRemarks += (combined.itemDeliveryRemarks ? "," : "") + value2;
                    break;
                case "Notes":
                    combined.itemNotes += (combined.itemNotes ? "," : "") + value0;
                    break;
            }
        });

        allItems.push(combined); // Add each table's object to array
    });

    document.getElementById("allItems").value = JSON.stringify(allItems);
    console.log(allItems); // For debugging
    
 // Submit the form
});

</script>