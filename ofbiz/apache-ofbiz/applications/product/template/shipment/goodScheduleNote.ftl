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
    padding: 9px 12px;
    border: 1px solid #cfd8dc;
    border-radius: 6px;
    font-size: 13px;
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
    padding: 10px 22px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
    font-size: 13px;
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
   Tables
================================ */
.table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    margin-top: 14px;
    font-size: 13px;
    border-radius: 8px;
    overflow: hidden;
}

.table th {
    background: #173387;
    color: #ffffff;
    font-weight: 600;
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #d6d9e4;
}

.table td {
    padding: 9px;
    text-align: center;
    border-bottom: 1px solid #eceff5;
}

.table tr:nth-child(even) {
    background: #f9fafc;
}

.table tr:hover {
    background: #eef4ff;
}

/* ===============================
   Messages
================================ */
.success-msg,
.error-msg {
    padding: 10px 14px;
    border-radius: 6px;
    margin-bottom: 14px;
    font-size: 13px;
    animation: fadeIn 0.3s ease;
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
     /* ===== TABLE WRAPPER ===== */
.table {
    width: 100%;
    border-collapse: collapse;
    background: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    font-family: "Segoe UI", Arial, sans-serif;
}

/* ===== HEADER ===== */
.table thead th {
    background: #0f2b8f;
    color: white;
    padding: 12px 10px;
    font-size: 14px;
    text-align: left;
    font-weight: 600;
}

/* ===== ROWS ===== */
.table tbody tr {
    border-bottom: 1px solid #eaeaea;
    transition: all .2s ease;
}

.table tbody tr:hover {
    background: #f6f9ff;
}

/* ===== CELLS ===== */
.table td {
    padding: 10px;
}

/* ===== INPUTS ===== */
.table input[type="text"],
.table input[type="datetime-local"],
.table select {
    width: 95%;
    padding: 7px 8px;
    border: 1px solid #ccd4e0;
    border-radius: 6px;
    background: #fdfdff;
    transition: .2s;
}

/* Locked fields */
.lock {
    background: #eef2f8 !important;
    border: 1px dashed #c3cfe2 !important;
    color: #555;
}

/* Editable focus */
.editable:focus {
    outline: none;
    border-color: #0f2b8f;
    box-shadow: 0 0 0 2px rgba(15,43,143,.15);
}

/* ===== SELECT ===== */
.status-select {
    cursor: pointer;
}

/* ===== BUTTONS ===== */
.flip-btn {
    border: none;
    padding: 7px 12px;
    border-radius: 6px;
    color: white;
    font-size: 13px;
    cursor: pointer;
    transition: .2s;
}

.edit-btn {
    background: #0f2b8f;
}

.save-btn {
    background: #0a7b3e;
}

.flip-btn:hover {
    opacity: .9;
    transform: translateY(-1px);
}

/* Delete */
.flip-btn[style*="d32f2f"] {
    background: #d32f2f !important;
}

/* ===== NO DATA ===== */
.error-msg {
    padding: 12px;
    background: #ffecec;
    color: #c62828;
    border-radius: 6px;
    text-align: center;
}
  /* ===== STATUS COLORS ===== */

/* Pending – Orange */
.status-pending {
    background: #fff4e5 !important;
    border: 1px solid #ffb74d !important;
    color: #e65100 !important;
}

/* Shipped – Blue */
.status-shipped {
    background: #e8f0ff !important;
    border: 1px solid #5c9dff !important;
    color: #0f2b8f !important;
}

/* Delivered – Green */
.status-delivered {
    background: #e9f8ee !important;
    border: 1px solid #4caf50 !important;
    color: #1b5e20 !important;
}

/* Disabled select should still show color */
.status-select:disabled {
    opacity: 1 !important;
    cursor: not-allowed;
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
$(document).ready(function () {

    // ================= EDIT MODE =================
    $('.edit-btn').on('click', function () {
        const $row = $(this).closest('.gs-row');

        $row.find('.editable').prop('readonly', false);
        $row.find('.status-select').prop('disabled', false);

        $(this).hide();
        $row.find('.save-btn').show();

        $row.attr('data-edit', 'true');
    });

    // ============== SINGLE AJAX SAVE ==============
    $(document).on('submit', '.goodsForm', function (e) {
        e.preventDefault();

        const $form = $(this);
        const $row = $form.closest('.gs-row');

        // Prevent double submit
        if ($form.data('submitting')) {
            return;
        }
        $form.data('submitting', true);

        $.ajax({
            url: $form.attr('action'),
            type: 'POST',
            data: $form.serialize(),

            success: function () {

                $('#ajaxMessage').html(
                    '<div class="success-msg">Saved successfully</div>'
                );

                // LOCK AGAIN
                $row.find('.editable').prop('readonly', true);
                $row.find('.status-select').prop('disabled', true);

                $row.find('.save-btn').hide();
                $row.find('.edit-btn').show();

                applyStatusColor($row);

                // AUTO REFRESH
                setTimeout(function () {
                    location.reload();
                }, 500);
            },

            error: function () {
                $('#ajaxMessage').html(
                    '<div class="error-msg">Update failed</div>'
                );
            },

            complete: function () {
                $form.data('submitting', false);
            }
        });
    });

    // ============== DELETE AJAX ==============
    $(document).on('submit', '.deleteGSForm', function (e) {
        e.preventDefault();

        if (!confirm("Are you sure you want to delete this GSNote?")) return;

        const $form = $(this);

        $.ajax({
            url: $form.attr('action'),
            type: 'POST',
            data: $form.serialize(),
            dataType: 'json',

            success: function () {
                $('#ajaxMessage').html(
                    '<div class="success-msg">Deleted successfully</div>'
                );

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

    // ============== STATUS COLOR ==============
    function applyStatusColor($row) {

        const $select = $row.find('.status-select');
        const val = $select.val();

        $select.removeClass(
            'pending shipped delivered ' +
            'status-pending status-shipped status-delivered'
        );

        if (val === 'Pending') {
            $select.addClass('pending status-pending');
        }

        if (val === 'Shipped') {
            $select.addClass('shipped status-shipped');
        }

        if (val === 'Delivered') {
            $select.addClass('delivered status-delivered');
        }
    }

    // INIT ON LOAD
    $('.gs-row').each(function () {
        applyStatusColor($(this));
    });

    // CHANGE INSTANT
    $(document).on('change', '.status-select', function () {
        applyStatusColor($(this).closest('.gs-row'));
    });

});
</script>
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

    <td>
        <input type="text" name="quantity"
               value="${note.quantity!}" class="editable" readonly/>
    </td>

    <td>
        <input type="datetime-local"
               name="actualDeliveryDate"
               class="editable"
               readonly
               <#if note.actualDeliveryDate??>
                   value="${note.actualDeliveryDate?string("yyyy-MM-dd'T'HH:mm")}"
               </#if> />
    </td>

 <td>
    <select name="statusId"
            class="editable status-select
            <#if note.statusId=='Pending'>status-pending</#if>
            <#if note.statusId=='Shipped'>status-shipped</#if>
            <#if note.statusId=='Delivered'>status-delivered</#if>"
            disabled>

        <option value="Pending"
            <#if note.statusId=="Pending">selected</#if>>
            Pending
        </option>

        <option value="Shipped"
            <#if note.statusId=="Shipped">selected</#if>>
            Shipped
        </option>

        <option value="Delivered"
            <#if note.statusId=="Delivered">selected</#if>>
            Delivered
        </option>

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
