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

    <!-- ================================================= -->
    <!-- List -->
    <!-- ================================================= -->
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
                <tr>
                    <td>${s.genId}</td>

                    <td>
                        <span class="badge">
                            ${SERIES_TYPE_LABELS[s.seriesType]!s.seriesType}
                        </span>
                    </td>

                    <td>${s.series}</td>

                    <td>
                        ${COMMENT_LABELS[s.seriesComment]!s.seriesComment}
                    </td>

                    <td>
                        <button class="edit-btn"
                            data-id="${s.genId}"
                            data-type="${s.seriesType}"
                            data-series="${s.series}"
                            data-comment="${s.seriesComment!""}">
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

    <!-- ================================================= -->
    <!-- JavaScript -->
    <!-- ================================================= -->
    <script>
    const form = document.getElementById("numberSeriesForm");
    const genId = document.getElementById("genId");
    const submitBtn = document.getElementById("submitBtn");
    const cancelBtn = document.getElementById("cancelBtn");

    document.querySelectorAll(".edit-btn").forEach(btn => {
        btn.onclick = () => {
            genId.value = btn.dataset.id;
            seriesType.value = btn.dataset.type;
            series.value = btn.dataset.series;
            seriesComment.value = btn.dataset.comment;

            submitBtn.textContent = "Update Number Series";
            form.action = "<@ofbizUrl>updateNumberSeries</@ofbizUrl>";
            cancelBtn.style.display = "inline-block";
            window.scrollTo({ top:0, behavior:"smooth" });
        };
    });

    cancelBtn.onclick = () => {
        form.reset();
        genId.value = "";
        submitBtn.textContent = "Save Number Series";
        form.action = "<@ofbizUrl>createNumberSeries</@ofbizUrl>";
        cancelBtn.style.display = "none";
    };
    document.querySelectorAll(".delete-btn").forEach(btn => {
        btn.onclick = () => {
            const id = btn.dataset.id;

            if (confirm("Are you sure you want to delete this Number Series?")) {
                window.location.href =
                    "<@ofbizUrl>deleteNumberSeries</@ofbizUrl>?genId=" + id;
            }
        };
    });
    const seriesTypeSelect = document.getElementById("seriesType");
    const seriesCommentSelect = document.getElementById("seriesComment");

    function filterComments() {

        const selectedType = seriesTypeSelect.value;

        // Reset selection
        seriesCommentSelect.value = "";

        document.querySelectorAll("#seriesComment option").forEach(option => {

            if (option.value === "") return; // Skip placeholder

            if (selectedType === "LEAD" || selectedType === "QUO") {
                // Show only lead comments
                option.style.display = option.classList.contains("lead-comment")
                    ? "block"
                    : "none";
            } else {
                // Show only normal comments
                option.style.display = option.classList.contains("normal-comment")
                    ? "block"
                    : "none";
            }
        });
    }

    // Run when dropdown changes
    seriesTypeSelect.addEventListener("change", filterComments);

    // Run once on page load (important for edit mode)
    window.addEventListener("load", filterComments);

    </script>

    <!-- ================================================= -->
    <!-- Alerts -->
    <!-- ================================================= -->
    <script>
    <#if requestAttributes._EVENT_MESSAGE_??>
    alert("${requestAttributes._EVENT_MESSAGE_}");
    </#if>
    <#if requestAttributes._ERROR_MESSAGE_??>
    alert("${requestAttributes._ERROR_MESSAGE_}");
    </#if>
    </script>
