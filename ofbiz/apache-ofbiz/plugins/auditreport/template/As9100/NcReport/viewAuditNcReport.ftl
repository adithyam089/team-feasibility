<#assign approvalRoleList = EntityQuery.use(delegator).from("DocumentApprovalFlowList").cache().queryList()!/>
<style>
    /* Root Variables */
    :root {
        --primary: #1e3a8a;
        --primary-dark: #1e3a8a;
        --surface: #ffffff;
        --background: #f8fafc;
        --border: #e5e7eb;
        --text: #1f2937;
        --subtext: #6b7280;
        --label-w: 150px;
        --gap: 20px;
        --radius: 14px;
        --card-radius: 18px;
        --transition: 0.25s ease;
        --shadow-soft: 0 4px 16px rgba(0,0,0,0.06);
        --shadow-hover: 0 6px 20px rgba(0,0,0,0.10);
    }

    /* Container */
    .app-container {
        max-width: 1200px;
        margin: auto;
        padding: 24px;
    }

    /* Header */
    .app-header {
        text-align: center;
        background: linear-gradient(135deg, #1e3a8a, #1e3a8a);
        padding: 18px 10px;
        border-radius: 20px 20px 0 0;
        box-shadow: var(--shadow-soft);
    }

    .app-header h2 {
        color: #fff;
        font-size: 22px;
        font-weight: 700;
        letter-spacing: 0.5px;
        margin: 0;
    }

    /* Form Wrapper */
    .form-wrapper {
        background: var(--surface);
        padding: 32px;
        border-radius: 0 0 20px 20px;
        box-shadow: var(--shadow-soft);
        animation: fadeIn 0.4s ease;
    }

    /* Card */
    .card {
        background: #fff;
        padding: 26px 32px;
        margin-bottom: 26px;
        border-radius: var(--card-radius);
        border: 1px solid var(--border);
        box-shadow: var(--shadow-soft);
        transition: var(--transition);
    }

    .card:hover {
        box-shadow: var(--shadow-hover);
    }

    /* Section Titles */
    .section-title {
        font-size: 17px;
        font-weight: 700;
        color: var(--primary-dark);
        margin-bottom: 14px;
        padding-bottom: 8px;
        border-bottom: 1px solid var(--border);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    /* Grid */
    .grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
        gap: var(--gap);
    }

    .grid-2 {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
        gap: var(--gap);
    }

    /* Labels */
    label {
        font-weight: 600;
        font-size: 14px;
        color: var(--subtext);
        margin-bottom: 6px;
    }

    /* Inputs */
    input, select, textarea {
        padding: 12px 14px;
        font-size: 15px;
        border: 1px solid var(--border);
        border-radius: 10px;
        background: #fff;
        transition: var(--transition);
    }

    input:focus, textarea:focus, select:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(0,120,255,0.20);
        outline: none;
    }

    /* Buttons */
    button, .btn-submit {
        padding: 12px 20px;
        font-size: 15px;
        font-weight: 600;
        border-radius: 10px;
        cursor: pointer;
        border: none;
        transition: var(--transition);
    }

    .btn-submit {
        background: var(--primary);
        color: #fff;
        box-shadow: 0 6px 16px rgba(0,120,255,0.25);
    }

    .btn-submit:hover {
        background: var(--primary-dark);
        transform: translateY(-2px);
    }

    /* Add Row Btn */
    .btn-add-row {
        background: #1e3a8a;
        color: white;
        padding: 8px 14px;
        border-radius: 8px;
        font-weight: 600;
        transition: 0.2s ease;
    }

    .btn-add-row:hover {
        background: #1e3a8a;
    }

    /* ---------------- Inline Label + Input ---------------- */
    .form-group {
        display: flex;
        align-items: center;
        gap: 16px;
        margin-bottom: 14px;
    }

    .form-group label {
        width: var(--label-w);
        margin-bottom: 0;
        white-space: nowrap;
    }

    /* Make inputs fill the remaining space */
    .form-group input,
    .form-group select {
        flex: 1;
        width: 100%;
    }

    /* ---------------- Larger Textarea ---------------- */
    .form-group textarea {
        flex: 1;
        width: 100%;
        min-height: 80px;        /* larger textarea */
        padding: 14px 16px;
        font-size: 15px;
    }

    /* Override for sections where you used &nbsp label */
    .form-group label[style*="&nbsp"] {
        width: var(--label-w);
    }

    /* WHY Rows */
    .why-box {
        display: flex;
        flex-direction: column;
        gap: 14px;
    }

    .why-item {
        display: flex;
    }

    .why-item input {
        flex: 1;
    }


    /* Responsive */
    @media (max-width: 800px) {
        .section-title {
            font-size: 16px;
        }
        .card {
            padding: 22px;
        }
        .grid {
            grid-template-columns: 1fr;
        }
    }

    /* Fade Animation */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(8px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .table-wrapper {
        background: #ffffff;
        padding: 12px;
        border-radius: 8px;
    }

    .action-table {
        border-collapse: collapse;
        width: 100%;
    }

    .action-table th {
        text-align: left;
        font-weight: 600;
        color: #555;
        padding: 10px 8px;
        background: #f6f8fb;
    }

    .action-table td {
        padding: 10px 8px;
        vertical-align: middle;
    }

    .action-type {
        font-weight: 600;
        color: #333;
        white-space: nowrap;
    }

    .action-table tr:not(:last-child) td {
        padding-bottom: 14px;
    }

    .action-table input:read-only {
        color: #333;
    }

    .action-table input:focus {
        outline: none;
        background: #eef4ff;
    }
    .action-table input {
        width: 100%;
        min-height: 38px; 
        line-height: 38px;      
        padding: 0 10px;
        border: none;
        background: #f9fafc;
        border-radius: 6px;
        box-sizing: border-box;
    }
</style>

<div class="app-container">
    <header class="app-header" >
    <h2 style="color:white">Internal Audit NC Report Form</h2>
    </header>  

    <input type="hidden" class="ncReportId" value="${ncReportHeader.ncReportId!""}" />
    <input type="hidden" class="sendToApprover" value="${ncReportHeader.approveBy!""}" />
    <main class="form-wrapper">

    <section class="card">    
    <div class="grid">
        <div class="form-group">
            <label>Rec No</label>
            <input id="recNo" readonly value="${ncReportHeader.recNo!}"/>
        </div>
        <div class="form-group">
            <label>Date</label>
            <input type="date" id="recDate" readonly value="${(ncReportHeader.recDate?string('yyyy-MM-dd'))!}"/>
        </div>
        <div class="form-group">
            <label>Shift</label>
            <input  id="shift" readonly value="${ncReportHeader.shift!}"/>
        </div>
    </div>
        
    <div class="grid">
        <div class="form-group">
            <label>Status</label>
            <input type="text" id="status" value="${ncReportHeader.statusId!""}" />
        </div>
    </div>  
    </section>

    <section class="card"> 
    <div class="grid">
        <div class="form-group">
            <label>Process</label>
            <input id="process" readonly value="${ncReportHeader.process!}"/>
        </div>
        <div class="form-group">
            <label>Department</label>
            <input id="department" readonly value="${ncReportHeader.department!}"/>
        </div>

        <div class="form-group">
            <label>Clause No</label>
            <input id="clause" readonly value="${ncReportHeader.clause!}"/>
        </div>
        <div class="form-group">
            <label>Auditor</label>
            <input id="auditor" readonly value="${ncReportHeader.auditor!}"/>
        </div>

        <div class="form-group">
            <label>Auditee</label>
            <input id="auditee" readonly value="${ncReportHeader.auditee!}"/>
        </div>
        <div class="form-group">
            <label>Criticality</label>
            <input id="criticality" readonly value="${ncReportHeader.criticality!}"/>
        </div>
    </div>
    </section>

        <section class="card">
    <div class="section-title">Section & Requirement</div>
    <div class="form-group"><textarea id="section" readonly>${ncReportHeader.section!}</textarea></div>
        </section>

        <section class="card">
    <div class="section-title">Audit Finding</div>
    <div class="form-group"><textarea id="auditFinding" readonly>${ncReportHeader.auditFinding!}</textarea></div>
        </section>

        <section class="card">
    <div class="section-title">Immediate Disposition</div>
    <div class="table-wrapper">
            <table class="action-table" width="100%">
                <thead>
                    <tr>
                        <th>Action Type</th>
                        <th>Description</th>
                        <th>Who</th>
                        <th>Target Date</th>
                        <th>Completion Date</th>
                        <th>Attachment</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="action-type">Immediate disposition of Non-Conformity</td>
                        <td>
                            <input id="immediateAction" readonly
                                value="${ncReportHeader.immediateAction!}" />
                        </td>
                        <td>
                            <input id="immediateWho" readonly
                                value="${ncReportHeader.immediateWho!}" />
                        </td>
                        <td>
                            <input type="date" id="immediateTargetDate" readonly
                                value="${(ncReportHeader.immediateTargetDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                            <input type="date" id="immediateCompletionDate" readonly
                                value="${(ncReportHeader.immediateCompletionDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                        <#if (doc?has_content)>
                            <#list doc as data>
                            <#if (data.type=="imm")>
                            <h4>${data.fileName}</h4>
                                <button class="btn btn-doc"
                                        onclick="downloadPdf('${data.fileBase64?js_string}', '${data.fileName}',event)">
                                        ${data.fileName}
                                </button>
                            </#if>  
                            </#list>
                        </#if> 
                            <input id="immediateUpload" type="file" />
                            <button id="immediateuploadButton">Upload</button>
                        </td>
                    </tr>
                </tbody>
            </table>
            </div>
        </section>

        <section class="card">
    <div class="section-title">Root Cause</div>
    <div id="whyBox"> 
    <#list whyAnalysis as why>
        <div class="form-group" id="why-item" style="margin-top:10px;">
            <input type="hidden" class="whyId" value="${why.whyId!""}" />
            <input type="hidden" class="ncReportId" value="${why.ncReportId!""}" />        
            <label>${why.whyLevel} WHY</label>
            <input class="whyText" readonly value="${why.whyText!}"/>
        </div>
    </#list>
    </div>
        </section>

    <section class="card">
        <div class="section-title">Action</div>
        <div class="table-wrapper">
            <table class="action-table" width="100%">
                <thead>
                    <tr>
                        <th>Action Type</th>
                        <th>Description</th>
                        <th>Who</th>
                        <th>Target Date</th>
                        <th>Completion Date</th>
                        <th>Attachments</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="action-type">Corrective Action</td>
                        <td>
                            <input id="correctiveAction" readonly
                                value="${ncReportHeader.correctiveAction!}" />
                        </td>
                        <td>
                            <input id="correctiveWho" readonly
                                value="${ncReportHeader.correctiveWho!}" />
                        </td>
                        <td>
                            <input type="date" id="correctiveTargetDate" readonly
                                value="${(ncReportHeader.correctiveTargetDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                            <input type="date" id="correctiveCompletionDate" readonly
                                value="${(ncReportHeader.correctiveCompletionDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                        <#if (doc?has_content)>
                            <#list doc as data>
                            <#if (data.type=="cor")>
                            <h4>${data.fileName}</h4>
                                <button class="btn btn-doc"
                                        onclick="downloadPdf('${data.fileBase64?js_string}', '${data.fileName}',event)">
                                        ${data.fileName}
                                </button>
                            </#if>  
                            </#list>
                        </#if> 
                        </td>
                         <td>
                            <input id="correctiveUpload" type="file" />
                            <button id="correctiveuploadButton">Upload</button>
                        </td>
                    </tr>

                    <!-- Preventive Action -->
                    <tr>
                        <td class="action-type">Preventive Action</td>
                        <td>
                            <input id="preventiveAction" readonly
                                value="${ncReportHeader.preventiveAction!}" />
                        </td>
                        <td>
                            <input id="preventiveWho" readonly
                                value="${ncReportHeader.preventiveWho!}" />
                        </td>
                        <td>
                            <input type="date" id="preventiveTargetDate" readonly
                                value="${(ncReportHeader.preventiveTargetDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                            <input type="date" id="preventiveCompletionDate" readonly
                                value="${(ncReportHeader.preventiveCompletionDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                            <#if (doc?has_content)>
                            <#list doc as data>
                            <#if (data.type=="pre")>
                            <h4>${data.fileName}</h4>
                                <button class="btn btn-doc"
                                        onclick="downloadPdf('${data.fileBase64?js_string}', '${data.fileName}',event)">
                                        ${data.fileName}
                                </button>
                            </#if>  
                            </#list>
                        </#if> 
                        </td>
                         <td>
                            <input id="preventiveUpload" type="file" />
                            <button id="preventiveuploadButton">Upload</button>
                        </td>
                    </tr>

                    <!-- Horizontal Deployment -->
                    <tr>
                        <td class="action-type">Horizontal Deployment</td>
                        <td>
                            <input id="horizontal" readonly
                                value="${ncReportHeader.horizontal!}" />
                        </td>
                        <td>
                            <input id="horizontalWho" readonly
                                value="${ncReportHeader.horizontalWho!}" />
                        </td>
                        <td>
                            <input type="date" id="horizontalTargetDate" readonly
                                value="${(ncReportHeader.horizontalTargetDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                            <input type="date" id="horizontalCompletionDate" readonly
                                value="${(ncReportHeader.horizontalCompletionDate?string('yyyy-MM-dd'))!}" />
                        </td>
                        <td>
                            <#if (doc?has_content)>
                            <#list doc as data>
                            <#if (data.type=="hor")>
                            <h4>${data.fileName}</h4>
                                <button class="btn btn-doc"
                                        onclick="downloadPdf('${data.fileBase64?js_string}', '${data.fileName}',event)">
                                        ${data.fileName}
                                </button>
                            </#if>  
                            </#list>
                        </#if> 
                        </td>
                            <td>
                                <input id="horizontalUpload" type="file" />
                                <button id="horizontaluploadButton">Upload</button>
                            </td>
                    </tr>

                </tbody>
            </table>
        </div>
    </section>

        <section class="card">
    <div class="section-title">Verification of Effectiveness</div>
    <div class="form-group"><textarea id="verification" readonly>${ncReportHeader.verification!}</textarea></div>
        </section>
<#if approvalBox?has_content>
  <form id="actionForm"
          method="post"
          action="ViewAuditNcReport">
       <input type="hidden" name="flowId" value="${approval.genId}" />  
        <input type="hidden" name="recNo" value="${ncReportHeader.recNo}" />
        <input type="hidden" name="auditNcReport" value="done" />
        <input type="hidden" name="printDoc" value="done" />
        <input type="hidden" name="approved" id="approvedFlag" />
        <input type="hidden" name="ncReportId" value="${ncReportHeader.ncReportId}" />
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
          <#if approvalRoleList?has_content> 
                
                 <select name="role" style="width:17rem !important;height:4rem">
                    <option value="">Select the Option</option>
                    <#list approvalRoleList as login>
                    <option value="${login.typerName}">
                        ${login.typerName}
                    </option>
                    </#list>
                </select>
            </#if>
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
    <section class="card">
        <form id="actionForm"
            method="post"
            action="ViewAuditNcReport">
        <input type="hidden" name="flowId" value="${approval.genId}" />  
        <input type="hidden" name="recNo" value="${ncReportHeader.recNo}" />
        <input type="hidden" name="auditNcReport" value="done" />
        <input type="hidden" name="printDoc" value="done" />
        <input type="hidden" name="ncReportId" value="${ncReportHeader.ncReportId}" />
        <input type="hidden" name="approved" id="approvedFlag" />
<div class="grid">
            <div class="section-title">Approval Section</div>
            <div class="form-group">
        <label for="preparer">Send This Document To</label>
        <select name="senderApprover">
            <option value=""></option>
            <#list userLoginList as login>
            <option value="${login.userLoginId}">${login.partyId}</option>
            </#list>
        </select>
    </div>
        
            <div class="form-group">
            <label>Remarks</label>
            <input type="text" name="remarks" required />
            </div> 
            <div class="form-group">
                

            <label>Approver/Reviewer</label>
            <#if approvalRoleList?has_content> 
                
                 <select name="role" style="width:17rem !important;height:4rem">
                    <option value="">Select the Option</option>
                    <#list approvalRoleList as login>
                    <option value="${login.typerName}">
                        ${login.typerName}
                    </option>
                    </#list>
                </select>
            </#if>
           
            <input type="text" name="roleName" style="width:17rem !important" placeholder="Enter the Name" required/>
            </div>
        </div>
        </form>

      <button type="button" id="approveBtn">Accept</button>

    
      <button type="button" id="rejectBtn">Reject</button>
       </section>
</#if>
 <#if closedRequest?has_content>
 <form id="actionForm"
      method="post"
      action="ViewAuditNcReport">
   <input type="hidden" name="flowId" value="${closedRequest.genId}" />  
        <input type="hidden" name="recNo" value="${ncReportHeader.recNo}" />
        <input type="hidden" name="auditNcReport" value="done" />
        <input type="hidden" name="printDoc" value="done" />
        <input type="hidden" name="closedDoc" value="done" />
        <input type="hidden" name="ncReportId" value="${ncReportHeader.ncReportId}" />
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
            <button type="button" class="btn-submit" id="saveBtn" style="display:none;">Update Report</button>
                <button type="button" class="btn-submit" id="editBtn">Edit Report</button>
             <a href="<@ofbizUrl>printAuditNcReport?printDoc=done&recNo=${ncReportHeader.recNo}</@ofbizUrl>" class="btn-submit">
                Print Report
            </a> 
                </main>        
</div>

<script>
function downloadPdf(base64Data, fileName,event) {
    if (event) event.preventDefault();
    if (!base64Data || base64Data === "null") {
        alert("PDF not available!");
        return;
    }
    const byteCharacters = atob(base64Data);
    const byteNumbers = new Array(byteCharacters.length);
    for (let i = 0; i < byteCharacters.length; i++) {
        byteNumbers[i] = byteCharacters.charCodeAt(i);
    }
    const byteArray = new Uint8Array(byteNumbers);
    const blob = new Blob([byteArray], { type: "application/pdf" });
    const link = document.createElement("a");
    link.href = URL.createObjectURL(blob);
    link.download = fileName;
    link.click();
    URL.revokeObjectURL(link.href);
}
    document.getElementById("approveBtn")?.addEventListener("click", function () {
            document.getElementById("approvedFlag").value = "Approve";
            console.log("work here")
            document.getElementById("actionForm").submit();
        });
        document.getElementById("rejectBtn")?.addEventListener("click", function () {
            document.getElementById("approvedFlag").value = "reject";
            document.getElementById("actionForm").submit();
        });

    (function(){
        // keep track of next why index
        let whyIndex = 6; // initial 1..5 already present
        window.addWhyRow = function(){
            const whyBox = document.getElementById('whyBox');
            const div = document.createElement('div');
            div.className = 'why-item';
            const label = document.createElement('div');
            label.style.width = 'var(--label-w)';
            label.style.fontWeight = '600';
            label.textContent = whyIndex + ' WHY';
            const input = document.createElement('input');
            input.type = 'text';
            input.name = 'why' + whyIndex;
            input.placeholder = whyIndex + ' WHY';
            div.appendChild(label);
            div.appendChild(input);
            whyBox.appendChild(div);
            whyIndex++;
        };

        window.handleSubmit = function(e){
            e.preventDefault();
            // For demo: collect form values and log
            const form = document.getElementById('ncForm');
            const data = new FormData(form);
            const obj = {};
            for(const [k,v] of data.entries()){
                obj[k]=v;
            }
            console.log('Form submit (demo):', obj);
            alert('Form captured in console (demo). Implement real submit as needed.');
            return false;
        };
    })();

/* Enable/Disable Edit Mode */
function setEditableMode(enable) {
    const inputs = document.querySelectorAll("input, textarea");

    inputs.forEach(el => {
        if (enable) {
            el.removeAttribute("readonly");
            el.removeAttribute("disabled");
            el.style.background = "white";
        } else {
            el.setAttribute("readonly", true);
            el.setAttribute("disabled", true);
            el.style.background = "#eef2f7";
        }
    });

  // Enable table cells
  document.querySelectorAll("table th").forEach(th => {
    th.setAttribute("contenteditable", "true");
  });

  document.querySelectorAll("table td").forEach(td => {
    td.setAttribute("contenteditable", "true");
    td.style.background = "#eef2ff";
  });  

}

/* EDIT BUTTON */

function sendUploadData(form){
    const payload = JSON.stringify({ documentDetails: form });
        // AJAX POST
        console.log(form)
        const xhr = new XMLHttpRequest();
        xhr.open("POST", "/AuditReport/control/uploadDocAudit", true); 
        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    console.log("Success:", xhr.responseText);
                    alert("NC Report submitted successfully.");
                   
                } else {
                    console.error("Error:", xhr.status, xhr.statusText);
                    alert("Failed to submit NC report.");
                }
            }
        };
        xhr.send(payload);
}


