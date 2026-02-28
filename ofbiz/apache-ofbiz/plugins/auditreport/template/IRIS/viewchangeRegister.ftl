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
    width: 90%;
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
    font-size: 1.4rem;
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
  
/* ===== FLOW CONTAINER ===== */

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


/* ===== REMARKS BOX ===== */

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

/* ===== MOBILE ===== */

@media (max-width: 768px) {

  .flow-container {
    flex-direction: column;
    align-items: flex-start;
  }

  .flow-line:after {
    width: 2px;
    height: 25px;
  }

  .flow-circle {
    width: 100%;
  }
}
/* Modal overlay */
#editorModal {
  display: none;
  position: fixed;
  top: 0; left: 0;
  width: 100vw; height: 100vh;
  background-color: rgba(0, 0, 0, 0.5);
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

/* Modal box */
#editorBox {
  background: #fff;
  width: 50%;           /* moderate width */
  max-width: 500px;     /* limit width on large screens */
  padding: 20px;
  border-radius: 10px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.3);
  transform: scale(0.9);
  animation: popupZoom 0.3s ease forwards;
}

/* Modal open animation */
@keyframes popupZoom {
  from { transform: scale(0.9); opacity: 0; }
  to   { transform: scale(1); opacity: 1; }
}

/* Textarea inside modal */
#editorTextarea {
  width: 100%;
  height: 150px;       /* good height without covering screen */
  padding: 10px;
  font-size: 16px;
  border-radius: 5px;
  border: 1px solid #ccc;
  resize: vertical;
  box-sizing: border-box;
}

/* Button container */
.editor-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 1rem;
}

/* Buttons styling */
.editor-buttons button {
  padding: 0.5rem 1rem;
  background-color: #0c2d7c;
  color: white;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  transition: background-color 0.2s ease;
}

.editor-buttons button:hover {
  background-color: #09205a;
}

/* Responsive for small screens */
@media (max-width: 600px) {
  #editorBox {
    width: 90%;
    padding: 15px;
  }
  #editorTextarea {
    height: 120px;
  }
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
<#assign i=0/>
<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="ChangeRegister?list=it"><button id="printBtn">Back</button></a> 
  </div>
<div class="container">
  <header class="header">
    <h1 style="color:white;">CHANGE MANAGEMENT REGISTER </h1>
    <#if ramsOutputTitle?has_content>
      <div class="header-info">
        <div style="margin-top:1rem;"><label>Date: </label><input type="date" id="saveDate" value="${ramsOutputTitle.date!""}"/></div>
      </div>
      <#else>
            <div class="header-info">
        <div style="margin-top:1rem;"><label>Date: </label><input type="date" id="saveDate" /></div>
      </div>
      </#if>
  </header><div class="scroll-wrapper">
  <table id="changeTable">
    <thead>
      <tr>
        <th rowspan="2">SI No</th>
        <th rowspan="2">Date</th>
        <th colspan="4">Change Type</th>
        <th rowspan="2">Temporary/ Permanent</th>
        <th rowspan="2">Requested by</th>
        <th rowspan="2">Approved by</th>
        <th rowspan="2">Customer Communication</th>
        <th rowspan="2">Remark</th>
        <th style="display:none;" rowspan="2">Status</th>
      </tr>
      <tr>
        <th>Man</th>
        <th>Machine</th>
        <th>Material</th>
        <th>Method</th>
      </tr>
    </thead>

    <#if ramsOutputDetails?has_content>
    <tbody id="tableBody">
      <#assign i = 0>
      <#list ramsOutputDetails as group>
      <#assign i = i + 1>
      <tr>
        <td><div>${i}</div></td>
        <td><div><input type="date" value="${group.changeDate!""}"/></div></td>

        <td><div class="cell-editable" contenteditable="true">${group.changeMan!""}</div></td>
        <td><div class="cell-editable" contenteditable="true">${group.changeMachine!""}</div></td>
        <td><div class="cell-editable" contenteditable="true">${group.changeMaterial!""}</div></td>
        <td><div class="cell-editable" contenteditable="true">${group.changeMethod!""}</div></td>

        <td>
          <select>
            <option value="Temporary" <#if group.changeType=="Temporary">selected</#if>>Temporary</option>
            <option value="Permanent" <#if group.changeType=="Permanent">selected</#if>>Permanent</option>
          </select>
        </td>

        <td><div class="cell-editable" contenteditable="true">${group.requestBy!""}</div></td>
        <td><div class="cell-editable" contenteditable="true">${group.approveBy!""}</div></td>
        <td><div class="cell-editable" contenteditable="true">${group.custCommunication!""}</div></td>
        <td><div class="cell-editable" contenteditable="true">${group.remark!""}</div></td>
        <td  style="display:none;"><div class="cell-editable" contenteditable="true">${group.status!""}</div></td>
      </tr>
      </#list>
    </tbody>

    <#else>
    <tbody id="tableBody">
      <#list 1..3 as r>
      <tr>
        <td><div class="cell-editable" contenteditable="true">${r}</div></td>
        <td><div><input type="date"/></div></td>

        <#list 1..4 as i>
        <td><div class="cell-editable" contenteditable="true"></div></td>
        </#list>

        <td>
          <select>
            <option value="Temporary">Temporary</option>
            <option value="Permanent">Permanent</option>
          </select>
        </td>

        <#list 1..3 as i>
        <td><div class="cell-editable" contenteditable="true"></div></td>
        </#list>

        <td><div class="cell-editable" contenteditable="true"></div></td>
      </tr>
      </#list>
    </tbody>
    </#if>
  </table>
