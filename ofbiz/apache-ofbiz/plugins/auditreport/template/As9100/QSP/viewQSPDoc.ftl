



<style>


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
    color: #fff;
    background: #2563eb;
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

/* Full-screen dark overlay */
.overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.6);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 999;
}

/* Popup box */
.popup {
    background: #fff;
    padding: 25px 30px;
    width: 350px;
    border-radius: 12px;
    text-align: left;
    box-shadow: 0 4px 15px rgba(0,0,0,0.3);
}

.popup h2 {
    margin-bottom: 15px;
    text-align: center;
}

/* Radio group styling */
.radio-group label {
    display: block;
    padding: 8px 0;
    font-size: 15px;
    cursor: pointer;
}

/* Submit button */
.popup button {
    width: 100%;
    padding: 10px;
    margin-top: 15px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    transition: 0.25s;
}

.popup button:hover {
    background: #1e4db7;
}


</style>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jstat/1.9.5/jstat.min.js"></script>

<#assign department = {
  "1":"PURCHASE","2":"MARKETING","3":"STORES","4":"PRODUCTION","5":"QUALITY",
  "6":"MAINTENANCE","7":"HR","8":"OUTSOURCING (SUBCONTRACT)",
  "9":"MATERIAL PLANNING","10":"New Product Development"
} />

<#assign secNo = 1 />

<#assign dept = qspOutputTitle.department?upper_case />

<div class="container">
<header class="header">

  <div class="qsp-header">
    <h1 style="color:white;">Quality System Procedure</h1>
    <div class="header-left">
      <label>Department:</label>
      <input type="text" id="dept" value="${qspOutputTitle.department!""}" disabled>
    </div>
  </div>

  <#if qspOutputTitle?has_content>
    <div class="header-info">

      <div class="header-row">
        <label>Doc No:</label>
        <input type="text" id="docId" value="${qspOutputTitle.docId!""}" readonly>
      </div>

      <div class="header-inline">
        <label>Issue No./Date:</label>
        <input type="text" id="issueNo" style="width:3rem;" value="${qspOutputTitle.issueNo!""}">
        <input type="date" id="issueDate" value="${qspOutputTitle.issueDate!""}">
      </div>

      <div class="header-inline">
        <label>Rev No./Date:</label>
        <input type="text" id="revision" style="width:3rem;" value="${qspOutputTitle.revision!""}">
        <input type="date" id="saveDate" value="${qspOutputTitle.saveDate!""}">
      </div>

    </div>
  </#if>

</header>

<!-- PURPOSE -->
<div class="section-card">
  <div class="section-title">${secNo}. Purpose</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="purpose" id="purpose" readonly>${qspOutputTitle.purpose!""}</textarea>
  </div>
</div>

<!-- SCOPE -->
<div class="section-card">
  <div class="section-title">${secNo}. Scope</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="scope" id="scope" readonly>${qspOutputTitle.scope!""}</textarea>
  </div>
</div>

<!-- RESPONSIBILITY -->
<div class="section-card">
  <div class="section-title">${secNo}. Responsibility</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="responsibility" id="responsibility" readonly>${qspOutputTitle.responsibility!""}</textarea>
  </div>
</div>

<#if dept == "MAINTENANCE">
<!-- DEFINITIONS -->
<div class="section-card">
  <div class="section-title">${secNo}. Definitions</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="definitions" id="definitions" readonly>${qspOutputTitle.definitions!""}</textarea>
  </div>
</div>
</#if>

<!-- PROCEDURE -->
<div class="section-card">
  <div class="section-title">${secNo}. Procedure</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body procedure-body">

    <#if qspOutputProcedures?has_content>
      <#list qspOutputProcedures as p>
        <div class="sub-block">
          <label>${p.stepNo}. ${p.stepTitle}</label>
          <textarea readonly>${p.stepDescription!""}</textarea>
        </div>
      </#list>
    </#if>

  </div>
</div>

<#if dept == "MAINTENANCE">
<!-- Breakdown Maintenance -->
<div class="section-card">
  <div class="section-title">${secNo}. Breakdown Maintenance</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="breakdownMaintenance" id="breakdownMaintenance" readonly>${qspOutputTitle.breakdown!""}</textarea>
  </div>
</div>

<!-- Pokeyoke Management -->
<div class="section-card">
  <div class="section-title">${secNo}. Pokeyoke Management</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="pokeyoke" id="pokeyoke" readonly>${qspOutputTitle.pokeyoke!""}</textarea>
  </div>
</div>

<!-- Predictive Maintenance -->
<div class="section-card">
  <div class="section-title">${secNo}. Predictive Maintenance</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="predictive" id="predictive" readonly>${qspOutputTitle.predictive!""}</textarea>
  </div>
</div>

<!-- Maintenance Objectives -->
<div class="section-card">
  <div class="section-title">${secNo}. Maintenance Objectives</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <textarea name="objectives" id="objectives" readonly>${qspOutputTitle.objectives!""}</textarea>
  </div>
</div>
</#if>