document.getElementById("saveBtn").addEventListener("click", function (e) {
    e.preventDefault();
    debugger;
    // Collect simple input fields
    const formData = {
        ncReportId: document.querySelector(".ncReportId").value.trim(),
        recNo: document.getElementById("recNo").value.trim(),
        recDate: document.getElementById("recDate").value,
        shift: document.getElementById("shift").value.trim(),

        process: document.getElementById("process").value.trim(),
        department: document.getElementById("department").value.trim(),
        clause: document.getElementById("clause").value.trim(),
        auditor: document.getElementById("auditor").value.trim(),
        auditee: document.getElementById("auditee").value.trim(),
        criticality: document.getElementById("criticality").value,
        section: document.getElementById("section").value.trim(),

        auditFinding: document.getElementById("auditFinding").value.trim(),

        verification: document.getElementById("verification").value.trim(),
        sendToApprover: document.querySelector(".sendToApprover").value.trim(),
            // Nested structured maps
            immediate: {
                action: document.getElementById("immediateAction").value.trim(),
                who: document.getElementById("immediateWho").value.trim(),
                targetDate: document.getElementById("immediateTargetDate").value,
                completionDate: document.getElementById("immediateCompletionDate").value
            },
            corrective: {
                action: document.getElementById("correctiveAction").value.trim(),
                who: document.getElementById("correctiveWho").value.trim(),
                targetDate: document.getElementById("correctiveTargetDate").value,
                completionDate: document.getElementById("correctiveCompletionDate").value
            },
            preventive: {
                action: document.getElementById("preventiveAction").value.trim(),
                who: document.getElementById("preventiveWho").value.trim(),
                targetDate: document.getElementById("preventiveTargetDate").value,
                completionDate: document.getElementById("preventiveCompletionDate").value
            },
            horizontal: {
                action: document.getElementById("horizontal").value.trim(),
                who: document.getElementById("horizontalWho").value.trim(),
                targetDate: document.getElementById("horizontalTargetDate").value,
                completionDate: document.getElementById("horizontalCompletionDate").value
            }

    };

        // Collect WHY rows as a list
        const whyItems = document.querySelectorAll("#whyBox .why-item input.whyText");
        const whyData = [];
        whyItems.forEach(input => {
            const value = input.value.trim();
            if (value) whyData.push(value);
        });
        formData.whyAnalysis = whyData;

    // Basic validation example
    if (!formData.recNo) {
        alert("Rec No is required");
        return;
    }
    console.log("FormData is", formData);

    const payload = JSON.stringify({ ncReport: formData });

    // ---- XHR REQUEST SECTION ---- //
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/updateAuditNC", true); 
    xhr.setRequestHeader("Content-Type", "application/json");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            if (xhr.status === 200) {
                console.log("Success:", xhr.responseText);
                alert("NC Report submitted successfully.");
            } else {
                console.error("Error:", xhr.status, xhr.statusText);
                alert("Failed to submit NC report.");
            }
        }
    };

    xhr.send(payload);
});
function readFileAsBase64(file) {
    return new Promise((resolve, reject) => {
        const reader = new FileReader();
        reader.onload = function (e) {
            const base64String = e.target.result.split(",")[1];
            resolve({
                name: file.name,
                doctype: file.type,
                size: file.size,
                base64: base64String
            });
        };
        reader.onerror = () => reject("Failed to read file");
        reader.readAsDataURL(file);
    });
}
docId=document.getElementById("recNo").value
butt=document.getElementById("immediateuploadButton");
if(butt){


document.getElementById("immediateuploadButton").addEventListener("click",  async function () {
    const fileInput = document.getElementById("immediateUpload");
    document.getElementById("immediateuploadButton").style.display="none";
        if (!fileInput.files.length) {
            alert("Please select a file first");
            return;
        }

        const file = fileInput.files[0];

        try {
            const base64Data = await readFileAsBase64(file);

            const rowObj = {
                    docId:docId,
                    value: file.name,
                    doctype:"imm",
                    file: base64Data
                     };
        sendUploadData(rowObj)

        } catch (error) {
            console.error("File reading error:", error);
        }
})
document.getElementById("correctiveuploadButton").addEventListener("click",  async function () {
 const fileInput = document.getElementById("correctiveUpload");
    corrBut=document.getElementById("correctiveuploadButton")
    corrBut.style.display="none";
        if (!fileInput.files.length) {
            alert("Please select a file first");
            return;
        }

        const file = fileInput.files[0];

        try {
            const base64Data = await readFileAsBase64(file);

            const rowObj = {
                    docId:docId,
                    value: file.name,
                    doctype:"cor",
                    file: base64Data
                     };
        sendUploadData(rowObj)

        } catch (error) {
            console.error("File reading error:", error);
        }
        
})
document.getElementById("preventiveuploadButton").addEventListener("click",  async function () {
 const fileInput = document.getElementById("preventiveUpload");
 immbutton=document.getElementById("immediateuploadButton")
    immbutton.style.display="none";
        if (!fileInput.files.length) {
            alert("Please select a file first");
            return;
        }

        const file = fileInput.files[0];

        try {
            const base64Data = await readFileAsBase64(file);

            const rowObj = {
                    docId:docId,
                    value: file.name,
                    doctype:"pre",
                    file: base64Data
                     };
        sendUploadData(rowObj)

        } catch (error) {
            console.error("File reading error:", error);
        }
        
})
document.getElementById("horizontaluploadButton").addEventListener("click",  async function () {
    const fileInput = document.getElementById("horizontalUpload");
    horBut=document.getElementById("horizontaluploadButton")
    horBut.style.display="none";
        if (!fileInput.files.length) {
            alert("Please select a file first");
            return;
        }

        const file = fileInput.files[0];

        try {
            const base64Data = await readFileAsBase64(file);

            const rowObj = {
                    docId:docId,
                    value: file.name,
                    file: base64Data,
                    doctype:"hoz",
                     };
        sendUploadData(rowObj)

        } catch (error) {
            console.error("File reading error:", error);
        }
        
})}
document.getElementById("editBtn").addEventListener("click", function () {
    setEditableMode(true);
    this.style.display = "none";
    document.getElementById("saveBtn").style.display = "inline-block";
    document.getElementById("version").style.display = "inline-block";
});
</script>
