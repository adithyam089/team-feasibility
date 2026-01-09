<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->


<style>
/* -------------------------------------
   GLOBAL THEME
-------------------------------------- */


/* -------------------------------------
   CONTAINER / LAYOUT
-------------------------------------- */

.container {
    background: #fff;
    margin: 2rem auto;
    padding: 2rem 2.5rem;
    border-radius: 16px;
    border: 1px solid #e5e7eb;
    box-shadow: 0 4px 30px rgba(0,0,0,0.05);
}

/* -------------------------------------
   HEADER
-------------------------------------- */

.header {
    background-color: #0c2d7c;
    padding: 1.8rem 2rem;
    border-radius: 14px;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 2rem;
}

.header h1 {
    font-size: 2.2rem;
    font-weight: 700;
    margin: 0;
}

.header-info {
    display: flex;
    flex-direction: column;
    gap: 0.8rem;
}

.header-info label {
    font-size: 1.45rem;
    color: #d8e2ff;
}

.header-info input[type="text"],
.header-info input[type="date"] {
    border: none;
    padding: 8px 12px;
    border-radius: 8px;
    //width: 9rem;
    font-size: 1.3rem;
    background: #f3f4f6;
    outline: none;
}

.header-info {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

/* single row, full width */
.header-row {
    display: flex;
    align-items: center;
    gap: 10px;
}

/* inline pairs */
.header-inline {
    display: flex;
    align-items: center;
    gap: 2rem;
}

.header-inline div {
    display: flex;
    flex-direction: row;
    align-items: center;
    gap: 8px;
}

/* inputs look clean + glass style */
.header-info input {
    background: rgba(255,255,255,0.55);
    backdrop-filter: blur(8px);
    border: 1px solid rgba(255,255,255,0.6);
    padding: 8px 12px;
    border-radius: 10px;
    font-size: 1rem;
   // min-width: 140px;
}

.header-info .small-input {
width: 20px; /* good for 1–3 digit numbers */
text-align: center;
}

.qsp-header {
    padding: 20px;
}


.header-left {
    display: flex;
    align-items: center;
    justify-content: flex-start;
    gap: 12px;
    margin-top: 5px;
}

.header-left label {
    color: white;
    font-weight: 600;
    min-width: 120px;
}

.header-left input {
    width: 220px;
    padding: 6px 10px;
    border-radius: 6px;
    border: none;
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    color: white;
    font-weight: 500;
    outline: none;
}


/* -------------------------------------
   SECTION CARDS
-------------------------------------- */

.section-card {
    background: #ffffff;
    padding: 18px 22px;
    margin-bottom: 1.5rem;
    border-radius: 14px;
    border: 1px solid #e3e6ee;
    box-shadow: 0 2px 12px rgba(0,0,0,0.06);
    transition: 0.3s ease;
}

.section-card:hover {
    box-shadow: 0 4px 18px rgba(0,0,0,0.08);
}

.section-title {
    font-size: 18px;
    font-weight: 600;
    color: #0c2d7c;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}

.section-body {
    display: none;
    margin-top: 10px;
}

.section-card.active .section-body {
    display: block;
}

.sub-block label {
    font-size: 14px;
    font-weight: 600;
    color: #0c2d7c;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}

/* -------------------------------------
   TEXTAREAS
-------------------------------------- */

textarea {
    width: 100%;
    padding: 14px;
    background: #f9fafb;
    border: 1px solid #d1d5db;
    border-radius: 10px;
    resize: vertical;
    font-size: 14px;
    transition: 0.3s;
}

textarea:focus {
    outline: none;
    background: #fff;
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.2);
}

/* -------------------------------------
   TABLES
-------------------------------------- */

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 1rem;
    font-size: 1.4rem;
}

th {
    background: #0c2d7c;
    color: white;
    padding: 1rem;
    text-align: center;
    font-weight: 600;
}

td {
    border: 1px solid #e5e7eb;
    padding: 0.75rem;
    background: #ffffff;
}

tbody tr:nth-child(even) {
    background-color: #f9fafc;
}

td .cell-editable {
    background: #fff;
    padding: 8px;
    border-radius: 8px;
    min-height: 28px;
    cursor: pointer;
}

td .cell-editable:hover {
    background: #eef2ff;
}

td .cell-editable:focus {
    background: #e0e7ff;
    outline: none;
}

/* -------------------------------------
   BUTTONS
-------------------------------------- */

button, .submit-btn {
    background: #2563eb;
    padding: 12px 20px;
    color: white;
    border-radius: 10px;
    border: none;
    font-size: 1.4rem;
    cursor: pointer;
    transition: 0.3s ease;
}

button:hover, .submit-btn:hover {
    background: #1e40af;
}

#addRowBtn {
    margin-top: 1rem;
}

