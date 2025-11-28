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

body {
    font-family: "Inter", "Segoe UI", Arial, sans-serif;
    background-color: #f4f6f9;
    margin: 0;
    padding: 0;
    color: #1f2937;
}

/* -------------------------------------
   CONTAINER / LAYOUT
-------------------------------------- */

.container {
    background: #fff;
    max-width: 1200px;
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

<#assign i=0/>
<#assign secNo = 1 />
<#assign department = {
            "1":"PURCHASE",
            "2":"MARKETING",
            "3":"STORES",
            "4":"PRODUCTION",
            "5":"QUALITY",
            "6":"MAINTENANCE",
            "7":"HR",
            "8":"OUTSOURCING (SUBCONTRACT)",
            "9":"MATERIAL PLANNING",
            "10":"New Product Development"
        } />
<#assign selectedDept = parameters.selectedDept!"" />    

<div class="container">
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

        <!-- Row 1: Doc No -->
        <div class="header-row">
            <label>Doc No:</label>
            <input type="text" id="docId" value="${ramsOutputTitle.docId!""}">
        </div>

        <!-- Row 2: Issue No + Issue Date (inline) -->
        <div class="header-inline">
            <div>
                <label>Issue No./Date:</label>
                <input type="text" class="small-input" id="issueNo" value="${ramsOutputTitle.issueNo!""}">
                <input type="date" id="issueDate" value="${ramsOutputTitle.issueDate!""}">
            </div>
        </div>

        <!-- Row 3: Rev No + Rev Date (inline) -->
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


