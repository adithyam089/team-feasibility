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
  body {
    background-color: #f7f8fa;
    margin: 0;
    padding: 0;
  }

  .container {
    border: 1px solid #d1d1d1;
    border-radius: 8px;
    background: white;
    max-width: 120rem;
    margin: 2rem auto;
    padding: 2rem;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
  }

  .header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    background-color: #0c2d7c;
    padding: 1.5rem 2rem;
    border-radius: 10px 10px 0 0;
    color: white;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
  }

  .header-left {
    flex: 1;
  }

  .header h1 {
    font-size: 2rem;
    margin: 0;
    letter-spacing: 0.5px;
    font-weight: 600;
  }


  .header-info {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 0.6rem;
  }

  .header-info label {
    font-size: 1.6rem;
    font-weight: 500;
    color: #dfe6ff;
  }

  .header-info input[type="text"],
  .header-info input[type="date"] {
    border: 1px solid #ccc;
    border-radius: 5px;
    padding: 4px 8px;
    font-size: 1.4rem;
    width: 14rem;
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

  table {
    width: 100%;
    border-collapse: collapse;
    min-width: 1800px;
    font-size: 1.4rem;
  }

  thead {
    position: sticky;
    top: 0;
    z-index: 10;
  }

  th,
  td {
    border: 1px solid #ccc;
    padding: 0.75rem;
    text-align: left;
    vertical-align: middle;
  }

  th {
    font-weight: 600;
    text-transform: capitalize;
    text-align: center;
  }

  tbody tr:nth-child(even) {
    background-color: #f9fafc;
  }

  tbody tr:hover {
    background-color: #eef3ff;
    transition: 0.2s ease;
  }

  .cell-editable {
    min-height: 30px;
    padding: 0.5rem;
    cursor: text;
    border-radius: 4px;
    background-color: #fff;
  }

  .cell-editable:focus {
    outline: 2px solid #0c2d7c;
    background-color: #eef3ff;
  }

  .risk-select {
    width: 100%;
    padding: 4px;
    border-radius: 4px;
    border: 1px solid #aaa;
    font-size: 1.4rem;
  }

  .risk-sum {
    text-align: center;
    font-weight: bold;
    color: #0c2d7c;
  }

  /* Highlight RPN values */
  .risk-sum.low {
    color: green;
  }
  .risk-sum.medium {
    color: orange;
  }
  .risk-sum.high {
    color: red;
  }

  input[type="date"] {
    border: 1px solid #aaa;
    border-radius: 4px;
    padding: 4px;
    width: 70%;
    font-size: 1.4rem;
  }

  button {
    background: #0c2d7c;
    color: white;
    padding: 0.6rem 1.2rem;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1.4rem;
    transition: background 0.3s ease;
  }

  button:hover {
    background: #09205a;
  }

  .footer {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 1rem;
    margin-top: 2rem;
    padding: 1.5rem;
    border-top: 3px solid #0c2d7c;
    background-color: #f1f3f8;
    border-radius: 0 0 10px 10px;
  }

  .footer div {
    display: flex;
    flex-direction: column;
    gap: 0.4rem;
  }

  .footer label {
    font-weight: 600;
    color: #0c2d7c;
    font-size: 1.4rem;
  }

  .footer input {
    border: 1px solid #ccc;
    border-radius: 5px;
    padding: 4px 8px;
    font-size: 1.4rem;
  }

  /* ===== TOAST NOTIFICATION ===== */
  .toast {
    position: fixed;
    top: 20px;
    right: 20px;
    min-width: 300px;
    background-color: #ff4d4f;
    color: white;
    padding: 1rem 1.2rem;
    border-radius: 6px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.15);
    font-weight: 500;
    opacity: 0;
    transform: translateY(-20px);
    z-index: 99999;
    transition: all 0.3s ease;
  }

  .toast.show {
    opacity: 1;
    transform: translateY(0);
  }

  .toast.success {
    background-color: #28a745;
  }

  .toast.error {
    background-color: #dc3545;
  }

  /* Popup Editor */
  #editorModal {
    display: none;
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    background-color: rgba(0, 0, 0, 0.4);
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
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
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
    gap: 1rem;
  }

  .editor-buttons button {
    background-color: #0c2d7c;
    color: white;
    border: none;
    padding: 0.5rem 1rem;
    border-radius: 5px;
  }

  .editor-buttons button:hover {
    background-color: #09205a;
  }

  /* Loading Overlay */
  .loading-overlay {
    display: none;
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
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
    0% {
      transform: rotate(0deg);
    }
    100% {
      transform: rotate(360deg);
    }
  }

  .loading-text {
    font-size: 1.2rem;
    color: #0c2d7c;
  }
  .top-title-container{
    display: flex;
    align-items: center;
    justify-content: flex-end;
  }
  .top-title-container h1{
      font-size:25px !important;
  }
  /* ===== Header Form Table Fix ===== */

