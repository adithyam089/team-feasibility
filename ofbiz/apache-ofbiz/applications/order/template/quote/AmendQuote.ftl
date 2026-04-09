<#-- ===================== -->
<#-- Amend Button -->
<#-- ===================== -->
<#if quote?has_content && (quote.statusId == "QUO_APPROVED" || quote.statusId == "QUO_ORDERED")>
    <button onclick="openAmendPopup()" class="btn-primary">
        Amend Quote
    </button>
</#if>


<#-- ===================== -->
<#-- Modal -->
<#-- ===================== -->
<div id="amendModal" class="overlay">

    <div class="modal-box">

        <!-- Header -->
        <div class="header">
            <span>Quote Amendment History</span>
        </div>

        <!-- Body -->
        <div class="body">

   <table class="table">
    <tr>
        <th>Version</th>
        <th>Date</th>
        <th>Remarks</th>
        <th>Author</th>
    </tr>

    <!-- ROOT QUOTE -->
    <#if rootQuote??>
        <tr>
            <td>
                <a href="ViewQuote?quoteId=${rootQuote.quoteId!}">
                    ${rootQuote.quoteId!}
                </a>
            </td>
            <td>${(rootQuote.issueDate?string("dd-MMM-yyyy HH:mm"))!''}</td>
            <td>Initial</td>
            <td>${userLogin.userLoginId!}</td>
        </tr>
    </#if>

    <!-- ALL AMENDMENTS -->
    <#if amendments?has_content>
        
        <#-- OPTIONAL: Sort by date -->
        <#assign sortedAmendments = amendments?sort_by("createdDate")>

        <#list sortedAmendments as amend>
            <tr>
                <td>
                    <a href="ViewQuote?quoteId=${amend.amendedQuoteId!}">
                        ${amend.amendedQuoteId!}
                    </a>
                </td>
                <td>${(amend.createdDate?string("dd-MMM-yyyy HH:mm"))!''}</td>
                <td>${amend.remarks!''}</td>
                <td>${amend.author!''}</td>
            </tr>
        </#list>
    </#if>
</table>

            <!-- ✅ FIX: Hidden Quote ID -->
            <input type="hidden" id="quoteId" value="${quote.quoteId!}"/>

            <label>Remarks</label>
            <textarea id="remarks" placeholder="Enter remarks"></textarea>

        </div>

        <!-- Footer -->
        <div class="footer">
            <button onclick="closeAmendPopup()" class="btn cancel">Cancel</button>
            <button onclick="submitAmend()" class="btn submit">Create Amendment</button>
        </div>

    </div>
</div>


<#-- ===================== -->
<#-- CSS -->
<#-- ===================== -->
<style>
/* ================= BUTTON ================= */
.btn-primary {
    padding: 10px 18px;
    background: linear-gradient(135deg, #173384, #173384);
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
    transition: 0.3s;
}
.btn-primary:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

/* ================= OVERLAY ================= */
.overlay {
    display: none;
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.65);
    backdrop-filter: blur(4px);
    z-index: 9999;
}

/* ================= MODAL ================= */
.modal-box {
    width: 700px;
    max-height: 80vh; /* 🔥 FIXED HEIGHT */
    background: #ffffff;
    border-radius: 12px;
    margin: 80px auto;
    box-shadow: 0 10px 40px rgba(0,0,0,0.3);
    overflow: hidden;

    display: flex;            /* 🔥 IMPORTANT */
    flex-direction: column;   /* 🔥 IMPORTANT */

    animation: fadeIn 0.3s ease;
}

/* Animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ================= HEADER ================= */
.header {
    background: linear-gradient(135deg, #173384, #173384);
    color: white;
    padding: 14px 18px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 16px;
    font-weight: 600;
    flex-shrink: 0; /* 🔥 prevents shrinking */
}

.close-btn {
    border: none;
    background: rgba(255,255,255,0.2);
    color: white;
    font-size: 18px;
    cursor: pointer;
    border-radius: 50%;
    width: 28px;
    height: 28px;
    transition: 0.2s;
}
.close-btn:hover {
    background: rgba(255,255,255,0.4);
}

/* ================= BODY ================= */
.body {
    padding: 20px;
    overflow-y: auto;   /* 🔥 SCROLL ENABLED */
    flex: 1;            /* 🔥 TAKE REMAINING SPACE */
}

/* ================= TABLE ================= */
.table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 20px;
    font-size: 13px;
}

/* Sticky header (🔥 BONUS UX) */
.table th {
    background: #dfe6f7;
    color: #2d4aa0;
    font-weight: 600;
    padding: 10px;
    border-bottom: 2px solid #dfe3f0;
    text-align: left;
    position: sticky;   /* 🔥 */
    top: 0;             /* 🔥 */
    z-index: 2;
}

.table td {
    padding: 10px;
    border-bottom: 1px solid #eee;
}

.table tr:hover {
    background: #f9faff;
}

/* Links */
.table a {
    color: #4e73df;
    font-weight: 500;
    text-decoration: none;
}
.table a:hover {
    text-decoration: underline;
}

/* ================= TEXTAREA ================= */
textarea {
    width: 100%;
    height: 80px;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    resize: none;
    transition: 0.2s;
}
textarea:focus {
    border-color: #4e73df;
    outline: none;
    box-shadow: 0 0 6px rgba(78,115,223,0.2);
}

/* Label */
label {
    font-weight: 600;
    margin-bottom: 6px;
    display: block;
}

/* ================= FOOTER ================= */
.footer {
    padding: 15px 20px;
    text-align: right;
    border-top: 1px solid #eee;
    background: #fafbff;

    position: sticky;  /* 🔥 FIX BUTTON POSITION */
    bottom: 0;
    flex-shrink: 0;
}

/* Buttons */
.btn {
    padding: 8px 16px;
    border: none;
    cursor: pointer;
    border-radius: 6px;
    font-weight: 600;
    transition: 0.3s;
}

.cancel {
    background: #ccc;
}
.cancel:hover {
    background: #b5b5b5;
}

.submit {
    background: linear-gradient(135deg, #173384, #173384);
    color: white;
}
.submit:hover {
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}
</style>


<#-- ===================== -->
<#-- JS -->
<#-- ===================== -->
<script>
function openAmendPopup() {
    document.getElementById("amendModal").style.display = "block";
}

function closeAmendPopup() {
    document.getElementById("amendModal").style.display = "none";
}

function submitAmend() {

    var quoteField = document.getElementById("quoteId");
    var remarksField = document.getElementById("remarks");

    if (!quoteField) {
        alert("quoteId not found");
        return;
    }

    if (!remarksField) {
        alert("remarks field not found");
        return;
    }

    var quoteId = quoteField.value;
    var remarks = remarksField.value;

    if (!remarks.trim()) {
        alert("Please enter remarks");
        return;
    }

    $.ajax({
        url: "amendQuote",
        type: "POST",
        data: {
            quoteId: quoteId,
            remarks: remarks
        },
        success: function () {
            alert("Amendment created successfully");
            location.reload();
        },
        error: function () {
            alert("Error while creating amendment");
        }
    });
}
</script>