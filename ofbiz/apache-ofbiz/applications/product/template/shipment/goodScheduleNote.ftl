<#-- Safe defaults -->
<#assign orderHeader = orderHeader!{} >
<#assign orderItems = orderItems![] >
<#assign requirements = requirements![] >
<#assign goodsNotes = goodsNotes![] >
<#assign allGSNotes = allGSNotes![] >

<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.0/jquery.min.js"></script>

<style>
/* ===============================
   Base & Page Animation
================================ */
body {
    background: #f4f7fb;
    opacity: 0;
    animation: fadeIn 0.5s ease-in forwards;
    font-family: "Inter", "Segoe UI", Roboto, Arial, sans-serif;
}

@keyframes fadeIn {
    from { opacity: 0; }
    to   { opacity: 1; }
}

/* ===============================
   Card Container
================================ */
.card {
    max-width: 1150px;
    margin: 26px auto;
    padding: 28px 38px;
    border-radius: 14px;
    background: #ffffff;
    box-shadow: 0 10px 28px rgba(0,0,0,0.08);
    animation: slideUp 0.5s ease-out;
}

@keyframes slideUp {
    from { opacity: 0; transform: translateY(28px); }
    to   { opacity: 1; transform: translateY(0); }
}

/* ===============================
   Headings
================================ */
.card h2 {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    color: #173387;
    margin-bottom: 22px;
    letter-spacing: 0.4px;
}

.card h3 {
    font-size: 16px;
    font-weight: 600;
    margin: 26px 0 14px;
    color: #173387;
    border-left: 4px solid #173387;
    padding-left: 10px;
}

/* ===============================
   Form Layout
================================ */
.form-row {
    display: flex;
    flex-wrap: wrap;
    gap: 24px;
    margin-bottom: 16px;
}

.form-row div {
    flex: 1;
    min-width: 220px;
}

/* ===============================
   Inputs & Selects
================================ */
input[type="text"],
input[type="datetime-local"],
select {
    width: 100%;
    padding: 6px 8px;              /* REDUCED SIZE */
    border: 1px solid #cfd8dc;
    border-radius: 6px;
    font-size: 12px;               /* SMALLER FONT */
    height: 30px;                  /* FIXED HEIGHT */
    background: #fafafa;
    transition: border-color 0.2s ease, box-shadow 0.2s ease, background 0.2s ease;
}

input:focus,
select:focus {
    outline: none;
    border-color: #1976d2;
    background: #ffffff;
    box-shadow: 0 0 0 2px rgba(25,118,210,0.18);
}

/* ===============================
   Buttons
================================ */
.flip-btn {
    background: #173387;
    color: #ffffff;
    padding: 6px 14px;             /* MATCH INPUT HEIGHT */
    height: 30px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
    font-size: 12px;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    transition: background 0.2s ease, transform 0.15s ease, box-shadow 0.15s ease;
}

.flip-btn:hover {
    background: #1565c0;
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(21,101,192,0.25);
}

.flip-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
    box-shadow: none;
}

/* ===============================
   TABLE ALIGNMENT FIX
================================ */
.table {
    width: 100%;
    table-layout: fixed;           /* IMPORTANT FIX */
    border-collapse: separate;
    border-spacing: 0;
    margin-top: 14px;
    font-size: 12px;               /* SMALLER TEXT */
    border-radius: 8px;
    overflow: hidden;
}

/* COLUMN WIDTH CONTROL */
.table th:nth-child(1) { width: 6%; }
.table th:nth-child(2) { width: 9%; }
.table th:nth-child(3) { width: 8%; }
.table th:nth-child(4) { width: 10%; }
.table th:nth-child(5) { width: 11%; }
.table th:nth-child(6) { width: 7%; }
.table th:nth-child(7) { width: 14%; }
.table th:nth-child(8) { width: 10%; }
.table th:nth-child(9) { width: 8%; }
.table th:nth-child(10){ width: 7%; }

.table th {
    background: #173387;
    color: #ffffff;
    font-weight: 600;
    padding: 9px;
    text-align: center;
    border-bottom: 1px solid #d6d9e4;
}

.table td {
    padding: 6px 4px;              /* REDUCED */
    text-align: center;
    vertical-align: middle;
    border-bottom: 1px solid #eceff5;
}

.table tr:nth-child(even) {
    background: #f9fafc;
}

.table tr:hover {
    background: #eef4ff;
}

/* INPUTS INSIDE TABLE */
.table input[type="text"],
.table input[type="datetime-local"],
.table select {
    width: 95%;
    padding: 4px 6px;
    height: 28px;
    font-size: 12px;
    margin: 0 auto;
    display: block;
}

