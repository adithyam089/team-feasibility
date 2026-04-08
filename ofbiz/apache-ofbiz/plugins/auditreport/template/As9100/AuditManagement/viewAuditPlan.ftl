<style>

/* ===== APPROVAL FLOW WRAPPER ===== */
.approval-flow-wrapper {
  margin-top: 30px;
  padding: 20px;
  background: #ffffff;
  border-radius: 14px;
  border: 1px solid #e3e6ee;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
}

/* Header */
.approval-flow-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 18px;
}

.approval-flow-header h3 {
  margin: 0;
  font-size: 18px;
  color: var(--primary);
}


 .top-title-container{
      display: flex;
      align-items: center;
      justify-content: flex-end;
    }
    .flow-container {
     display: flex;
  align-items: center;
  overflow-x: auto;
  padding: 20px 10px;
  gap: 0;
  }
.flow-item {
    display: flex;
    align-items: center;
}

.flow-card {
    min-width: 160px;
    padding: 12px;
    border-radius: 12px;
    background: #ffffff;
    border: 1px solid #dbe2ef;
    box-shadow: 0 3px 10px rgba(0,0,0,0.05);
    text-align: center;
    transition: 0.3s ease;
}

.flow-card:hover {
    transform: scale(1.05);
}

/* Status colors */
.flow-approved {
    border-left: 5px solid #28a745;
}

.flow-pending {
    border-left: 5px solid #ffc107;
}

.flow-rejected {
    border-left: 5px solid #dc3545;
}

/* line */
.flow-line {
    width: 80px;
    height: 2px;
    background: #cbd5e1;
    margin: 0 10px;
    position: relative;
}

.flow-text {
    position: absolute;
    top: -18px;
    left: 50%;
    transform: translateX(-50%);
    font-size: 11px;
    background: #f9fafc;
    padding: 2px 6px;
    border-radius: 4px;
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
    margin-top: 8px;
    padding: 8px;
    border-radius: 8px;
    background-color: #f1f5ff;
    border-left: 4px solid #0078d7;
    font-size: 12px;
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
    .app-container {
    max-width: 1200px;
    margin: auto;
    padding: 20px;
    }

    .app-header {
    text-align: center;
    background-color: #0078d7;
    color: #fff !important;
    padding: 20px 10px;
    border-radius: 8px 8px 0 0;
    }

    .form-wrapper {
    background: #fff;
    padding: 30px;
    border-radius: 0 0 8px 8px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    .card {
    margin-bottom: 25px;
    padding: 22px 24px;
    background: #f9f9f9;
    border-radius: 14px;
    border: 1px solid #e4e8f0;
    box-shadow: 0 4px 16px rgba(0,0,0,0.05);
    transition: all 0.3s ease;
}

.card:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 22px rgba(0,0,0,0.08);
}

.card-title {
    font-size: 18px;
    font-weight: 600;
    color: #0c2d7c;
    margin-bottom: 16px;
    border-left: 4px solid #0078d7;
    padding-left: 10px;
}

    .grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 16px;
    }

    .form-group {
    display: flex;
    flex-direction: column;
    }

    .full {
    grid-column: span 2;
    }

    .form-group input,
.form-group select,
.form-group textarea {
    padding: 10px 12px;
    font-size: 13px;
    border: 1px solid #d0d7e2;
    border-radius: 8px;
    background-color: #f9fbff;
    transition: all 0.2s ease;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
    border-color: #0078d7;
    background-color: #fff;
    outline: none;
    box-shadow: 0 0 0 2px rgba(0,120,215,0.1);
}

    textarea {
    resize: vertical;
    }

    .form-actions {
    text-align: right;
    margin-top: 20px;
    }

    .btn {
    padding: 10px 20px;
    font-size: 14px;
    border: none;
    border-radius: 5px;
    margin-left: 10px;
    cursor: pointer;
    }

    .btn-primary {
    background-color: #0078d7;
    color: #fff;
    }

    .btn-secondary {
    background-color: #ccc;
    color: #000;
    }
    .form-group select{
        font-size:12px;
    }
    .dataDv{
      width
    }
    label {
        font-weight:bold;
        margin-bottom:1rem;
        font-size:1.4rem;
    }
    
.section-card {
    background: #ffffff;
    padding: 18px 22px;
    margin-bottom: 1.5rem;
    border-radius: 14px;
    border: 1px solid #e3e6ee;
    box-shadow: 0 2px 12px rgba(0,0,0,0.06);
    transition: 0.3s ease;
}

