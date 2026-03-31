    <#-- ================================================= -->
    <#-- Display Maps (DB CODE → UI LABEL) -->
    <#-- ================================================= -->

    <#assign SERIES_TYPE_LABELS = {
        "QUO": "Quotation",
        "RFQ": "Request For Quotation",
        "PO" : "Purchase Order",
        "SO" : "Sales Order",
        "WO" : "Work Order",
        "LEAD": "Lead"
    } />

    <#assign COMMENT_LABELS = {
        "RM"   : "RAW MATERIAL",
        "BO"   : "BO ITEMS",
        "MS"   : "MATERIAL STORES / CONSUMABLES",
        "ASSET": "IYAPPAN ENGG INDUSTRIES / ASSET",
        "MW"   : "MARKETING WANDFLUH",
        "SUB"  : "SUBCONTRACT",
        "S": "SERVICING",
        "R" : "REGULAR",
        "N" : "NEW PRODUCT DEVELOPMENT",
        "W"  : "MARKETING WANDFLUH",
        "BUD" : "BUDGETORY"
    } />

    <h2>Create Number Series</h2>

    <!-- ================================================= -->
    <!-- Create / Update Form -->
    <!-- ================================================= -->
    <div class="card">
    <form id="numberSeriesForm"
        method="post"
        action="<@ofbizUrl>createNumberSeries</@ofbizUrl>">

        <input type="hidden" name="genId" id="genId"/>

        <div class="number-series-wrapper">

            <!-- Series Type -->
            <div class="field-row">
                <label>Series Type</label>
                <select id="seriesType" name="seriesType" required>
                    <option value="">-- Select Series Type --</option>
                    <option value="QUO">Quotation</option>
                    <option value="RFQ">Request For Quotation</option>
                    <option value="PO">Purchase Order</option>
                    <option value="SO">Sales Order</option>
                    <option value="WO">Work Order</option>
                    <option value="LEAD">Lead</option>
                </select>
            </div>

            <!-- Series -->
            <div class="field-row">
                <label>Series</label>
                <input type="text"
                    id="series"
                    name="series"
                    required
                    placeholder="Example: IY/PO/RM"/>
            </div>

            <!-- Comment -->
            <div class="field-row">
                <label>Series Comment</label>
                <select id="seriesComment" name="seriesComment" required>
                    <option value="">-- Select --</option>
                    <!-- Normal Series Type Comments -->
        <option value="RM" class="normal-comment">RAW MATERIAL(RM)</option>
        <option value="BO" class="normal-comment">BroughtOut ITEMS(BO)</option>
        <option value="MS" class="normal-comment">MATERIAL STORES / CONSUMABLES(MS)</option>
        <option value="ASSET" class="normal-comment">IYAPPAN ENGG INDUSTRIES / ASSET</option>
        <option value="SUB" class="normal-comment">SUBCONTRACT</option>

        <!-- LEAD Type Comments -->
        <option value="S" class="lead-comment">SERVICING(S)</option>
        <option value="R" class="lead-comment">REGULAR(R)</option>
        <option value="N" class="lead-comment">NEW PRODUCT DEVELOPMENT(N)</option>
        <option value="W" class="lead-comment">MARKETING WANDFLUH(W)</option>
        <option value="BUD" class="lead-comment">BUDGETORY(BUD)</option>
                </select>
            </div>

            <!-- Buttons -->
            <div class="field-row">
                <button type="submit" id="submitBtn">Save Number Series</button>
                <button type="button" id="cancelBtn" class="secondary" style="display:none">
                    Cancel
                </button>
            </div>

        </div>
    </form>
    </div>
<#-- ================================================= -->
<#-- List -->
<#-- ================================================= -->
<h3>List of Number Series</h3>

<div class="card table-wrapper">
<table>
    <thead>
        <tr>
            <th>Gen ID</th>
            <th>Series Type</th>
            <th>Series</th>
            <th>Comment</th>
            <th>Action</th>
        </tr>
    </thead>