/* ===============================
   STATUS SELECT
================================ */
.status-select {
    font-weight: 600;
    border-radius: 6px;
    font-size: 12px;
    height: 28px;
    padding: 3px 6px;
}

.status-select.pending {
    background: #fff3cd;
    color: #856404;
    border: 1px solid #ffeeba;
}

.status-select.shipped {
    background: #e3f2fd;
    color: #0d47a1;
    border: 1px solid #bbdefb;
}

.status-select.delivered {
    background: #e8f5e9;
    color: #1b5e20;
    border: 1px solid #c8e6c9;
}

/* ===============================
   Messages
================================ */
.success-msg,
.error-msg {
    padding: 10px 14px;
    border-radius: 6px;
    margin-bottom: 14px;
    font-size: 12px;
}

.success-msg {
    background: #e8f5e9;
    border: 1px solid #c8e6c9;
    color: #1b5e20;
}

.error-msg {
    background: #ffebee;
    border: 1px solid #ffcdd2;
    color: #7f1d1d;
}
/* ===== TOOLTIP STYLE ===== */
.field-tip {
    position: relative;
}

.field-tip:hover::after,
.field-tip.active::after {
    content: attr(data-tip);
    position: absolute;
    bottom: 105%;
    left: 0;
    background: #871717;
    color: #fff;
    padding: 5px 8px;
    border-radius: 6px;
    font-size: 11px;
    white-space: nowrap;
    z-index: 999;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}

.field-tip:hover::before,
.field-tip.active::before {
    content: "";
    position: absolute;
    bottom: 95%;
    left: 10px;
    border: 5px solid transparent;
    border-top-color: #173387;
}
.back-btn {
    background: #455a64 !important;
}

.back-btn:hover {
    background: #37474f !important;
}

</style>


