<style>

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
  .flex{
    flex-direction:column;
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
    padding: 20px;
    background: #f7f9fc;
    border-radius: 6px;
    box-shadow: 0 0 3px rgba(0, 0, 0, 0.08);
    }

    .card-title {
    margin-bottom: 15px;
    font-size: 18px;
    border-bottom: 1px solid #ccc;
    padding-bottom: 5px;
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

    .form-group input, select, textarea {
    padding: 1rem;
    font-size: 14px;
    border: 1px solid #aaa;
    border-radius: 4px;
    background-color: #fff;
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

</style>
<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Internal Audit Schedule</h1>
    </header>

    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Record No:</label><input type="text" id="formateId" value="${auditSchedule.docId!""}"></div>
          <div class="form-group"><label>IQA No:</label><input type="text" id="iqa" value="${auditSchedule.iqaNo!""}"></div> 
          <div class="form-group"><label>Schedule Date</label><input type="text" id="date" value="${auditSchedule.scheduleDate!""}"></div>          
        </div>
      </section>
      <#--  <section class="card">
        <h2 class="card-title">Add Audit Information</h2>
        <div class="grid">
            <div class="form-group full"><label>Process/Department</label><input type="text" name="docId"></div>
            <div class="form-group full"><label>Audit Date</label><input type="date" name="docVersion"></div>
            <div class="form-group full" ><label>Time </label><input type="time" name="projectName"></div>
            <div class="form-group full"><label>Auditee Name</label><input type="text" name="projectManager"></div>
            <div class="form-group full"><label>Auditor Name</label><input type="text" name="audited"></div>
            <div class="form-group full"><label>Scope Of Audit</label><textarea rows="2" name="rootCauses"></textarea></div>
            <button id="addBtn" >Add</button>
        </div>
      </section>  -->
      <section class="card">
        <h2 class="card-title">Audit Information</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Process/Department</th>
                        <th>Audit Date</th>
                        <th>Time</th>
                        <th>Auditee Name</th>
                        <th>Auditor Name</th>
                        <th>Scope Of Audit</th>
                    </tr>
                    </thead>
                    <tbody>
                        <#list auditScheduleNotes as note>
                            <tr>
                                <td>${note.department!""}</td>
                                <td>${note.auditDate!""}</td>
                                <td>${note.time!""}</td>
                                <td>${note.auditeeName!""}</td>
                                <td>${note.auditorName!""}</td>
                                <td>${note.scopeAudit!""}</td>
                            </tr>
                        </#list>
                    </tbody>
                </table>
                </div>
            </div>
            </div>
        </section>
    <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
        <div class="form-group full"><label></label><textarea rows="2" id="acknowledge" style="display:none">${auditSchedule.addtionalDetail!""}</textarea></div>
         <div class="form-group full"><label></label><input type="text" id="management" style="display:none" value="${auditSchedule.additionalPreviewer!""}"></div>
          <div class="form-group"><label>Prepared By</label><input type="text" id="prepare" value="${auditSchedule.preparedBy!""}"></div>
          <#if auditSchedule.approveBy?has_content>
            <div class="form-group"><label>Acknowledged by</label><input type="text" id="approve" value="${auditSchedule.approveBy!""}"></div>  
          </#if>
          <#if remark?has_content>
            <div class="form-group"><label>Remarks</label><input type="text" id="approve" value="${remark.remarksContent!""}"></div>
          </#if>           
        </div>
      </section>
      <#if approval?has_content>
    <section class="card">
    <form id="actionForm"
        method="post"
        action="ViewAuditSchedule">
    <input type="hidden" name="flowId" value="${approval.genId}" />  
    <input type="hidden" name="docId" value="${docId}" />
    <input type="hidden" name="schedule" value="done" />
    <input type="hidden" name="approved" id="approvedFlag" />

    <div class="grid">
         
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
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <label>Approver/Reviewer/Acknowledged</label>
                        <input type="text" name="role" required placeholder="Enter the Role"/>
                        <input type="text" name="roleName" placeholder="Enter the Name" required/>
                    </div>
    </div>
    </form>
      <button type="button" id="approveBtn">Accept</button>
      <button type="button" id="rejectBtn">Reject</button>
       </section>
</#if>
<#if docSender?has_content>
    <section class="card">
            <form method="post" id="sendForm" action="ViewAuditSchedule">
                <input type="hidden" name="docId" value="${docId}" />
                <input type="hidden" name="schedule" value="done" />
                <div class="grid">
                    <div class="form-group">
                        <label for="preparer">Share Document for Viewing</label>
                        <select name="senderApprover">
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">${login.partyId}</option>
                            </#list>
                        </select>
                    </div>   
                </div>
                 <button type="button" id="SendBtn">Send</button>
            </form>
           
         </section>
    </#if>
  
    <#if listOfView?has_content>
       <section class="card">
     <h2 class="card-title">Document Shared  Details</h2>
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
         </section>
    </#if>
       
      <div class="form-actions">
      <button type="button" id="emailBtn" class="btn btn-primary">
Send Email
</button>
        <button ><a style="color:white; font-size:1.2rem;" href="AuditScheduleReport?printDoc=done&docId=${auditSchedule.docId}">Print Document</a></button>
      </div>
    </main>
  </div>
  <div class="flow-container">
    <#if auditSchedule.preparedBy?has_content>
      <div class="flow-item">
          <div class="flow-circle">Prepared By    ${auditSchedule.preparedBy!""}</div>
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
        document.getElementById("emailBtn").addEventListener("click", function () {
    document.getElementById("emailPopup").style.display = "block";
});

function closeEmail(){
    document.getElementById("emailPopup").style.display = "none";
}
</script>


<div id="emailPopup" style="display:none; position:fixed; top:25%; left:35%; 
background:#fff; padding:20px; border-radius:8px; 
box-shadow:0 0 10px rgba(0,0,0,0.2); width:350px; z-index:999;">

<form id="emailForm" method="post" action="sendEmailNotification">

<input type="hidden" name="docId" value="${auditSchedule.docId}">
<input type="hidden" name="docType" value="AuditSchedule">

<div class="form-group">
<label>From</label>
<input type="text" value="${userLogin.userLoginId}" readonly>
</div>
<div class="form-group">
<label>Send To</label>

<select name="partyId">
<option value="">Select User</option>

<#list userLoginList as login>
<#if login??>
<option value="${login.userLoginId!""}">
${login.partyId!login.userLoginId!""}
</option>
</#if>
</#list>

</select>

</div>
<div style="margin-top:15px;text-align:right;">
<button type="button" onclick="closeEmail()">Cancel</button>
<button type="submit" class="btn btn-primary">Send</button>
</div>

</form>

</div>