</div>

<!-- EDITOR MODAL -->
<div id="editorModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); justify-content:center; align-items:center; z-index:999;">
  <div id="editorBox" style="background:white; padding:1rem; border-radius:8px; width:400px; max-width:90%;">
    <textarea id="editorTextarea" style="width:100%; height:150px;"></textarea>
    <div style="text-align:right; margin-top:0.5rem;">
      <button onclick="closeEditor(true)">Save</button>
      <button onclick="closeEditor(false)">Cancel</button>
    </div>
  </div>
</div>



 <#if ramsOutputTitle?has_content>  
      <footer class="footer">
       <#if approval?has_content>
          <#if approval.acknoweldge?has_content>
            <div><label>Acknowledgement:</label><input type="text"  value="<#if approval.acknoweldge == "Y">Yes<#else>No</#if>" /></div>
          </#if>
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


  
 <button ><a style="color:white; font-size:1.2rem;" href="ChangeRegisterReport?printdoc=done&docId=${ramsOutputTitle.docId}">Print Document</a></button>
 

      <button id="addRowBtn" style="color:white; font-size:1.4rem;display:none;">Add Row</button>
    <#if approval?has_content>
      <button id="SaveBtn" style="color:white; font-size:1.4rem;">Save</button>
    </#if>
 <#if docStatus?has_content>
    <#if docStatus == "Open">
<#if approvalBox?has_content>
  <form id="actionForm"
          method="post"
          action="ViewChangeRegister">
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
          action="ViewChangeRegister">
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
      action="ViewChangeRegister">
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
    <div class="loading-text">Saving...</div>
  </div>
</div>

<script>
let currentCell = null;

function openEditor(cell) {
  currentCell = cell;
  document.getElementById('editorTextarea').value = cell.innerText.trim();
  const modal = document.getElementById('editorModal');
  modal.style.display = 'flex';
  modal.classList.add('show');
  setTimeout(() => { document.getElementById('editorTextarea').focus(); }, 150);
}

function closeEditor(save) {
  const modal = document.getElementById('editorModal');
  const text = document.getElementById('editorTextarea').value;
  if (save && currentCell) {
    let items = text.split(/\.|\s{2,}/);
    let formattedText = "<ul>";
    for (let i=0; i<items.length; i++) {
      let item = items[i].trim();
      if(item.length>0) formattedText += "<li>" + item + "</li>";
    }
    formattedText += "</ul>";
    currentCell.innerHTML = formattedText;
  }
  modal.classList.remove('show');
  setTimeout(() => { modal.style.display = 'none'; }, 300);
}