<!-- DOCUMENTS -->
<div class="section-card">
  <div class="section-title">${secNo}. Documents / Records</div>
  <#assign secNo = secNo + 1 />
  <div class="section-body">
    <table border="1">
      <thead>
        <tr>
          <th>Sl No</th>
          <th>Document</th>
          <th>Identification</th>
          <th>Traceability</th>
        </tr>
      </thead>
      <tbody>
        <#if qspOutputDocuments?has_content>
          <#list qspOutputDocuments as d>
            <tr>
              <td>${d.slNo!""}</td>
              <td>${d.document!""}</td>
              <td>${d.identification!""}</td>
              <td>${d.traceability!""}</td>
            </tr>
          </#list>
        </#if>
      </tbody>
    </table>
    <button id="addRowBtn" type="button" style="display:none;">Add Row</button>
  </div>
</div>

<!-- FOOTER -->
<footer class="footer">
  <div>
    <label>Prepared By</label>
    <input name="preparer" id="preparer" type="text" readonly value="${qspOutputTitle.preparedBy!""}">
  </div>
  <div>
    <label>Prepared By</label>
    <input name="reviewer" id="reviewer" type="text" readonly value="${qspOutputTitle.reviewedBy!""}">
  </div>  
  <div>
    <label>Approved By</label>
    <input name="approver" id="approver" type="text" readonly value="${qspOutputTitle.approvedBy!""}">
  </div>
</footer>

     <a style="color:white;font-size:1.2rem;" href="createQSPReportDoc?printdoc=done&docId=${qspOutputTitle.docId}"><button id="printBtn">Print Document</button></a> 
     <button id="editBtn" style="color:white; font-size:1.4rem;">Edit</button>
     <button id="SaveBtn" style="color:white; font-size:1.4rem; display:none;">Save</button>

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
  function submitOptions() {
      // Collect all selected checkboxes
      let selected = [];
      document.querySelectorAll(".revCheck:checked").forEach(ch => {
          selected.push(ch.value.trim());
      });

      if (selected.length === 0) {
          alert("Select at least one document");
          return;
      }
      console.log(selected)
      // Convert to comma separated string (or JSON)
      let params = encodeURIComponent(selected.join(","));

      // Redirect → Example URL
      window.location.href = "/AuditReport/control/createQSPReportDoc?download=done&docId=" + params;
  }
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


document.getElementById("editBtn").addEventListener("click", function () {
 debugger;
  // Enable all textareas
  document.querySelectorAll("textarea").forEach(t => {
    t.removeAttribute("readonly");
    t.style.background = "#ffffff";
    t.style.border = "1px solid #2563eb";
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

  // Show Save Button, Hide Edit Button
  document.getElementById("SaveBtn").style.display = "inline-block";
  document.getElementById("addRowBtn").style.display = "inline-block";
  document.getElementById("editBtn").style.display = "none";
  document.getElementById("printBtn").style.display = "none";

});
function autoResizeTextarea(textarea) {
    if (!textarea) return;

    textarea.style.height = "auto";
    textarea.style.height = textarea.scrollHeight + "px";
}
document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("textarea").forEach(t => {
                autoResizeTextarea(t);
            })
  let docIdOld;
  let docIdNew;
 function updateFemaNumber(femano, rev) {
    let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
    return cleaned + "_R" + rev;
}
document.querySelectorAll("textarea").forEach(ta => {
    ta.value = normalizeTextareaContent(ta.value);
});

function collectQSPData() {
    
    const dataObj = {};

    let tempdocId = document.getElementById("docId")?.value.trim() || "";
    let temprevision = document.getElementById("revision")?.value.trim() || "";

    if (!temprevision) {   // Checks for "", null, undefined, 0, false
      alert("Enter the Revision Number");
      return;
  }
    docIdNew=updateFemaNumber(tempdocId, temprevision);
    docIdOld = tempdocId;
    // -------------------------------
    // 1. HEADER FIELDS
    // -------------------------------
    dataObj.docId      = docIdNew;
    dataObj.parenDocId = tempdocId;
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

    const finalData = collectQSPData();

    console.log("Final Payload ", finalData);
    console.log(docIdNew);
    console.log(docIdOld);
  if (docIdNew == docIdOld) {
        alert("The Revision number needs to be changed");
        return;
    }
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
           // After successful save → lock all fields again
document.querySelectorAll("textarea").forEach(t => {
  t.setAttribute("readonly", true);
  t.style.border = "1px solid #d1d5db";
});

document.querySelectorAll("input").forEach(i => {
  i.setAttribute("readonly", true);
  i.style.border = "1px solid #cbd5e1";
});

document.querySelectorAll(".cell-editable").forEach(cell => {
  cell.contentEditable = "false";
  cell.style.border = "none";
});

// Toggle buttons
document.getElementById("SaveBtn").style.display = "none";
document.getElementById("editBtn").style.display = "inline-block";
            console.log("Success:", xhr.responseText);
            alert("Data Stored successfully.");
            window.location.href = "/AuditReport/control/ViewQSPDoc?printdoc=done&docId=" + encodeURIComponent(docIdNew);

          } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
          }
        }
      };
  
      // Send the request
      xhr.send(payload);
});})
function normalizeTextareaContent(text) {
    if (!text) return "";

    // Remove encoded newlines and actual line breaks
    text = text
        .replace(/&#10;/g, " ")        // normalize multiple spaces
        .trim();

    // If no numbered points → return as-is
    if (!/\d+\./.test(text)) {
        return text;
    }

    // If numbered points exist → format into new lines
    return text
        .split(/\s(?=\d+\.)/)       // split before numbers like 1. 2. 3.
        .map(line => line.trim())
        .join("\n\n");
}
</script>