.header-table{
  width:100%;
  border-collapse:collapse;
  table-layout:fixed;
  margin:1.5rem 0;
}

.header-table td{
  border:1px solid #ccc;
  padding:0.6rem;
  font-size:1.4rem;
}

.header-table .label{
  width:15%;
  font-weight:600;
  background:#f4f6fb;
  color:#0c2d7c;
}

.header-table td:nth-child(2),
.header-table td:nth-child(4){
  width:35%;
}

.header-input{
  width:100%;
  padding:6px 8px;
  border:1px solid #ccc;
  border-radius:4px;
  font-size:1.4rem;
  box-sizing:border-box;
}
.risk-table {
  min-width: 50rem;
}
.risk-low{
background:#00b050;
color:white;
font-weight:bold;
}

.risk-medium{
background:#ffff00;
font-weight:bold;
}

.risk-high{
background:#ff0000;
color:white;
font-weight:bold;
}

</style>

<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="PreFeasibilitySearch"><button id="printBtn">Back</button></a> 
   <#if custRequestId?has_content> <a style="color:white;font-size:1.2rem;" href="ViewRequest?custRequestId=${custRequestId}"><button id="printBtn">View Request</button></a> </#if>
  </div>
<div class="container">
  <header class="header">
   <div class="header-left">
    <h1 style="color:white;">Pre Feasibility Report</h1>
    </div>

            <div class="header-info">
          <div><label for="docId">Doc No: </label>
        <input id="docId" type="text" /></div>
        <div><label for="revision">Doc Type: </label>
        <input id="revision" type="text" placeHolder="NPD or Regular"/></div>
      </div>
  </header>
<div class="container">

<table class="risk-table">

<tr>
<td class="label">Enquiry Ref No</td>
<td>
<input type="text" id="enquiryRefNo"  <#if custRequestId?has_content>value="${custRequestId}"</#if> class="header-input">
</td>

<td class="label">Customer Name</td>
<td>
<input type="text" id="customerName"  <#if partyId?has_content>value="${partyId}"</#if>class="header-input">
</td>
</tr>

<tr>
<td class="label">Part Number</td>
<td>
<input type="text" id="partNumber" <#if productId?has_content>value="${productId}"</#if> class="header-input">
</td>

<td class="label">Drg Rev No</td>
<td>
<input type="text" id="drgRevNo" class="header-input">
</td>
</tr>

<tr>
<td class="label">Part Name</td>
<td>
<input type="text" id="partName" <#if productName?has_content>value="${productName.productName!""}"</#if> class="header-input">
</td>

<td class="label">Date</td>
<td>
<input type="date" id="feasibilityDate" class="header-input">
</td>
</tr>

</table>

</div>
  <div class="scroll-wrapper">
    <table style="min-width: 700px;">
<thead>
<tr>
<th rowspan="2" style="width:4%">Sl No</th>
<th rowspan="2" style="width:30%">Feasibility Check Point & Evaluation</th>
<th rowspan="2" style="width:5%">Status (Y/N)</th>
<th colspan="4" >Feasibility Risk Factor</th>
<th rowspan="2" >Responsibility</th>
<th rowspan="2" >Clarification Req</th>
<th rowspan="2" >Remarks</th>
</tr>

