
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
      width: 8.5rem;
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
    .flow-container {
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 2rem 0;
  }

  .flow-item {
      display: flex;
      align-items: center;
  }

  .flow-circle {
      width: 120px;
      height: 120px;
      border: 3px solid #000;
      border-radius: 5%;
      display: flex;
      padding:10px;
      align-items: center;
      justify-content: center;
      font-weight: bold;
      text-align: center;
      background: #fff;
  }

  .flow-line {
      width: 120px;
      height: 3px;
      background: #000;
      position: relative;
      margin: 0 10px;
  }

  .flow-text {
      position: absolute;
      top: -22px;
      left: 50%;
      transform: translateX(-50%);
      font-size: 13px;
      font-weight: 600;
      background: #fff;
      padding: 0 6px;
  }

  .remarks-box {
    margin-top: 8px
    width: 220px;
    padding: 8px;
    border-radius: 6px;
    background-color: #f1f3f8;
    border-left: 4px solid #0c2d7c;
    font-size: 1.2rem;
  }

  .remarks-text {
    margin-top: 4px;
    color: #333;
  }

  .flex{
    flex-direction:column;
  }
  .top-title-container{
      display: flex;
      align-items: center;
      justify-content: flex-end;
    }
    .top-title-container h1{
        font-size:25px !important;
    }
</style>

<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="riskManagementSearch?list=it+is"><button id="printBtn">Back</button></a> 
  </div>
<div class="container">
  <header class="header">
    <h1 style="color:white;">Risk Register</h1>
    <#if ramsOutputTitle?has_content>
      <div class="header-info">
        <div style="margin-top:1rem;"><label>Date: </label><input type="date" id="saveDate" value="${ramsOutputTitle.date!""}"/></div>
        <div style="margin-top:1rem;display:none;"><label>Date: </label><input  id="docId" value="${ramsOutputTitle.docId!""}"/></div>
      </div>
      <#else>
            <div class="header-info">
        <div style="margin-top:1rem;"><label>Date: </label><input type="date" id="saveDate" /></div>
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
      <#list ramsOutputDetails as group>
        <tr>
          
            <td><div >${group.serialNo!" "}</div></td>
             <td><div >${group.interestedParties!" "}</div></td>
              <td><div >${group.riskIdentified!" "}</div></td>
             <td><div>${group.consequences!" "}</div></td>
            <td><div >${group.opportunities!" "}</div></td>
            <td><div class="o1Select o1 ">${group.O1!" "}</div></td>
            <td><div class="c1Select c1 ">${group.C1!" "}</div></td>
            <td><div class="rpn1 risk-sum ">${group.rpn1!" "}</div></td>
            <td><div >${group.controlsMitigation!" "}</div></td>
            <td><select class="select-risk o2">
            <#if group.O2?has_content>
                    <option value="${group.O2!" "}" selected>${group.O2!" "}</option>
                    </#if>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
            <td><select class="select-risk C2">
            <#if group.C2?has_content>
                    <option value="${group.C2!" "}" selected>${group.C2!" "}</option>
                    </#if>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select></td>
             <td><div class="rpn2 risk-sum" >${group.rpn2!" "}</div></td>
            <td><div class="cell-editable" contenteditable="true">${group.riskAcceptability!" "}</div></td>
            <td><div class="cell-editable" contenteditable="true">${group.actionPlan!" "}</div></td>
            <td><div class="cell-editable" contenteditable="true">${group.responsibility!" "}</div></td>
            <td><div><input type="date" value="${(group.targetDate?string('yyyy-MM-dd'))!" "}"/></div></td>
        </tr>
      </#list>
      </tbody>
    </table>
  </div>

    <#if ramsOutputTitle?has_content>  
      <footer class="footer">
       <#if approval?has_content>
          <div><label>Acknowledgement:</label><input type="text"  value="<#if approval.acknoweldge == "Y">Yes<#else>No</#if>" /></div>
        </#if>
        <div><label>Prepared By:</label><input type="text" id="preparer" value="${ramsOutputTitle.prepared!""}"/></div>   
        <#if role?has_content>
          <#list role as data>
              <div><label>${data.roleType!""}</label><input type="text" readonly value="${data.userLogin!""}"/></div>   
          </#list>
        </#if>
      </footer>
      <#else>
      <footer class="footer">
       
        <div><label>Prepared By:</label><input type="text"  id="preparer" /></div>
      </footer>
    </#if>
      <button id="addRowBtn" style="color:white; font-size:1.4rem;display:none;">Add Row</button>
    <#if approval?has_content>
      <button id="SaveBtn" style="color:white; font-size:1.4rem;">Save</button>
    </#if>
    <button ><a style="color:white;font-size:1.2rem;" href="RiskManagementReport?printdoc=done&docId=${ramsOutputTitle.docId}">Print Document</a></button>
 <#if docStatus?has_content>
    <#if docStatus == "Open">
