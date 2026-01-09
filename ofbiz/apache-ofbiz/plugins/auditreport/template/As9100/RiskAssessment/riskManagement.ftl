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
    font-family: "Segoe UI", Arial, sans-serif;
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
</style>


<div class="container">
  <header class="header">
   <div class="header-left">
    <h1 style="color:white;">Risk Assessment Register</h1>
    </div>
    <#if ramsOutputTitle?has_content>
      <div class="header-info">
        <div><label for="docId">Ref No: </label>
        <input id="docId" type="text" value="${ramsOutputTitle.docId!""}"/></div>
        <div><label for="revision">Rev No: </label>
        <input id="revision" type="text" value="${ramsOutputTitle.revision!""}"/></div>
        <div style="margin-top:1rem;"><label for="saveDate">Date: </label>
        <input type="date" id="saveDate" value="${ramsOutputTitle.date!""}"/></div>
      </div>
      <#else>
            <div class="header-info">
        <div><label for="docId">Ref No: </label><input id="docId" type="text" /></div>
        <div><label for="revision">Rev No: </label><input id="revision" type="text" /></div>
        <div style="margin-top:1rem;"><label for="saveDate">Date: </label>
        <input type="date" id="saveDate" /></div>
      </div>
      </#if>
  </header>

  <div class="scroll-wrapper">
    <table>
<thead>
  <tr>
    <th rowspan="2">Si No.</th>
    <th rowspan="2">Int. Parties</th>
    <th rowspan="2">Risk Identified</th>
    <th rowspan="2">Consequences</th>
    <th rowspan="2">Opportunities</th>
    <th colspan="2">Entry Level Risk Analysis</th>
    <th colspan="1">RPN1</th>
    <th rowspan="2">Controls Available / Mitigation program</th>
    <th colspan="2">Residual Risk Analysis</th>
    <th colspan="1">RPN2</th>
    <th colspan="1">Risk A/</th>
    <th rowspan="2">Action Plan for Mitigation</th>
    <th rowspan="2">Responsibility</th>
    <th rowspan="2">Target date</th>
  </tr>
  <tr>
    <th>O1</th>
    <th>C1</th>
    <th>O1XC1</th>
    <th>O2</th>
    <th>C2</th>
    <th>O2XC2</th>  
    <th>N/A</th>    
  </tr>