// Attach modal editor only to divs with class "cell-editable"
document.querySelectorAll('.cell-editable').forEach(cell => {
  cell.addEventListener('click', function () {
    openEditor(this);
  });
});

// Close modal when clicking outside
document.getElementById('editorModal').addEventListener('click', function(e) {
  const editorBox = document.getElementById('editorBox');
  if(!editorBox.contains(e.target)) closeEditor(true);
});
document.getElementById("approveBtn")?.addEventListener("click", function () {
    document.getElementById("approvedFlag").value = "ti"; // approve
    document.getElementById("actionForm").submit();
    
    // Refresh the page after short delay to allow server to process
    setTimeout(() => { location.reload(); }, 500);
});

document.getElementById("rejectBtn")?.addEventListener("click", function () {
    document.getElementById("approvedFlag").value = "re"; // reject
    document.getElementById("actionForm").submit();
    
    // Refresh the page after short delay to allow server to process
    setTimeout(() => { location.reload(); }, 500);
});

function updateFemaNumber(femano, rev) {
  let cleaned = femano.replace(/_R\d+$/, "");
  return cleaned + "_R" + rev;
}

document.getElementById("SaveBtn").addEventListener("click", function () {


  const saveDate = document.getElementById("saveDate").value;
  const preparer = document.getElementById("preparer").value;
  const docId = ${docId};

 

  const data = [];

  const rows = document.querySelectorAll("table tbody tr");

  rows.forEach(row => {

    const cells = row.querySelectorAll("td");

    const rowConfrom = cells[0]?.innerText.trim() || "";

    if (!rowConfrom) return;

    const rowData = {};


    rowData["changeDate"] =
      cells[1]?.querySelector("input")?.value || "";

    rowData["changeMan"] =
      cells[2]?.innerText.trim() || "";

    rowData["changeMachine"] =
      cells[3]?.innerText.trim() || "";

    rowData["changeMaterial"] =
      cells[4]?.innerText.trim() || "";

    rowData["changeMethod"] =
      cells[5]?.innerText.trim() || "";

    rowData["changeType"] =
      cells[6]?.querySelector("select")?.value || "";

    rowData["requestBy"] =
      cells[7]?.innerText.trim() || "";

    rowData["approveBy"] =
      cells[8]?.innerText.trim() || "";

    rowData["custCommunication"] =
      cells[9]?.innerText.trim() || "";

    rowData["remark"] =
      cells[10]?.innerText.trim() || "";


    // ===== STATUS DEFAULT OPEN =====
    let statusVal = cells[11]?.innerText.trim();

    if (!statusVal || statusVal.length === 0) {
      statusVal = "OPEN";      
    }

    rowData["status"] = statusVal;

    data.push(rowData);
  });

  const rowDataHeader = {
    docId: docId,

    saveDate: saveDate,

    preparer: preparer,

    type: "CHANGEREGISTER",

    nextSender:
      document.getElementById("sender").value,
  };

  data.push(rowDataHeader);
  console.log(data)
  const payload =
    JSON.stringify({ changeRegister: data });

  document.getElementById("loadingOverlay").style.display = "flex";


  // ===== AJAX SAVE =====
  const xhr = new XMLHttpRequest();

  xhr.open(
    "POST",
    "/AuditReport/control/updateChangeRegister",
    true
  );

  xhr.setRequestHeader(
    "Content-Type",
    "application/json"
  );

  xhr.onreadystatechange = function () {

    if (xhr.readyState === 4) {

      document.getElementById("loadingOverlay").style.display = "none";

      document.getElementById("SaveBtn").style.display = "none";
      document.getElementById("addRowBtn").style.display = "none";

      if (xhr.status === 200) {
        alert("Data Stored successfully.");
      } else {
        alert("Failed to submit data.");
      }
    }
  };

  xhr.send(payload);

});

</script>