<tr>
<th style="width:5%">Occurrence</th>
<th style="width:5%">Consequence</th>
<th style="width:5%">RPN</th>
<th style="width:5%">Criteria</th>
</tr>
</thead>
      <tbody>
      <#list pointGroups![] as pointGroup>
         <#assign displayIndex = pointGroup_index + 1>
         <#assign groupPoints = pointGroup.points![]>
         <#if !(groupPoints?has_content) && pointGroup.firstPoint?has_content>
            <#assign groupPoints = [pointGroup.firstPoint]>
         </#if>
         <#assign groupSize = groupPoints?size>
         <#list groupPoints as point>
            <tr data-sl-no="${displayIndex}">
               <#if point_index == 0>
                  <#if groupSize gt 1>
                     <td rowspan="${groupSize}">${displayIndex}</td>
                  <#else>
                     <td>${displayIndex}</td>
                  </#if>
               </#if>
               <td><div class="cell-editable checkpoint-text" contenteditable="true">${point.points!}</div></td>
               <td>
                  <select class="select-risk">
                     <option value=" "></option>
                     <option value="Y">Yes</option>
                     <option value="N">No</option>
                  </select>
               </td>
               <td>
                  <select class="select-risk o1">
                     <option value=" "></option>
                     <option value="1">1</option>
                     <option value="2">2</option>
                     <option value="3">3</option>
                     <option value="4">4</option>
                     <option value="5">5</option>
                  </select>
               </td>
               <td>
                  <select class="select-risk c1">
                     <option value=" "></option>
                     <option value="1">1</option>
                     <option value="2">2</option>
                     <option value="3">3</option>
                     <option value="4">4</option>
                     <option value="5">5</option>
                  </select>
               </td>
               <td><div class="rpn1 risk-sum"></div></td>
               <td><div class="cell-editable criteria" contenteditable="true"></div></td>
               <td><div class="cell-editable resbisible" contenteditable="true"></div></td>
               <td><div class="cell-editable clarification" contenteditable="true"></div></td>
               <td><div class="cell-editable remarks" contenteditable="true"></div></td>
            </tr>
         </#list>
      </#list>
        <tr><td colspan="6" style="text-align:right;background-color:grey;color:white">PRE FEASIBILITY STATUS</td>
        <td colspan="5" id="totalRpn"></td></tr>
      </tbody>
    </table>
  </div>

   <footer class="footer" >
      <div>
      <label for="preparer">Conclusion</label>
      <select id="conclusion">
                    <option value=""></option>
                    <option value="Feasibile">Feasibile</option>
                    <option value="Attention Required">Attention Required</option>
                    <option value="Not Feasible">Not Feasible</option>
                </select></div>
      <div><label for="reason">Reason if Not Feasible: </label>
      <input id="hod" type="text" /></div>
      <div><label for="hod">Regret Letter to Customer sent on: </label>
      <input id="letter" type="text" /></div>
      <div>
      <label for="preparer">Training topic's</label>
      <select id="training">
                    <option value=""></option>
                    <option value="Qc - Testing Training">Qc - Testing Training</option>
                    <option value="Production - Assembly Training">Production - Assembly Training</option>
                    <option value="Product Training"> Product Training  </option>
                    <option value="Not Required">  Not Required  </option>
                </select></div>
    </footer>
    <footer class="footer">
      <div>
      <label for="preparer">Prepared By:</label>
      <input  id="preparer" type="text" /></div>
    </footer>

<div id="toast" class="toast"></div>

  <button id="addRowBtn" style="color:white; font-size:1.4rem;display:none;">Add Row</button>
  <button id="SaveBtn" style="color:white; font-size:1.4rem;">Save</button>
  <button id="submitForApproval" style="color:white; font-size:1.4rem; display:none">Submit For Approval</button>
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

// Close on outside click
document.getElementById('editorModal').addEventListener('click', function (e) {
  const editorBox = document.getElementById('editorBox');
  if (!editorBox.contains(e.target)) {
    closeEditor(true);
  }
});