/* -------------------------------------
   FOOTER FIELDS
-------------------------------------- */

.footer {
    margin-top: 2rem;
    padding: 1.8rem;
    background: #f3f4f6;
    border-radius: 14px;
    border: 1px solid #e5e7eb;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 1.5rem;
}

.footer label {
    font-size: 1.35rem;
    font-weight: 600;
}

.footer input {
    padding: 10px;
    border: 1px solid #cbd5e1;
    border-radius: 10px;
    background: #fff;
    resize: none;
}

/* -------------------------------------
   MODAL EDITOR
-------------------------------------- */

#editorModal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.45);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 9000;
}

#editorModal.show {
    display: flex;
}

#editorBox {
    background: #ffffff;
    width: 60%;
    max-width: 600px;
    padding: 20px;
    border-radius: 14px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.25);
    animation: scaleIn 0.25s ease;
}

@keyframes scaleIn {
    from { transform: scale(0.85); opacity: 0; }
    to { transform: scale(1); opacity: 1; }
}

/* -------------------------------------
   LOADING OVERLAY
-------------------------------------- */

.loading-overlay {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.45);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 9999;
}

.loading-box {
    background: white;
    padding: 2rem;
    border-radius: 12px;
    text-align: center;
}

.spinner {
    border: 4px solid #e5e7eb;
    border-top: 4px solid #0c2d7c;
    border-radius: 50%;
    width: 40px;
    height: 40px;
    margin: auto;
    animation: spin 1s linear infinite;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}

</style>

<#assign i = 0 />
<#assign secNo = 1 />
<#assign department = {
  "1": "PURCHASE",
  "2": "MARKETING",
  "3": "STORES",
  "4": "PRODUCTION",
  "5": "QUALITY",
  "6": "MAINTENANCE",
  "7": "HR",
  "8": "OUTSOURCING (SUBCONTRACT)",
  "9": "MATERIAL PLANNING",
  "10": "NEW PRODUCT DEVELOPMENT"
} />

<#assign selectedDept = parameters.selectedDept!"" />

