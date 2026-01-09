

<style>
/* Root Variables */
:root {
    --primary: #1e3a8a;
    --primary-dark: #1e3a8a;
    --surface: #ffffff;
    --background: #f8fafc;
    --border: #e5e7eb;
    --text: #1f2937;
    --subtext: black;
    --label-w: 150px;
    --gap: 20px;
    --radius: 14px;
    --card-radius: 18px;
    --transition: 0.25s ease;
    --shadow-soft: 0 4px 16px rgba(0,0,0,0.06);
    --shadow-hover: 0 6px 20px rgba(0,0,0,0.10);
}

/* Container */
.app-container {
    max-width: 1200px;
    margin: auto;
    padding: 24px;
}

/* Header */
.app-header {
    text-align: center;
    background: linear-gradient(135deg, #1e3a8a, #1e3a8a);
    padding: 18px 10px;
    border-radius: 20px 20px 0 0;
    box-shadow: var(--shadow-soft);
}

.app-header h2 {
    color: #fff;
    font-size: 22px;
    font-weight: 700;
    letter-spacing: 0.5px;
    margin: 0;
}

/* Form Wrapper */
.form-wrapper {
    background: var(--surface);
    padding: 32px;
    border-radius: 0 0 20px 20px;
    box-shadow: var(--shadow-soft);
    animation: fadeIn 0.4s ease;
}

/* Card */
.card {
    background: #fff;
    padding: 26px 32px;
    margin-bottom: 26px;
    border-radius: var(--card-radius);
    border: 1px solid var(--border);
    box-shadow: var(--shadow-soft);
    transition: var(--transition);
}

.card:hover {
    box-shadow: var(--shadow-hover);
}

/* Section Titles */
.section-title {
    font-size: 17px;
    font-weight: 700;
    color: var(--primary-dark);
    margin-bottom: 14px;
    padding-bottom: 8px;
    border-bottom: 1px solid var(--border);
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* Grid */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: var(--gap);
}

.grid-2 {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
    gap: var(--gap);
}

/* Labels */
label {
    font-weight: 600;
    font-size: 14px;
    color: var(--subtext);
    margin-bottom: 6px;
}

/* Inputs */
input, select, textarea {
    padding: 12px 14px;
    font-size: 15px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: #fff;
    transition: var(--transition);
}

input:focus, textarea:focus, select:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(0,120,255,0.20);
    outline: none;
}

/* Buttons */
button, .btn-submit {
    padding: 12px 20px;
    font-size: 15px;
    font-weight: 600;
    border-radius: 10px;
    cursor: pointer;
    border: none;
    transition: var(--transition);
}

.btn-submit {
    background: var(--primary);
    color: #fff;
    box-shadow: 0 6px 16px rgba(0,120,255,0.25);
}

.btn-submit:hover {
    background: var(--primary-dark);
    transform: translateY(-2px);
}

/* Add Row Btn */
.btn-add-row {
    background: #1e3a8a;
    color: white;
    padding: 8px 14px;
    border-radius: 8px;
    font-weight: 600;
    transition: 0.2s ease;
}

.btn-add-row:hover {
    background: #1e3a8a;
}

/* ---------------- Inline Label + Input ---------------- */
.form-group {
    display: flex;
    align-items: center;
    gap: 16px;
    margin-bottom: 14px;
}

.form-group label {
    width: var(--label-w);
    margin-bottom: 0;
    white-space: nowrap;
}

/* Make inputs fill the remaining space */
.form-group input,
.form-group select {
    flex: 1;
    width: 100%;
}

/* ---------------- Larger Textarea ---------------- */
.form-group textarea {
    flex: 1;
    width: 100%;
    min-height: 80px;        /* larger textarea */
    padding: 14px 16px;
    font-size: 15px;
}

/* Override for sections where you used &nbsp label */
.form-group label[style*="&nbsp"] {
    width: var(--label-w);
}

/* WHY Rows */
.why-box {
    display: flex;
    flex-direction: column;
    gap: 14px;
}

.why-item {
    display: flex;
}

.why-item input {
    flex: 1;
}


/* Responsive */
@media (max-width: 800px) {
    .section-title {
        font-size: 16px;
    }
    .card {
        padding: 22px;
    }
    .grid {
        grid-template-columns: 1fr;
    }
}

/* Fade Animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(8px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ================= SUMMARY TABLE ================= */

.summary-table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    font-size: 14px;
    background: #fff;
    border-radius: 14px;
    overflow: hidden;
}

/* Table Header */
.summary-table thead th {
    position: sticky;
    top: 0;
    background: #f1f5f9;
    color: #1f2937;
    font-weight: 700;
    text-align: left;
    padding: 14px 12px;
    border-bottom: 1px solid var(--border);
    white-space: nowrap;
}

