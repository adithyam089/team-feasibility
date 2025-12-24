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
    font-size: 1.5rem;
    font-weight: 500;
    color: #dfe6ff;
  }

  .header-info input[type="text"],
  .header-info input[type="date"] {
    border: 1px solid #ccc;
    border-radius: 5px;
    padding: 4px 8px;
    font-size: 1.4rem;
    width: 12rem;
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


  input[type="date"] {
    border: 1px solid #aaa;
    border-radius: 4px;
    padding: 4px;
    width: 80%;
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

<#assign i=0/>

<div class="container">
  <header class="header">
    <h1 style="color:white;">Change Management Register </h1>
    <#if ramsOutputTitle?has_content>
      <div class="header-info">
        <div><label>Doc No: </label><input type="text" id="docId" value="${ramsOutputTitle.docId!""}"/></div>
        <div><label>Rev No: </label><input type="text" id="revision" value="${ramsOutputTitle.revision!""}"/></div>
        <div style="margin-top:1rem;"><label>Rev Date: </label><input type="date" id="saveDate" value="${ramsOutputTitle.date!""}"/></div>
      </div>
      <#else>
            <div class="header-info">
        <div><label>Doc No: </label><input type="text" id="docId" /></div>
        <div><label>Rev No: </label><input type="text" id="revision" /></div>
        <div style="margin-top:1rem;"><label>Rev Date: </label><input type="date" id="saveDate" /></div>
      </div>
      </#if>
  </header>

  <div class="scroll-wrapper">
    <table>
      <thead>
        <tr>
          <th rowspan="2">SI No</th>
          <th rowspan="2">Date</th>
          <th colspan="4">Change Type</th>
          <th rowspan="2">Temporary/ Permanent</th>
          <th rowspan="2">Requested by </th>
          <th rowspan="2">Approved by</th>
          <th rowspan="2">Customer Communication</th>
          <th rowspan="2">Remark</th>
        </tr>
        <tr>  
          <th>Man</th>
          <th>Machine</th>
          <th>Material</th>
          <th>Method</th>
        </tr>
      </thead>
      <#if ramsOutputDetails?has_content>
        <tbody>
        
          <#list ramsOutputDetails as group>
          <#assign i = i + 1>
          <tr >
              <td ><div>${i}</div></td>
              <td ><div>${group.changeDate!" "}</div></td>
              <td ><div>${group.changeMan!" "}</div></td>
              <td ><div>${group.changeMachine!" "}</div></td>
              <td ><div>${group.changeMaterial!" "}</div></td>
              <td ><div>${group.changeMethod!" "}</div></td>
              <td ><div>${group.changeType!" "}</div></td>
              <td ><div>${group.requestBy!" "}</div></td>
              <td ><div>${group.approveBy!" "}</div></td>
              <td ><div>${group.custCommunication!" "}</div></td>
              <td ><div>${group.remark!" "}</div></td>
          </tr>
          </#list>
        </tbody>
      <#else>
      <tbody>

         <tr>
          <td><div class="cell-editable" contenteditable="true">1</div></td>
          <td><div><input type="date"/></div></td>
          <#list 1..4 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
          <td><select>
          <option value="Temporary">Temporary</option>
          <option value="Permanent">Permanent</option>
          </select></td>
          <#list 1..4 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
        </tr> 

         <tr>
          <td><div class="cell-editable" contenteditable="true">2</div></td>
          <td><div><input type="date"/></div></td>
          <#list 1..4 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
          <td><select>
          <option value="Temporary">Temporary</option>
          <option value="Permanent">Permanent</option>
          </select></td>
          <#list 1..4 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
        </tr> 

         <tr>
          <td><div class="cell-editable" contenteditable="true">3</div></td>
          <td><div><input type="date"/></div></td>
          <#list 1..4 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
          <td><select>
          <option value="Temporary">Temporary</option>
          <option value="Permanent">Permanent</option>
          </select></td>
          <#list 1..4 as i>
            <td><div class="cell-editable" contenteditable="true"></div></td>
          </#list>
        </tr>         

      </tbody>
      </#if>
    </table>
  </div>

  
  <#if ramsOutputTitle?has_content>  
    <footer class="footer">
      <div><label>Prepared By</label><input type="text"  id="preparer" value="${ramsOutputTitle.prepared!""}"/></div>
      <div><label>Reviewed By</label><input type="text" id="reviewer" value="${ramsOutputTitle.reviewer!""}"/></div>
      <div><label>Approved By</label><input type="text" id="approver" value="${ramsOutputTitle.approve!""}"/></div>
    </footer>
    <#else>
    <footer class="footer">
      <div><label>Prepared By</label><input type="text" id="preparer" /></div>
      <div><label>Reviewed By</label><input type="text" id="reviewer" /></div>
      <div><label>Approved By</label><input type="text" id="approver" /></div>
    </footer>
    </#if>

  <button id="addRowBtn" style="color:white; font-size:1.4rem;">Add Row</button>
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
  const lastRow = document.querySelector("table tbody tr:last-child");
  var firstElement=document.querySelector("table tbody tr:last-child td:first-child").innerText.trim();
  const tbody = document.querySelector("table tbody");
  const newRow = document.createElement("tr");
 {
    firstElement ++;
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
    div.contentEditable = "true";
    div.style.padding = "0.7rem";
    div.innerText = firstElement;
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
   // 9 editable divs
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
  {
    const td = document.createElement("td");
    const select = document.createElement("select");
    ["Permanent","Temporary"].forEach(v => {
      const opt = document.createElement("option");
      opt.value = v;
      opt.textContent = v;
      select.appendChild(opt);
    });
    td.appendChild(select);
    newRow.appendChild(td);
  }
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



document.getElementById("SaveBtn").addEventListener("click", function () {
  const docId = document.getElementById("docId").value.trim();
  const revision = document.getElementById("revision").value.trim();
  const saveDate = document.getElementById("saveDate").value;
  const repareview = document.getElementById("reviewer").value.trim();
  const approve = document.getElementById("approver").value.trim();
  const prepare = document.getElementById("preparer").value;
  const data = [];

  docIdNew=updateFemaNumber(docId, revision);
  const rows = document.querySelectorAll("table tbody tr");
  rows.forEach(row => {
    const rowData = {};

    const cells = row.querySelectorAll("td");
    console.log("Row cells:", cells.length, row);
    console.log(cells)
    const inputTypes = Array.from(cells).map(cell => {
      if (cell.querySelector("input[type='date']")) return "date";
      if (cell.querySelector("div.cell-editable")) return "editable";
      return "text";
    });
    const serialNo = cells[0].innerText.trim();
    const rowConfrom= cells[2]?.innerText.trim() || "";
    // Map column values
    if(rowConfrom){    
    rowData["changeDate"]    = cells[1]?.querySelector("input")?.value || "";
    rowData["changeMan"]       = cells[2]?.innerText.trim() || "";   
    rowData["changeMachine"] = cells[3]?.innerText.trim() || "";   
    rowData["changeMaterial"]           = cells[4]?.innerText.trim() || ""; 
    rowData["changeMethod"]  = cells[5]?.value || "";
    rowData["changeType"]  = cells[6]?.innerText.trim() || "";
    rowData["requestBy"]            = cells[7]?.innerText.trim() || "";
    rowData["approveBy"]     = cells[8]?.innerText.trim() || "";
    rowData["custCommunication"]     = cells[8]?.innerText.trim() || "";
    rowData["remark"]             = cells[9]?.innerText.trim() || "";
    data.push(rowData);
    }
  });

  rowDataHeader={
    docId :docIdNew,
    revision:revision,
    saveDate:saveDate,
    reviewer:repareview,
    approver:approve,
    preparer:prepare,
    type:"CHANGEREGISTER"
}
  console.log("running")
  console.log(docIdNew)
  console.log(data)
   data.push(rowDataHeader);
   
   if (docIdNew == docId) {
        alert("The Revision number needs to be changed");
        return;
    }
    if(docId.length == 0){
        alert("The Revision number needs to be changed");
        return;
    }
  const payload = JSON.stringify({ changeRegister : data });
    document.getElementById("loadingOverlay").style.display = "flex";

      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/createChangeRegister", true);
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
            window.location.href = "/AuditReport/control/ViewChangeRegister?printdoc=done&docId=" + encodeURIComponent(docIdNew);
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