.section-card:hover {
    box-shadow: 0 4px 18px rgba(0,0,0,0.08);
}

.section-title {
    font-size: 18px;
    font-weight: 600;
    color: #0078d7;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}


.section-card.active .section-body {
    display: block;
}

.sub-block label {
    font-size: 14px;
    font-weight: 600;
    color: #0078d7;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 1rem;
    font-size: 1.4rem;
    border-radius:1rem;
}

th {
    background: #0078d7;
    color: white;
    padding: 1rem;
    text-align: center;
    font-weight: 600;
    
}

td {
    border: 1px solid #e5e7eb;
    padding: 0.75rem;
    background: #ffffff;
}

tbody tr:nth-child(even) {
    background-color: #f9fafc;
}

td .cell-editable {
    background: #fff;
    padding: 8px;
    border-radius: 8px;
    min-height: 28px;
    cursor: pointer;
}

td .cell-editable:hover {
    background: #eef2ff;
}

td .cell-editable:focus {
    background: #e0e7ff;
    outline: none;
}

.edit-table-wrapper {
    max-height: 400px;          /* vertical scroll */
    overflow-y: auto;
    overflow-x: auto;           /* horizontal scroll */
    border: 1px solid #d0d7e2;
    border-radius: 8px;
}

/* Optional: keep header sticky */
.edit-table-wrapper thead th {
    position: sticky;
    top: 0;
    z-index: 2;
}
.top-title-container{
    display: flex;
    align-items: center;
    justify-content: flex-end;
  }
  .top-title-container h1{
      font-size:25px !important;
  }
  .sender-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
    font-size: 14px;
}

.sender-table tr {
    border-bottom: 1px solid #e5e7eb;
}

.sender-table td {
    padding: 10px 14px;
    vertical-align: middle;
}

.sender-table .label {
    font-weight: 600;
    color: #374151;
    width: 100px;
    white-space: nowrap;
}

.sender-table .value {
    color: #111827;
}

.sender-name {
    background-color: #f3f4f6;
    padding: 4px 10px;
    border-radius: 6px;
    font-weight: 500;
    color: #1f2937;
}
.flow-scroll-box {
    width: 100%;
    overflow-x: auto;
    padding: 15px 10px;
    border: 1px solid #e3e6ee;
    border-radius: 10px;
    background: #f9fafc;
}

/* smooth scroll */
.flow-scroll-box::-webkit-scrollbar {
    height: 6px;
}
.flow-scroll-box::-webkit-scrollbar-thumb {
    background: #cbd5e1;
    border-radius: 10px;
}
</style>

<#function safeDate list index field>
    <#if list?? && list?size gt index && list[index][field]??>
        <#return list[index][field]?string("yyyy-MM-dd")>
    </#if>
    <#return "">
</#function>
<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="AuditPlanSearch"><button id="printBtn">Back</button></a> 
  </div>
<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Internal Audit Plan</h1>
    </header>

    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
            <div class="form-group"><label>Record No:</label><input type="text" value=${docId} id="formateId" ></div> 
                 
        </div>
      </section>
      <section class="card">
    <h2 class="card-title">Department Monthly Plan </h2>
    <div id="viewTable">
    <table border="1" cellspacing="0" cellpadding="5">
    <thead>
        <tr>
            <th rowspan="2">S.NO</th>
            <th rowspan="2">Department</th>
            <th rowspan="2"></th>
            <th colspan="12">YEAR - ${year}</th>
        </tr>
        <tr>
            <#list months as m>
                <th>${m}</th>
            </#list>
        </tr>
    </thead>
<tbody>
<#list departments![] as dept>

    <!-- ================= PLAN ROW ================= -->
    <tr>
        <td rowspan="2">${dept_index + 1}</td>
        <td rowspan="2" class="dept">${dept.departmentName!}</td>
        <td rowspan="1">Planned Date</td>
        <#list dept.planned as test>
            <td>
                    
                    ${test.plannedDate!""}
            </td>
        </#list>
    </tr>

    <!-- ================= ACTUAL ROW ================= -->
    <tr>
    <td rowspan="1">Actual Date</td>
     <#list dept.actual as test>
            <td>
               
                    ${test.actualDate!""}
            </td>
        </#list>
    </tr>

</#list>
</tbody>

    </table>
</div>