document.getElementById("addRowBtn").addEventListener("click", function () {
  const tbody = document.querySelector("table tbody");
  const newRow = document.createElement("tr");

  // 1..5 editable divs
  for (let i = 0; i < 5; i++) {
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
    div.contentEditable = "true";
    div.style.padding = "0.7rem";
    div.addEventListener("click", () => openEditor(div));
    td.appendChild(div);
    newRow.appendChild(td);
  }


  // Entry Level Risk Analysis — O1, C1, RPN1
  const o1Td = document.createElement("td");
  const o1Select = document.createElement("select");
  o1Select.className = "select-risk o1";
  for (let v = 1; v <= 5; v++) {
    const opt = document.createElement("option");
    opt.value = v;
    opt.textContent = v;
    o1Select.appendChild(opt);
  }
  o1Td.appendChild(o1Select);
  newRow.appendChild(o1Td);

  const c1Td = document.createElement("td");
  const c1Select = document.createElement("select");
  c1Select.className = "select-risk c1";
  for (let v = 1; v <= 5; v++) {
    const opt = document.createElement("option");
    opt.value = v;
    opt.textContent = v;
    c1Select.appendChild(opt);
  }
  c1Td.appendChild(c1Select);
  newRow.appendChild(c1Td);

  const rpn1Td = document.createElement("td");
  const rpn1Div = document.createElement("div");
  rpn1Div.className = "cell-editable risk-sum rpn1";
  rpn1Div.style.padding = "0.7rem";
  rpn1Div.textContent = "1";
  rpn1Td.appendChild(rpn1Div);
  newRow.appendChild(rpn1Td);


 {
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
    div.contentEditable = "true";
    div.style.padding = "0.7rem";
    div.addEventListener("click", () => openEditor(div));
    td.appendChild(div);
    newRow.appendChild(td);
  } 

  // 🔹 Residual Risk Analysis — O2, C2, RPN2
  const o2Td = document.createElement("td");
  const o2Select = document.createElement("select");
  o2Select.className = "select-risk o2";
  for (let v = 1; v <= 5; v++) {
    const opt = document.createElement("option");
    opt.value = v;
    opt.textContent = v;
    o2Select.appendChild(opt);
  }
  o2Td.appendChild(o2Select);
  newRow.appendChild(o2Td);

  const c2Td = document.createElement("td");
  const c2Select = document.createElement("select");
  c2Select.className = "select-risk c2";
  for (let v = 1; v <= 5; v++) {
    const opt = document.createElement("option");
    opt.value = v;
    opt.textContent = v;
    c2Select.appendChild(opt);
  }
  c2Td.appendChild(c2Select);
  newRow.appendChild(c2Td);

  const rpn2Td = document.createElement("td");
  const rpn2Div = document.createElement("div");
  rpn2Div.className = "cell-editable risk-sum rpn2";
  rpn2Div.style.padding = "0.7rem";
  rpn2Div.textContent = "1";
  rpn2Td.appendChild(rpn2Div);
  newRow.appendChild(rpn2Td);

  // 8 more editable divs (Responsibility, Clarification, Remarks)
  for (let i = 0; i < 3; i++) {
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
    if (i === 1) div.classList.add("clarification");
    if (i === 2) div.classList.add("remarks");
    if (i === 0) div.classList.add("resbisible");
    div.contentEditable = "true";
    div.style.padding = "0.7rem";
    div.addEventListener("click", () => openEditor(div));
    td.appendChild(div);
    newRow.appendChild(td);
  }
  {
    const td = document.createElement("td");
    const div = document.createElement("div");
    const input = document.createElement("input");
    input.type = "date";
    div.appendChild(input);
    td.appendChild(div);
    newRow.appendChild(td);
  }

  tbody.appendChild(newRow);

// ---- Calculation logic for this new row ----
  function updateRPN1() {
    const a = parseInt(o1Select.value, 10) || 0;
    const b = parseInt(c1Select.value, 10) || 0;
    rpn1Div.textContent = a * b || "";
    // optional: add classes low/medium/high
    rpn1Div.classList.remove("low","medium","high");
    const v1 = a * b;
    if (v1 >= 9) rpn1Div.classList.add("high");
    else if (v1 >= 4) rpn1Div.classList.add("medium");
    else rpn1Div.classList.add("low");
  }



  // Attach listeners
  o1Select.addEventListener("change", updateRPN1);
  c1Select.addEventListener("change", updateRPN1);

  // Initial calculation
  updateRPN1();
  updateRPN2();

  // Safety: enable calculations for this row using your shared setup function (if present)
  if (typeof setupRiskCalculations === "function") setupRiskCalculations(newRow);


});