<div class="card">
    <h2><i class="fas fa-clipboard-list"></i> Goods Schedule Note</h2>
    <div id="ajaxMessage"></div>

    <!-- Search Forms -->
    <h3><i class="fas fa-search"></i> Search by Requirement</h3>
    <form method="get" action="${request.getContextPath()}/control/createGoodScheduleNote">
        <div class="form-row">
            <div><input type="text" name="requirementId" value="${requirementId!}" placeholder="Enter Requirement ID"/></div>
            <div><button type="submit" class="flip-btn"><i class="fas fa-search"></i> Find Requirement</button></div>
        </div>
    </form>

    <h3><i class="fas fa-search"></i> Search by Order ID</h3>
    <form method="get" action="${request.getContextPath()}/control/createGoodScheduleNote">
        <div class="form-row">
            <div><input type="text" name="orderId" value="${orderId!}" placeholder="Enter Order ID"/></div>
            <div><button type="submit" class="flip-btn"><i class="fas fa-search"></i> Find Order</button></div>
        </div>
    </form>

    <h3><i class="fas fa-search"></i> Search by Both Requirement + Order</h3>
    <form method="get" action="${request.getContextPath()}/control/createGoodScheduleNote">
        <div class="form-row">
            <div><input type="text" name="requirementId" value="${requirementId!}" placeholder="Enter Requirement ID"/></div>
            <div><input type="text" name="orderId" value="${orderId!}" placeholder="Enter Order ID"/></div>
            <div><button type="submit" class="flip-btn"><i class="fas fa-search"></i> Search Both</button></div>
        </div>
    </form>

    <!-- 1️⃣ Requirement Only Table -->
    <#if requirementId?? && !orderId?? && requirements?size gt 0>
        <table class="table">
            <thead>
                <tr>
                    <th>Requirement ID</th>
                    <th>Product ID</th>
                    <th>Requirement Start Date</th>
                    <th>Required By Date</th>
                    <th>Quantity</th>
                    <th>Actual Delivery</th>
                    <th>Status</th>
                    <th>Save</th>
                </tr>
            </thead>
            <tbody>
                <#list requirements as req>
                    <#-- Fetch products safely -->
                    <#assign products = (delegator.findByAnd("RequirementProduct", {"requirementId": req.requirementId}, null, false))![]>
                    <#if products?size gt 0>
                        <#list products as prod>
                            <tr>
                                <form class="goodsForm" method="post" action="<@ofbizUrl>createGoodsScheduleNote</@ofbizUrl>">
                                    <input type="hidden" name="requirementId" value="${req.requirementId!}"/>
                                    <input type="hidden" name="productId" value="${prod.productId!}"/>
                                    <input type="hidden" name="quantity" value="${prod.quantity!}"/>
                                      <input type="hidden" name="requiredByDate"
           value="<#if req.requiredByDate??>${req.requiredByDate?string('yyyy-MM-dd\'T\'HH:mm')}</#if>" />

    <input type="hidden" name="requirementStartDate"
           value="<#if req.createdStamp??>${req.createdStamp?string('yyyy-MM-dd\'T\'HH:mm')}</#if>" />

 
                                    <td>${req.requirementId!}</td>
                                    <td>${prod.productId!}</td>
                                    <td><#if req.createdStamp??>${req.createdStamp?string("yyyy-MM-dd HH:mm")}</#if></td>
                                    <td><#if req.requiredByDate??>${req.requiredByDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                                    <td>${prod.quantity!}</td>
                                    <td><input type="datetime-local" name="actualDeliveryDate" required/></td>
                                    <td>
                                        <select name="statusId" required>
                                            <option value="">-- Select Status --</option>
                                            <option value="Pending">Pending</option>
                                            <option value="Shipped">Shipped</option>
                                            <option value="Delivered">Delivered</option>
                                        </select>
                                    </td>
                                    <td><button type="submit" class="flip-btn"><i class="fas fa-save"></i> Save</button></td>
                                </form>
                            </tr>
                        </#list>
                    <#else>
                        <tr><td colspan="8">No products found for Requirement ${req.requirementId!}</td></tr>
                    </#if>
                </#list>
            </tbody>
        </table>
    </#if>

    <!-- 2️⃣ Order Only Table -->
    <#if orderId?? && !requirementId?? && orderItems?size gt 0>
        <table class="table">
            <thead>
                <tr>
                    <th>Item Seq</th>
                    <th>Order ID</th>
                    <th>Product ID</th>
                    <th>Estimated Delivery</th>
                    <th>Actual Delivery</th>
                    <th>Status</th>
                    <th>Save</th>
                </tr>
            </thead>
            <tbody>
                <#list orderItems as it>
                    <tr>
                        <form class="goodsForm" method="post" action="<@ofbizUrl>createGoodsScheduleNote</@ofbizUrl>">
                            <input type="hidden" name="orderId" value="${it.orderId!}"/>
                            <input type="hidden" name="orderItemSeqId" value="${it.orderItemSeqId!}"/>
                            <input type="hidden" name="productId" value="${it.productId!}"/>
                            <td>${it.orderItemSeqId!}</td>
                            <td>${it.orderId!}</td>
                            <td>${it.productId!}</td>
                            <td><#if it.estimatedDeliveryDate??>${it.estimatedDeliveryDate?string('yyyy-MM-dd HH:mm')}</#if></td>
                            <td><input type="datetime-local" name="actualDeliveryDate" required/></td>
                            <td>
                                <select name="statusId" required>
                                    <option value="">-- Select Status --</option>
                                    <option value="Pending">Pending</option>
                                    <option value="Shipped">Shipped</option>
                                    <option value="Delivered">Delivered</option>
                                </select>
                            </td>
                            <td><button type="submit" class="flip-btn"><i class="fas fa-save"></i> Save</button></td>
                        </form>
                    </tr>
                </#list>
            </tbody>
        </table>
    </#if>

   <!-- 3️⃣ Both Requirement + Order Table -->
