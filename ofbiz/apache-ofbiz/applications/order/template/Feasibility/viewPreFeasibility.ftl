
<style>
  body {
    background-color: #f7f8fa;
    margin: 0;
    padding: 0;
  }
/* ===== CUSTOM RADIO BUTTON ===== */
.custom-radio {
  display: flex;
  justify-content: center;
  align-items: center;
  cursor: pointer;
}

.custom-radio input {
  display: none;
}

.radio-mark {
  width: 18px;
  height: 18px;
  border: 2px solid #0c2d7c;
  border-radius: 50%;
  position: relative;
  transition: all 0.2s ease;
}

/* Inner dot */
.radio-mark::after {
  content: "";
  width: 10px;
  height: 10px;
  background: #0c2d7c;
  border-radius: 50%;
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%) scale(0);
  transition: transform 0.2s ease;
}

/* Checked state */
.custom-radio input:checked + .radio-mark::after {
  transform: translate(-50%, -50%) scale(1);
}

/* Hover effect */
.custom-radio:hover .radio-mark {
  box-shadow: 0 0 5px rgba(12, 45, 124, 0.5);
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
/* ===== APPROVAL CARD ===== */
.approval-card {
  margin-top: 30px;
  background: #ffffff;
  border-radius: 12px;
  padding: 20px;
  border: 1px solid #e3ebf6;
  box-shadow: 0 6px 16px rgba(0,0,0,0.08);
}

/* Title */
.approval-title {
  font-size: 16px;
  font-weight: 600;
  color: #0c2d7c;
  margin-bottom: 15px;
}

/* Grid Layout */
.approval-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 15px;
}

/* Fields */
.approval-field {
  display: flex;
  flex-direction: column;
}

.approval-field label {
  font-size: 13px;
  font-weight: 500;
  margin-bottom: 5px;
  color: #444;
}

.approval-field input,
.approval-field select {
  padding: 9px 10px;
  border-radius: 8px;
  border: 1px solid #dcdfe6;
  font-size: 14px;
  transition: 0.2s;
}

.approval-field input:focus,
.approval-field select:focus {
  border-color: #0c2d7c;
  box-shadow: 0 0 0 2px rgba(12,45,124,0.1);
  outline: none;
}