<div>

    <!-- PURPOSE -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Purpose
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="purpose" id="purpose" placeholder="Enter the purpose..."></textarea>
        </div>
    </div>

    <!-- SCOPE -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Scope
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="scope" id="scope" placeholder="Enter the scope..."></textarea>
        </div>
    </div>

    <!-- RESPONSIBILITY -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Responsibility
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="responsibility" id="responsibility" placeholder="Enter responsibilities..."></textarea>
        </div>
    </div>

    <#if selectedDept == "6">
    <!-- Definitions -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Definitions
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="definitions" id="definitions" placeholder="Enter definitions..."></textarea>
        
            <div class="sub-block">
                <label>Major/ Significant Breakdown</label>
                <textarea name="df_majorbreak" data-field="Major/ Significant Breakdown" id="df_majorbreak" placeholder="Enter details...">${df_majorbreak?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
                <label>Minor/ Non-Significant Breakdown</label>
                <textarea name="df_minorbreak" data-field="Minor/ Non-Significant Breakdown" id="df_minorbreak" placeholder="Enter details...">${df_minorbreak?if_exists!""}</textarea>
            </div>
        </div>                        
    </div>
    </#if> 

<!-- PROCEDURE -->
<#assign dept = selectedDept?if_exists!"" />

<div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
        ${secNo}. Procedure
    </div>
    <#assign secNo = secNo + 1 />
    <div class="section-body procedure-body">

        <!-- ======================================================
             1. PURCHASE
        ====================================================== -->
        <#if dept == "1">
            <div class="sub-block">
                <label>Input</label>
                <textarea name="po_input" data-field="Input" id="po_input" placeholder="Enter details...">${po_input?if_exists!""}</textarea>
            </div>

            <div class="sub-block">
                <label>Issuing Purchase Order</label>
                <textarea name="po_issuing" data-field="Issuing Purchase Order" id="po_issuing" placeholder="Enter details...">${po_issuing?if_exists!""}</textarea>
            </div>

            <div class="sub-block">
                <label>Supplier Performance Monitoring</label>
                <textarea name="po_supplierPerformance" data-field="Supplier Performance Monitoring" id="po_supplierPerformance" placeholder="Enter details...">${po_supplierPerformance?if_exists!""}</textarea>
            </div>
        </#if>


        <!-- ======================================================
             2. MARKETING
        ====================================================== -->
        <#if dept == "2">
            <div class="sub-block">
                <label>Input</label>
                <textarea name="mkt_input" data-field="Input" id="mkt_input" placeholder="Enter input...">${mkt_input?if_exists!""}</textarea>
            </div>

            <div class="sub-block">
                <label>Activity</label>
                <textarea name="mkt_activity" data-field="Activity" id="mkt_activity" placeholder="Enter activity...">${mkt_activity?if_exists!""}</textarea>
            </div>

            <div class="sub-block">
                <label>Output</label>
                <textarea name="mkt_output" data-field="Output" id="mkt_output" placeholder="Enter output...">${mkt_output?if_exists!""}</textarea>
            </div>
        </#if>


        <!-- ======================================================
             3. STORES
        ====================================================== -->
        <#if dept == "3">
          <div class="sub-block">
            <label>4.1 IDENTIFICATION</label>
            <textarea name="stores_identification" data-field="IDENTIFICATION" id="stores_identification">${stores_identification?if_exists!""}</textarea>
          </div>  
          <div class="sub-block">
            <label>4.2 HANDLING</label>
            <textarea name="stores_handling" data-field="HANDLING" id="stores_handling">${stores_handling?if_exists!""}</textarea>
          </div>
            <label>4.3 STORAGE</label>
            <textarea name="stores_storage" data-field="STORAGE" id="stores_storage">${stores_storage?if_exists!""}</textarea>
          <div class="sub-block">
            <label>4.4 RECEIPT OF MATERIALS</label>
            <textarea name="stores_receipt" data-field="RECEIPT OF MATERIALS" id="stores_receipt">${stores_receipt?if_exists!""}</textarea>
          </div>  
        </#if>


        <!-- ======================================================
             4. PRODUCTION
        ====================================================== -->
        <#if dept == "4">
         <div class="sub-block">
            <label>4. PROCEDURE</label>
            <textarea name="prd_procedure" data-field="PROCEDURE" id="prd_procedure">${prd_procedure?if_exists!""}</textarea>
        </div>
        </#if>


        <!-- ======================================================
             5. QUALITY CONTROL
        ====================================================== -->
        <#if dept == "5">
        <div class="sub-block">
            <label>Acceptance Criteria</label>
            <textarea name="qc_acceptanceCriteria" data-field="Acceptance Criteria" id="qc_acceptanceCriteria">${qc_acceptanceCriteria?if_exists!""}</textarea>
        </div>
        <div class="sub-block">
            <label>Inspection and Testing</label>

            <label>Receiving Inspection and Testing</label>
            <textarea name="qc_receiving" data-field="Receiving Inspection and Testing" id="qc_receiving">${qc_receiving?if_exists!""}</textarea>
        </div>
        <div class="sub-block">
            <label>In-Process Inspection</label>
            <textarea name="qc_inprocess" data-field="In-Process Inspection" id="qc_inprocess">${qc_inprocess?if_exists!""}</textarea>
        </div>
        <div class="sub-block">
            <label>Final Inspection</label>
            <textarea name="qc_final" data-field="Final Inspectiona" id="qc_final">${qc_final?if_exists!""}</textarea>
        </div>
        <div class="sub-block">
            <label>Records</label>
            <textarea name="qc_records" data-field="Records" id="qc_records">${qc_records?if_exists!""}</textarea>
        </div>
        <div class="sub-block">
            <label>Status</label>
            <textarea name="qc_status" data-field="Status" id="qc_status">${qc_status?if_exists!""}</textarea>
        </div>
        <div class="sub-block">
            <label>Statistical Techniques</label>
            <textarea name="qc_statistical" data-field="Statistical Techniques" id="qc_statistical">${qc_statistical?if_exists!""}</textarea>
        </div>
        </#if>


        <!-- ======================================================
             6. MAINTENANCE
        ====================================================== -->
        <#if dept == "6">
         <div class="sub-block">
            <label> Machinery Maintenance</label>
            <textarea name="main_machinery" data-field="Machinery Maintenance" id="main_machinery">${main_machinery?if_exists!""}</textarea>
        </div>
        </#if>

        <!-- ======================================================
             7. HR & TRAINING
        ====================================================== -->
        <#if dept == "7">
            <div class="sub-block">
            <label>4.1 SELECTION OF EMPLOYEES</label>
            <textarea name="hr_selectionOfEmployees" data-field="SELECTION OF EMPLOYEES" id="hr_selectionOfEmployees">${hr_selectionOfEmployees?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>4.2 SELECTION</label>
            <textarea name="hr_selection" data-field="SELECTION" id="hr_selection">${hr_selection?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>4.3 TRAINING NEED IDENTIFICATION</label>
            <textarea name="hr_trainingNeed" data-field="TRAINING NEED IDENTIFICATION" id="hr_trainingNeed">${hr_trainingNeed?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>4.4 TRAINING AND EVALUATION</label>
            <textarea name="hr_trainingEval" data-field="TRAINING AND EVALUATION" id="hr_trainingEval">${hr_trainingEval?if_exists!""}</textarea>
            </div>
        </#if>


        <!-- ======================================================
             8. OUTSOURCING
        ====================================================== -->
        <#if dept == "8">
            <div class="sub-block">
            <label>Input</label>
            <textarea name="outs_input" data-field="Input" id="outs_input">${outs_input?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>Production Planning Requisition</label>
            <textarea name="outs_ppr" data-field="Production Planning Requisition" id="outs_ppr">${outs_ppr?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>Incoming Material</label>
            <textarea name="outs_incoming" data-field="Incoming Material" id="outs_incoming">${outs_incoming?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>Outsource Control</label>
            <textarea name="outs_control" data-field="Outsource Control" id="outs_control">${outs_control?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>Output</label>
            <textarea name="outs_output" data-field="Output" id="outs_output">${outs_output?if_exists!""}</textarea>
            </div>
        </#if>


        <!-- ======================================================
             9. MATERIAL PLANNING
        ====================================================== -->
        <#if dept == "9">
         <div class="sub-block">
            <textarea name="mp_procedure" data-field="PROCEDURE" id="mp_procedure">${mp_procedure?if_exists!""}</textarea>
         </div>
        </#if>


        <!-- ======================================================
             10. NEW PRODUCT DEVELOPMENT
        ====================================================== -->
        <#if dept == "10">
            <div class="sub-block">
            <label>New Product Development Phase I – Sample Run</label>
            <textarea name="npd_phase1" data-field="New Product Development Phase I – Sample Run" id="npd_phase1">${npd_phase1?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>New Product Development Phase II – PPAP Run</label>
            <textarea name="npd_phase2" data-field="New Product Development Phase II – PPAP Run" id="npd_phase2">${npd_phase2?if_exists!""}</textarea>
            </div>
            <div class="sub-block">
            <label>Engineering Change Control</label>
            <textarea name="npd_engineeringChange" data-field="Engineering Change Control" id="npd_engineeringChange">${npd_engineeringChange?if_exists!""}</textarea>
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
            <textarea name="breakdownMaintenance" id="breakdownMaintenance" placeholder="Enter details..."></textarea>
        </div>
    </div>    


    <!-- POKEYOKE MANAGEMENT -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Pokeyoke Management
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="pokeyoke" id="pokeyoke" placeholder="Enter details..."></textarea>
        </div>
    </div>

      <!-- PREDICTIVE MAINTENANCE -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Predictive Maintenance
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="predictive" id="predictive" placeholder="Enter details..."></textarea>
        </div>
    </div>

      <!-- Maintenance Objectives -->
      <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Maintenance Objectives
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
            <textarea name="objectives" id="objectives" placeholder="Enter details..."></textarea>
        </div>
    </div>  
    </#if>

    <!--  Documents/Records -->
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            ${secNo}. Documents/Records
        </div>
        <#assign secNo = secNo + 1 />
        <div class="section-body">
           <table>
             <thead>
               <th>Sl. No</th>
               <th>Documents and Records</th>
               <th>ldentification</th>
               <th>Traceability</th>
             </thead>
             <tbody>
             </tbody>
           </table>
           <button id="addRowBtn" type="button">Add Row</button>
    </div>
    </div>
  <#if ramsOutputTitle?has_content>  
    <footer class="footer">
      <div><label>Prepared By</label><input type="text"  id="preparer" value="${ramsOutputTitle.prepared!""}"/></div>
      <div><label>Approved By</label><input type="text" id="approver" value="${ramsOutputTitle.approve!""}"/></div>
    </footer>
    <#else>
    <footer class="footer">
      <div><label>Prepared By</label><input type="text" id="preparer" /></div>
      <div><label>Approved By</label><input type="text" id="approver" /></div>
    </footer>
    </#if>
    <button id="SaveBtn" style="color:white; font-size:1.4rem;">Save</button>



  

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

  let currentCell = null;

    function toggleSection(el) {
        el.parentElement.classList.toggle("active");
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

document.addEventListener("DOMContentLoaded", () => {

 function updateFemaNumber(femano, rev) {
    let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
    return cleaned + "_R" + rev;
}

function collectQSPData() {

    const dataObj = {};

    // -------------------------------
    // 1. HEADER FIELDS
    // -------------------------------
    dataObj.docId      = document.getElementById("docId")?.value.trim() || "";
    dataObj.issueNo    = document.getElementById("issueNo")?.value.trim() || "";
    dataObj.issueDate  = document.getElementById("issueDate")?.value || "";
    dataObj.revision   = document.getElementById("revision")?.value.trim() || "";
    dataObj.saveDate   = document.getElementById("saveDate")?.value || "";
    dataObj.preparedBy = document.getElementById("preparer")?.value.trim() || "";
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

    const stepTitle =
        t.getAttribute("data-field") ||   // preferred
        t.getAttribute("placeholder") ||  // fallback
        t.getAttribute("name");           // last fallback

    procedure.push({
        stepNo: stepCounter++,
        stepTitle: stepTitle,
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
          } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
          }
        }
      };
  
      // Send the request
      xhr.send(payload);
});})

</script>