<tbody>
<#if seriesList?has_content>

    <#list seriesList as s>

        <#-- CLEAN VALUES -->
        <#assign type = (s.seriesType!)?string?trim>
        <#assign comment = (s.seriesComment!)?string?trim>

        <tr>

            <!-- Gen ID -->
            <td>${s.genId}</td>

            <!-- Series Type -->
            <td>
                <span class="badge">
                    ${SERIES_TYPE_LABELS[type]?if_exists!type!"N/A"}
                </span>
            </td>

            <!-- Series -->
            <td>${s.series!""}</td>

            <!-- Comment -->
            <td>
                ${COMMENT_LABELS[comment]?if_exists!comment!"-"}
            </td>

            <!-- Actions -->
            <td>
                <button class="edit-btn"
                    data-id="${s.genId}"
                    data-type="${type}"
                    data-series="${s.series!""}"
                    data-comment="${comment!""}">
                    Edit
                </button>

                <button class="delete-btn"
                    data-id="${s.genId}">
                    Delete
                </button>
            </td>

        </tr>

    </#list>

<#else>

    <tr>
        <td colspan="5" class="empty-row">No Number Series Found</td>
    </tr>

</#if>
</tbody>

</table>
</div>

    <!-- ================================================= -->
    <!-- Styles -->
    <!-- ================================================= -->
    <style>
    :root {
        --primary:#4a7ff3;
        --primary-dark:#355fd8;
        --bg:#f5f7fb;
        --card:#ffffff;
        --text:#243044;
        --muted:#7c8ca5;
        --radius:14px;
    }

    body {
        font-family: Inter, Segoe UI, Roboto, Arial;
        background: linear-gradient(180deg,#f7f9fe,#eef2f9);
        color: var(--text);
    }

    h2 { font-size:26px; font-weight:700; }
    h3 { margin:28px 0 14px; }

    .card {
        background: var(--card);
        border-radius: var(--radius);
        padding: 26px 28px;
        margin-bottom: 28px;
        box-shadow: 0 12px 30px rgba(30,60,120,0.15);
    }

    .number-series-wrapper {
        display:grid;
        grid-template-columns: repeat(auto-fit,minmax(240px,1fr));
        gap:22px;
    }

    label {
        font-size:13px;
        font-weight:600;
        color:var(--muted);
        margin-bottom:6px;
    }

    input, select {
        padding:12px 14px;
        border-radius:10px;
        border:1px solid #dce3f1;
        font-size:14px;
    }

    input:focus, select:focus {
        outline:none;
        border-color:var(--primary);
        box-shadow:0 0 0 4px rgba(74,127,243,0.15);
    }

    button {
        background: linear-gradient(135deg,var(--primary),#6b9cff);
        color:#fff;
        padding:12px 26px;
        border-radius:10px;
        border:none;
        font-weight:600;
        cursor:pointer;
    }

    button.secondary {
        background:#eef2fa;
        color:#243044;
    }

    .table-wrapper { overflow-x:auto; }

    table {
        width:100%;
        border-collapse:separate;
        border-spacing:0 12px;
    }

    thead th {
        font-size:13px;
        color:var(--muted);
        padding:0 14px 10px;
    }

    tbody tr {
        background:#fff;
        border-radius:12px;
        box-shadow:0 10px 22px rgba(0,0,0,0.1);
    }

    tbody td {
        padding:14px;
        font-size:14px;
    }

    .badge {
        background: linear-gradient(135deg,#eef3ff,#dbe6ff);
        color:var(--primary-dark);
        padding:6px 12px;
        border-radius:20px;
        font-weight:600;
        font-size:12px;
    }

    .edit-btn {
        background:#eef3ff;
        color:var(--primary-dark);
        padding:8px 14px;
        border-radius:8px;
        font-weight:600;
    }

    .empty-row {
        text-align:center;
        color:var(--muted);
        font-style:italic;
    }
    .delete-btn {
        background: #ffe9e9;
        color: #d83434;
        padding: 8px 14px;
        border-radius: 8px;
        font-weight: 600;
        margin-left: 8px;
    }

    .delete-btn:hover {
        background: #ffd4d4;
    }

    </style>
    <script>
const form = document.getElementById("numberSeriesForm");
const genId = document.getElementById("genId");
const submitBtn = document.getElementById("submitBtn");
const cancelBtn = document.getElementById("cancelBtn");

const seriesType = document.getElementById("seriesType");
const series = document.getElementById("series");
const seriesComment = document.getElementById("seriesComment");

/* ================= EDIT ================= */
document.querySelectorAll(".edit-btn").forEach(btn => {
    btn.onclick = () => {

        console.log("===== EDIT CLICKED =====");
        console.log("Dataset:", btn.dataset);

        genId.value = btn.dataset.id;
        seriesType.value = btn.dataset.type;
        series.value = btn.dataset.series;
        seriesComment.value = btn.dataset.comment;

        // IMPORTANT: Apply filter AFTER setting value
        filterComments();

        submitBtn.textContent = "Update Number Series";
        form.action = "<@ofbizUrl>updateNumberSeries</@ofbizUrl>";
        cancelBtn.style.display = "inline-block";

        window.scrollTo({ top:0, behavior:"smooth" });
    };
});

/* ================= CANCEL ================= */
cancelBtn.onclick = () => {
    console.log("===== CANCEL CLICKED =====");

    form.reset();
    genId.value = "";

    submitBtn.textContent = "Save Number Series";
    form.action = "<@ofbizUrl>createNumberSeries</@ofbizUrl>";
    cancelBtn.style.display = "none";

    // Reset filter UI
    filterComments();
};

/* ================= DELETE ================= */
document.querySelectorAll(".delete-btn").forEach(btn => {
    btn.onclick = () => {
        const id = btn.dataset.id;

        console.log("===== DELETE CLICKED =====");
        console.log("Deleting ID:", id);

        if (confirm("Are you sure you want to delete this Number Series?")) {
            window.location.href =
                "<@ofbizUrl>deleteNumberSeries</@ofbizUrl>?genId=" + id;
        }
    };
});

/* ================= FORM SUBMIT DEBUG ================= */
form.addEventListener("submit", function(e) {

    console.log("===== FORM SUBMIT =====");

    console.log("Gen ID:", genId.value);
    console.log("Series Type:", seriesType.value);
    console.log("Series:", series.value);
    console.log("Series Comment:", seriesComment.value);
    console.log("Form Action:", form.action);

    //  Ensure value is correctly picked
    const selectedOption = seriesType.options[seriesType.selectedIndex];
    console.log("Selected Option Object:", selectedOption);

    if (!seriesType.value) {
        console.error(" ERROR: Series Type is EMPTY. Form may not submit correctly.");
    }

    //  Full payload check
    const formData = new FormData(form);

    console.log("===== FULL FORM DATA =====");
    formData.forEach((value, key) => {
        console.log(key + ":", value);
    });

    //  Uncomment for debugging (stops backend)
    // e.preventDefault();
});

/* ================= FILTER COMMENTS ================= */
const seriesTypeSelect = document.getElementById("seriesType");
const seriesCommentSelect = document.getElementById("seriesComment");

function filterComments() {

    const selectedType = seriesTypeSelect.value;

    console.log("===== FILTER COMMENTS =====");
    console.log("Selected Type:", selectedType);

    document.querySelectorAll("#seriesComment option").forEach(option => {

        if (option.value === "") return;

        // ✅ CASE 1: Nothing selected → show all
        if (!selectedType) {
            option.style.display = "block";
            return;
        }

        // ✅ CASE 2: RFQ → SHOW ALL OPTIONS 🔥
        if (selectedType === "RFQ") {
            option.style.display = "block";
            return;
        }

        // ✅ CASE 3: LEAD → only lead comments
        if (selectedType === "LEAD") {
            option.style.display = option.classList.contains("lead-comment")
                ? "block"
                : "none";
            return;
        }

        // ✅ CASE 4: QUO → only normal comments (optional, adjust if needed)
        if (selectedType === "QUO") {
            option.style.display = option.classList.contains("normal-comment")
                ? "block"
                : "none";
            return;
        }

        // ✅ CASE 5: Others → normal comments
        option.style.display = option.classList.contains("normal-comment")
            ? "block"
            : "none";
    });

    // Ensure selected value is still valid
    const selectedComment = seriesCommentSelect.value;

    const visibleOption = Array.from(seriesCommentSelect.options).find(
        opt => opt.value === selectedComment && opt.style.display !== "none"
    );

    if (!visibleOption) {
        seriesCommentSelect.value = "";
    }
}

/* ================= EVENTS ================= */
seriesTypeSelect.addEventListener("change", () => {
    console.log("===== SERIES TYPE CHANGED =====");
    filterComments();
});

window.addEventListener("load", () => {
    console.log("===== PAGE LOADED =====");

    // Initial filter
    filterComments();
});
</script>