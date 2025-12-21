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
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-bottom: 2px solid #000;
      padding-bottom: 10px;
    }

    .header h1 {
      background: #0c2d7c;
      padding: 10px;
      color:white;
      margin: 0;
      height:9rem;
      vertical-align:center;
      flex-grow: 1;
         
    }

    .header-info {
      text-align: right;
      padding-left: 10px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
      min-width: 1800px;
    }

    th, td {
      border: 1px solid #000;
      padding: 8px;
      text-align: left;
    }

    .footer {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
    }

    input {
      border: 0px;
      margin-left: 1rem;
      padding: 1rem;
      border-bottom: 1px dashed black;
    }

    input[type="date"] {
      width: 16rem;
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
      max-width: 100%;
      scrollbar-width: none;
    }

    .scroll-wrapper::-webkit-scrollbar {
      display: none;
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
    width:1rem;
    writing-mode: vertical-rl;
    transform: rotate(180deg);
    white-space: nowrap;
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
      </div>
  </header>
    
  <div class="scroll-wrapper">
    <table>
      <thead>
        <tr>
            <th style="width:15rem">Staff</th>
            <th style="width:15rem">Functions</th>
            <th style="width:5rem">Skill Level</th>
            <#list topicDetails as topic>
                <th colspan="${topic.SubHeader ?size}" style="text-align:center">${topic.Header.skillName}</th>
            </#list>
        </tr>
        <tr>
            <th ></th>
            <th ></th>
            <th ></th>
            <#list topicDetails as topic>
            <#list topic.SubHeader as sub>
                <th class="rotate">${sub.subTitleName}</th>
                </#list>
            </#list>
        </tr>
        
      </thead>
      <#assign totalSubHeaders = 0>
      <#list topicDetails as item>
            <#assign totalSubHeaders = totalSubHeaders + (item.SubHeader?size)>
        </#list>
      <tbody>
        <tr style="border:3px solid black;border-bottom:0px;">
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">EmployeeId</div></td>
            <td style="border-right:3px solid black;" rowspan="3"><div  ><select>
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
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Should</div></td>
        <#list 0..totalSubHeaders-1 as i> 
             <td style="border-right:3px solid black;"><select>
             <option value="0">0</option>
             <option value="1">1</option>
             <option value="2">2</option>
             <option value="3">3</option>
             <option value="4">4</option>
             </select></td>
        </#list>
        </tr>
        <tr style="border-left:3px solid black;border-right:3px solid black">
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Employee Name</div></td>
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Actual</div></td>
        <#list 0..totalSubHeaders-1 as i> 
              <td style="border-right:3px solid black;"><select>
              <option value="0">0</option>
             <option value="1">1</option>
             <option value="2">2</option>
             <option value="3">3</option>
             <option value="4">4</option>
             </select></td>
        </#list>
        </tr>
        <tr style="border:3px solid black;border-top:0px;">
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Desigination</div></td>
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Training Plan</div></td>
            <#list 0..totalSubHeaders-1 as i> 
                 <td style="border-right:3px solid black;"><select>
                 <option value="0">0</option>
             <option value="1">1</option>
             <option value="2">2</option>
             <option value="3">3</option>
             <option value="4">4</option>
             </select></td>
            </#list>
        </tr>
      </tbody>
    </table>
  </div>
    <footer class="footer">
      <div>Prepared By:<input  id="preparer" /></div>
      <div>Preview By:<input id="previewer" /></div>
      <div>Approved By:<input id="approver" /></div>
    </footer>
  <button id="addRowBtn" style="color:white; font-size:1.2rem;">Add Row</button>
  <button id="SaveBtn" style="color:white; font-size:1.2rem;">Save</button>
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
        <button onclick="closeEditor(true)" style="margin-right:1rem;">Close</button>
      <button onclick="closeEditor(true)">Save</button>
    </div>
  </div>
</div>
<script>
  let currentCell = null;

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
      td.style.borderTop = "3px solid black";
      td.style.borderLeft = "3px solid black";
      td.style.borderRight = "3px solid black";
    }

    if (rowType === "middle") {
      td.style.borderLeft = "3px solid black";
      td.style.borderRight = "3px solid black";
    }

    if (rowType === "bottom") {
      td.style.borderBottom = "3px solid black";
      td.style.borderLeft = "3px solid black";
      td.style.borderRight = "3px solid black";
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
     
      td.style.border = "3px solid black";
    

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
      td.style.borderTop = "3px solid black";
    }
    if (rowType === "bottom") {
      td.style.borderBottom = "3px solid black";
    }
    td.style.borderLeft = "3px solid black";
    td.style.borderRight = "3px solid black";

    const select = document.createElement("select");
    [0,1, 2, 3, 4].forEach(v => {
      const opt = document.createElement("option");
      opt.value = v;
      opt.textContent = v;
      select.appendChild(opt);
    });

    td.appendChild(select);
    tr.appendChild(td);
  }

  return tr;
}


function getSkillTitles() {
  const titles = [];
  const headerRows = document.querySelectorAll("table thead tr");

  const mainHeaders = headerRows[0].querySelectorAll("th[colspan]");
  const subHeaders = headerRows[1].querySelectorAll("th.rotate");

  let index = 0;
  mainHeaders.forEach(main => {
    const mainTitle = main.innerText.trim();
    const count = main.colSpan;

    for (let i = 0; i < count; i++) {
      titles.push({
        title: mainTitle,
        subTitle: subHeaders[index++].innerText.trim()
      });
    }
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
  const tbody = document.querySelector("table tbody");

tbody.appendChild(createSkillRow("EmployeeId", "Should", "top" ,"Y"));
tbody.appendChild(createSkillRow("Employee Name", "Actual", "middle","N"));
tbody.appendChild(createSkillRow("Designation", "Training Plan", "bottom","N"));

});

document.addEventListener("DOMContentLoaded", () => {

document.getElementById("SaveBtn").addEventListener("click", function () {
  const review = document.getElementById("docId").value.trim();
const nextreview = document.getElementById("revision").value.trim();
const saveDate = document.getElementById("saveDate").value;
const prepareview = document.getElementById("previewer").value.trim();
const approve = document.getElementById("approver").value.trim();
const prepare = document.getElementById("preparer").value.trim();
const templateId = document.getElementById("templateId").value;
const assement = document.getElementById("assement").value.trim();
const rows = document.querySelectorAll("table tbody tr");
const skillTitles = getSkillTitles();

/* 🔹 Header (Title) */
const header = {
  templateId,
  review,
  nextreview,
  saveDate,
  prepareview,
  approve,
  prepare,
  assement
};

/* 🔹 Employees */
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
  function: shouldRow.cells[1].value,
  skills: []
};

skillTitles.forEach((t, idx) => {
  const shouldSel   = shouldRow.cells[idx + 3]?.querySelector("select");
  const actualSel   = actualRow.cells[idx + 3]?.querySelector("select");
  const trainingSel = trainingRow.cells[idx + 3]?.querySelector("select");

  employee.skills.push({
    skillTitleId: t.id,               // MUST be single ID
    should: String(shouldSel?.value || ""),
    actual: String(actualSel?.value || ""),
    trainingPlan: String(trainingSel?.value || "")
  });
});

  employees.push(employee);
}

/* 🔹 Final payload */
const data = {
  header,
  employees
};
console.log(data)
const payload = JSON.stringify({ skillMatrixList : data });
    document.getElementById("loadingOverlay").style.display = "flex";

      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/createSKillMatrix", true);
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





