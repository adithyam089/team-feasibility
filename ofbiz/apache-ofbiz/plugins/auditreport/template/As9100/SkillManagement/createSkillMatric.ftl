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
    .container {
      border: 1px solid #000;
      padding: 20px;
      max-width: 120rem;
      margin: auto;
      background: white;
    }
    .header {
      display: grid;
      grid-template-columns: 1fr 420px;
      align-items: center;
      gap: 20px;
      border-bottom: 2px solid #1a3fa3;
      padding-bottom: 16px;
    }
    .header h1 {
      background: linear-gradient(135deg, #0c2d7c, #1a3fa3);
      color: white;
      padding: 16px 24px;
      font-size: 28px;
      border-radius: 8px;
      margin: 0;
    }

    .header-info {
      background: #f7f9fc;
      padding: 16px;
      border-radius: 8px;
      border: 1px solid #e0e6f0;
      font-size: 14px;
    }

    .header-info div {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 10px;
    }

    table {
      width: 100%;
      border-collapse: separate;
      border-spacing: 0;
      background: white;
    }

    th {
      background: #0c2d7c;
      color: white;
      font-size: 14px;
      text-align: center;
      padding: 10px;
      border: 1px solid #1a3fa3;
    }

    td {
      border: 1px solid #e0e6f0;
      padding: 8px;
      text-align: center;
      font-size: 14px;
    }

    tbody tr:hover {
      background: #f4f7ff;
    }

    .footer {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
    }
    input,
    select {
      border: none;
      border-bottom: 2px solid #1a3fa3;
      padding: 6px 8px;
      font-size: 14px;
      background: transparent;
      outline: none;
    }

    input:focus,
    select:focus {
      border-bottom-color: #0c2d7c;
    }
    button {
      margin-top: 3rem;
      padding: 0.6rem 1.2rem;
      font-size: 1rem;
    }

    .cell-editable {
      padding: 0.7rem;
      min-height: 30px;
      cursor: pointer;
    }

    /* Popup Editor */
    #editorModal {
  display: none;
  position: fixed;
  top: 0; left: 0;
  width: 100vw;
  height: 100vh;
  background-color: rgba(0,0,0,0.4);
  justify-content: center;
  align-items: center;
  z-index: 999;
  opacity: 0;
  transition: opacity 0.3s ease-in-out;
}

#editorModal.show {
  display: flex;
  opacity: 1;
}

#editorBox {
  background: white;
  padding: 20px;
  width: 60%;
  max-width: 600px;
  border-radius: 10px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.3);
  transform: scale(0.9);
  animation: popupZoom 0.3s ease forwards;
}

@keyframes popupZoom {
  from {
    transform: scale(0.9);
    opacity: 0;
  }
  to {
    transform: scale(1);
    opacity: 1;
  }
}


    #editorTextarea {
      height: 200px;
      font-size: 16px;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
      resize: vertical;
    }

    .editor-buttons {
      display: flex;
      justify-content: flex-end;
    }

    .editor-buttons button {
      padding: 8px 16px;
      background-color: #0c2d7c;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }

     .scroll-wrapper {
    overflow-x: auto;
    overflow-y: hidden;
    width: 100%;
    margin-top: 1rem;
    border-radius: 6px;
  }

  /* Smooth scroll & modern scrollbar */
  .scroll-wrapper::-webkit-scrollbar {
    height: 10px;
  }

  .scroll-wrapper::-webkit-scrollbar-track {
    background: #f1f1f1;
  }

  .scroll-wrapper::-webkit-scrollbar-thumb {
    background: #1a3fa3;
    border-radius: 5px;
  }

  .scroll-wrapper::-webkit-scrollbar-thumb:hover {
    background: #1a3fa3;
  }
  .loading-overlay {
    display: none; /* Hidden by default */
    position: fixed;
    top: 0; left: 0;
    width: 100vw; height: 100vh;
    background: rgba(0, 0, 0, 0.5);
    z-index: 9999;
    justify-content: center;
    align-items: center;
  }

  .loading-box {
    background: white;
    padding: 2rem;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 0 10px #00000088;
  }

  .spinner {
    border: 6px solid #f3f3f3;
    border-top: 6px solid #0c2d7c;
    border-radius: 50%;
    width: 40px;
    height: 40px;
    margin: 0 auto 1rem;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
  }

  .loading-text {
    font-size: 1.2rem;
    color: #0c2d7c;
  }
.rotate {
  
height: 19rem;
 
  width:100%;
  text-align: center;
  font-size: 12px;
  padding: 6px 4px;
}
td input{
    width:3rem;
}
.header-info select {
      width:18rem;
      border: 0px;
      margin-left: 1rem;
      padding: 1rem;
      border-bottom: 1px dashed black;
    }

    /* ===== Legend Styles ===== */
.legend-box {
  border: 1px solid #ccc;
  padding: 10px 14px;
  border-radius: 6px;
  background: #fff;
  width: 50%;
}

.legend-box h4 {
  margin: 0 0 8px;
  font-size: 14px;
  font-weight: bold;
  color: #0c2d7c;
}

.legend-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
}