<#if approvalBox?has_content>
  <form id="actionForm"
          method="post"
          action="viewriskManagement">
      <input type="hidden" name="flowId" value="${approval.genId}" />  
      <input type="hidden" name="docId" value="${ramsOutputTitle.docId}" />
      <input type="hidden" name="printdoc" value="done" />
      <input type="hidden" name="approved" id="approvedFlag" />
      <input type="hidden" name="open" value="done" />
      <footer class="footer">
      <div>
          <label>Submit for review/ approval</label>
          <select name="senderApprover" id="sender">
            <option value=""></option>
            <#list userLoginList as login>
              <option value="${login.userLoginId}">
                ${login.partyId}
              </option>
            </#list>
          </select>
        </div>
        <div>
          <label>Remarks</label>
          <input type="text" name="remarks" required />
        </div>
        <div>
          <label>Approve/Closed</label>
          <input type="text" name="role" required placeholder="Enter the Role"/>
          <input type="text" name="roleName" placeholder="Enter the Name" required/>
        </div>
        <div>
          <input type="hidden" name="status"  required id="statusNew"/>
        </div>
      </footer>
    </form>
          <button type="button" id="approveBtn"> Closed</button>
          <button type="button" id="rejectBtn">Reject</button>
<#else>
  <#if approval?has_content>
    <form id="actionForm"
          method="post"
          action="viewriskManagement">
      <input type="hidden" name="flowId" value="${approval.genId}" />  
      <input type="hidden" name="docId" value="${ramsOutputTitle.docId}" />
      <input type="hidden" name="printdoc" value="done" />
      <input type="hidden" name="approved" id="approvedFlag" />
      
      <footer class="footer">
      <div>
          <label>Submit for review/ approval</label>
          <select name="senderApprover" id="sender">
            <option value=""></option>
            <#list userLoginList as login>
              <option value="${login.userLoginId}">
                ${login.partyId}
              </option>
            </#list>
          </select>
        </div>
        <div>
          <label>Remarks</label>
          <input type="text" name="remarks" required />
        </div>
        <div>
          <label for="preparer">Acknowledgement needed</label>
        <select  name="needAck">
          <option value=""></option>
          <option value="Y">Yes</option>
          <option value="N">No</option>
        </select>
        </div>
        <div>
          <label>Approver/Reviewer</label>
          <input type="text" name="role" required placeholder="Enter the Role"/>
          <input type="text" name="roleName" placeholder="Enter the Name" required/>
        </div>
        <div>
          
          <input type="hidden" name="status"  required id="statusNew"/>
        </div>
        
      </footer>
    </form>
          <button type="button" id="approveBtn"> Accept</button>
          <button type="button" id="rejectBtn">Reject</button>
  </#if>
  <#if closedRequest?has_content>
 <form id="actionForm"
      method="post"
      action="viewriskManagement">
  <input type="hidden" name="flowId" value="${closedRequest.genId}" />  
  <input type="hidden" name="docId" value="${ramsOutputTitle.docId}" />
  <input type="hidden" name="printdoc" value="done" />
  <input type="hidden" name="approved" id="approvedFlag" />
  <footer class="footer">
   <div>
      <label>Submit for Close Request</label>
      <select name="senderApprover" id="sender">
        <option value=""></option>
        <#list userLoginList as login>
          <option value="${login.userLoginId}">
            ${login.partyId}
          </option>
        </#list>
      </select>
    </div>
    <div>
      <label>Remarks</label>
      <input type="text" name="remarks" required />
    </div>
    <div>
      <input type="hidden" name="status"  required id="statusNew"/>
    </div>
     
  </footer>