<div class="container">

  <!-- ================= HEADER ================= -->
  <header class="header">
    <div class="qsp-header">
      <h1 style="color:white;">Quality System Procedure</h1>

      <div class="header-left">
        <label>Department:</label>
        <input type="text" id="dept" value="${department[selectedDept]!''}" readonly>
      </div>
    </div>

    <#if ramsOutputTitle?has_content>
      <div class="header-info">

        <div class="header-row">
          <label>Doc No:</label>
          <input type="text" id="docId" value="${ramsOutputTitle.docId!""}">
        </div>

        <div class="header-inline">
          <div>
            <label>Issue No./Date:</label>
            <input type="text" class="small-input" id="issueNo" value="${ramsOutputTitle.issueNo!""}">
            <input type="date" id="issueDate" value="${ramsOutputTitle.issueDate!""}">
          </div>
        </div>

        <div class="header-inline">
          <div>
            <label>Rev No./Date:</label>
            <input type="text" class="small-input" id="revision" value="${ramsOutputTitle.revision!""}">
            <input type="date" id="saveDate" value="${ramsOutputTitle.date!""}">
          </div>
        </div>

      </div>
    <#else>
      <div class="header-info">

        <div class="header-row">
          <label>Doc No:</label>
          <input type="text" id="docId">
        </div>

        <div class="header-inline">
          <div>
            <label>Issue No./Date:</label>
            <input type="text" class="small-input" id="issueNo">
            <input type="date" id="issueDate">
          </div>
        </div>

        <div class="header-inline">
          <div>
            <label>Rev No./Date:</label>
            <input type="text" class="small-input" id="revision">
            <input type="date" id="saveDate">
          </div>
        </div>

      </div>
    </#if>
  </header>

  <!-- ================= PURPOSE ================= -->
  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
      ${secNo}. Purpose
    </div>
    <#assign secNo = secNo + 1 />
    <div class="section-body">
      <textarea name="purpose" id="purpose" readonly>${qspMap.PURPOSE!""}</textarea>
    </div>
  </div>

  <!-- ================= SCOPE ================= -->
  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
      ${secNo}. Scope
    </div>
    <#assign secNo = secNo + 1 />
    <div class="section-body">
      <textarea name="scope" id="scope" readonly>${qspMap.SCOPE!""}</textarea>
    </div>
  </div>

  <!-- ================= RESPONSIBILITY ================= -->
  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
      ${secNo}. Responsibility
    </div>
    <#assign secNo = secNo + 1 />
    <div class="section-body">
      <textarea name="responsibility" id="responsibility" readonly>${qspMap.RESPONSIBILITY!""}</textarea>
    </div>
  </div>

  <!-- ================= DEFINITIONS (MAINTENANCE ONLY) ================= -->
  <#if selectedDept == "6">
    <div class="section-card">
      <div class="section-title" onclick="toggleSection(this)">
        ${secNo}. Definitions
      </div>
      <#assign secNo = secNo + 1 />

      <div class="section-body">
        <textarea name="definitions" id="definitions" readonly>${qspMap.DEFINITION!""}</textarea>

        <div class="sub-block">
          <label>Major / Significant Breakdown</label>
          <textarea name="df_majorbreak" id="df_majorbreak" readonly>${qspMap.DEFINITION_MAJOR!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Minor / Non-Significant Breakdown</label>
          <textarea name="df_minorbreak" id="df_minorbreak" readonly>${qspMap.DEFINITION_MINOR!""}</textarea>
        </div>
      </div>
    </div>
  </#if>

  <!-- ================= PROCEDURE ================= -->
  <#assign dept = selectedDept?if_exists!"" />

  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
      ${secNo}. Procedure
    </div>
    <#assign secNo = secNo + 1 />

    <div class="section-body procedure-body">

      <!-- ================= 1. PURCHASE ================= -->
      <#if dept == "1">
        <div class="sub-block">
          <label>Input</label>
          <textarea name="po_input" id="po_input" readonly>${qspMap.PROCEDURE_PO_INPUT!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Issuing Purchase Order</label>
          <textarea name="po_issuing" id="po_issuing" readonly>${qspMap.PROCEDURE_PO_ISSUING!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Supplier Performance Monitoring</label>
          <textarea name="po_supplierPerformance" id="po_supplierPerformance" readonly>
          <#list (qspMap.PROCEDURE_PO_SUPPLIER!"")?split("\\s(?=\\d+\\.)") as line>
${line}
</#list>
         </textarea>
        </div>
      </#if>

      <!-- ================= 2. MARKETING ================= -->
      <#if dept == "2">
        <div class="sub-block">
          <label>Input</label>
          <textarea name="mkt_input" id="mkt_input" readonly>${qspMap.PROCEDURE_MKT_INPUT!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Activity</label>
          <textarea name="mkt_activity" id="mkt_activity" readonly>${qspMap.PROCEDURE_MKT_ACTIVITY!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Output</label>
          <textarea name="mkt_output" id="mkt_output" readonly>${qspMap.PROCEDURE_MKT_OUTPUT!""}</textarea>
        </div>
      </#if>

      <!-- ================= 3. STORES ================= -->
      <#if dept == "3">
        <div class="sub-block">
          <label>4.1 Identification</label>
          <textarea name="stores_identification" id="stores_identification" readonly>${qspMap.PROCEDURE_STORES_IDENTIFICATION!""}</textarea>
        </div>

        <div class="sub-block">
          <label>4.2 Handling</label>
          <textarea name="stores_handling" id="stores_handling" readonly>${qspMap.PROCEDURE_STORES_HANDLING!""}</textarea>
        </div>

        <div class="sub-block">
          <label>4.3 Storage</label>
          <textarea name="stores_storage" id="stores_storage" readonly>${qspMap.PROCEDURE_STORES_STORAGE!""}</textarea>
        </div>

        <div class="sub-block">
          <label>4.4 Receipt of Materials</label>
          <textarea name="stores_receipt" id="stores_receipt" readonly>${qspMap.PROCEDURE_STORES_RECEIPT!""}</textarea>
        </div>
      </#if>

      <!-- ================= 4. PRODUCTION ================= -->
      <#if dept == "4">
        <div class="sub-block">
          <label>Procedure</label>
          <textarea name="prd_procedure" id="prd_procedure" readonly>${qspMap.PROCEDURE_PRD_PROCEDURE!""}</textarea>
        </div>
      </#if>

      <!-- ================= 5. QUALITY ================= -->
      <#if dept == "5">
        <div class="sub-block">
          <label>Acceptance Criteria</label>
          <textarea name="qc_acceptanceCriteria" id="qc_acceptanceCriteria" readonly>${qspMap.PROCEDURE_QC_ACCEPTANCE!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Receiving Inspection</label>
          <textarea name="qc_receiving" id="qc_receiving" readonly>${qspMap.PROCEDURE_QC_RECEIVING!""}</textarea>
        </div>

        <div class="sub-block">
          <label>In-Process Inspection</label>
          <textarea name="qc_inprocess" id="qc_inprocess" readonly>${qspMap.PROCEDURE_QC_INPROCESS!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Final Inspection</label>
          <textarea name="qc_final" id="qc_final" readonly>${qspMap.PROCEDURE_QC_FINAL!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Records</label>
          <textarea name="qc_records" id="qc_records" readonly>${qspMap.PROCEDURE_QC_RECORDS!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Status</label>
          <textarea name="qc_status" id="qc_status" readonly>${qspMap.PROCEDURE_QC_STATUS!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Statistical Techniques</label>
          <textarea name="qc_statistical" id="qc_statistical" readonly>${qspMap.PROCEDURE_QC_STATISTICAL!""}</textarea>
        </div>
      </#if>

      <!-- ================= 6. MAINTENANCE ================= -->
      <#if dept == "6">
        <div class="sub-block">
          <label>Machinery Maintenance</label>
          <textarea name="main_machinery" id="main_machinery" readonly>${qspMap.PROCEDURE_MAIN_MACHINERY!""}</textarea>
        </div>
      </#if>

      <!-- ================= 7. HR ================= -->
      <#if dept == "7">
        <div class="sub-block">
          <label>Selection of Employees</label>
          <textarea name="hr_selectionOfEmployees" id="hr_selectionOfEmployees" readonly>${qspMap.PROCEDURE_HR_SELECTION_OF_EMPLOYEES!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Selection</label>
          <textarea name="hr_selection" id="hr_selection" readonly>${qspMap.PROCEDURE_HR_SELECTION!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Training Need Identification</label>
          <textarea name="hr_trainingNeed" id="hr_trainingNeed" readonly>${qspMap.PROCEDURE_HR_TRAINING_NEED!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Training and Evaluation</label>
          <textarea name="hr_trainingEval" id="hr_trainingEval" readonly>${qspMap.PROCEDURE_HR_TRAINING_EVALUATION!""}</textarea>
        </div>
      </#if>

      <!-- ================= 8. OUTSOURCING ================= -->
      <#if dept == "8">
        <div class="sub-block">
          <label>Input</label>
          <textarea name="outs_input" id="outs_input" readonly>${qspMap.PROCEDURE_OUTS_INPUT!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Production Planning Requisition</label>
          <textarea name="outs_ppr" id="outs_ppr" readonly>${qspMap.PROCEDURE_OUTS_PPR!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Incoming Material</label>
          <textarea name="outs_incoming" id="outs_incoming" readonly>${qspMap.PROCEDURE_OUTS_INCOMING!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Outsource Control</label>
          <textarea name="outs_control" id="outs_control" readonly>${qspMap.PROCEDURE_OUTS_CONTROL!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Output</label>
          <textarea name="outs_output" id="outs_output" readonly>${qspMap.PROCEDURE_OUTS_OUTPUT!""}</textarea>
        </div>
      </#if>

      <!-- ================= 9. MATERIAL PLANNING ================= -->
      <#if dept == "9">
        <div class="sub-block">
          <textarea name="mp_procedure" id="mp_procedure" readonly>${qspMap.PROCEDURE_MP_PROCEDURE!""}</textarea>
        </div>
      </#if>

      <!-- ================= 10. NPD ================= -->
      <#if dept == "10">
        <div class="sub-block">
          <label>NPD Phase I – Sample Run</label>
          <textarea name="npd_phase1" id="npd_phase1" readonly>${qspMap.PROCEDURE_NPD_PHASE1!""}</textarea>
        </div>

        <div class="sub-block">
          <label>NPD Phase II – PPAP Run</label>
          <textarea name="npd_phase2" id="npd_phase2" readonly>${qspMap.PROCEDURE_NPD_PHASE2!""}</textarea>
        </div>

        <div class="sub-block">
          <label>Engineering Change Control</label>
          <textarea name="npd_engineeringChange" id="npd_engineeringChange" readonly>${qspMap.PROCEDURE_NPD_ENGINEERINGCHANGE!""}</textarea>
        </div>
      </#if>

    </div>
  </div>

<#if selectedDept == "6"> 
    <!-- BREAKDOWN MAINTENANCE -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Breakdown Maintenance
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="breakdownMaintenance" id="breakdownMaintenance" readonly>${qspMap.BREAKDOWN_MAINTENANCE!""}</textarea>
        </div>
    </div>

    <!-- POKEYOKE MANAGEMENT -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Pokeyoke Management
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="pokeyoke" id="pokeyoke" readonly>${qspMap.POKEYOKE!""}</textarea>
        </div>
    </div>

    <!-- PREDICTIVE MAINTENANCE -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Predictive Maintenance
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="predictive" id="predictive" readonly>${qspMap.PREDICTIVE!""}</textarea>
        </div>
    </div>

    <!-- MAINTENANCE OBJECTIVES -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Maintenance Objectives
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="objectives" id="objectives" readonly>${qspMap.OBJECTIVES!""}</textarea>
        </div>
    </div>
</#if>

  <!-- ================= DOCUMENTS / RECORDS ================= -->
  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
      ${secNo}. Documents / Records
    </div>
    <#assign secNo = secNo + 1 />

    <div class="section-body">
      <table>
        <thead>
          <tr>
            <th>Sl. No</th>
            <th>Documents and Records</th>
            <th>Identification</th>
            <th>Traceability</th>
          </tr>
        </thead>
        <tbody></tbody>
      </table>

      <button id="addRowBtn" type="button">Add Row</button>
    </div>
  </div>

  <!-- ================= FOOTER ================= -->
  
  <#if ramsOutputTitle?has_content>
  <footer class="footer">
    <div>
      <label>Prepared By</label>
      <input type="text" id="preparer" value="${ramsOutputTitle.prepared!""}">
    </div>

    <div>
      <label>Approved By</label>
      <input type="text" id="approver" value="${ramsOutputTitle.approve!""}">
    </div>
  </footer>
  <#else>
    <footer class="footer">
      <div>
        <label>Prepared By</label>
        <input type="text" id="preparer" >
      </div>

      <div>
        <label>Reviewed By</label>
        <input type="text" id="reviewer" >
      </div>

      <div>
        <label>Approved By</label>
        <input type="text" id="approver" >
      </div>
    </footer>
  </#if>

  <button id="SaveBtn" style="color:white; font-size:1.4rem;">Save</button>
  <button id="editBtn" style="color:white; font-size:1.4rem;">Edit</button>

</div>


<#--  loading  -->
<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving data...</div>
  </div>
</div>

<!-- Popup Editor -->
<div id="editorModal">
  <div id="editorBox">
    <textarea id="editorTextarea"></textarea>
    <div class="editor-buttons">
      <button onclick="closeEditor(true)">Save</button>
    </div>
  </div>
</div>
<script>
editEnable();
  let currentCell = null;

    function toggleSection(el) {
        debugger;
        el.parentElement.classList.toggle("active");
        if ( el.parentElement.classList.contains("active")) {
        setTimeout(() => {
            el.parentElement.querySelectorAll("textarea").forEach(t => {
                autoResizeTextarea(t);
            });
        }, 10);
    }
    }

  function openEditor(cell) {
  currentCell = cell;
  document.getElementById('editorTextarea').value = cell.innerText.trim();
  const modal = document.getElementById('editorModal');
  modal.classList.add('show');
  setTimeout(() => {
    document.getElementById('editorTextarea').focus();
  }, 150);
}

function closeEditor(save) {
  const modal = document.getElementById('editorModal');
  const text = document.getElementById('editorTextarea').value;
    console.log("it working")
  if (save && currentCell) {
    // Split by full stop or double space
    var items = text.split(/\.|\s{2,}/);
     var items = text.split(/\.|\s{2,}/);
    var formattedText = "<ul>";

    for (var i = 0; i < items.length; i++) {
      var item = items[i].trim();
      if (item.length > 0) {
        formattedText += "<li>" + item + "</li>";
      }
    }
    formattedText += "</ul>";

    currentCell.innerHTML  = formattedText;
  }

  modal.classList.remove('show');
  setTimeout(() => {
    modal.style.display = 'none';
  }, 300); // match transition time
}

// Apply to each cell
document.querySelectorAll('.cell-editable').forEach(cell => {
  cell.addEventListener('click', function () {
    const modal = document.getElementById('editorModal');
    modal.style.display = 'flex';
    openEditor(this);
  });
});

// Close on outside click
document.getElementById('editorModal').addEventListener('click', function (e) {
  const editorBox = document.getElementById('editorBox');
  if (!editorBox.contains(e.target)) {
    closeEditor(true);
  }
});
let rowNo=9;
document.getElementById("addRowBtn").addEventListener("click", function () {
  const tbody = document.querySelector("table tbody");
  const newRow = document.createElement("tr");
   // 4 editable divs
  for (let i = 0; i < 4; i++) {
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
    div.contentEditable = "true";
    div.style.padding = "0.7rem";
    div.addEventListener("click", () => openEditor(div));
    td.appendChild(div);
    newRow.appendChild(td);
  } 
  tbody.appendChild(newRow);
});

function editEnable() {
 debugger;
  // Enable all textareas
  document.querySelectorAll("textarea").forEach(t => {
    t.removeAttribute("readonly");
    t.style.background = "#ffffff";
    t.style.border = "1px solid #2563eb";
    document.getElementById("editBtn").style.display="none";
  });

  // Enable header inputs
  const editableInputs = ["docId", "issueNo", "issueDate", "revision", "saveDate"];
  editableInputs.forEach(id => {
    const el = document.getElementById(id);
    if (el) {
      el.removeAttribute("readonly");
      el.style.background = "#ffffff";
      el.style.border = "1px solid #2563eb";
    }
  });

  // Enable footer inputs
  ["preparer","reviewer", "approver"].forEach(id => {
    const el = document.getElementById(id);
    if (el) {
      el.removeAttribute("readonly");
      el.style.background = "#ffffff";
      el.style.border = "1px solid #2563eb";
    }
  });

  // Enable table cells
  document.querySelectorAll("table td").forEach(td => {
    td.setAttribute("contenteditable", "true");
    td.style.background = "#eef2ff";
  });

};
function autoResizeTextarea(textarea) {
    if (!textarea) return;

    textarea.style.height = "auto";
    textarea.style.height = textarea.scrollHeight + "px";
}

document.addEventListener("DOMContentLoaded", () => {
  
const textareaIds = [
        "stores_receipt",
        "stores_storage",
        "stores_handling",
        "stores_identification",
        "po_supplierPerformance",
        "po_issuing",
        "po_input",
        "mkt_output","mkt_activity","mkt_input","prd_procedure",
        "outs_control","outs_incoming","outs_ppr","outs_input",
        "mp_procedure","npd_engineeringChange","npd_phase2","npd_phase1"
    ];

    textareaIds.forEach(id => {
      console.log("it is working")
        const ta = document.getElementById(id);
        if (ta) {
            ta.value = normalizeTextareaContent(ta.value);
        }
    });
function collectQSPData() {
    
    const dataObj = {};

    let tempdocId = document.getElementById("docId")?.value.trim() || "";
    let temprevision = document.getElementById("revision")?.value.trim() || "0";


    docIdNew=tempdocId+"_R"+temprevision;
    // -------------------------------
    // 1. HEADER FIELDS
    // -------------------------------
    dataObj.docId      = docIdNew;
    dataObj.issueNo    = document.getElementById("issueNo")?.value.trim() || "";
    dataObj.issueDate  = document.getElementById("issueDate")?.value || "";
    dataObj.revision   = document.getElementById("revision")?.value.trim() || "";
    dataObj.saveDate   = document.getElementById("saveDate")?.value || "";
    dataObj.preparedBy = document.getElementById("preparer")?.value.trim() || "";
    dataObj.reviewedBy = document.getElementById("reviewer")?.value.trim() || "";
    dataObj.approvedBy = document.getElementById("approver")?.value.trim() || "";
    dataObj.purpose = document.getElementById("purpose")?.value.trim() || "";
    dataObj.scope = document.getElementById("scope")?.value.trim() || "";
    dataObj.responsibility = document.getElementById("responsibility")?.value.trim() || "";
    dataObj.definitions = document.getElementById("definitions")?.value.trim() || "";
    dataObj.breakdownMaintenance = document.getElementById("breakdownMaintenance")?.value.trim() || "";
    dataObj.pokeyoke = document.getElementById("pokeyoke")?.value.trim() || "";
    dataObj.predictive = document.getElementById("predictive")?.value.trim() || "";
    dataObj.objectives = document.getElementById("objectives")?.value.trim() || "";

    const deptField = document.getElementById("dept")?.value || "";
    dataObj.department = deptField;

// -------------------------------------
// 3. DEPARTMENT-WISE PROCEDURES (ARRAY)
// -------------------------------------
const procedure = [];

let stepCounter = 1;

document.querySelectorAll(".procedure-body textarea").forEach(t => {

    const value = t.value.trim();
    if (!value) return;   // skip empty steps
    const label = t.parentElement.querySelector("label")?.innerText.trim() || "";

    procedure.push({
        stepNo: stepCounter++,
        stepTitle: label,
        stepDescription: value
    });
});
    dataObj.procedure = procedure;

    // -------------------------------
    // 4. TABLE ROWS (Documents/Records)
    // -------------------------------
    const tableRows = [];

    document.querySelectorAll("table tbody tr").forEach((row, index) => {
        const cells = row.querySelectorAll("td");
        if (cells.length === 0) return;

        tableRows.push({
            slNo: index + 1,
            document: cells[1]?.innerText.trim() || "",
            identification: cells[2]?.innerText.trim() || "",
            traceability: cells[3]?.innerText.trim() || ""
        });
    });

    dataObj.documents = tableRows;

    return dataObj;
}

document.getElementById("SaveBtn").addEventListener("click", function () {
    let department = document.getElementById("docId")?.value.trim() || "";
    let departmentChecker = document.getElementById("docId")
    if (department == ""){
    departmentChecker.focus();
    departmentChecker.style.outline = "2px solid red"; // optional visual cue
    return ;
  }
    const finalData = collectQSPData();

    console.log("Final Payload ", finalData);

 const payload = JSON.stringify({ qspData : finalData });
    document.getElementById("loadingOverlay").style.display = "flex";

      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/createQSPdata", true);
      xhr.setRequestHeader("Content-Type", "application/json");
      setTimeout
      xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
           document.getElementById("loadingOverlay").style.display = "none";
           document.getElementById("SaveBtn").style.display="none";
           document.getElementById("addRowBtn").style.display="none";
          if (xhr.status === 200) {
           
            console.log("Success:", xhr.responseText);
            alert("Data Stored successfully.");
            window.location.href = "/AuditReport/control/ViewQSPDoc?printdoc=done&docId=" + encodeURIComponent(docIdNew);

          } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
          }
        }
      };
  
      xhr.send(payload); 
});
})
function normalizeTextareaContent(text) {
    if (!text) return "";

    // If NO numbered points → return as-is
    if (!/\d+\./.test(text)) {
        return text;
    }

    // If numbered points exist → format into new lines
    return text
        .replace(/\s+/g, " ")
        .trim()
        .split(/\s(?=\d+\.)/)
        .map(line => line.trim())
        .join("\n\n");
}
</script>


 


