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
      width:95%;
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
    th{
      border: 1px solid #000;
      padding:1rem;
    }
    td {
      border: 1px solid #000;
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
      min-height:5rem;
      max-height:200rem;
      cursor: pointer;
    }
.cell-editable-table{
  padding: 0.7rem;
      min-height: 30px;
      cursor: pointer;
}
.close-btn {

  background: transparent;
  color:black;
  border: none;
  font-size: 24px;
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
#editorModalTable{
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
#editorModalTable.show {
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
#editorBoxTable {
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
    #editorTable {
      height: 200px;
      font-size: 1.3rem;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
      resize: vertical;
      min-width: 10rem;
    }

    .editor-buttons-table {
      display: flex;
      justify-content: space-between;
    }

    .editor-buttons-table button {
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
    #turtleBtn{
        display:none;
    }
#editorTable th, td {
      border: 1px solid #000000ff;
      padding: 8px;
      text-align: left;
      
    }
   #editorTable th {
      background: #f4f4f4;
      font-weight: bold;
    }
  #editorTable  tr:nth-child(even) {
      background: #fafafa;
    }
  #editorTable  tr:hover {
      background: #f1f1f1;
    }
    
</style>

<div class="container">
    <header class="header">
        <h1 style="color:white;">Turtle Diagram</h1>
        
        <div class="header-info">
            <div>Doc No: <input id="docId" required/></div>
            <div>Rev No: <input id="revision" required/></div>
            <div style="margin-top:1rem;">Date: <input type="date" id="saveDate" required/></div>
        </div>
      
    </header>
    <div class="scroll-wrapper">
        <table>
            <thead>
                 <th>Supplier</th>
                <th>Input</th>
                <th>Resources</th>
                <th>Risks</th>
                <th>Content/Work Instruction</th>
                <th>Personnel</th>
                <th>oppurtunities</th>
                <th>Process</th>
                <th>KPI's</th>
                <th>Outputs</th>
                <th>Customer</th>
            </thead>
            <tbody>
                <tr>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td contenteditable="true" class="cell-editable"></td></td>
                    <td contenteditable="true" class="cell-editable"></td></td>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td style="width:24rem;"><div id="kpiData" style="display:none;"></div><div class="cell-editable-table" id="cell-editable-table" style=" text-wrap:wrap" contenteditable="true"></div></td>
                    <td contenteditable="true" class="cell-editable"></td>
                    <td contenteditable="true" class="cell-editable"></td>
                </tr>
            </tbody>
        </table>
    </div>
    <footer class="footer">
      <div>Auditee:<input  id="preparer" /></div>
      <div>Internal Auditor:<input id="previewer" /></div>
      <div>External Auditor:<input id="approver" /></div>
    </footer>
     <button id="SaveBtn" style="color:white; font-size:1.2rem;">Save</button>
     <button id="turtleBtn"><a style="color:white; font-size:1.2rem;" id="turtleNewBtn">Convert Turtle Diagram</a></button>
</div>

<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving data...</div>
  </div>
</div>

<!-- Popup Editor -->
<div id="editorModal">
  <div id="editorBox">
    <div class="editor-buttons">
      <button class="close-btn" onclick="closeEditor(false)">X</button>
    </div>
    
    <textarea id="editorTextarea"></textarea>
    <div class="editor-buttons">
      <button onclick="closeEditor(true)">Save</button>
    </div>
  </div>
</div>

<div id="editorModalTable">
  <div id="editorBoxTable">
    <table id="editorTable">
      <thead>
        <th>KPI / Objective</th>
        <th>Target</th>
        <th>Achieved</th>
        <th>Period</th>
      </thead>
      <tbody>
      <tr>
        <td  contenteditable="true" ></td>
        <td  contenteditable="true" ></td>
        <td  contenteditable="true" ></td>
        <td  contenteditable="true" ></td>
      </tr>
      </tbody>
    </table>
    <div class="editor-buttons-table">
      <button onclick="closeEditorTable(true)">Save</button>
      <button id="addrowButton">Add Row</button>
    </div>
    
  </div>
</div>

<script>
function closeEditorTable(save) {
        const modal = document.getElementById('editorModalTable');
        const text = document.getElementById('editorTable').value;
        let data = [];
        const table = document.getElementById("editorTable");
       let i=0;
        for (let row of table.rows) {
        let rowData = [];
        if(i > 0){
        // Loop through cells in each row
        if(row.cells[0].textContent !=""){
        for (let cell of row.cells) {

            rowData.push(cell.textContent.trim());
        }
        data.push(rowData);}}
        i++;
    }
        console.log(data)
        document.getElementById("cell-editable-table").textContent = JSON.stringify(data, null, 2);
        renderKpiTable("cell-editable-table", data);
         console.log(document.getElementById("cell-editable-table").textContent)
       
        modal.classList.remove('show');
        setTimeout(() => {
            modal.style.display = 'none';
        }, 300);
    }
function renderKpiTable(containerId, data) {
  const container = document.getElementById(containerId);
  container.innerHTML = ""; // clear old content

  const table = document.createElement("table");
  table.className = "kpi-table";
  table.style.width = "100%";      // fill parent cell
  table.style.maxWidth = "20rem";  // set max width
  table.style.tableLayout = "fixed"; // fix column widths
  table.style.borderCollapse = "collapse";

  const headers = ["KPI / Objective", "Target", "Achieved", "Period"];
  const thead = document.createElement("thead");
  const trHead = document.createElement("tr");

  headers.forEach(h => {
    const th = document.createElement("th");
    th.textContent = h;
    th.style.border = "1px solid black";
    th.style.padding = "6px";
    th.style.wordWrap = "break-word"; // wrap text
    th.style.whiteSpace = "normal";   // allow wrapping
    trHead.appendChild(th);
  });

  thead.appendChild(trHead);
  table.appendChild(thead);

  const tbody = document.createElement("tbody");

  data.forEach(row => {
    const tr = document.createElement("tr");
    row.forEach(cellVal => {
      const td = document.createElement("td");
      td.textContent = cellVal;
      td.style.border = "1px solid black";
      td.style.padding = "6px";
      td.style.wordWrap = "break-word";
      td.style.whiteSpace = "normal"; // wrap text
      tr.appendChild(td);
    });
    tbody.appendChild(tr);
  });

  table.appendChild(tbody);
  container.appendChild(table);
}

</script>