.legend-table td {
  padding: 6px 8px;
  text-align:left;
}

/* Skill Levels */
.lvl {
  width: 34px;
  text-align: center;
  font-weight: bold;
  color: #fff;
  border-radius: 4px;
}
.lvl-0 { background:#b71c1c; }
.lvl-1 { background:#e53935; }
.lvl-2 { background:#fbc02d; color:#000; }
.lvl-3 { background:#43a047; }
.lvl-4 { background:#1b5e20; }

/* Training Status */
.status {
  width: 40px;
  text-align: center;
  font-weight: bold;
  border-radius: 4px;
  color: #fff;
}
.trained { background:#2e7d32; }
.planned { background:#f9a825; color:#000; }
.na { background:#757575; }

  </style>


<div class="container">
  <header class="header">
    <h1 style="color:white;">Skill Matrix</h1>
    <h1 style="display:none" id="templateId">${templateId}</h1>
      <div class="header-info">
        <div>Reviewed on: <input type="date" id="docId" /></div>
        <div style="margin-top:1rem;">Next Review on: <input type="date" id="revision" /></div>
        <div style="margin-top:1rem;">Update on: <input type="date" id="saveDate" /></div>
        <div>Assessment Period : <select  id="assement">
        <option value="Every quarter">Every quarter</option>
        <option value="Half Yearly">Half Yearly</option></select></div>
        <div style="margin-top:1rem;">Department: <input type="text" id="department" /></div>
      </div>
  </header>
  <div style="display:flex; gap:24px; margin:20px 0;">

  <div class="legend-box">
    <h4>Skill Level</h4>
    <table class="legend-table">
      <tr><td class="lvl lvl-0">0</td><td>Not Applicable</td></tr>
      <tr><td class="lvl lvl-1">1</td><td>The Employee has a basic knowledge can do the task independently (Basic level)</td></tr>
      <tr><td class="lvl lvl-2">2</td><td>The Employee has the skill for independent task completion and quality that go beyond the basic(Advance level)</td></tr>
      <tr><td class="lvl lvl-3">3</td><td>The Employee has the skill for independent and qualitative task(Expert)</td></tr>
      <tr><td class="lvl lvl-4">4</td><td>The Employee has the skill for independent and qualitative task completion and may initiate optimization approaches,sources of error fix and work out solutions(specialist)</td></tr>
    </table>
  </div>

  <div class="legend-box">
    <h4>Training Status</h4>
    <table class="legend-table">
      <tr><td class="status lvl-0">H1</td><td>Training Identified &mdash; First Half</td></tr>
      <tr><td class="status planned">H1</td><td>Training Planned &mdash; First Half</td></tr>
      <tr><td class="status trained">H1</td><td>Training Completed &mdash; First Half</td></tr>
      <tr><td class="status lvl-0">H2</td><td>Training Identified &mdash; Second Half</td></tr>
      <tr><td class="status trained">H2</td><td>Training Planned &mdash; Second Half</td></tr>
      <tr><td class="status planned">H2</td><td>Training Completed &mdash; Second Half</td></tr>
    </table>
  </div>

</div>
<div class="scroll-wrapper">
    <table id="skillTable">
      <thead>
        <tr>
            <th style="width:15rem"></th>
            <th style="width:15rem"></th>
            <th style="width:5rem"></th>
            <#list topicDetails as topic>
                <th colspan="${topic.SubHeader ?size}" style="text-align:center">${topic.Header.skillName}</th>
            </#list>
        </tr>
        <tr>
            <th >Staff</th>
            <th >Functions</th>
            <th >Skill Level</th>
            <#list topicDetails as topic>
            <#list topic.SubHeader as sub>
                <th class="rotate" data-id="${sub.skillSubTitleId}">${sub.subTitleName}</th>
                </#list>
            </#list>
        </tr>
        
      </thead>
      <#assign totalSubHeaders = 0>
      <#list topicDetails as item>
            <#assign totalSubHeaders = totalSubHeaders + (item.SubHeader?size)>
        </#list>
      <tbody>
        <tr style="border:1px solid black;border-bottom:0px;">
            <td style="border-right:1px solid black;"><div class="cell-editable" contenteditable="true">EmployeeId</div></td>
            <td style="border-right:1px solid black;" rowspan="3"><div  ><select>
            <option value="Marketing">Marketing</option>
            <option value="NPD">NPD</option>
            <option value="PDC">PDC</option>
            <option value="NPD & PDC">NPD & PDC</option>
            <option value="Purchase">Purchase</option>
            <option value="Production">Production</option>
            <option value="P.P">P.P</option>
            <option value="Supervisor- production">Supervisor- production</option>
            <option value="Maintenance In Charge">Maintenance In Charge</option>
            <option value="QC">QC</option>
            <option value="Subcontract">Subcontract</option>
            </select></div></td>
            <td style="border-right:1px solid black;"><div class="cell-editable" contenteditable="true">Should</div></td>
        <#list 0..totalSubHeaders-1 as i> 
             <td style="border-right:1px solid black;"><select>
             <option value="0">0</option>
             <option value="1">1</option>
             <option value="2">2</option>
             <option value="3">3</option>
             <option value="4">4</option>
             </select></td>
        </#list>
        </tr>
        <tr style="border-left:1px solid black;border-right:1px solid black">
            <td style="border-right:1px solid black;"><div class="cell-editable" contenteditable="true">Employee Name</div></td>
            <td style="border-right:1px solid black;"><div class="cell-editable" contenteditable="true">Actual</div></td>
        <#list 0..totalSubHeaders-1 as i> 
              <td style="border-right:1px solid black;"><select>
              <option value="0">0</option>
             <option value="1">1</option>
             <option value="2">2</option>
             <option value="3">3</option>
             <option value="4">4</option>
             </select></td>
        </#list>
        </tr>
        <tr style="border:1px solid black;border-top:0px;">
            <td style="border-right:1px solid black;"><div class="cell-editable" contenteditable="true">Desigination</div></td>
            <td style="border-right:1px solid black;"><div class="cell-editable" contenteditable="true">Training Plan</div></td>
            <#list 0..totalSubHeaders-1 as i> 
                 <td style="border-right:1px solid black;"><select onchange="updateSelectColor(this)">
                  <option value="0"></option>
                  <option value="1" style="background-color:red;">H1</option>
                  <option value="2" style="background-color:yellow;">H1</option>
                  <option value="3" style="background-color:green;">H1</option>
                  <option value="4" style="background-color:red;">H2</option>
                  <option value="5" style="background-color:yellow;">H2</option>
                  <option value="6" style="background-color:green;">H2</option>
             </select></td>
            </#list>
        </tr>
      </tbody>
    </table>
  </div>
  
  <button id="addRowBtn" style="color:white; font-size:1.2rem;">Add Row</button>
    <footer class="footer">
      <div>Prepared By:<input  id="preparer" /></div>
      <div>Preview By:<input id="previewer" /></div>
      <div>Approved By:<input id="approver" /></div>
    </footer>

    <footer class="footer">
        <div class="section-title">Approval Details</div>
    <div>Send This Document To
        <select id="sendToApprover">
            <#list userLoginList as login>
            <option value="${login.userLoginId}">${login.partyId}</option>
            </#list>
        </select>
    </div>
    </footer>

  <button id="SaveBtn" style="color:white; font-size:1.2rem;">Save</button>
  <button id="UpdateBtn" style="color:white; font-size:1.2rem; display:none;">Update</button>
</div>

<#--  loading  -->
<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving data...</div>
  </div>
</div>

<div id="editorModal">
  <div id="editorBox">
    <textarea id="editorTextarea"></textarea>
    <div class="editor-buttons">
        <button onclick="closeEditor(true)" style="margin-right:1rem;">Close</button>
      <button onclick="closeEditor(true)">Save</button>
    </div>
  </div>
</div>
<script>
  let currentCell = null;
function updateSelectColor(sel) {
  const colorMap = {
    "1": "red",
    "2": "yellow",
    "3": "green",
    "4": "red",
    "5": "yellow",
    "6": "green"
  };

  sel.style.backgroundColor = colorMap[sel.value] || "";
  sel.style.color = (sel.value === "2" || sel.value === "5") ? "black" : "white";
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
  if (save && currentCell) {
    currentCell.innerText = text;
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

function createSkillRow(divText, labelText, rowType, optionEnable) {
  const tr = document.createElement("tr");
  const totalSubHeaders = ${totalSubHeaders};

  function createTd(text = "", pos) {
    const td = document.createElement("td");

    /* Outer border logic */
    if (rowType === "top") {
      td.style.borderTop = "1px solid black";
      td.style.borderLeft = "1px solid black";
      td.style.borderRight = "1px solid black";
    }

    if (rowType === "middle") {
      td.style.borderLeft = "1px solid black";
      td.style.borderRight = "1px solid black";
    }

    if (rowType === "bottom") {
      td.style.borderBottom = "1px solid black";
      td.style.borderLeft = "1px solid black";
      td.style.borderRight = "1px solid black";
    }

    const div = document.createElement("div");
    div.className = "cell-editable";
    div.contentEditable = "true";
    div.innerText = text;
    div.addEventListener("click", () => openEditor(div));

    td.appendChild(div);
    return td;
  }
  function createTdNew(){
     const td = document.createElement("td");
     td.rowSpan=3;
     
      td.style.border = "1px solid black";
    

    const select = document.createElement("select");
    ["Marketing","NPD","PDC","NPD & PDC", "Purchase","Production","P.P","Supervisor- production","Maintenance In Charge","QC","Subcontract"].forEach(v => {
      const opt = document.createElement("option");
      opt.value = v;
      opt.textContent = v;
      select.appendChild(opt);
    });

    td.appendChild(select);
    return td;
  }
  /* First 3 columns */
  tr.appendChild(createTd(divText));
  if(optionEnable == "Y"){
    tr.appendChild(createTdNew());
  }
  tr.appendChild(createTd(labelText));

  /* Skill columns */
  for (let i = 0; i < totalSubHeaders; i++) {
    const td = document.createElement("td");

    if (rowType === "top") {
      td.style.borderTop = "1px solid black";
    }
    if (rowType === "bottom") {
      td.style.borderBottom = "1px solid black";
    }
    td.style.borderLeft = "1px solid black";
    td.style.borderRight = "1px solid black";

    const select = document.createElement("select");
    select.addEventListener("change", function () {
      updateSelectColor(this);
    });
    if(rowType === "middle" || rowType === "top"){
    [0,1, 2, 3, 4].forEach(v => {
      const opt = document.createElement("option");
      opt.value = v;
      opt.textContent = v;
      select.appendChild(opt);
    })
    }else{
    [0,1, 2, 3, 4,5,6].forEach(v => {
      const opt = document.createElement("option");
      if(1 == v) {
        opt.value = v;
        opt.style.background='red';
        opt.textContent = 'H1';
      } else if (2 == v) {
        opt.value = v;
        opt.style.background='yellow';
        opt.textContent = 'H1';
      } else if (3 == v) {
        opt.value = v;
        opt.style.background='green';
        opt.textContent = 'H1';
      } else if (4 == v) {
        opt.value = v;
        opt.style.background='red';
        opt.textContent = 'H2';
      } else if (5 == v) {
        opt.value = v;
        opt.style.background='yellow';
        opt.textContent = 'H2';
      } else if (6 == v) {
        opt.value = v;
        opt.style.background='green';
        opt.textContent = 'H2';
      } else {
        opt.value = v;
        opt.textContent = "";
      }
      select.appendChild(opt);
    });
    }

    td.appendChild(select);
    tr.appendChild(td);
  }

  return tr;
}


function getSkillTitles() {
  const titles = [];
  const headerRows = document.querySelectorAll("table thead tr");
  // Sub headers are in the second row (tr index 1)
  const subHeaders = headerRows[1].querySelectorAll("th.rotate");

  subHeaders.forEach(sub => {
    titles.push({
      id: sub.getAttribute("data-id"),
      subTitle: sub.innerText.trim()
    });
  });

  return titles;
}
// Close on outside click
document.getElementById('editorModal').addEventListener('click', function (e) {
  const editorBox = document.getElementById('editorBox');
  if (!editorBox.contains(e.target)) {
    closeEditor(true);
  }
});

document.getElementById("addRowBtn").addEventListener("click", function () {
  const tbody = document.querySelector("#skillTable tbody");

tbody.appendChild(createSkillRow("EmployeeId", "Should", "top" ,"Y"));
tbody.appendChild(createSkillRow("Employee Name", "Actual", "middle","N"));
tbody.appendChild(createSkillRow("Designation", "Training Plan", "bottom","N"));

});

document.addEventListener("DOMContentLoaded", () => {
    let skillDocId = "${parameters.skillDocId!''}".trim();
    
    const saveBtn = document.getElementById("SaveBtn");
    const updateBtn = document.getElementById("UpdateBtn");

document.getElementById("SaveBtn").addEventListener("click", function () {
  const review = document.getElementById("docId").value.trim();
   const departmentChecker=document.getElementById("department");
  const department=document.getElementById("department").value.trim();
const nextreview = document.getElementById("revision").value.trim();
const saveDate = document.getElementById("saveDate").value;
const prepareview = document.getElementById("previewer").value.trim();
const approve = document.getElementById("approver").value.trim();
const prepare = document.getElementById("preparer").value.trim();
const templateId = document.getElementById("templateId").innerText.trim();
const assement = document.getElementById("assement").value.trim();
const sendToApprover = document.getElementById("sendToApprover").value.trim();
const rows = document.querySelectorAll("#skillTable tbody tr");
const skillTitles = getSkillTitles();
console.log(templateId)
if (department == ""){
  departmentChecker.focus();
    departmentChecker.style.outline = "2px solid red"; // optional visual cue
    return ;
  }
/* 🔹 Header (Title) */
const header = {
  templateId,
  department,
  review,
  nextreview,
  saveDate,
  prepareview,
  approve,
  prepare,
  assement,
  sendToApprover
};
    if (skillDocId && skillDocId !== "" && skillDocId !== "null") {
        saveBtn.style.display = "none";
        updateBtn.style.display = "inline-block";
    } else {
        saveBtn.style.display = "inline-block";
        updateBtn.style.display = "none";
    }

    function submitData(existingDocId) {
        const review = document.getElementById("docId").value.trim();
        const departmentChecker = document.getElementById("department");
        const department = document.getElementById("department").value.trim();
        const nextreview = document.getElementById("revision").value.trim();
        const saveDate = document.getElementById("saveDate").value;
        const prepareview = document.getElementById("previewer").value.trim();
        const approve = document.getElementById("approver").value.trim();
        const prepare = document.getElementById("preparer").value.trim();
        const templateId = document.getElementById("templateId").innerText.trim();
        const assement = document.getElementById("assement").value.trim();
        const rows = document.querySelectorAll("#skillTable tbody tr");
        const sendToApprover = document.getElementById("sendToApprover").value.trim();
        const skillTitles = getSkillTitles();

        if (department == "") {
            departmentChecker.focus();
            departmentChecker.style.outline = "2px solid red";
            return;
        }

        const header = {
            skillDocId: existingDocId,
            templateId,
            department,
            review,
            nextreview,
            saveDate,
            prepareview,
            approve,
            prepare,
            assement,
            sendToApprover
        };

        const employees = [];
        for (let i = 0; i < rows.length; i += 3) {
            const shouldRow = rows[i];
            const actualRow = rows[i + 1];
            const trainingRow = rows[i + 2];
            if (!shouldRow || !actualRow || !trainingRow) continue;
            
            const employee = {
                employeeId: shouldRow.cells[0].innerText.trim(),
                employeeName: actualRow.cells[0].innerText.trim(),
                designation: trainingRow.cells[0].innerText.trim(),
                function: shouldRow.cells[1].querySelector("select").value,
                skills: []
            };

            skillTitles.forEach((t, idx) => {
                const shouldSel = shouldRow.cells[idx + 3]?.querySelector("select");
                const actualSel = actualRow.cells[idx + 2]?.querySelector("select");
                const trainingSel = trainingRow.cells[idx + 2]?.querySelector("select");

                employee.skills.push({
                    skillTitleId: t.id,
                    should: String(shouldSel?.value || ""),
                    actual: String(actualSel?.value || ""),
                    trainingPlan: String(trainingSel?.value || "")
                });
            });
            employees.push(employee);
        }

        const data = {
            header,
            employees
        };

        const payload = JSON.stringify({ skillMatrixList: data });
        const targetUrl = existingDocId ? "/AuditReport/control/updateSkillMatrix" : "/AuditReport/control/createSKillMatrix";
        
        document.getElementById("loadingOverlay").style.display = "flex";
        const xhr = new XMLHttpRequest();
        xhr.open("POST", targetUrl, true);
        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4) {
                document.getElementById("loadingOverlay").style.display = "none";
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        alert("Data stored successfully.");

                        // If we just created a new record (Save mode)
                        if (!existingDocId) {
                            // 1. Hide Save, Show Update
                            saveBtn.style.display = "none";
                            updateBtn.style.display = "inline-block";
                            
                            // 2. IMPORTANT: Update the skillDocId variable so the NEXT click is an UPDATE
                            if (response.skillDocId) {
                                skillDocId = response.skillDocId;
                                // Re-bind the update click listener with the new ID
                                updateBtn.onclick = function() {
                                    submitData(skillDocId);
                                };
                            }
                        }
                    } catch (e) {
                        console.error("Error parsing JSON response", e);
                        // Fallback reload if response is not valid JSON
                        location.reload();
                    }
                } else {
                    alert("Failed to submit data.");
                }
            }
        };
        xhr.send(payload);
    }

    saveBtn.addEventListener("click", () => submitData(""));
    updateBtn.addEventListener("click", () => submitData(skillDocId));
});
});
</script>