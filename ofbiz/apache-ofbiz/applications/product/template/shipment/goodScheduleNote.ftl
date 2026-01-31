<#-- Safe defaults -->
<#assign orderHeader = orderHeader!{} >
<#assign orderHeaderAndRoles = orderHeaderAndRoles!{} >
<#assign shipGroups = shipGroups![] >
<#assign goodsNotes = goodsNotes![] >
<#assign allGSNotes = allGSNotes![] >
<#assign requirements = requirements![] >

<!-- Font Awesome & jQuery -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.0/jquery.min.js"></script>
<!-- jsPDF & AutoTable -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.23/jspdf.plugin.autotable.min.js"></script>

<style>
    body {
        background: #f4f7fb;
        opacity: 0;
        animation: fadeIn 0.7s ease-in forwards;
    }
    @keyframes fadeIn { from {opacity:0;} to {opacity:1;} }

    .card { max-width: 1150px; margin: 25px auto; padding: 28px 38px;
        border-radius: 16px; background: #fff; box-shadow: 0 8px 24px rgba(0,0,0,0.08);
        animation: slideUp 0.8s ease-out; }
    @keyframes slideUp { 0%{opacity:0; transform:translateY(40px);} 100%{opacity:1; transform:translateY(0);} }

    .card h2 { text-align: center; font-size: 26px; font-weight: 700; color: #173387; margin-bottom: 20px; letter-spacing: 0.5px; }
    .card h3 { font-size: 18px; font-weight: 600; margin: 24px 0 14px; color: #173387; border-left: 4px solid #173387; padding-left: 10px; }

    .form-row { display:flex; flex-wrap:wrap; gap:18px; margin-bottom:16px; }
    .form-row div { flex:1; min-width:220px; }
    label { font-size:13px; font-weight:600; margin-bottom:5px; display:block; color:#0d47a1; }

    input[type="text"], input[type="date"], input[type="datetime-local"], input[type="number"], select {
        width:100%; padding:9px 12px; border:1px solid #cfd8dc;
        border-radius:8px; font-size:13px; background:#fafafa; transition:all 0.3s ease; }
    input:focus, select:focus { border-color:#1976d2; background:#fff; box-shadow:0 0 8px rgba(25,118,210,0.25); transform:scale(1.01); }

    .flip-btn { background:#173387; color:#fff; padding:12px 26px; border:none; border-radius:8px; cursor:pointer; font-weight:600; font-size:14px; display:inline-flex; align-items:center; gap:8px; transition:transform 0.25s ease, background 0.25s ease; }
    .flip-btn:hover { background:#1565c0; transform:translateY(-3px) rotateX(10deg); }
    .flip-btn i { font-size:14px; }

    button[type="submit"], #saveAllBtn { background:#173387; color:#fff; padding:12px 28px; border:none; border-radius:8px; font-size:14px; font-weight:600; transition:transform 0.25s ease, background 0.25s ease; }
    button[type="submit"]:hover, #saveAllBtn:hover { background:#0587c8; transform:translateY(-3px) scale(1.02); }
    

    .table { width:100%; border-collapse:collapse; margin-top:12px; font-size:13px; border-radius:10px; overflow:hidden; }
    .table th, .table td { border:1px solid #e0e0e0; padding:10px; text-align:center; }
    .table th { background:#173387; color:#fff; font-weight:600; font-size:13px; }
    .table tr:nth-child(even) { background:#f9f9f9; }
    .table tr:hover { background:#eaf3ff; transition:background 0.2s; }

    .success-msg, .error-msg { padding:10px 14px; border-radius:8px; margin-bottom:14px; font-size:13px; animation:fadeIn 0.5s ease; }
    .success-msg { background:#e8f5e9; border:1px solid #c8e6c9; color:#155724; }
    .error-msg { background:#ffebee; border:1px solid #ffcdd2; color:#721c24; }

    .order-row { display:flex; align-items:center; gap:14px; margin:10px 0; padding:10px 14px; background:#173387; border-radius:8px; border:1px solid #e3f2fd; transition:transform 0.2s, box-shadow 0.2s; }
    .order-row:hover { transform:scale(1.01); box-shadow:0 2px 8px rgba(0,0,0,0.05); }
    .order-row span { font-size:13px; font-weight:500; color:#e0e0e0; }
</style>

<div class="card">
    <h2><i class="fas fa-clipboard-list"></i> Goods Schedule Note</h2>
    <div id="ajaxMessage"></div>

    <!-- Search Requirement -->
    <h3><i class="fas fa-search"></i> Search Requirement</h3>
    <form method="get" action="${request.getContextPath()}/control/createGoodScheduleNote">
        <div class="form-row">
            <div><input type="text" name="requirementId" value="${requirementId!}" placeholder="Enter Requirement ID"/></div>
            <input type="hidden" name="orderId" value="${orderId!}"/>
            <div><button type="submit" class="flip-btn"><i class="fas fa-search"></i> Find Requirement</button></div>
        </div>
    </form>
     <!-- Requirement Preview -->
    <#if requirementId?? && requirements?size gt 0>
        <h3><i class="fas fa-list"></i> Requirement Details</h3>
        <table class="table">
            <thead>
                <tr>
                    <th>Requirement ID</th>
                    <th>Product ID</th>
                    <th>Requirement Start Date</th>
                    <th>Required By Date</th>
                     <th>Quantity</th> 
                </tr>
            </thead>
            <tbody>
                <#list requirements as req>
                    <tr>
                        <td>${req.requirementId!}</td>
                        <td>${req.productId!}</td>
                        <td><#if req.requirementStartDate??>${req.requirementStartDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                          <td><#if req.requiredByDate??>${req.requiredByDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td>${req.quantity!}</td> 
                    </tr>
                </#list>
            </tbody>
        </table>
    </#if>

    <!-- Search PO -->
    <form method="get" action="${request.getContextPath()}/control/createGoodScheduleNote">
        <div class="form-row">
            <div><input type="text" name="orderId" value="${orderId!}" placeholder="Enter PO Number"/></div>
            <input type="hidden" name="requirementId" value="${requirementId!}"/>
            <div><button type="submit" class="flip-btn"><i class="fas fa-search"></i> Search PO</button></div>
        </div>
    </form>

    <!-- Order Items -->
    <h3><i class="fas fa-boxes"></i> Order Items</h3>
    <table class="table">
        <thead>
            <tr><th>Item Seq</th><th>Order ID</th><th>Estimated Delivery</th></tr>
        </thead>
        <tbody>
            <#list orderItems as it>
                <tr>
                    <td>${it.orderItemSeqId!}</td>
                    <td>${it.orderId!}</td>
                    <td>${it.estimatedDeliveryDate!}</td>
                </tr>
            </#list>
            <#if orderItems?size == 0>
                <tr><td colspan="3"><i>No items found for this order.</i></td></tr>
            </#if>
        </tbody>
    </table>

    <!-- Mini forms for Goods Schedule Notes -->
    <#list orderItems as it>
        <form class="goodsForm" method="post" action="<@ofbizUrl>createGoodsScheduleNote</@ofbizUrl>">
            <div class="order-row">
                <input type="hidden" name="orderId" value="${orderHeader.orderId!}"/>
                <input type="hidden" name="orderItemSeqId" value="${it.orderItemSeqId!}"/>
                <input type="hidden" name="expectedDeliveryDate"
                       value="<#if it.estimatedDeliveryDate??>${it.estimatedDeliveryDate?string('yyyy-MM-dd\'T\'HH:mm')}</#if>"/>

                <!-- Requirement info -->
                <#if requirements?size gt 0>
                    <#assign req = requirements[0]>
                    <input type="hidden" name="requirementId" value="${req.requirementId!}"/>
                    <input type="hidden" name="productId" value="${req.productId!}"/>
                    <input type="hidden" name="requiredByDate" value="<#if req.requiredByDate??>${req.requiredByDate?string('yyyy-MM-dd\'T\'HH:mm')}</#if>"/>
                    <input type="hidden" name="requirementStartDate" value="<#if req.requirementStartDate??>${req.requirementStartDate?string('yyyy-MM-dd\'T\'HH:mm')}</#if>"/>
                    <input type="hidden" name="quantity" value="${req.quantity!}"/>
                </#if>

                <span><i class="fas fa-cube"></i> Item Seq: ${it.orderItemSeqId!}</span>

                <!-- Manual Actual Delivery Date -->
                <div style="display:inline-flex; align-items:center; gap:6px; margin-right:12px;">
    <span style="font-weight:600; color:#e0e0e0;">Actual Delivery Date:</span>
    <input type="datetime-local" name="actualDeliveryDate" required
           style="padding:6px; border-radius:6px; border:1px solid #cfd8dc; width:400px;"/>
</div>

                <!-- Manual Status Dropdown -->
     <div style="display:inline-flex; align-items:center; gap:12px; margin-right:12px;">
    <!-- Status Label + Dropdown -->
    <div style="display:inline-flex; align-items:center; gap:6px;">
        <span style="font-weight:600; color:#e0e0e0;">Status:</span>
        <select name="statusId" required
            style="padding:6px; border-radius:6px; border:1px solid #cfd8dc; width:250px; color:black;">
            <option value="">-- Select Status --</option>
            <option value="Pending">Submit</option>
            <option value="Shipped">Shipped</option>
            <option value="Delivered">Delivered</option>
        </select>
    </div></div>
            </div>
        </form>
    </#list>


    <button type="button" id="saveAllBtn"><i class="fas fa-save"></i> Save All</button>

    <!-- Toggle buttons -->
    <button type="button" id="toggleNotesBtn" class="flip-btn" style="margin-top:20px;">
        <i class="fas fa-eye"></i> View Saved Notes
    </button>
   

    <!-- Saved GSNotes -->
<div id="savedNotesTable" style="display:none; margin-top:16px;">
        <h3><i class="fas fa-archive"></i> Saved Goods Schedule Notes</h3>
        <table class="table">
            <thead>
                <tr>
                    <th>Requirement ID</th>
                    <th>Product ID</th>
                    <th>Requirement Start Date</th>
                    <th>Required By Date</th>
                    <th>Order Item Seq</th>
                    <th>Quantity</th>
                    <th>Expected</th>
                    <th>Actual</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <#list goodsNotes as note>
                    <tr>
                        <td>${note.requirementId!}</td>
                        <td>${note.productId!}</td>
                        <td><#if note.requirementStartDate??>${note.requirementStartDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td><#if note.requiredByDate??>${note.requiredByDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td>${note.orderItemSeqId!}</td>
                        <td>${note.quantity!}</td>
                        <td><#if note.expectedDeliveryDate??>${note.expectedDeliveryDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td><#if note.actualDeliveryDate??>${note.actualDeliveryDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                     <td class="status-cell">
    <#if note.statusId??>
        <#if note.statusId == "Pending">
            <span style="color:orange; font-weight:600;">Submit</span>
        <#elseif note.statusId == "Shipped">
            <span style="color:blue; font-weight:600;">Shipped</span>
        <#elseif note.statusId == "Delivered">
            <span style="color:green; font-weight:600;">Delivered</span>
        <#else>
            ${note.statusId!}
        </#if>
    </#if>
</td>

                    </tr>
                </#list>
            </tbody>
        </table>
    </div>

    <!-- All GSNotes -->
   <div id="allNotesTable" style=" margin-top:16px;">
        <h3><i class="fas fa-clipboard-list"></i> All Goods Schedule Notes</h3>
        <table id="allNotesTableContent" class="table">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Requirement ID</th>
                    <th>Product ID</th>
                    <th>Requirement Start Date</th>
                     <th>Required By Date</th>
                    <th>Item Seq</th>
                    <th>Quantity</th>
                    <th>Expected</th>
                    <th>Actual</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <#list allGSNotes as note>
                    <tr>
                        <td>${note.orderId!}</td>
                        <td>${note.requirementId!}</td>
                        <td>${note.productId!}</td>
                        <td><#if note.requirementStartDate??>${note.requirementStartDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td><#if note.requiredByDate??>${note.requiredByDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td>${note.orderItemSeqId!}</td>
                        <td>${note.quantity!}</td>
                        <td><#if note.expectedDeliveryDate??>${note.expectedDeliveryDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td><#if note.actualDeliveryDate??>${note.actualDeliveryDate?string("yyyy-MM-dd HH:mm")}</#if></td>
                        <td class="status-cell">
    <#if note.statusId??>
        <#if note.statusId == "Pending">
            <span style="color:orange; font-weight:600;">Submit</span>
        <#elseif note.statusId == "Shipped">
            <span style="color:blue; font-weight:600;">Shipped</span>
        <#elseif note.statusId == "Delivered">
            <span style="color:green; font-weight:600;">Delivered</span>
        <#else>
            ${note.statusId!}
        </#if>
    </#if>
</td>

                    </tr>
                </#list>
            </tbody>
        </table>
    </div>
</div>

<!-- Back button -->
<a href="<@ofbizUrl>FindShipment</@ofbizUrl>" class="flip-btn" style="background:#6c757d; margin-top:20px; display:inline-flex;">
    <i class="fas fa-arrow-left"></i> Back
</a>

<script>
$(document).ready(function(){

    // Save All AJAX with validation
    $('#saveAllBtn').on('click', function(){
        var forms = $('.goodsForm');
        var total = forms.length;
        var savedCount = 0;
        var errors = 0;
        var invalid = false;

        forms.each(function(index, form){
            var actualDate = $(form).find('input[name="actualDeliveryDate"]').val();
            var qty = $(form).find('input[name="quantity"]').val();
            if(!actualDate || !qty){
                invalid = true;
                if(!actualDate) $(form).find('input[name="actualDeliveryDate"]').css("border", "2px solid red");
                if(!qty) $(form).find('input[name="quantity"]').css("border", "2px solid red");
            } else {
                $(form).find('input[name="actualDeliveryDate"]').css("border", "");
                $(form).find('input[name="quantity"]').css("border", "");
            }
        });

        if(invalid){
            $('#ajaxMessage').html('<div class="error-msg"><i class="fas fa-exclamation-triangle"></i> Please fill all fields before saving.</div>');
            return;
        }

        forms.each(function(index, form){
            $.ajax({
                type: "POST",
                url: $(form).attr('action'),
                data: $(form).serialize(),
                success: function(){
                    savedCount++;
                    if(savedCount === total && errors === 0){
                        $('#ajaxMessage').html('<div class="success-msg"><i class="fas fa-check-circle"></i> All notes saved successfully!</div>');
                        $('#savedNotesTable').slideDown();
                        $('#toggleNotesBtn').html('<i class="fas fa-eye-slash"></i> Hide Saved Notes');
                        setTimeout(function(){ location.reload(); }, 800);
                    }
                },
                error: function(){
                    errors++;
                    $('#ajaxMessage').html('<div class="error-msg"><i class="fas fa-exclamation-triangle"></i> Error saving some notes!</div>');
                }
            });
        });
    });

    // Toggle Saved Notes
    $('#toggleNotesBtn').on('click', function(){
        $('#savedNotesTable').slideToggle();
        $(this).html(function(i, html){
            return html.includes("View") ? '<i class="fas fa-eye-slash"></i> Hide Saved Notes'
                                         : '<i class="fas fa-eye"></i> View Saved Notes';
        });
    });

    // Toggle All Notes
    $('#toggleAllNotesBtn').on('click', function(){
        $('#allNotesTable').slideToggle();
        $(this).html(function(i, html){
            return html.includes("View") ? '<i class="fas fa-eye-slash"></i> Hide All Notes'
                                         : '<i class="fas fa-list"></i> View All Notes';
        });
    });

    // Set status cells
 $(document).ready(function(){
    $('#statusSelect').on('change', function(){
        var colorMap = {
            "Pending": "orange",
            "Shipped": "blue",
            "Delivered": "green"
        };
        var selected = $(this).val();
        $(this).css("color", colorMap[selected] || "#000"); // default black
    });
});

    // Export PDF
    $('#exportPdfBtn').on('click', function(){
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();
        doc.text("Goods Schedule Notes", 14, 16);
        doc.autoTable({ html: '#allNotesTableContent', startY: 22 });
        doc.save('GoodsScheduleNotes.pdf');
    });
});
</script>
