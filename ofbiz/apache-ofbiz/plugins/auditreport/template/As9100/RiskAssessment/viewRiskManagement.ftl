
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
</style>
<#if approval?has_content>
  <div class="top-title-container">
    
  </div>
</#if>
<div class="container">
  <header class="header">
    <h1 style="color:white;">Risk Register</h1>
    <#if ramsOutputTitle?has_content>
      <div class="header-info">
        <div style="margin-top:1rem;"><label>Date: </label><input type="date" id="saveDate" value="${ramsOutputTitle.date!""}"/></div>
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
             <td><div >${group.consequences!" "}</div></td>
            <td><div >${group.opportunities!" "}</div></td>
            <td><div >${group.O1!" "}</div></td>
            <td><div >${group.C1!" "}</div></td>
            <td><div >${group.rpn1!" "}</div></td>
            <td><div >${group.controlsMitigation!" "}</div></td>
            <td><div >${group.O2!" "}</div></td>
            <td><div >${group.C2!" "}</div></td>
            <td><div >${group.rpn2!" "}</div></td>
            <td><div >${group.riskAcceptability!" "}</div></td>
            <td><div >${group.actionPlan!" "}</div></td>
            <td><div >${group.responsibility!" "}</div></td>
            <td><div >${(group.targetDate?string('yyyy-MM-dd'))!" "}</div></td>
        </tr>
      </#list>
      </tbody>
    </table>
  </div>

  <#if ramsOutputTitle?has_content>  
    <footer class="footer">
      <div><label>Prepared By:</label><input type="text" id="preparer" value="${ramsOutputTitle.prepared!""}"/></div>
      <div><label>Incharge - Dept.</label><input type="text" id="incharge" value="${ramsOutputTitle.incharge!""}"/></div>
      <div><label>Approved By</label><input type="text" id="approver" value="${ramsOutputTitle.approve!""}"/></div>
      <div><label>HOD</label><input type="text" id="hod" value="${ramsOutputTitle.hod!""}"/></div>    
    </footer>
    <#else>
    <footer class="footer">
      <div><label>Prepared By:</label><input type="text"  id="preparer" /></div>
      <div><label>Incharge - Dept.</label><input type="text" id="incharge" /></div>
      <div><label>Approved By</label><input type="text" id="approver" /></div>
      <div><label>HOD</label><input type="text" id="hod" /></div>
    </footer>
  </#if>

    <footer class="footer">
      <div><label>Document Status:</label><input type="text"  id="status" value="${ramsOutputTitle.statusId}"/></div>
    </footer>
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
      <label>Remarks</label>
      <input type="text" name="remarks" required />
    </div>

    <div>
      <label>Send To Document</label>
      <select name="senderApprover">
        <#list userLoginList as login>
          <option value="${login.userLoginId}">
            ${login.partyId}
          </option>
        </#list>
      </select>
    </div>
    <div>
      <label>
        Need Any Acknowledgement
        <input type="checkbox" name="needAck" />
      </label>
    </div>
    <div>
      <label>Change Status</label>
      <input type="text" name="status" required id="statusNew"/>
    </div>
  </footer>
</form>

      <button type="button" id="approveBtn">Approve</button>

    
      <button type="button" id="rejectBtn">Reject</button>
</#if>
<div class="flow-container">
    <#if ramsOutputTitle.prepared?has_content>
      <div class="flow-item">
          <div class="flow-circle">Prepared on    ${ramsOutputTitle.date!""}</div>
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
          ${approval.shiftStatusId}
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
    <button ><a style="color:white;font-size:1.2rem;" href="RiskManagementReport?printdoc=done&docId=${ramsOutputTitle.docId}">Print Document</a></button>

</div>

<#--  loading  -->
<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Submitting data...</div>
  </div>
</div>


<script>
document.getElementById("approveBtn")?.addEventListener("click", function () {
    document.getElementById("approvedFlag").value = "ti";
  console.log("work here")
    const statusEl = document.getElementById("statusNew");
console.log(statusEl.value)
    if (statusEl.value == "") {
      console.log("work here")
        alert("Please enter change status");
        statusEl?.focus();
        return;
    }
    document.getElementById("actionForm").submit();

});

document.getElementById("rejectBtn")?.addEventListener("click", function () {
    document.getElementById("approvedFlag").value = "re"; // reject
    document.getElementById("actionForm").submit();
});
</script>