<#if requirementId?? && orderId?? && orderItems?size gt 0 && requirements?size gt 0>
    <table class="table">
        <thead>
            <tr>
                <th>Requirement ID</th>
                <th>Order ID</th>
                <th>Item Seq</th>
                <th>Requirement Start Date</th>
                <th>Required By Date</th>
                <th>Product ID</th>
                <th>Quantity</th>
                <th>Expected Delivery</th>
                <th>Actual Delivery</th>
                <th>Status</th>
                <th>Save</th>
            </tr>
        </thead>
        <tbody>
            <#list requirements as req>
                <#-- fetch products for this requirement -->
                <#assign products = (delegator.findByAnd("RequirementProduct", {"requirementId": req.requirementId}, null, false))![]>
                <#if products?size gt 0>
                    <#list orderItems as it>
                        <#-- Only include orderItems matching this requirement, if needed you can add a condition here -->
                        <#list products as prod>
                            <tr>
                                <form class="goodsForm" method="post" action="<@ofbizUrl>createGoodsScheduleNote</@ofbizUrl>">
                                    <input type="hidden" name="orderId" value="${it.orderId!}"/>
                                    <input type="hidden" name="orderItemSeqId" value="${it.orderItemSeqId!}"/>
                                    <input type="hidden" name="requirementId" value="${req.requirementId!}"/>
                                    <input type="hidden" name="productId" value="${prod.productId!}"/>
                                    <input type="hidden" name="quantity" value="${prod.quantity!}"/>
                                    <td>${req.requirementId!}</td>
                                    <td>${it.orderId!}</td>
                                    <td>${it.orderItemSeqId!}</td>
                                    <td><#if req.createdStamp??>${req.createdStamp?string('yyyy-MM-dd HH:mm')}</#if></td>
                                    <td><#if req.requiredByDate??>${req.requiredByDate?string('yyyy-MM-dd HH:mm')}</#if></td>
                                    <td>${prod.productId!}</td>
                                    <td>${prod.quantity!}</td>
                                    <td><#if it.estimatedDeliveryDate??>${it.estimatedDeliveryDate?string('yyyy-MM-dd HH:mm')}</#if></td>
                                    <td><input type="datetime-local" name="actualDeliveryDate" required/></td>
                                    <td>
                                        <select name="statusId" required>
                                            <option value="">-- Select Status --</option>
                                            <option value="Pending">Pending</option>
                                            <option value="Shipped">Shipped</option>
                                            <option value="Delivered">Delivered</option>
                                        </select>
                                    </td>
                                    <td><button type="submit" class="flip-btn"><i class="fas fa-save"></i> Save</button></td>
                                </form>
                            </tr>
                        </#list>
                    </#list>
                <#else>
                    <tr><td colspan="11">No products found for Requirement ${req.requirementId!}</td></tr>
                </#if>
            </#list>
        </tbody>
    </table>
</#if>

</div>

<script>
$(document).on('submit', '.goodsForm', function (e) {
    e.preventDefault(); // 🔥 stop normal submit (NO white screen)

    const $form = $(this);

    // Prevent double submit
    if ($form.data('submitting')) {
        return;
    }
    $form.data('submitting', true);

    console.log("Submitting goodsForm...");
    console.log("Action:", $form.attr('action'));
    console.log("Data:", $form.serialize());

    $.ajax({
        url: $form.attr('action'),
        type: 'POST',
        data: $form.serialize(),

        success: function (response) {
            console.log("Form submitted successfully", response);

            $('#ajaxMessage').html(
                '<div class="success-msg">Saved successfully!</div>'
            );

            // OPTIONAL: reset form after save
            // $form[0].reset();
        },

        error: function (xhr, status, error) {
            console.error("Error submitting form:", error);
            console.error("Response:", xhr.responseText);

            $('#ajaxMessage').html(
                '<div class="error-msg">Error while saving</div>'
            );
        },

        complete: function () {
            // allow resubmission
            $form.data('submitting', false);
        }
    });
});

$(document).ready(function () {

    // ENTER EDIT MODE
    $('.edit-btn').on('click', function () {
        const $row = $(this).closest('.gs-row');

        $row.find('.editable').prop('readonly', false);
        $row.find('.status-select').prop('disabled', false);

        $(this).hide();
        $row.find('.save-btn').show();

        $row.attr('data-edit', 'true');
    });

    // AJAX SAVE (NO WHITE SCREEN)
    $('.goodsForm').on('submit', function (e) {
        e.preventDefault();

        const $form = $(this);
        const $row = $form.closest('.gs-row');

        $.ajax({
            url: $form.attr('action'),
            type: 'POST',
            data: $form.serialize(),

            success: function () {
                $('#ajaxMessage').html(
                    '<div class="success-msg">Updated successfully</div>'
                );

                // LOCK AGAIN
                $row.find('.editable').prop('readonly', true);
                $row.find('.status-select').prop('disabled', true);

                $row.find('.save-btn').hide();
                $row.find('.edit-btn').show();

                applyStatusColor($row);
            },

            error: function () {
                $('#ajaxMessage').html(
                    '<div class="error-msg">Update failed</div>'
                );
            }
        });
    });

    // STATUS COLOR INIT
    $('.gs-row').each(function () {
        applyStatusColor($(this));
    });

    function applyStatusColor($row) {
        const $select = $row.find('.status-select');
        const val = $select.val();

        $select.removeClass('pending shipped delivered');

        if (val === 'Pending')   $select.addClass('pending');
        if (val === 'Shipped')   $select.addClass('shipped');
        if (val === 'Delivered') $select.addClass('delivered');
    }

    $('.status-select').on('change', function () {
        applyStatusColor($(this).closest('.gs-row'));
    });

});
$(document).on('submit', '.deleteGSForm', function (e) {
    e.preventDefault(); // 🚫 stop browser submit

    if (!confirm("Are you sure you want to delete this GSNote?")) return;

    const $form = $(this);

    $.ajax({
        url: $form.attr('action'),
        type: 'POST',
        data: $form.serialize(),
        dataType: 'json',   // 👈 important
        success: function () {
            $('#ajaxMessage').html(
                '<div class="success-msg">Deleted successfully</div>'
            );

            // remove only this row
            $form.closest('tr').fadeOut(300, function () {
                $(this).remove();
            });
        },
        error: function () {
            $('#ajaxMessage').html(
                '<div class="error-msg">Delete failed</div>'
            );
        }
    });
});
document.querySelectorAll('.edit-btn').forEach(btn => {
    btn.addEventListener('click', function () {

        const form = this.closest('form');

        // Enable fields
        form.querySelectorAll('.editable').forEach(el => {
            el.removeAttribute('readonly');
            el.removeAttribute('disabled');

            // Show tooltip
            el.parentElement.classList.add('active');
        });

        // Toggle buttons
        form.querySelector('.save-btn').style.display = 'inline-flex';
        this.style.display = 'none';
    });
});
function goBack() {

    // 1️⃣ Try browser history first
    if (document.referrer) {
        window.history.back();
        return;
    }

    // 2️⃣ Fallback to OFBiz default page
    window.location.href =
        "${request.getContextPath()}/control/main";
}