</thead>
      <tbody>
      <#if ramsOutputDetails?has_content>
      <#list ramsOutputDetails as group>
         <tr>
          <td>${group.serialNo!" "}</td>
          <td><div class="cell-editable" contenteditable="true">${group.interestedParties!" "}</div></td>
          <td><div class="cell-editable" contenteditable="true">${group.riskIdentified!" "}</div></td>
          <td><div class="cell-editable" contenteditable="true">${group.consequences!" "}</div></td>
          <td><div class="cell-editable" contenteditable="true">${group.opportunities!" "}</div></td>

          <!-- Entry Level Risk -->
          <td>
            <select class="select-risk o1">
              <option value="1" <#if group.o1?string == "1">selected</#if>>1</option>
              <option value="2" <#if group.o1?string == "2">selected</#if>>2</option>
              <option value="3" <#if group.o1?string == "3">selected</#if>>3</option>
              <option value="4" <#if group.o1?string == "4">selected</#if>>4</option>
              <option value="5" <#if group.o1?string == "5">selected</#if>>5</option>
            </select>
          </td>
          <td>
            <select class="select-risk c1">
              <option value="1" <#if group.c1?string == "1">selected</#if>>1</option>
              <option value="2" <#if group.c1?string == "2">selected</#if>>2</option>
              <option value="3" <#if group.c1?string == "3">selected</#if>>3</option>
              <option value="4" <#if group.c1?string == "4">selected</#if>>4</option>
              <option value="5" <#if group.c1?string == "5">selected</#if>>5</option>
            </select>
          </td>
          <td><div class="rpn1 risk-sum">${group.rpn1!" "}</div></td>

          <td><div class="cell-editable" contenteditable="true">${group.controlsMitigation!" "}</div></td>

          <!-- Residual Risk -->
          <td>
            <select class="select-risk o2">
              <option value="1" <#if group.o2?string == "1">selected</#if>>1</option>
              <option value="2" <#if group.o2?string == "2">selected</#if>>2</option>
              <option value="3" <#if group.o2?string == "3">selected</#if>>3</option>
              <option value="4" <#if group.o2?string == "4">selected</#if>>4</option>
              <option value="5" <#if group.o2?string == "5">selected</#if>>5</option>
            </select>
          </td>
          <td>
            <select class="select-risk c2">
              <option value="1" <#if group.c2?string == "1">selected</#if>>1</option>
              <option value="2" <#if group.c2?string == "2">selected</#if>>2</option>
              <option value="3" <#if group.c2?string == "3">selected</#if>>3</option>
              <option value="4" <#if group.c2?string == "4">selected</#if>>4</option>
              <option value="5" <#if group.c2?string == "5">selected</#if>>5</option>
            </select>
          </td>
          <td><div class="rpn2 risk-sum">${group.rpn2!" "}</div></td>

          <td><div class="cell-editable" contenteditable="true">${group.riskAcceptability!" "}</div></td>
          <td><div class="cell-editable" contenteditable="true">${group.actionPlan!" "}</div></td>
          <td><div class="cell-editable" contenteditable="true">${group.responsibility!" "}</div></td>
          <td><input type="date" value="${(group.targetDate?string('yyyy-MM-dd'))!" "}"/></td>
        </tr>
        </#list>
        <#else>
         <tr>
          <#list 1..5 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
            <td><select class="select-risk o1">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk c1">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn1 risk-sum" ></div></td>
             <td><div class="cell-editable" contenteditable="true"></div></td>
            <td><select class="select-risk o2">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk c2">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn2 risk-sum" ></div></td>
          <#list 1..3 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
          <td><div><input type="date"/></div></td>
        </tr>
         <tr>
          <#list 1..5 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
            <td><select class="select-risk o1">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk c1">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn1 risk-sum" ></div></td>
             <td><div class="cell-editable" contenteditable="true"></div></td>
            <td><select class="select-risk o2">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk c2">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn2 risk-sum" ></div></td>
          <#list 1..3 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
          <td><div><input type="date"/></div></td>
        </tr>
         <tr>
          <#list 1..5 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
            <td><select class="select-risk o1">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk c1">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn1 risk-sum" ></div></td>
             <td><div class="cell-editable" contenteditable="true"></div></td>
            <td><select class="select-risk o2">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk c2">
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn2 risk-sum" ></div></td>
          <#list 1..3 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
          <td><div><input type="date"/></div></td>
        </tr>
      </#if>
       
      </tbody>
    </table>
  </div>

  
  <#if ramsOutputTitle?has_content>  
    <footer class="footer">
      <div>
      <label for="preparer">Prepared By:</label>
      <input  id="preparer" type="text" value="${ramsOutputTitle.prepared!""}"/></div>
      <div><label for="incharge">Incharge - Dept.</label>
      <input id="incharge" type="text" value="${ramsOutputTitle.incharge!""}"/></div>
      <div><label for="approver">Approved By</label>
      <input id="approver" type="text" value="${ramsOutputTitle.approve!""}"/></div>
      <div><label for="hod">HOD</label>
      <input id="hod" type="text" value="${ramsOutputTitle.hod!""}"/></div>
    </footer>
    <#else>
    <footer class="footer">
  <div>
    <label for="preparer">Prepared By</label>
    <input id="preparer" type="text" placeholder="Name" />
  </div>
  <div>
    <label for="incharge">Incharge - Dept.</label>
    <input id="incharge" type="text" placeholder="Name" />
  </div>
  <div>
    <label for="approver">Approved By</label>
    <input id="approver" type="text" placeholder="Name" />
  </div>
  <div>
    <label for="hod">HOD</label>
    <input id="hod" type="text" placeholder="Name" />
  </div>
    </footer>
  </#if>

<div id="toast" class="toast"></div>

  <button id="addRowBtn" style="color:white; font-size:1.4rem;">Add Row</button>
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

  // 6 more editable divs
  for (let i = 0; i < 3; i++) {
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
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

  function updateRPN2() {
    const a = parseInt(o2Select.value, 10) || 0;
    const b = parseInt(c2Select.value, 10) || 0;
    rpn2Div.textContent = a * b || "";
    rpn2Div.classList.remove("low","medium","high");
    const v2 = a * b;
    if (v2 >= 9) rpn2Div.classList.add("high");
    else if (v2 >= 4) rpn2Div.classList.add("medium");
    else rpn2Div.classList.add("low");
  }

  // Attach listeners
  o1Select.addEventListener("change", updateRPN1);
  c1Select.addEventListener("change", updateRPN1);
  o2Select.addEventListener("change", updateRPN2);
  c2Select.addEventListener("change", updateRPN2);

  // Initial calculation
  updateRPN1();
  updateRPN2();

  // Safety: enable calculations for this row using your shared setup function (if present)
  if (typeof setupRiskCalculations === "function") setupRiskCalculations(newRow);


});