<div id="editTable" style="display:none;">
<div class="edit-table-wrapper">
    <table border="1" cellspacing="0" cellpadding="5">
    <thead>
        <tr>
            <th rowspan="2">S.NO</th>
            <th rowspan="2">Department</th>
            <th rowspan="2"></th>
            <th colspan="12">YEAR - ${year}</th>
        </tr>
        <tr>
            <#list months as m>
                <th>${m}</th>
            </#list>
        </tr>
    </thead>
<tbody>
<#list departments![] as dept>
        <tr>
            <td rowspan="2">${dept_index + 1}</td>
            <td rowspan="2">${dept.departmentName!}</td>
            <td rowspan="1">Planned Date</td>
            <#list dept.planned as test>
                <td>
                <input <#if test?has_content>value="${test.planId!" "}"</#if> style="display:none"/>
                   <input type="month"
                   class="table-input" readonly
                   name="planned_${dept_index}"
                   <#if test?has_content>value="${test.plannedDate!" "}"</#if>>
                </td>
            </#list>
        </tr>

        <tr>
    <td rowspan="1">Actual Date</td>
    <#list dept.planned as plan>
        <#assign actual = dept.actual[plan_index]!>
        <td>
            <input type="month"
                   class="table-input"
                   name="actual_${dept_index}"
                   <#if !plan.plannedDate?has_content>disabled</#if>
                   <#if actual.actualDate?has_content>
                   
                       value="${actual.actualDate}"
                   </#if>>
        </td>
    </#list>
</tr>
    </#list>
    </tbody>
    </table>
    </div>
</div>
    </section>
    <button id="printBtn"><a style="color:white; font-size:1.2rem;"  href="AuditPlanReport?docId=${docId}">Print Document</a></button>
        <button id="EditBtn"><a style="color:white; font-size:1.2rem;" >Edit</a></button>
        <button id="saveBtn" style="display:none"><a style="color:white; font-size:1.2rem;" >Save</a></button>
</section>
    <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Prepared By:</label><input type="text" value="${docuData.preparedBy!""}" id="prepare"/> </div>
          <div class="form-group"><label>Approved By</label><input type="text" value="${docuData.approveBy!""}" id="approve"/></div>          
        </div>
    </section>
    <#if approval?has_content>
        <section class="card">
            <footer class="footer">
            <form id="actionForm" method="post" action="ViewAuditPlan">
                <input type="hidden" name="flowId" value="${approval.genId}" />  
                <input type="hidden" name="docId" value="${docId}" />
                <input type="hidden" name="printdoc" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <div>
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
                <div class="grid">
                    <div class="form-group">
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    
                </div>
            </form>
             </footer>
            <button type="button" id="approveBtn">Approve</button>
            <button type="button" id="rejectBtn">Reject</button>
         </section>
    </#if>
<#if docSender?has_content && docuData.statusId == "Document Approved By MR" && userList?has_content>
<section class="card">
    <h2 class="card-title">Send Document To Process Owners</h2>
    <form method="post" id="sendForm" action="ViewAuditPlan">
        <input type="hidden" name="docId" value="${docId}" />
        <input type="hidden" name="printdoc" value="done" />
        <div class="grid">
            <div class="form-group full">
                <label for="senderApprover">Select Process Owners</label>
                <select name="senderApprover" id="senderApprover" multiple size="6"
                    style="width:100%; padding:6px; border:1px solid #aaa; border-radius:4px; font-size:13px;">
                    <#list userList as login>
                        <option value="${login.userLoginId}">${login.userLoginId} - ${login.partyId!""}</option>
                    </#list>
                </select>
                <small style="color:#777; margin-top:4px;">Hold Ctrl (Windows) or Cmd (Mac) to select multiple users</small>
            </div>
        </div>
        <button type="button" id="SendBtn" style="margin-top:12px;">Send Document</button>
    </form>
</section>
</#if>

     <section class="card">
    <#if listOfView?has_content>
     <h2 class="card-title">Document Shared Email Details</h2>
    <table class=" sender-table">
            <#list listOfView as data>
                <tr>
                    <td class="label">Sent To</td>
                    <td class="value">
                        <span class="sender-name">${data.partyId}</span>
                    </td>

                    <td class="label">Sent On</td>
                    <td class="value">
                        ${data.createdStamp?string("dd-MMM-yyyy HH:mm")}
                    </td>
                </tr>
            </#list>
        </table>
    </#if>
        </section>
        
    </main>
  </div>
  <section class="card">
    <h2 class="card-title">Approval Flow</h2>

    <div class="flow-scroll-box">
  <div class="flow-container">
    <#if docuData.preparedBy?has_content>
      <div class="flow-item">
          <div class="flow-circle">Prepared By    ${docuData.preparedBy!""}</div>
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
</section>


  