</form>
      <button type="button" id="approveBtn"> Send</button>
      <button type="button" id="rejectBtn" style="display:none">Reject</button>
</#if>
</#if>
</#if>
</#if>
  
 
<div class="flow-container">
    <#if ramsOutputTitle.prepared?has_content>
      <div class="flow-item">
          <div class="flow-circle">Prepared By    ${ramsOutputTitle.prepared!""}</div>
      </div>
    </#if>
    <#if approvalList?has_content>
  <#list approvalList as approval>

    <div class="flow-line">
      <span class="flow-text">Send To -</span>
    </div>

    <div class="flow-item">
      <div class="flow-circle flex">
        <p>
        ${approval.partyId}
        <br/>
        <#if approval.shiftStatusId?has_content>
          Approved
        <#else>
          ${approval.statusId}
        </#if>
        </p>
        
      
      <#if approval.remarksContent?has_content>
        <div class="remarks-box">
          <strong>Remarks:</strong>
          <div class="remarks-text">
            ${approval.remarksContent!""}
          </div>
        </div>
      </#if>
      </div>
    </div>

  </#list>
    </#if>
</div>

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
    <textarea id="editorTextarea"></textarea>
    <div class="editor-buttons">
      <button onclick="closeEditor(true)">Save</button>
    </div>
  </div>
</div>


<script>
document.getElementById("approveBtn")?.addEventListener("click", function () {
    document.getElementById("approvedFlag").value = "ti";
  console.log("work here")
    const statusEl = document.getElementById("statusNew");
    const sender = document.getElementById("sender");

console.log(statusEl.value)
    if(sender.value){
      
    }
    document.getElementById("actionForm").submit();

});

document.getElementById("rejectBtn")?.addEventListener("click", function () {
    document.getElementById("approvedFlag").value = "re"; // reject
    document.getElementById("actionForm").submit();
});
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
    console.log("it is working")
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
    console.log("inside hte ")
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
    console.log("RPN2")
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
  document.getElementById("o2").addEventListener("change",updateRPN2)
  document.getElementById("c2").addEventListener("change",updateRPN2)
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
  function calculateRPN(row) {

        const o2 = parseInt(row.querySelector(".o2")?.value || 0);
        const c2 = parseInt(row.querySelector(".C2")?.value || 0);

        const rpn2 = o2 * c2;

        row.querySelector(".rpn2").innerText = rpn2 || "";
    }

    // ---- Trigger calculation on change ----
    document.querySelectorAll(".o2, .C2").forEach(select => {

        select.addEventListener("change", function () {

            const row = this.closest("tr");
            calculateRPN(row);

        });

    });

 function updateFemaNumber(femano, rev) {
    let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
    return cleaned + "_R" + rev;
}
document.querySelectorAll("table tbody tr").forEach(setupRiskCalculations);
let riskDocId;
document.getElementById("SaveBtn").addEventListener("click", function () {
  const docId = document.getElementById("docId").value;
  console.log(docId)

  const saveDate = document.getElementById("saveDate").value;
  const data = [];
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
   const interestedParties = cells[1].innerText.trim();

    if(interestedParties){
    rowData["serialNo"] = cells[0].innerText.trim();
    rowData["interestedParties"] = cells[1].innerText.trim();
    rowData["riskIdentified"] = cells[2].innerText.trim();
    
    rowData["consequences"] = cells[3].innerText.trim();
    
    rowData["opportunities"] = cells[4].innerText.trim();
  
    rowData["O1"] = cells[5].innerText.trim();
    rowData["C1"] = cells[6].innerText.trim();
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
    
    saveDate:saveDate,
    docId:docId,
    type:"As9100"
  }
  console.log("running")
   data.push(rowDataHeader);
   console.log(data)
const payload = JSON.stringify({ riskManagement : data });
    document.getElementById("loadingOverlay").style.display = "flex";
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/updateRiskManagement", true);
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
})
</script>


  