</script>
 <div style="margin-bottom:10px;">
    <button type="button" class="flip-btn back-btn"
            onclick="goBack()">
        <i class="fas fa-arrow-left"></i> Back
    </button>
</div>
<h3><i class="fas fa-edit"></i> Saved Goods Schedule Notes</h3>

<#if allGSNotes?size gt 0>
<table class="table">
    <thead>
        <tr>
            <th>Gen ID</th>
            <th>Order ID</th>
            <th>Item Seq</th>
            <th>Requirement ID</th>
            <th>Product ID</th>
            <th>Quantity</th>
            <th>Actual Delivery</th>
            <th>Status</th>
            <th>Update</th>
            <th>Delete</th>
        </tr>
    </thead>

    <tbody>
    <#list allGSNotes as note>
    <tr class="gs-row" data-edit="false">

<form method="post"
      action="<@ofbizUrl>updateGoodsScheduleNote</@ofbizUrl>"
      class="goodsForm">

    <input type="hidden" name="genId" value="${note.genId!}"/>

    <td>${note.genId!}</td>

    <td>
        <input type="text" name="orderId"
               value="${note.orderId!}" readonly class="lock"/>
    </td>

    <td>
        <input type="text" name="orderItemSeqId"
               value="${note.orderItemSeqId!}" readonly class="lock"/>
    </td>

    <td>
        <input type="text" name="requirementId"
               value="${note.requirementId!}" readonly class="lock"/>
    </td>

    <td>
        <input type="text" name="productId"
               value="${note.productId!}" readonly class="lock"/>
    </td>

  <td class="field-tip" data-tip="Enter Quantity">
    <input type="text" name="quantity"
           value="${note.quantity!}"
           class="editable" readonly/>
</td>

<td class="field-tip" data-tip="Select Delivery Date">
    <input type="datetime-local"
           name="actualDeliveryDate"
           class="editable"
           readonly
           <#if note.actualDeliveryDate??>
               value="${note.actualDeliveryDate?string("yyyy-MM-dd'T'HH:mm")}"
           </#if> />
</td>

<td class="field-tip" data-tip="Choose Status">
    <select name="statusId"
            class="editable status-select"
            disabled>
        <option value="Pending"   <#if note.statusId=="Pending">selected</#if>>Pending</option>
        <option value="Shipped"   <#if note.statusId=="Shipped">selected</#if>>Shipped</option>
        <option value="Delivered" <#if note.statusId=="Delivered">selected</#if>>Delivered</option>
    </select>
</td>


    <td>
        <button type="button" class="flip-btn edit-btn">
            <i class="fas fa-edit"></i> Update
        </button>

        <button type="submit" class="flip-btn save-btn" style="display:none">
            <i class="fas fa-save"></i> Save
        </button>
    </td>

</form>


        <!-- ================= DELETE FORM ================= -->
        <td>
            <form method="post" action="<@ofbizUrl>deleteGoodsScheduleNote</@ofbizUrl>"
                  onsubmit="return confirm('Are you sure you want to delete this GS Note?');">

                <input type="hidden" name="genId" value="${note.genId!}"/>

                <button type="submit"
                        class="flip-btn"
                        style="background:#d32f2f">
                    <i class="fas fa-trash"></i> Delete
                </button>
            </form>
        </td>

        </tr>
    </#list>
    </tbody>
</table>

<#else>
    <div class="error-msg">No GSNotes found.</div>
</#if>
