
<style>

    .app-container {
    max-width: 1200px;
    margin: auto;
    padding: 20px;
    }

    .app-header {
    text-align: center;
    background-color: #1e3a8a;
    color: #fff !important;
    padding: 20px 10px;
    border-radius: 8px 8px 0 0;
    }
 
/* Form Wrapper */
.form-wrapper {
    background: var(--surface);
    padding: 32px;
    border-radius: 0 0 20px 20px;
    box-shadow: var(--shadow-soft);
    animation: fadeIn 0.4s ease;
}

    .card {
        background: #fafafa;
        padding: 20px;
        margin-top: 20px;
        border-radius: 10px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.08);
    }

    .card-title {
        font-size: 18px;
        font-weight: 600;
        color: #333;
        margin-bottom: 15px;
    }

    .form-row {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 15px;
    }

    .form-group {
        display: flex;
        flex-direction: column;
    }

    label {
        font-weight: 500;
        margin-bottom: 5px;
    }

    input[type="text"], input[type="date"] {
        border: 1px solid #ddd;
        padding: 10px;
        border-radius: 8px;
        font-size: 14px;
        transition: border 0.2s;
    }

    input:focus {
        border-color: #007bff;
        outline: none;
    }

    /* Table */
    #obsTable {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }

    #obsTable th {
        background: #f1f1f1;
        padding: 10px;
        border-bottom: 2px solid #ddd;
        text-align: left;
    }

    #obsTable td {
        padding: 8px;
        border-bottom: 1px solid #eee;
    }

    #obsTable input {
        width: 95%;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 6px;
    }

    .add-row-btn {
        background: #1e3a8a;
        color: #fff;
        padding: 8px 14px;
        border: none;
        border-radius: 6px;
        font-size: 14px;
        cursor: pointer;
        margin-bottom: 10px;
    }

    .add-row-btn:hover {
        background: #1e3a8a;
    }

    .submit-btn {
        background: #1e3a8a;
        color: white;
        padding: 8px 12px;
        border-radius: 8px;
        cursor: pointer;
        border: none;
        font-size: 14px;
        display: inline-block;
        transition: 0.3s;
    }

    .submit-btn:hover {
        background: #1e3a8a;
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

<div class="app-container">
    <div class="app-header">
        <h3>Internal Audit Observation Report</h3>
    </div>

    <div class="form-wrapper">


            <!-- AUDIT INFO -->
            <div class="card">
                <div class="card-title">Audit Information</div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Record No</label>
                        <input type="text" id="recordNo" value="${auditHeader.docId!""}" placeholder="IY/MR/08" />
                    </div>

                    <div class="form-group">
                        <label>Audit No</label>
                        <input type="text" id="auditNo" value="${auditHeader.auditNo!""}" placeholder="AUDIT-001" />
                    </div>

                    <div class="form-group">
                        <label>Audit Date</label>
                        <input type="date" id="auditDate" value="${(auditHeader.docDate?string('yyyy-MM-dd'))!""}" />
                    </div>            
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Process </label>
                        <input type="text" id="process" value="${auditHeader.process!""}" />
                    </div>

                    <div class="form-group">
                        <label>Department</label>
                        <input type="text" id="dept" value="${auditHeader.department!""}" />
                    </div>
                    <div class="form-group"><label>Status</label><input type="text" id="date" value="${auditHeader.statusId!""}"></div>          


                    <div class="form-group">
                        <label>Auditor Name</label>
                        <input type="text" id="auditorName" value="${auditHeader.auditorName!""}" />
                    </div>

                    <div class="form-group">
                        <label>Auditee Name</label>
                        <input type="text" id="auditeeName" value="${auditHeader.auditeeName!""}" />
                    </div>
                </div>
            </div>

            <!-- OBSERVATIONS -->
            <div class="card">
                <div class="card-title">Observation Details</div>

                <button type="button" class="add-row-btn" onclick="addRow()">+ Add Observation</button>

                <table id="obsTable">
                    <tr>
                        <th>Clause Ref</th>
                        <th>Observation</th>
                        <th>Category</th>
                       <#if auditHeader.approveBy?has_content>
                        <th>create</th>
                        </#if>
                    </tr>

                    <#if auditRows?has_content>
                        <#list auditRows as row>
                        <tr>
                            
                            <td>
                                <input type="hidden" class="noteId" value="${row.noteId!""}" />
                                <input type="hidden" class="docId" value="${row.docId!""}" />
                                <input type="text" class="clause" value="${row.clause!""}" />
                            </td>
                            <td><input type="text" class="observation" value="${row.observation!""}" /></td>
                            <td><input type="text" class="category" value="${row.category!""}" /></td>
                            <#if auditHeader.approveBy?has_content>
                            <td><a style="color:white;font-size:1.2rem;" href="CreateAuditNcReport?recNo=${auditHeader.docId!""}&noteNo=${row.noteId!""}"><button >Create NC</button></a> </td>
                            </#if>
                        </tr>
                        </#list>
                    </#if>
                </table>
            </div>

            <!-- SIGNATURES -->
            <div class="card">
                <div class="card-title">Approvals</div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Prepared By</label>
                        <input type="text" id="preparedBy" value="${auditHeader.preparedBy!""}" />
                    </div>
                    <#if auditHeader.reviewBy?has_content>
                        <div class="form-group">
                            <label>Reviewed By</label>
                            <input type="text" id="approvedBy" value="${auditHeader.reviewBy!""}" />
                        </div>
                    </#if>
                    <#if auditHeader.approveBy?has_content>
                        <div class="form-group">
                            <label>Acknowledged By</label>
                            <input type="text" id="approvedBy" value="${auditHeader.approveBy!""}" />
                        </div>
                    </#if>
                </div>
            </div>
             <#if approval?has_content>
                    <section class="card">
                <form id="actionForm"
                    method="post"
                    action="ViewAuditObservation">
                <input type="hidden" name="flowId" value="${approval.genId}" />  
                <input type="hidden" name="docId" value="${docId}" />
                <input type="hidden" name="observation" value="done" />
                <input type="hidden" name="printDoc" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />

                <div class="form-row">
                    <div class="form-group">
                        <label for="preparer">Send This Document To</label>
                        <select id="senderApprover" name="senderApprover">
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
                                <label>Acknowledged By</label>
                                <input type="text" name="acknowldge" required />
                            </div>               
                        </div>
                </form>
                    <button type="button" id="approveBtn">Accept</button>
                    <button type="button" id="rejectBtn" >Reject</button>
                    </section>
                </#if>
                <#if docSender?has_content>
        <section class="card">
            <form method="post"  action="ViewAuditObservation">
                 <input type="hidden" name="docId" value="${docId}" />
                <input type="hidden" name="send" value="done" />
                <input type="hidden" name="observation" value="done" />
                <input type="hidden" name="printDoc" value="done" />
                <div class="grid">
                    <div class="form-group">
                        <label for="preparer">Send Document To</label>
                        <select name="senderApprover">
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">${login.partyId}</option>
                            </#list>
                        </select>
                    </div>   
                </div>
                 <button type="submit" >Send</button>
            </form>
           
         </section>
    </#if>
                <#if listOfView?has_content>
       <section class="card">
     <h2 class="card-title">Document Shared  Details</h2>
    <table >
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
            <#if auditHeader.approveBy?has_content>
            <#else> 
                <button type="button" class="submit-btn" id="saveBtn">Update Report</button>
            </#if>
            <a href="<@ofbizUrl>AuditObservationReport?printDoc=done&docId=${auditHeader.docId}</@ofbizUrl>" class="submit-btn">
                Print Report
            </a>



    </div>
</div>


<script>

function addRow() {
    let table = document.getElementById("obsTable");
    let row = table.insertRow(-1);

    row.innerHTML = `
        <td><input type="text" class="clause" /></td>
        <td><input type="text" class="observation" /></td>
        <td><input type="text" class="category" /></td>
    `;
}
document.addEventListener("DOMContentLoaded", function () {
console.log(document.querySelector("form#actionForm"))
 document.getElementById("approveBtn")?.addEventListener("click", function () {
            document.getElementById("approvedFlag").value = "ti";
            console.log("work here")
            document.getElementById("actionForm").submit();
        });
        document.getElementById("rejectBtn")?.addEventListener("click", function () {
            document.getElementById("approvedFlag").value = "re"; // reject
            document.getElementById("actionForm").submit();
        });})

document.getElementById("saveBtn").addEventListener("click", function () {
    debugger;
    const tableRows = [];
     document.querySelectorAll("table tbody tr").forEach((row, index) => {
        const cells = row.querySelectorAll("td");
        if (cells.length === 0) return;

        tableRows.push({
    noteId: row.querySelector(".noteId")?.value || null,
    docId: row.querySelector(".docId")?.value || document.getElementById("recordNo").value,
    clause: row.querySelector(".clause")?.value || "",
    observation: row.querySelector(".observation")?.value || "",
    category: row.querySelector(".category")?.value || ""
        });
    });

    const payload = {
        auditHeader: {
            recordNo     : document.getElementById("recordNo").value,
            auditNo      : document.getElementById("auditNo").value,
            auditDate    : document.getElementById("auditDate").value,
            process      : document.getElementById("process").value,
            dept         : document.getElementById("dept").value,
            auditorName  : document.getElementById("auditorName").value,
            auditeeName  : document.getElementById("auditeeName").value,
            preparedBy   : document.getElementById("preparedBy").value,
            reviewedBy   : document.getElementById("reviewedBy").value,
            approvedBy   : document.getElementById("approvedBy").value
        },
        auditRows: tableRows
    };

    // ---------------- AJAX CALL ----------------
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/updateInternalAudit", true);
    xhr.setRequestHeader("Content-Type", "application/json");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            if (document.getElementById("loadingOverlay")) {
                document.getElementById("loadingOverlay").style.display = "none";
            }

            if (xhr.status === 200) {
                alert("Audit Observation Report Updated successfully!");
                console.log("Response:", xhr.responseText);
            } else {
                alert("Failed to save data.");
            }
        }
    };

    xhr.send(JSON.stringify({ auditData: payload }));    
});

</script>