function setupRiskCalculations(row) {
  const o1 = row.querySelector(".select-risk.o1");
  const c1 = row.querySelector(".select-risk.c1");
  const o2 = row.querySelector(".select-risk.o2");
  const c2 = row.querySelector(".select-risk.c2");
  const rpn1 = row.querySelector(".rpn1");
  const rpn2 = row.querySelector(".rpn2");

  function updateRPN1() {
    if (rpn1) rpn1.textContent = (parseInt(o1?.value) || 0) * (parseInt(c1?.value) || 0);
  }
  function updateRPN2() {
    if (rpn2) rpn2.textContent = (parseInt(o2?.value) || 0) * (parseInt(c2?.value) || 0);
  }

  if (o1 && c1) {
    o1.addEventListener("change", updateRPN1);
    c1.addEventListener("change", updateRPN1);
    updateRPN1();
  }
  if (o2 && c2) {
    o2.addEventListener("change", updateRPN2);
    c2.addEventListener("change", updateRPN2);
    updateRPN2();
  }
}
document.addEventListener("DOMContentLoaded", () => {

 function updateFemaNumber(femano, rev) {
    let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
    return cleaned + "_R" + rev;
}

// Apply to existing rows on page load
document.querySelectorAll("table tbody tr").forEach(setupRiskCalculations);
let riskDocId;

document.getElementById("SaveBtn").addEventListener("click", function () {
  const docId = document.getElementById("docId").value.trim();
  const revision = document.getElementById("revision").value.trim();
  const saveDate = document.getElementById("saveDate").value;
  const incharge = document.getElementById("incharge").value.trim();
  const approve = document.getElementById("approver").value.trim();
  const prepare = document.getElementById("preparer").value;
  const hod = document.getElementById("hod").value.trim();
  const data = [];

  docIdNew=updateFemaNumber(docId, revision);
  const rows = document.querySelectorAll("table tbody tr");
  rows.forEach(row => {
    const rowData = {};

    const cells = row.querySelectorAll("td");
    const inputTypes = Array.from(cells).map(cell => {
      if (cell.querySelector("input[type='date']")) return "date";
      if (cell.querySelector("select")) return "select";
      if (cell.querySelector("div.cell-editable")) return "editable";
      return "text";
    });
    
    let index = 0;
    const serialNo = cells[0].innerText.trim();
    // Map column values
    if(serialNo){
    rowData["serialNo"] = cells[0].innerText.trim();
    rowData["interestedParties"] = cells[1].innerText.trim();
    rowData["riskIdentified"] = cells[2].innerText.trim();
    
    rowData["consequences"] = cells[3].innerText.trim();
    
    rowData["opportunities"] = cells[4].innerText.trim();
  
    rowData["O1"] = cells[5].querySelector("select")?.value || "";
    rowData["C1"] = cells[6].querySelector("select")?.value || "";
    rowData["rpn1"] = cells[7].innerText.trim();
    rowData["controlsAvailable"] = cells[8].innerText.trim();

    rowData["O2"] = cells[9].querySelector("select")?.value || "";
    rowData["C2"] = cells[10].querySelector("select")?.value || "";
    rowData["rpn2"] = cells[11].innerText.trim();  // this is auto-calculated

    rowData["riskAcceptance"] = cells[12].innerText.trim();
    rowData["actionPlan"] = cells[13].innerText.trim();
    rowData["responsibility"] = cells[14].innerText.trim();
    rowData["targetDate"] = cells[15].querySelector("input")?.value || "";

    data.push(rowData);
    }
  });

  rowDataHeader={
    docId :docIdNew,
    revision:revision,
    saveDate:saveDate,
    incharge:incharge,
    approver:approve,
    preparer:prepare,
    hod:hod,
    type:"IRIS"
  }
  console.log("running")
  console.log(docIdNew)
  console.log(docId)
   data.push(rowDataHeader);
   console.log(data)
   if (docIdNew == docId) {
        alert("The Revision number needs to be changed");
        return;
    }
  riskDocId = docIdNew;

  const payload = JSON.stringify({ riskManagement : data });
    document.getElementById("loadingOverlay").style.display = "flex";

      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/createRiskManagement", true);
      xhr.setRequestHeader("Content-Type", "application/json");
      setTimeout
      xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
           document.getElementById("loadingOverlay").style.display = "none";
           document.getElementById("SaveBtn").style.display="none";
           document.getElementById("addRowBtn").style.display="none";
           document.getElementById("submitForApproval").style.display="inline-block";
          if (xhr.status === 200) {
           
            console.log("Success:", xhr.responseText);
            alert("Data Stored successfully.");
            window.location.href = "/AuditReport/control/viewriskManagement?printdoc=done&docId=" + encodeURIComponent(docIdNew);
          } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
          }
        }
      };
  
      // Send the request
      xhr.send(payload);
});

document.getElementById("submitForApproval").addEventListener("click", function () {
    document.getElementById("loadingOverlay").style.display = "flex";
  fetch("/AuditReport/control/submitRiskForApproval", {
    method: "POST",
    headers: {"Content-Type":"application/x-www-form-urlencoded"},
    body: new URLSearchParams({
    docId: riskDocId,
    revision: document.getElementById("revision").value
  })
  }).then(response => {
    document.getElementById("loadingOverlay").style.display = "none";

    if (!response.ok) {
      throw new Error("Submission failed");
    }

    document.getElementById("submitForApproval").style.display = "none";
    alert("Document Submitted successfully.");
    })
    .catch(error => {
      document.getElementById("loadingOverlay").style.display = "none";
      console.error(error);
      alert("Failed to submit document.");
    });
  });

})

</script>