<script>
    document.getElementById("SendBtn")?.addEventListener("click", function () {
            document.getElementById("sendForm").submit();
    });
    document.getElementById("approveBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "ti";
        console.log("work here")
        document.getElementById("actionForm").submit();
    });
    document.getElementById("rejectBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "re"; // reject
        document.getElementById("actionForm").submit();
    });
document.addEventListener("DOMContentLoaded", () => {
    let editMode = false;
    const editBtn = document.getElementById("EditBtn");
    const viewTable = document.getElementById("viewTable");
    const editTable = document.getElementById("editTable");
    const printBtn = document.getElementById("printBtn");
    const saveBtn =document.getElementById("saveBtn");
    editBtn.addEventListener("click", () => {
        editMode = !editMode;
        printBtn.style.display="none";
        editBtn.style.display = "none";
        saveBtn.style.display = "block";
        if (editMode) {
            viewTable.style.display = "none";
            editTable.style.display = "block";
            
        } else {
            collectData();
            editTable.style.display = "none";
            viewTable.style.display = "block";
            editBtn.textContent = "Edit";
        }
    });

    function collectData() {
        const data = [];

        document.querySelectorAll(".table-input").forEach(input => {
            data.push({
                name: input.name,
                value: input.value
            });
        });

        console.log("Edited Data:", data);
    }
    saveBtn.addEventListener("click", () => {

        const result = {
            document: {},
            departments: []
        };

        result.document = {
            docId: document.getElementById("formateId")?.value || "",
            prepare: document.getElementById("prepare")?.value || "",
            approve: document.getElementById("approve")?.value || ""
        };

        const editTable = document.getElementById("editTable");
        if (!editTable) {
            console.error("editTable not found");
            return;
        }

        const tbody = editTable.querySelector("tbody");
        if (!tbody) {
            console.error("tbody not found");
            return;
        }

        const rows = tbody.querySelectorAll("tr");
        if (rows.length === 0) {
            console.warn("No department rows found");
            return;
        }

        // Each department = 2 rows
        for (let i = 0; i < rows.length; i += 2) {

            const planRow = rows[i];
            const actualRow = rows[i + 1];

            if (!planRow || !actualRow) continue;

            const department = planRow.cells[1]?.innerText.trim() || "";

            const months = [];

        for (let m = 0; m < 12; m++) {
    const plannedCellIndex = m + 2; // skip S.NO (0) + Department (1)
    const actualCellIndex  = m ; // skip "Actual Date" label in first column of actual row

    const plannedCell = planRow.cells[plannedCellIndex];
    const actualCell  = actualRow.cells[actualCellIndex];

    // Get planId and planned input safely
    const plannedInputs = plannedCell?.querySelectorAll("input") || [];
    const planIdInput = plannedInputs[0];
    const plannedInput = plannedInputs[1];

    // Get actual input safely
    const actualInput = actualCell?.querySelector("input");
    
    // Planned month number
    let plannedmonthNo = null;
    let plannedYear = null;
    if (plannedInput?.value) {
        const planneddate = new Date(plannedInput.value);
        plannedmonthNo = planneddate.getMonth() + 1;
        plannedYear   = planneddate.getFullYear();
    }

    // Actual month number
    let actualmonthNo = null;
    if (actualInput?.value) {
        const actualdate = new Date(actualInput.value);
        actualmonthNo = actualdate.getMonth() + 1;
    }
    if(planIdInput?.value){
        months.push({
            planId: planIdInput?.value || "",
            monthIndex: m,
            plannedYear:plannedYear,
            planned: plannedInput?.value || "",
            plannedmonthNo: plannedmonthNo,
            actual: actualInput?.value || "",
            actualmonthNo: actualmonthNo
        });
    }
}

result.departments.push({
    department,
    months
});

        }
        console.log("Collected Data:", result);
        const payload = JSON.stringify({ auditPayload : result });
        const xhr = new XMLHttpRequest();
        xhr.open("POST", "/AuditReport/control/createAuditPlan", true);
        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.onreadystatechange = function () {
            if(xhr.readyState === 4){
                if(xhr.status === 200){
                    alert("Data stored successfully!");
                } else {
                    alert("Failed to store data.");
                }
            }
        }
        xhr.send(payload);
        printBtn.style.display="none";
        saveBtn.style.display = "none";
    });
});
</script>
