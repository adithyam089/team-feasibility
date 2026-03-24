<style>


    .wrapper {
        max-width: 1100px;
        margin: 30px auto;
    }

    .title {
        font-size: 22px;
        font-weight: 600;
        margin-bottom: 20px;
        color: #2c3e50;
    }

    .supplier-card {
        background: #ffffff;
        border-radius: 10px;
        padding: 15px;
        margin-bottom: 20px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        transition: all 0.3s ease;
        border: 2px solid transparent;
    }

    .supplier-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    }

    .supplier-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 10px;
    }

    .supplier-name {
        font-size: 16px;
        font-weight: 600;
        color: #34495e;
    }

    input[type="radio"] {
        transform: scale(1.2);
        cursor: pointer;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
        border-radius: 6px;
        overflow: hidden;
    }

    th {
        background: #34495e;
        color: white;
        padding: 8px;
        font-weight: 500;
        text-align: left;
    }

    td {
        padding: 8px;
        border-bottom: 1px solid #e0e0e0;
    }

    tr:hover {
        background: #f2f2f2;
    }

    .btn-submit {
        width: 100%;
        padding: 12px;
        background: #2ecc71;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 15px;
    }

    .btn-submit:hover {
        background: #27ae60;
    }

    .selected {
        border: 2px solid #2ecc71 !important;
    }
</style>

<div class="wrapper">

    <div class="title">Select Supplier</div>

    <form method="post" action="loadCartFromQuote">

        <input type="hidden" name="quoteId" value="${parameters.quoteId}" />
        <input type="hidden" name="finalizeMode" value="taxEntry" />
        <#list supplierList as supplierBlock>

            <div class="supplier-card">

                <div class="supplier-header">
                    <div class="supplier-name">
                        ${supplierBlock.supplierId}
                    </div>

                    <input type="radio" name="partyId"
                           value="${supplierBlock.supplierId}" required />
                </div>

                <table>
                    <tr>
                        <th>Item Seq ID</th>
                        <th>Product ID</th>
                        <th>Quantity</th>
                    </tr>

                    <#list supplierBlock.items as item>
                        <tr>
                            <td>${item.quoteItemSeqId!}</td>
                            <td>${item.productId!}</td>
                            <td>${item.quantity!}</td>
                        </tr>
                    </#list>

                </table>

            </div>

        </#list>

        <button type="submit" class="btn-submit">
            Create Purchase Order
        </button>

    </form>

</div>

<script>
    // Highlight selected supplier card
    const radios = document.querySelectorAll('input[type="radio"]');
    radios.forEach(radio => {
        radio.addEventListener('change', function () {
            document.querySelectorAll('.supplier-card')
                .forEach(card => card.classList.remove('selected'));

            this.closest('.supplier-card')
                .classList.add('selected');
        });
    });
</script>