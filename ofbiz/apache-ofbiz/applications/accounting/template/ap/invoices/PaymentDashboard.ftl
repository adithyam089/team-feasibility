
<#-- ================================================= -->
<#-- Service Call -->
<#-- ================================================= -->
<#assign ctx = Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("userLogin", userLogin) />
<#assign serviceResult = dispatcher.runSync("FetchInvoiceWithPayments1", ctx)!{} />
<#assign invoicePaymentList = serviceResult.invoicePaymentList![] />

<#-- ================================================= -->
<#-- Styles -->
<#-- ================================================= -->
<style>
.payment-wrapper {
    width: 95%;
    margin: 25px auto;
    background: #ffffff;
    padding: 18px;
    border-radius: 8px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.15);
    font-family: Arial, sans-serif;
}

.payment-title {
    text-align: center;
    color: #34495e;
    margin-bottom: 15px;
    font-size: 18px;
    font-weight: 600;
}

.payment-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
}

.payment-table th, .payment-table td {
    border: 1px solid #dcdcdc;
    padding: 8px 10px;
}

.payment-table thead th {
    background: #f5f5f5;
    font-weight: 600;
}

/* ================================================= */
/* Column Colors (ERP Semantics) */
.color-payment { color: #08039c; }        /* Total Payment */
.color-applied { color: #27ae60; }        /* Applied Amount */
.color-notapplied { color: #f39c12; }     /* Unallocated */
.color-advance { color: #8e44ad; }        /* Advance */
.color-excess { color: #2980b9; }         /* Overpayment */
.color-outstanding { color: #c0392b; }    /* Outstanding */
.color-netbalance { color: #16a085; }     /* Net Balance */

.align-right { text-align: right; }
.align-center { text-align: center; }
</style>

<#-- ================================================= -->
<#-- UI -->
<#-- ================================================= -->
<div class="payment-wrapper">

    <div class="payment-title">Payment Details</div>

    <table class="payment-table">
        <thead>
            <tr>
                <th>Payment ID</th>
                <th>Customer Name</th>
                <th>Invoice IDs</th>
                <th class="align-right color-payment">Total amount</th>
                <th class="align-right color-applied">Payment applied to Invoice</th>
                <th class="align-right color-notapplied">Unapplied Payment</th>
                <th class="align-right color-advance">Advance</th>
                <th class="align-right color-excess">Overpayment</th>
                <th class="align-right color-outstanding">Outstanding Amount</th>
                <th class="align-right color-netbalance">Net Balance</th>
            </tr>
        </thead>

        <tbody>
        <#if invoicePaymentList?size gt 0>
            <#list invoicePaymentList as pay>

                <#-- Derive Party ID from invoice (ERP rule) -->
                <#assign partyId = "-" />
                <#if pay.invoices?size gt 0>
                    <#assign partyId = pay.invoices[0].partyId!"-" />
                </#if>

                <tr>
                   <td>
                    <a href="<@ofbizUrl>paymentOverview?paymentId=${pay.paymentId}</@ofbizUrl>">
                        ${pay.paymentId}
                    </a>
                    </td>
                    <td>${partyId}</td>

                    <td>
                        <#if pay.invoices?size gt 0>
                            <#list pay.invoices as inv>
                                ${inv.invoiceId}<#if inv_has_next>, </#if>
                            </#list>
                        <#else>
                            -
                        </#if>
                    </td>

                    <td class="align-right color-payment">
                        ${pay.paymentAmount?string["#,##0.00"]}
                    </td>

                    <td class="align-right color-applied">
                        ${pay.appliedAmount?string["#,##0.00"]}
                    </td>

                    <td class="align-right color-notapplied">
                        ${pay.notAppliedAmount?string["#,##0.00"]}
                    </td>

                    <td class="align-right color-advance">
                        ${pay.advanceAmount?string["#,##0.00"]}
                    </td>

                    <td class="align-right color-excess">
                        ${pay.excessAmount?string["#,##0.00"]}
                    </td>

                    <td class="align-right color-outstanding">
                        ${pay.outstandingAmount?string["#,##0.00"]}
                    </td>

                    <td class="align-right color-netbalance">
                        ${pay.netBalance?string["#,##0.00"]}
                    </td>
                </tr>
            </#list>
        <#else>
            <tr>
                <td colspan="10" class="align-center">No payment records found</td>
            </tr>
        </#if>
        </tbody>
    </table>

</div>


<#-- ================================================= -->
<#-- Service Call -->
<#-- ================================================= -->

<#assign ctx = Static["org.apache.ofbiz.base.util.UtilMisc"]
    .toMap("userLogin", userLogin) />

<#assign serviceResult = dispatcher.runSync("FetchInvoiceWithPayments", ctx)!{} />
<#assign invoicePaymentList = serviceResult.invoicePaymentList![] />


<#-- ================================================= -->
<#-- Styles -->
<#-- ================================================= -->

<style>
.invoice-wrapper {
    width: 95%;
    margin: 25px auto;
    background: #ffffff;
    padding: 18px;
    border-radius: 8px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.15);
}

.invoice-title {
    text-align: center;
    color: #34495e;
    margin-bottom: 15px;
    font-size: 18px;
    font-weight: 600;
}

.invoice-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
}

.invoice-table thead th {
    background: #f5f5f5;
    border: 1px solid #dcdcdc;
    padding: 8px 10px;
    font-weight: 600;
    color: #333;
}

.invoice-table tbody td {
    border: 1px solid #e0e0e0;
    padding: 8px 10px;
}

.invoice-table tbody tr:nth-child(even) {
    background: #fafafa;
}

.invoice-table tbody tr:hover {
    background: #f0f6ff;
}

.align-right {
    text-align: right;
}

.align-center {
    text-align: center;
}

/* TEXT COLORS ONLY */
.payment-yes {
    color: #f9a825; /* Yellow */
    font-weight: 600;
}

.payment-no {
    color: #818181; /* Grey */
    font-weight: 600;
}

.text-error {
    color: #c62828;
    font-weight: 500;
}

.total-row {
    font-weight: 700;
    background: #e0e0e0;
}
</style>


<#-- ================================================= -->
<#-- UI -->
<#-- ================================================= -->

<div class="invoice-wrapper">

    <div class="invoice-title">
        Invoice Payment Dashboard
    </div>

    <table class="invoice-table">
        <thead>
            <tr>
                <th>Invoice ID</th>
                <th>Type</th>
                <th>Invoice Date</th>
                   <th class="align-right">Total</th> 
                    <th>Payment ID</th>
                       <th class="align-right">Amount Applied</th>
                <th class="align-right">Outstanding</th>
                <th class="align-right">Excess Amount</th>
                   <th>Status</th>
            </tr>
        </thead>

        <tbody>
        <#if invoicePaymentList?size gt 0>

            <#list invoicePaymentList as inv>

                <#assign runningTotalResult =
                    dispatcher.runSync(
                        "getInvoiceRunningTotal",
                        {
                            "invoiceIds": [inv.invoiceId],
                            "organizationPartyId": inv.organizationPartyId!,
                            "userLogin": userLogin
                        }
                    )!{} />

                <#assign outstandingAmount = runningTotalResult.invoiceRunningTotal!0 />
                <#assign payments = inv.payments![] />

                <#if payments?size gt 0>
                    <#list payments as pay>
                        <tr>
                           <td>
                           <a href="<@ofbizUrl>invoiceOverview?invoiceId=${inv.invoiceId}</@ofbizUrl>">
                             ${inv.invoiceId}
                             </a>
                           </td>
                            <td>${inv.invoiceTypeId}</td>
                            <td>${inv.invoiceDate!""}</td>
                             <td class="align-right total-amount">
                                0.00
                            </td>
                            
                            <td class="payment-yes">
                                ${pay.paymentId}
                            </td>
                               <td class="align-right payment-yes applied">
                                ${pay.amountApplied!0}
                            </td>

                            <td class="align-right payment-yes outstanding">
                                ${outstandingAmount}
                            </td>

                            <td class="align-right excess-amount">
                                0.00
                            </td>
                            <td>${inv.statusId}</td>
                        </tr>
                    </#list>

                <#else>
                    <tr>
                     <td>
                        <a href="<@ofbizUrl>invoiceOverview?invoiceId=${inv.invoiceId}</@ofbizUrl>">
                            ${inv.invoiceId}
                        </a>
                    </td>
                        <td>${inv.invoiceTypeId}</td>
                        <td>${inv.invoiceDate!""}</td>
                         <td class="align-right total-amount">
                            0.00
                        </td>
                         <td class="align-center payment-no">
                            NO PAYMENT
                        </td>
                           <td class="align-right payment-no applied">
                            0.00
                        </td>

                        <td class="align-right payment-no outstanding">
                            ${outstandingAmount}
                        </td>
                        <td class="align-right excess-amount">
                            0.00
                        </td>
                         <td>${inv.statusId}</td>
                    </tr>
                </#if>

            </#list>

       <tr class="total-row">
    <!-- Invoice ID + Type + Invoice Date -->
    <td colspan="3" class="align-center">TOTAL</td>

    <!-- Total -->
    <td class="align-right" id="total-amount">0.00</td>

    <!-- Payment ID (no total) -->
    <td></td>

    <!-- Amount Applied -->
    <td class="align-right" id="total-applied">0.00</td>

    <!-- Outstanding -->
    <td class="align-right" id="total-outstanding">0.00</td>

    <!-- Excess Amount -->
    <td class="align-right" id="total-excess">0.00</td>

    <!-- Status -->
    <td></td>
</tr>


        <#else>
            <tr>
                <td colspan="9" class="align-center text-error">
                    No invoice records found
                </td>
            </tr>
        </#if>
        </tbody>
    </table>

</div>
<script>
document.addEventListener("DOMContentLoaded", function() {
    const rows = document.querySelectorAll(".invoice-table tbody tr:not(.total-row)");
    let totalOutstanding = 0;
    let totalApplied = 0;
    let totalOverall = 0;
    let totalExcess = 0;

    // Format numbers with $ symbol
    function formatCurrency(num) {
        return "$" + parseFloat(num).toFixed(2);
    }

    rows.forEach(row => {
        try {
            const outstandingCell = row.querySelector(".outstanding");
            const appliedCell = row.querySelector(".applied");
            const excessCell = row.querySelector(".excess-amount");
            const totalCell = row.querySelector(".total-amount");

            if (!outstandingCell || !appliedCell || !excessCell || !totalCell) return;

            const outstanding = parseFloat(outstandingCell.textContent.replace(/[^0-9.-]/g, "")) || 0;
            const applied = parseFloat(appliedCell.textContent.replace(/[^0-9.-]/g, "")) || 0;

            // Outstanding styling
            outstandingCell.style.color = outstanding > 0 ? "#c62828" : "#818181"; // dark red or grey
            outstandingCell.style.fontWeight = "700";
            outstandingCell.textContent = formatCurrency(outstanding);

            // Row total
            const rowTotal = outstanding + applied;
            totalCell.textContent = formatCurrency(rowTotal);
            totalCell.style.color = "#2e7d32"; // dark green
            totalCell.style.fontWeight = "700";

            // Excess calculation: Applied >= Total → Excess = Applied - Total
            const excess = applied >= rowTotal ? applied - rowTotal : 0;
            excessCell.textContent = formatCurrency(excess);
            excessCell.style.color = excess > 0 ? "#ef6c00" : "#818181"; // orange if >0, grey if 0
            excessCell.style.fontWeight = "700";

            // Applied styling
            appliedCell.style.fontWeight = "700";
            appliedCell.textContent = formatCurrency(applied);

            // Add to totals
            totalOutstanding += outstanding;
            totalApplied += applied;
            totalOverall += rowTotal;
            totalExcess += excess;

        } catch (e) {
            console.error("Error calculating row:", row, e);
        }
    });

    // Update total row
    const totalOutstandingCell = document.getElementById("total-outstanding");
    totalOutstandingCell.textContent = formatCurrency(totalOutstanding);
    totalOutstandingCell.style.color = totalOutstanding > 0 ? "#c62828" : "#818181";
    totalOutstandingCell.style.fontWeight = "700";

    const totalAppliedCell = document.getElementById("total-applied");
    totalAppliedCell.textContent = formatCurrency(totalApplied);
    totalAppliedCell.style.fontWeight = "700";

    const totalAmountCell = document.getElementById("total-amount");
    totalAmountCell.textContent = formatCurrency(totalOverall);
    totalAmountCell.style.color = "#2e7d32";
    totalAmountCell.style.fontWeight = "700";

    const totalExcessCell = document.getElementById("total-excess");
    totalExcessCell.textContent = formatCurrency(totalExcess);
    totalExcessCell.style.color = totalExcess > 0 ? "#ef6c00" : "#818181"; // orange if >0, grey if 0
    totalExcessCell.style.fontWeight = "700";
});
</script>