function setupRiskCalculations(row) {
  const o1 = row.querySelector(".select-risk.o1");
  const c1 = row.querySelector(".select-risk.c1");
  const rpn1 = row.querySelector(".rpn1");
  const criteriaTd = row.querySelector(".criteria"); // The <td class="criteria">

  function updateRPN1() {
    if (!rpn1) return;

    // Calculate RPN
    const rpn = (parseInt(o1?.value) || 0) * (parseInt(c1?.value) || 0);
    rpn1.textContent = rpn;

    // Remove old risk classes
    rpn1.classList.remove("risk-low", "risk-medium", "risk-high");

    // Determine criteria and update the <td>
    let criteria = "";
    if (rpn <= 4) {
      criteria = "Low";
      rpn1.classList.add("risk-low");
    } else if (rpn >= 5 && rpn <= 9) {
      criteria = "Medium";
      rpn1.classList.add("risk-medium");
    } else if (rpn >= 10) {
      criteria = "High";
      rpn1.classList.add("risk-high");
    }
    updateTotalRPN();
    // Update the TD cell
    if (criteriaTd) {
      criteriaTd.textContent = criteria; // Put the criteria text into the cell
    }
  
  }

  // Attach listeners
  if (o1 && c1) {
    o1.addEventListener("change", updateRPN1);
    c1.addEventListener("change", updateRPN1);
    updateRPN1(); // Initial calculation
    
  }

}
function updateTotalRPN() {
    let total = 0;

    document.querySelectorAll(".rpn1").forEach(el => {
        let val = parseInt(el.innerText) || 0;
        total += val;
    });
    console.log(total)
    const totalEl = document.getElementById("totalRpn");
    if (totalEl) {
        totalEl.innerText = total;

        // Optional color
        if (total > 200) {
            totalEl.style.color = "red";
        } else {
            totalEl.style.color = "green";
        }
    }
}
document.addEventListener("DOMContentLoaded", () => {
document.querySelectorAll(".scroll-wrapper tbody tr").forEach(row => {
    setupRiskCalculations(row);
});

document.getElementById("SaveBtn").addEventListener("click", function () {
  let result = {};
    totalRpn = document.getElementById("totalRpn");
    console.log(totalRpn.innerText)
    if(totalRpn.innerText == 0){
      alert("Total RPN value is 0. Enter Occurrence and Consequence for each row!")
      return;
    }
    checker=document.getElementById("docId").value
    if(!checker){
      alert("enter the Doc Number")
      return;
    }
    // HEADER VALUES
    result.header = {
        docId: document.getElementById("docId").value,
        revision: document.getElementById("revision").value,
        enquiryRefNo: document.getElementById("enquiryRefNo").value,
        customerName: document.getElementById("customerName").value,
        partNumber: document.getElementById("partNumber").value,
        drgRevNo: document.getElementById("drgRevNo").value,
        partName: document.getElementById("partName").value,
        feasibilityDate: document.getElementById("feasibilityDate").value,
        preparedBy:document.getElementById("preparer").value,
    };

    result.points = [];
    Array.from(document.querySelectorAll(".scroll-wrapper tbody tr[data-sl-no]")).forEach((row) => {
        const rowData = {
            slNo: row.dataset.slNo || "",
            checkPoint: row.querySelector(".checkpoint-text")?.innerText.trim() || "",
            status: row.querySelector(".select-risk")?.value || "",
            occurrence: row.querySelector(".o1")?.value || "",
            consequence: row.querySelector(".c1")?.value || "",
            rpn: row.querySelector(".risk-sum")?.innerText || "",
            criteria: row.querySelector(".criteria")?.innerText || "",
            responsibility: row.querySelector(".resbisible")?.innerText.trim() || "",
            clarification: row.querySelector(".clarification")?.innerText.trim() || "",
            remark: row.querySelector(".remarks")?.innerText.trim() || ""
        };
        result.points.push(rowData);
    });

    // FOOTER VALUES
    result.footer = {
        conclusion: document.getElementById("conclusion").value,
        reason: document.getElementById("hod").value,
        letterDate: document.getElementById("letter").value,
        training: document.getElementById("training").value
    };
   
   console.log(result)
   const payload = JSON.stringify({ PreFeasibility : result });
    document.getElementById("loadingOverlay").style.display = "flex";

      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/ordermgr/control/createPreFeasibility", true);
      xhr.setRequestHeader("Content-Type", "application/json");
      setTimeout
      xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
           document.getElementById("loadingOverlay").style.display = "none";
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
      xhr.send(payload);  
});



})
const container = document.querySelector(".scroll-wrapper");

container.addEventListener("mousemove", function(e) {

    const rect = container.getBoundingClientRect();
    const x = e.clientX - rect.left;
    const y = e.clientY - rect.top;

    const edge = 70; // distance from edge to start scrolling
    const speed = 40;

    // LEFT
    if (x < edge) {
        container.scrollLeft -= speed;
    }

    // RIGHT
    if (x > rect.width - edge) {
        container.scrollLeft += speed;
    }

});
</script>