/* Table Body */
.summary-table tbody td {
    padding: 12px 12px;
    vertical-align: top;
    border-bottom: 1px solid var(--border);
    color: var(--text);
    line-height: 1.45;
}

/* Zebra rows */
.summary-table tbody tr:nth-child(even) {
    background: #fafafa;
}

/* Hover row */
.summary-table tbody tr:hover {
    background: #eef2ff;
    transition: 0.15s ease;
}

/* Last row fix */
.summary-table tbody tr:last-child td {
    border-bottom: none;
}

/* Compact text areas inside table */
.summary-table td small {
    color: #475569;
    font-size: 12px;
}

/* Status badge */
.status-badge {
    display: inline-block;
    padding: 4px 10px;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.4px;
}

/* Status colors (neutral, no background overload) */
.status-open {
    color: #b45309;
}

.status-closed {
    color: #15803d;
}

/* ================= FILTER CARD IMPROVEMENTS ================= */

/* Tighten filter inputs */
.card form .form-group input {
    height: 42px;
}

/* Align Print button */
.card form button.btn-submit {
    min-width: 160px;
}

/* ================= SECTION TITLE POLISH ================= */

.section-title {
    font-size: 16px;
    font-weight: 700;
    letter-spacing: 0.3px;
}

/* ================= FOOTER INPUT ALIGNMENT ================= */

.card .grid .form-group {
    align-items: center;
}

/* ================= EMPTY STATE ================= */

.empty-state {
    padding: 28px;
    text-align: center;
    font-size: 15px;
    color: #64748b;
}



    </style>

<div class="app-container">

    <!-- HEADER -->
    <header class="app-header">
        <h2>Internal Audit NC Summary</h2>
    </header>

    <main class="form-wrapper">

        <form method="post"
              action="<@ofbizUrl>printInternalAuditNCSummary</@ofbizUrl>"
              target="_blank">
    <!-- ================= FILTER CARD ================= -->
    <section class="card">

            <div class="grid">
                <div class="form-group">
                    <label>REC NO</label>
                    <input type="text" name="iqaSumRecNo"/>
                </div>
            </div>

            <div class="grid">
                <div class="form-group">
                    <label>IQA NO</label>
                    <input type="text" name="iqaNo"/>
                </div>

                <div class="form-group">
                    <label>DATE OF AUDIT</label>
                    <input type="date" name="auditDate"/>
                </div>

                <div class="form-group">
                    <label>TOTAL NC</label>
                    <input type="text" value="${totalNC!0}" readonly/>
                </div>
            </div>
    </section>

    <!-- ================= SUMMARY TABLE CARD ================= -->
    <section class="card">
        <div class="section-title">
            NC Summary List
        </div>

        <div style="overflow-x:auto;">
        <table class="summary-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>NC Rec No</th>
                    <th>Rec Date</th>
                    <th>Process</th>
                    <th>Department</th>
                    <th>Clause</th>
                    <th>NC Description</th>
                    <th>Root Cause</th>
                    <th>Corrective Action</th>
                    <th>Responsibility / Target</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
            <#if summaryList?? && summaryList?size gt 0>
                <#list summaryList as row>
                <tr>
                    <td align="center">${row.slNo}</td>
                    <td>${row.recNo!""}</td>
                    <td>${row.recDate!""}</td>
                    <td>${row.process!""}</td>
                    <td>${row.department!""}</td>
                    <td>${row.clause!""}</td>
                    <td>${row.ncDesc!""}</td>
                    <td>${row.rootCause!""}</td>
                    <td>${row.correctiveAction!""}</td>
                    <td>
                        ${row.who!""}<br/>
                        <small>${row.targetDate!""}</small>
                    </td>
                    <td>${row.status!""}</td>
                </tr>
                </#list>
            <#else>
                <tr>
                    <td colspan="11" align="center">
                        No NC records found
                    </td>
                </tr>
            </#if>
            </tbody>
        </table>
        </div>
    </section>

    <!-- ================= FOOTER CARD ================= -->
    <section class="card">
        <div class="section-title">
            Approval
        </div>

        <div class="grid">
            <div class="form-group">
                <label>Prepared By</label>
                <input type="text" name="preparedBy"/>
            </div>

            <div class="form-group">
                <label>Reviewed By</label>
                <input type="text" name="reviewedBy"/>
            </div>

            <div class="form-group">
                <label>Approved By</label>
                <input type="text" name="approvedBy"/>
            </div>
        </div>
    </section>
            <div style="margin-top:16px; text-align:right;">
                <button type="submit" class="btn-submit">
                    Print PDF
                </button>
            </div>

        </form>
    </main>
</div>