/* Buttons */
.approval-actions {
  margin-top: 20px;
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

.btn-approve {
  background: linear-gradient(135deg, #28a745, #218838);
  color: white;
  padding: 10px 20px;
  border-radius: 8px;
  border: none;
  cursor: pointer;
  font-size: 14px;
}

.btn-reject {
  background: linear-gradient(135deg, #dc3545, #c82333);
  color: white;
  padding: 10px 20px;
  border-radius: 8px;
  border: none;
  cursor: pointer;
  font-size: 14px;
}

.btn-approve:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}

.btn-reject:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}
/* ===== FLOW CONTAINER ===== */
.flow-container {
  margin-top: 30px;
  max-height: 350px;              /* 🔥 SCROLL LIMIT */
  overflow-y: auto;
  padding: 15px 10px 15px 25px;
  border-left: 3px solid #dcdfe6;
  background: #fafbff;
  border-radius: 10px;
}

/* Scrollbar */
.flow-container::-webkit-scrollbar {
  width: 6px;
}
.flow-container::-webkit-scrollbar-thumb {
  background: #0c2d7c;
  border-radius: 10px;
}

/* ===== FLOW ITEM ===== */
.flow-item {
  position: relative;
  margin-bottom: 25px;
}

/* Circle marker */
.flow-item::before {
  content: "";
  position: absolute;
  left: -18px;
  top: 10px;
  width: 14px;
  height: 14px;
  background: #0c2d7c;
  border-radius: 50%;
}

/* ===== FLOW CARD ===== */
.flow-circle {
  background: #ffffff;
  border-radius: 12px;
  padding: 12px 15px;
  border: 1px solid #e3ebf6;
  box-shadow: 0 3px 10px rgba(0,0,0,0.05);
  font-size: 14px;
  transition: 0.2s;
}

/* Hover effect */
.flow-circle:hover {
  transform: translateX(4px);
  box-shadow: 0 5px 14px rgba(0,0,0,0.1);
}

/* Text inside */
.flow-circle p {
  margin: 0;
  line-height: 1.5;
}

/* ===== STATUS COLORS ===== */
.flow-circle.approved {
  border-left: 5px solid #28a745;
}

.flow-circle.pending {
  border-left: 5px solid #ffc107;
}

.flow-circle.rejected {
  border-left: 5px solid #dc3545;
}

/* ===== FLOW LINE TEXT ===== */
.flow-line {
  margin: 10px 0;
  font-size: 13px;
  color: #777;
  padding-left: 5px;
}

/* ===== REMARKS ===== */
.remarks-box {
  margin-top: 10px;
  padding: 8px 10px;
  background: #f4f7ff;
  border-left: 3px solid #0c2d7c;
  border-radius: 6px;
}

.remarks-text {
  font-size: 13px;
  margin-top: 4px;
  color: #333;
}
</style>

<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="PreFeasibilitySearch"><button id="printBtn">Back</button></a> 
    <a style="color:white;font-size:1.2rem;" href="ViewRequest?custRequestId=${feasibility.enquiryRefNo}"><button id="printBtn">View Request</button></a> 
  </div>
<div class="container">
  <header class="header">
   <div class="header-left">
    <h1 style="color:white;">Pre Feasibility Report</h1>
    </div>

            <div class="header-info">
          <div><label for="docId">Doc No: </label>
        <input id="docId" type="text" value="${feasibility.docId!""}" readonly/></div>
        <div><label for="revision">Doc Type: </label>
        <input id="revision" type="text" value="${feasibility.revNo!""}"  readonly/></div>
      </div>
  </header>
<div class="container">

<table class="risk-table">

  <tr>
    <td class="label">Enquiry Ref No</td>
    <td>
      <input type="text" id="enquiryRefNo" value="${feasibility.enquiryRefNo!""}" class="header-input" readonly>
    </td>

    <td class="label">Customer Name</td>
    <td>
      <input type="text" id="customerName" value="${feasibility.partyId!""}" class="header-input" readonly>
    </td>
  </tr>

  <tr>
    <td class="label">Part Number</td>
    <td>
      <input type="text" id="partNumber" value="${feasibility.drgRevNo!""}" class="header-input" readonly>
    </td>

    <td class="label">Part Name</td>
    <td>
      <input type="text" id="partName" value="${feasibility.partNo!""}" class="header-input" readonly>
    </td>
  </tr>

  <tr>
    <td class="label">Drg Rev No</td>
    <td>
      <input type="text" id="drgRevNo" value="${feasibility.drgRevDate!""}" class="header-input" readonly>
    </td>

    <td class="label">Date</td>
    <td>
      <input type="date" id="feasibilityDate" value="${feasibility.description!""}" class="header-input" readonly>
    </td>
  </tr>

</table>

</div>
  <div class="scroll-wrapper">
    <table style="min-width:1800px;">
<thead>
<tr>
<th style="display:none">no</th>
<th rowspan="2" style="width:2%">Sl No</th>
<th rowspan="2" style="width:20%">Feasibility Check Point & Evaluation</th>
<th rowspan="2" style="width:5%">Status (Y/N)</th>
<th colspan="4">Feasibility Risk Factor</th>
<th rowspan="2">Responsibility</th>
<th rowspan="2">Clarification Req</th>
<th rowspan="2">Remarks</th>
<th rowspan="2"></th>
</tr>

<tr>
<th style="width:5%">Occurrence</th>
<th style="width:5%">Consequence</th>
<th style="width:5%">RPN</th>
<th style="width:5%">Criteria</th>
</tr>
</thead>
      <tbody>
      <#list pointsList as point>
         <tr>
            <td style="display:none"><div class="cell-editable" contenteditable="true">${point.preFeasibilitypointId}</div></td>
            <td>${point_index + 1}</td>
            <td>${point.evaluationPoint}</td>
             <td>
             <select name="status">
                <option value="" <#if !(point.status?has_content)>selected</#if>></option>
                <option value="Y" <#if point.status?has_content && point.status == "Y">selected</#if>>Yes</option>
                <option value="N" <#if point.status?has_content && point.status == "N">selected</#if>>No</option>
            </select>
            </td>
            <td><div class="rpn1 risk-sum" >${point.occurence}</div></td>
            <td><div class="rpn1 risk-sum" >${point.consequence}</div></td>
             <td><div class="rpn1 risk-sum" >${point.rpn}</div></td>
            <td><div class=" criteria" >${point.criteria}</div></td>
            <td><div class="cell-editable" contenteditable="true">${point.responsibility!""}</div></td>
            <td><div class="cell-editable " contenteditable="true">${point.clarification!""}</div></td>
            <td><div class="cell-editable" contenteditable="true">${point.remarks!""}</div></td>
            <td> <label class="custom-radio">
    <input type="radio" >
    <span class="radio-mark"></span>
  </label></td>
        </tr>
        </#list>
        <tr><td colspan="6" style="text-align:right;background-color:grey;color:white">PRE FEASIBILITY STATUS</td>
        <td colspan="5">${totalRpn}</td></tr>
       
      </tbody>
    </table>
  </div>

   <footer class="footer">
      <div>
        <label for="preparer">Conclusion</label>

        <select id="conclusion" name="conclusion">
          
          <option value=""
            <#if !(feasibilityFooter?has_content && feasibilityFooter.conclusion?has_content)>selected</#if>>
          </option>

          <option value="Feasibile"
            <#if feasibilityFooter?has_content && feasibilityFooter.conclusion?has_content && feasibilityFooter.conclusion == "Feasibile">selected</#if>>
            Feasibile
          </option>

          <option value="Attention Required"
            <#if feasibilityFooter?has_content && feasibilityFooter.conclusion?has_content && feasibilityFooter.conclusion == "Attention Required">selected</#if>>
            Attention Required
          </option>

          <option value="Not Feasible"
            <#if feasibilityFooter?has_content && feasibilityFooter.conclusion?has_content && feasibilityFooter.conclusion == "Not Feasible">selected</#if>>
            Not Feasible
          </option>

        </select>
      </div>
      <div><label for="reason">Reason if Not Feasible: </label>
      <input id="hod" type="text" value="${feasibilityFooter.reason!""}"/></div>
      <div><label for="hod">Regret Letter to Customer sent on: </label>
      <input id="letter" type="text" value="${feasibilityFooter.letter!""}"/>
       <input id="genId" style="display:none" value="${feasibility.preFeasibilityId!""}"/></div>
      <div>
      <label for="preparer">Training topic's</label>
      <#assign selectedTraining = (feasibilityFooter.training)!"" />

        <select id="training" name="training">

            <option value="" <#if !selectedTraining?has_content>selected</#if>></option>

            <option value="Qc - Testing Training"
                <#if selectedTraining == "Qc - Testing Training">selected</#if>>
                Qc - Testing Training
            </option>

            <option value="Production - Assembly Training"
                <#if selectedTraining == "Production - Assembly Training">selected</#if>>
                Production - Assembly Training
            </option>

            <option value="Product Training"
                <#if selectedTraining == "Product Training">selected</#if>>
                Product Training
            </option>

            <option value="Not Required"
                <#if selectedTraining == "Not Required">selected</#if>>
                Not Required
            </option>

        </select>
</div>
    </footer> 
      <footer class="footer">
        <div><label>Prepared By:</label><input type="text" id="preparer" value="${feasibility.preparedBy!""}"/></div>   
        <#if role?has_content>
          <#list role as data>
              <div><label>${data.roleType!""}</label><input type="text" readonly value="${data.userLogin!""}"/></div>   
          </#list>
        </#if>
      </footer>
      <div id="toast" class="toast"></div>
    <button ><a style="color:white; font-size:1.2rem;" href="PreFeasibilityReport?preFeasibilityId=${feasibility.preFeasibilityId!""}">Print Document</a></button>
  <button id="SaveBtn" style="color:white; font-size:1.4rem;">Update</button>
  <button id="submitForApproval" style="color:white; font-size:1.4rem; display:none">Submit For Approval</button>
</div>
      <#if approver?has_content>
<#else><div class="approval-card">
            <h3 class="approval-title">Approval Action</h3>
        <form method="post" id="sendForm" action="ViewPreFeasibility">
            <input type="hidden" name="preFeasibilityId" value="${feasibility.preFeasibilityId!""}" />
            <input type="hidden" name="approver" value="done" />
            <input type="hidden" name="createApprover" value="done" />
            
            <div class="approval-grid">
                <div class="approval-field">
                <label for="preparer">Submit for review/ approval</label>
                <select name="senderApprover">
                    <#list userLoginList as login>
                    <option value="${login.userLoginId}">${login.partyId}</option>
                    </#list>
                </select>
                </div>   
            </div>
            <button type="submit" >Send</button>
        </form>
        </div>
</#if>
<#if docStatus?has_content>
    <#if docStatus == "Open">
        <#if approvalBox?has_content>
            
        <#else>
        <#if approvals?has_content>
        <div class="approval-card">
            <h3 class="approval-title">Approval Action</h3>
            <form id="actionForm"
                method="post"
                action="ViewPreFeasibility">
                <input type="hidden" name="flowId" value="${approvals.genId}" />  
                <input type="hidden" name="preFeasibilityId"  value="${feasibility.preFeasibilityId!""}" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <div class="approval-grid">
                    <div  class="approval-field">
                        <label>Send Document To</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">
                                ${login.partyId}
                            </option>
                            </#list>
                        </select>
                    </div>
                    <div  class="approval-field">
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div  class="approval-field">
                        <label>Approver/Reviewer</label>
                        <input type="text" name="role" required placeholder="Enter the Role"/>
                        <input type="text" name="roleName" placeholder="Enter the Name" required/>
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                </div>
                <button type="button" id="approveBtn"> Accept</button>
                <button type="button" id="rejectBtn">Reject</button>
            </form>
        </div>
        </#if>
        </#if>
    </#if>
</#if>




<div class="flow-container">
     <#if cmAuditListTitle?has_content>
    <#if cmAuditListTitle.auditor?has_content>
        <div class="flow-item">
            <div class="flow-circle">Auditor  ${cmAuditListTitle.auditor!''}</div>
        </div>
        </#if>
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
document.getElementById("approveBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "ti";
        console.log("work here")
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
document.addEventListener("DOMContentLoaded", () => {
document.querySelectorAll(".scroll-wrapper tbody tr").forEach(row => {
    setupRiskCalculations(row);
});
document.getElementById("SaveBtn").addEventListener("click", function () {
 let result = {
    genIdData: document.getElementById("genId").value
};
    result.points = [];



console.log(result);
    document.querySelectorAll(".scroll-wrapper tbody tr").forEach((row, index) => {
    let isSelected = row.querySelector("input[type='radio']")?.checked;

        if (isSelected) {
            let rowData = {
                preFeasibilitypointId: row.cells[0].innerText.trim(),
                checkPoint: row.cells[2].innerText.trim(),
                status: row.querySelector("select[name='status']")?.value,
                responsibility: row.cells[8].innerText.trim(),
                clarification: row.cells[9].innerText.trim(),
                remarks: row.cells[10].innerText.trim()
            };

            result.points.push(rowData);
    }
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
      genId=document.getElementById("genId").value
      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/ordermgr/control/UpdatePreFeasibility", true);
      xhr.setRequestHeader("Content-Type", "application/json");
      setTimeout
      xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
           document.getElementById("loadingOverlay").style.display = "none";
           document.getElementById("SaveBtn").style.display="none";
          if (xhr.status === 200) {
            console.log("Success:", xhr.responseText);
            alert("Data Stored successfully.");
            window.location.href = "/ordermgr/control/ViewPreFeasibility?preFeasibilityId=" + encodeURIComponent(genId); 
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





