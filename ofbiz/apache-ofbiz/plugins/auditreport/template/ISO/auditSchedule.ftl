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
      background: #1946adff;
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


  </style>


<div class="container">
  <header class="header">
    <h1 style="color:white;">INTERNAL AUDIT SCHEDULE</h1>
    <#if ramsOutputTitle?has_content>
      <div class="header-info">
        <div>Ref No: <input id="docId" value="${ramsOutputTitle.docId!""}"/></div>
        <div>IQA No : <input id="docId" value="${ramsOutputTitle.docId!""}"/></div>
        <div style="margin-top:1rem;">Schedule Date : <input type="date" id="saveDate" value="${ramsOutputTitle.date!""}"/></div>
      </div>
      <#else>
            <div class="header-info">
        <div>Ref No: <input id="docId" /></div>
        <div>IQA No : <input id="docId" /></div>
        <div style="margin-top:1rem;">Schedule Date: <input type="date" id="saveDate" /></div>
      </div>
      </#if>
  </header>

  <div class="scroll-wrapper">
    <table>
      <thead>
        <tr>
          <th>S/No</th>
          <th>Process / Department</th>
          <th>Auditee Name </th>
          <th>Auditor Name </th>
          <th>Scope of Audit</th>
          <th>Audit Date</th>
          <th>Time</th>
        </tr>
      </thead>
      <tbody>
      
         <tr>
          <td><div class="cell-editable" contenteditable="true">1</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
       <tr>
          <td><div class="cell-editable" contenteditable="true">2</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">3</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">4</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">5</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">6</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">7</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">8</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
        <tr>
          <td><div class="cell-editable" contenteditable="true">9</div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
          <td><div class="cell-editable" contenteditable="true"></div></td>
           <td><div><input type="date"/></div></td>
           <td><div><input type="time"/></div></td> 
        </tr>
       
      </tbody>
    </table>
  </div>
    <footer class="footer">
      <div>Acknowledgement :<input  id="addtionalDetail" /></div>
      <div>Management Representative :<input id="addtionalprevier" /></div>
    </footer>
  
  <#if ramsOutputTitle?has_content>  
    <footer class="footer">
      <div>Auditee:<input  id="preparer" value="${ramsOutputTitle.prepared!""}"/></div>
      <div>Internal Auditor:<input id="previewer" value="${ramsOutputTitle.previewer!""}"/></div>
      <div>External Auditor:<input id="approver" value="${ramsOutputTitle.approve!""}"/></div>
    </footer>
    <#else>
    <footer class="footer">
      <div>Prepared By:<input  id="preparer" /></div>
      <div>Reviewed By:<input id="previewer" /></div>
      <div>Approved By:<input id="approver" /></div>
    </footer>
    </#if>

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

  // 1..4 editable divs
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

  // Date input
  {
    const td = document.createElement("td");
    const div = document.createElement("div");
    const input = document.createElement("input");
    input.type = "date";
    div.appendChild(input);
    td.appendChild(div);
    newRow.appendChild(td);
  }
  {
    const td = document.createElement("td");
    const div = document.createElement("div");
    const input = document.createElement("input");
    input.type = "time";
    div.appendChild(input);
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
  const saveDate = document.getElementById("saveDate").value;
  const prepareview = document.getElementById("previewer").value.trim();
  const approve = document.getElementById("approver").value.trim();
  const prepare = document.getElementById("preparer").value;
  const addtionalDetail = document.getElementById("addtionalDetail").value.trim();
  const addtionalprevier = document.getElementById("addtionalprevier").value.trim();
  const data = [];

 
  const rows = document.querySelectorAll("table tbody tr");
  rows.forEach(row => {
    const rowData = {};

    const cells = row.querySelectorAll("td");
    const inputTypes = Array.from(cells).map(cell => {
      if (cell.querySelector("input[type='date']")) return "date";
      if (cell.querySelector("input[type='time']")) return "time";
      if (cell.querySelector("div.cell-editable")) return "editable";
      return "text";
    });
    
    let index = 0;
    const riskId = cells[1].innerText.trim();
    // Map column values
    if(riskId){
    rowData["process"] = cells[1].innerText.trim();
    rowData["auditee"] = cells[2].innerText.trim();
    
    rowData["auditor"] = cells[3].innerText.trim();
    rowData["scope"] = cells[4].innerText.trim();
    rowData["auditDate"] = cells[5].querySelectorAll("input")[0]?.value || "";
  
    rowData["auditTime"] = cells[6].querySelectorAll("input")[0]?.value || "";
    
    data.push(rowData);
    }
  });

  rowDataHeader={
    docId :docId,
    saveDate:saveDate,
    previewer:prepareview,
    approver:approve,
    preparer:prepare,
    addtionalDetail:addtionalDetail,
    additionalPreviewer:addtionalprevier,
    doctype:"as9100"
}
  console.log("running")
  
  console.log(docId)
   data.push(rowDataHeader);
   console.log(data)
   const payload = JSON.stringify({ scheduleManagement : data });
    document.getElementById("loadingOverlay").style.display = "flex";

      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/createAuditSchedule", true);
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





