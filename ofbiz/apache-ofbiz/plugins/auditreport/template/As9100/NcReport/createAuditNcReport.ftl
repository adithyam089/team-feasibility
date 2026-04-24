

<style>
/* Root Variables */
:root {
    --primary: #1e3a8a;
    --primary-dark: #1e3a8a;
    --surface: #ffffff;
    --background: #f8fafc;
    --border: #e5e7eb;
    --text: #1f2937;
    --subtext: black;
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
    min-height: 38px;       /* 🔥 prevents collapse */
    line-height: 38px;      /* vertical centering */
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

    <main class="form-wrapper">
    <form id="ncForm" onsubmit="return handleSubmit(event)">

      <section class="card">
        <div class="grid">
            <div class="form-group">
                <label for="rec_no">Rec No</label>
                <input id="rec_no" type="text" name="rec_no" id="rec_no" value="${rec_no!}" />
            </div>
            <div class="form-group">
                <label for="rec_date">Date</label>
                <input id="rec_date" type="date" name="rec_date" id="rec_date" value="${rec_date!}" />
            </div>
            <div class="form-group">
                <label for="shift">Shift</label>
                <input id="shift" type="text" name="shift" id="shift" value="${shift!}" />
            </div>
        </section>

      <section class="card">
        <div class="grid">
            <div class="form-group">
                <label for="process">Process </label>
                <input id="process" type="text" name="process" id="process" <#if auditObservation?has_content>value="${auditObservation.process!""}"</#if> />
            </div>
            <div class="form-group">
                <label for="dept">Department</label>
                <input id="dept" type="text" name="dept" id="dept" <#if auditObservation?has_content>value="${auditObservation.department!""}"</#if> />
            </div>

            <div class="form-group">
                <label for="clause">Non-Conformity <br/>Clause No</label>
                <input id="clause" type="text" name="clause" id="clause" <#if auditData?has_content>value="${auditData.clause!}"</#if> />
            </div>
            <div class="form-group">
                <label for="auditor">Auditor</label>
                <input id="auditor" type="text" name="auditor" id="auditor" <#if auditObservation?has_content>value="${auditObservation.auditorName!}"</#if> />
            </div>

            <div class="form-group">
                <label for="auditee">Dept. Representative <br/>(Auditee)</label>
                <input id="auditee" type="text" name="auditee" id="auditee" value="${auditee!}" />
            </div>
            <div class="form-group">
                <label for="criticality">Criticality of NC</label>
                <select id="criticality" name="criticality">
                    <option value="Non Confirmity">Non Confirmity</option>
                    <option value="Confirmity">Confirmity</option>
                    <option value="NC Major">NC Major</option>
                    <option value="NC minor">NC minor</option>
                </select>
            </div>
        </div>
        </section>

        <section class="card">
        <div class="section-title">Section & Requirement</div>
        <div style="margin-top:10px;">
            <div class="form-group">
                <label style="width:auto; min-width:var(--label-w);">&nbsp;</label>
                <textarea name="section" id="section">${section!}</textarea>
            </div>
        </div>
        </section>

        <section class="card">
        <div class="section-title">Audit Findings - Non-Conformance</div>
        <div style="margin-top:10px;">
            <div class="form-group">
                <label style="width:auto; min-width:var(--label-w);">&nbsp;</label>
                <#if auditData?has_content>
                <textarea name="audit_finding" 
                        disabled
                        id="audit_finding"
                        rows="10"
                        style="width:100%;">
                
                Observation  : ${auditData.observation!""}
                Category     : ${auditData.category!""}
                </textarea>
                <#else>
                    <textarea name="audit_finding" id="audit_finding">${audit_finding!}</textarea>
                </#if>
                
            </div>
        </div>
        </section>

        <section class="card">
        <div class="section-title">Immediate Disposition of Non-Conformity</div>
        <div class="table-wrapper">
            <table class="action-table" width="100%">
                <thead>
                    <tr>
                        <th>Action Type</th>
                        <th>Description</th>
                        <th>Who</th>
                        <th>Target Date</th>
                        <th>Completion Date</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="action-type">Immediate disposition of Non-Conformity				</td>
                        <td>
                            <input id="immediate_action"  />
                        </td>
                        <td>
                            <input id="immediate_who" />
                        </td>
                        <td>
                            <input type="date" id="immediate_target"/>
                        </td>
                        <td>
                            <input type="date" id="immediate_completion"  />
                        </td>
                    </tr>

                </tbody>
            </table>
        </div>
        </section>

        <section class="card">
        <div class="section-title">Root Cause
            <button type="button" class="btn-add-row" onclick="addWhyRow()">Add Row</button>
        </div>
        <div class="why-box" id="whyBox">
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">1 WHY</div>
                <input type="text" name="why1" id="why1" value="${why1!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">2 WHY</div>
                <input type="text" name="why2" id="why2" value="${why2!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">3 WHY</div>
                <input type="text" name="why3" id="why3" value="${why3!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">4 WHY</div>
                <input type="text" name="why4" id="why" value="${why4!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">5 WHY</div>
                <input type="text" name="why5" id="why5" value="${why5!}" />
            </div>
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
                    </tr>
                </thead>
                <tbody>

                    <!-- Corrective Action -->
                    <tr>
                        <td class="action-type">Corrective Action</td>
                        <td>
                            <input id="correctiveAction" />
                        </td>
                        <td>
                            <input id="correctiveWho" />
                        </td>
                        <td>
                            <input type="date" id="correctiveTargetDate"  />
                        </td>
                        <td>
                            <input type="date" id="correctiveCompletionDate" />
                        </td>
                    </tr>

                    <!-- Preventive Action -->
                    <tr>
                        <td class="action-type">Preventive Action</td>
                        <td>
                            <input id="preventiveAction"/>
                        </td>
                        <td>
                            <input id="preventiveWho" />
                        </td>
                        <td>
                            <input type="date" id="preventiveTargetDate"  />
                        </td>
                        <td>
                            <input type="date" id="preventiveCompletionDate" />
                        </td>
                    </tr>

                    <!-- Horizontal Deployment -->
                    <tr>
                        <td class="action-type">Horizontal Deployment</td>
                        <td>
                            <input id="horizontal"  />
                        </td>
                        <td>
                            <input id="horizontalWho" />
                        </td>
                        <td>
                            <input type="date" id="horizontalTargetDate"/>
                        </td>
                        <td>
                            <input type="date" id="horizontalCompletionDate"  />
                        </td>
                    </tr>

                </tbody>
            </table>
        </div>
    </section>

        <section class="card">
        <div class="section-title">Verification of Implementation & Effectiveness</div>
        <div style="margin-top:10px;">
            <div class="form-group">
                <label style="width:auto; min-width:var(--label-w);">&nbsp;</label>
                <textarea name="verification" id="verification">${verification!}</textarea>
            </div>
        </div>
        </section>

    <section class="card">
        <div class="section-title">Approval Details</div>
    <div class="form-group">
        <label for="preparer">Send This Document To</label>
        <select id="sendToApprover">
            <#list userLoginList as login>
            <option value="${login.userLoginId}">${login.partyId}</option>
            </#list>
        </select>
    </div>
    </section>

        <button class="btn-submit" id="submitBtn" type="submit">Submit</button>
        <button class="btn-submit" id="submitApproval" style="display: none;">Submit for Approval</button>
    </form>
    </main>
</div>

<script>
(function(){
    // Keep track of next WHY index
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
        submitNCReport();
        return false;
    };

    function submitNCReport() {
        // Collect form values
        const formData = {
            recNo: document.getElementById("rec_no").value.trim(),
            recDate: document.getElementById("rec_date").value,
            shift: document.getElementById("shift").value.trim(),
            process: document.getElementById("process").value.trim(),
            department: document.getElementById("dept").value.trim(),
            clause: document.getElementById("clause").value.trim(),
            auditor: document.getElementById("auditor").value.trim(),
            auditee: document.getElementById("auditee").value.trim(),
            criticality: document.getElementById("criticality").value,
            section: document.getElementById("section").value.trim(),
            auditFinding: document.getElementById("audit_finding").value.trim(),
            verification: document.getElementById("verification").value.trim(),
            sendToApprover: document.getElementById("sendToApprover").value.trim(),

            // Nested structured maps
            immediate: {
                action: document.getElementById("immediate_action").value.trim(),
                who: document.getElementById("immediate_who").value.trim(),
                targetDate: document.getElementById("immediate_target").value,
                completionDate: document.getElementById("immediate_completion").value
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
        const whyItems = document.querySelectorAll("#whyBox .why-item input");
        const whyData = [];
        whyItems.forEach(input => {
            const value = input.value.trim();
            if (value) whyData.push(value);
        });
        formData.whyAnalysis = whyData;

        // Simple validation
        if (!formData.recNo) {
            alert("Rec No is required");
            return;
        }
        

        console.log("FormData to send:", formData);

        const payload = JSON.stringify({ ncReport: formData });
        const recordN= document.getElementById("rec_no").value.trim()
        // AJAX POST
        const xhr = new XMLHttpRequest();
        xhr.open("POST", "/AuditReport/control/createAuditNC", true); 
        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    console.log("Success:", xhr.responseText);
                    alert("NC Report submitted successfully.");
                    document.getElementById("ncForm").reset();
                    window.location.href = "ViewAuditNcReport?printDoc=done&recNo=" + encodeURIComponent(recordN);
                } else {
                    console.error("Error:", xhr.status, xhr.statusText);
                    alert("Failed to submit NC report.");
                }
            }
        };
        xhr.send(payload);
    }

    // Attach submit button handler
    document.getElementById("submitBtn").addEventListener("click", function (e) {
        e.preventDefault();
        submitNCReport();
    });


    document.getElementById("submitApproval").addEventListener("click", function () {

        
      
    });

})();
</script>

