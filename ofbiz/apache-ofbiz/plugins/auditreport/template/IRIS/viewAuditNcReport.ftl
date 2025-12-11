<#-- InternalAuditNCReportView.ftl -->

<style>
:root {
    --container-max: 1000px;
    --label-w: 150px;
    --gap: 18px;

    /* color palette */
    --bg: #f6f7fb;
    --surface: #ffffff;
    --text: #1f2937;
    --subtext: #4b5563;
    --border: #e5e7eb;
    --primary: #2563eb;
    --primary-dark: #1e4fc4;
    --warning: #facc15;
}

/* Global */
body {
    font-family: "Inter", Arial, sans-serif;
    background: var(--bg);
    margin: 0;
    padding: 24px;
    color: var(--text);
}

.container {
    max-width: var(--container-max);
    margin: auto;
    background: var(--surface);
    padding: 32px;
    border-radius: 14px;
    box-shadow: 0 8px 28px rgba(0, 0, 0, 0.06);
    animation: fadeIn 0.3s ease;
}

/* Title */
h2 {
    text-align: center;
    margin-bottom: 24px;
    font-size: 26px;
    font-weight: 700;
    color: var(--text);
}

/* Section Title */
.section-title {
    font-weight: 700;
    font-size: 18px;
    margin-top: 28px;
    padding-bottom: 8px;
    border-bottom: 2px solid var(--border);
    color: var(--text);
}

/* Layout */
.grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: var(--gap);
    margin-top: 14px;
}

.inline-row {
    display: flex;
    gap: var(--gap);
    align-items: flex-end;
    margin-bottom: 20px;
}

.field { flex: 1; }

/* Field Rows */
.field-row {
    display: flex;
    align-items: center;
    gap: 14px;
}

.field-row label {
    width: var(--label-w);
    margin: 0;
    font-weight: 600;
    color: var(--subtext);
}

/* Inputs */
input, textarea, select {
    padding: 12px 14px;
    border-radius: 8px;
    border: 1px solid var(--border);
    background: #fff;
    font-size: 15px;
    color: var(--text);
    transition: all 0.2s ease;
    width: 100%;
    box-sizing: border-box;
}

input:focus, textarea:focus, select:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
    outline: none;
}

textarea {
    height: 120px;
    resize: vertical;
}

/* Compact inputs in grid */
.grid .field-row input,
.grid .field-row select,
.grid .field-row textarea {
    width: calc(100% - var(--label-w) - 14px);
}

/* Why rows */
.why-box {
    display: flex;
    flex-direction: column;
    gap: 12px;
    margin-top: 12px;
}

.why-item {
    display: flex;
    gap: 12px;
    align-items: center;
}

/* Buttons */
.btn-submit {
    margin-top: 30px;
    padding: 14px 20px;
    background: var(--primary);
    color: #fff;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    font-size: 17px;
    font-weight: 600;
    width: 100%;
    box-shadow: 0 6px 18px rgba(37, 99, 235, 0.2);
    transition: background 0.2s ease, transform 0.2s ease;
}

.btn-submit:hover {
    background: var(--primary-dark);
    transform: translateY(-1px);
}

.btn-add-row {
    background: var(--warning);
    border: none;
    padding: 8px 12px;
    margin-left: 12px;
    cursor: pointer;
    border-radius: 8px;
    font-weight: 600;
    transition: all 0.2s ease;
}

.btn-add-row:hover {
    background: #eab308;
}

/* Responsive */
@media (max-width: 800px) {
    .grid {
        grid-template-columns: 1fr;
    }
    .field-row label {
        width: 130px;
    }
    .inline-row {
        flex-direction: column;
        align-items: stretch;
    }
}

/* Subtle fade animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(5px); }
    to { opacity: 1; transform: translateY(0); }
}

</style>

<div class="container">
    <h2>Internal Audit NC Report </h2>
    <input type="hidden" class="ncReportId" value="${ncReportHeader.ncReportId!""}" />
    <!-- Rec No / Date / Shift -->
    <div class="inline-row">
        <div class="field-row">
            <label>Rec No</label>
            <input id="recNo" readonly value="${ncReportHeader.recNo!}"/>
        </div>
        <div class="field-row">
            <label>Date</label>
            <input type="date" id="recDate" readonly value="${(ncReportHeader.recDate?string('yyyy-MM-dd'))!}"/>
        </div>
        <div class="field-row">
            <label>Shift</label>
            <input  id="shift" readonly value="${ncReportHeader.shift!}"/>
        </div>
    </div>

    <!-- grid 2col -->
    <div class="grid">
        <div class="field-row">
            <label>Process</label>
            <input id="process" readonly value="${ncReportHeader.process!}"/>
        </div>
        <div class="field-row">
            <label>Department</label>
            <input id="department" readonly value="${ncReportHeader.department!}"/>
        </div>

        <div class="field-row">
            <label>Clause No</label>
            <input id="clause" readonly value="${ncReportHeader.clause!}"/>
        </div>
        <div class="field-row">
            <label>Auditor</label>
            <input id="auditor" readonly value="${ncReportHeader.auditor!}"/>
        </div>

        <div class="field-row">
            <label>Auditee</label>
            <input id="auditee" readonly value="${ncReportHeader.auditee!}"/>
        </div>
        <div class="field-row">
            <label>Criticality</label>
            <input id="criticality" readonly value="${ncReportHeader.criticality!}"/>
        </div>
    </div>

    <!-- Section -->
    <div class="section-title">Section & Requirement</div>
    <div class="field-row"><textarea id="section" readonly>${ncReportHeader.section!}</textarea></div>

    <!-- Audit Finding -->
    <div class="section-title">Audit Finding</div>
    <div class="field-row"><textarea id="auditFinding" readonly>${ncReportHeader.auditFinding!}</textarea></div>

    <!-- Immediate Action -->
    <div class="section-title">Immediate Disposition</div>
    <div class="grid">
        <div class="field-row">
            <label>Action</label>
            <input id="immediateAction" readonly value="${ncReportHeader.immediateAction!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input id="immediateWho" readonly value="${ncReportHeader.immediateWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input type="date" id="immediateTargetDate" readonly value="${(ncReportHeader.immediateTargetDate?string('yyyy-MM-dd'))!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input type="date" id="immediateCompletionDate" readonly value="${(ncReportHeader.immediateCompletionDate?string('yyyy-MM-dd'))!}"/>
        </div>
    </div>

    <!-- WHY Analysis -->
    <div class="section-title">Root Cause – 5 WHY Analysis</div>
    <div id="whyBox"> 
    <#list whyAnalysis as why>
        <div class="field-row" style="margin-top:10px;">
            <input type="hidden" class="whyId" value="${why.whyId!""}" />
            <input type="hidden" class="ncReportId" value="${why.ncReportId!""}" />        
            <label>${why.whyLevel} WHY</label>
            <input class="whyText" readonly value="${why.whyText!}"/>
        </div>
    </#list>
    </div>

    <!-- Corrective -->
    <div class="section-title">Corrective Action</div>
    <div class="grid">
        <div class="field-row">
            <label>Corrective Action</label>
            <input id="correctiveAction" readonly value="${ncReportHeader.correctiveAction!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input id="correctiveWho" readonly value="${ncReportHeader.correctiveWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input type="date" id="correctiveTargetDate" readonly value="${(ncReportHeader.correctiveTargetDate?string('yyyy-MM-dd'))!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input type="date" id="correctiveCompletionDate" readonly value="${(ncReportHeader.correctiveCompletionDate?string('yyyy-MM-dd'))!}"/>
        </div>

        <!-- Preventive -->
        <div class="field-row">
            <label>Preventive Action</label>
            <input id="preventiveAction" readonly value="${ncReportHeader.preventiveAction!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input id="preventiveWho" readonly value="${ncReportHeader.preventiveWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input type="date" id="preventiveTargetDate" readonly value="${(ncReportHeader.preventiveTargetDate?string('yyyy-MM-dd'))!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input type="date" id="preventiveCompletionDate" readonly value="${(ncReportHeader.preventiveCompletionDate?string('yyyy-MM-dd'))!}"/>
        </div>

        <!-- Horizontal -->
        <div class="field-row">
            <label>Horizontal Deployment</label>
            <input id="horizontal" readonly value="${ncReportHeader.horizontal!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input id="horizontalWho" readonly value="${ncReportHeader.horizontalWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input type="date" id="horizontalTargetDate" readonly value="${ncReportHeader.horizontalTargetDate!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input type="date" id="horizontalCompletionDate" readonly value="${(ncReportHeader.horizontalCompletionDate?string('yyyy-MM-dd'))!}"/>
        </div>
    </div>

    <!-- Verification -->
    <div class="section-title">Verification of Effectiveness</div>
    <div class="field-row"><textarea id="verification" readonly>${ncReportHeader.verification!}</textarea></div>
</div>

<div>
            <button type="button" class="submit-btn" id="saveBtn" style="display:none;">Update Report</button>
            <button type="button" class="submit-btn" id="editBtn">Edit Report</button>
             <a href="<@ofbizUrl>printAuditNcReport?printDoc=done&recNo=${ncReportHeader.recNo}</@ofbizUrl>" class="submit-btn">
                Print Report
            </a> 
</div>

<script>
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
document.getElementById("editBtn").addEventListener("click", function () {
    setEditableMode(true);
    this.style.display = "none";
    document.getElementById("saveBtn").style.display = "inline-block";
});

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

        immediateAction: document.getElementById("immediateAction").value.trim(),
        immediateWho: document.getElementById("immediateWho").value.trim(),
        immediateTarget: document.getElementById("immediateTargetDate").value,
        immediateCompletion: document.getElementById("immediateCompletionDate").value,

        correctiveAction: document.getElementById("correctiveAction").value.trim(),
        correctiveWho: document.getElementById("correctiveWho").value.trim(),
        correctiveTarget: document.getElementById("correctiveTargetDate").value,
        correctiveCompletion: document.getElementById("correctiveCompletionDate").value,

        preventiveAction: document.getElementById("preventiveAction").value.trim(),
        preventiveWho: document.getElementById("preventiveWho").value.trim(),
        preventiveTarget: document.getElementById("preventiveTargetDate").value,
        preventiveCompletion: document.getElementById("preventiveCompletionDate").value,

        horizontal: document.getElementById("horizontal").value.trim(),
        horizontalWho: document.getElementById("horizontalWho").value.trim(),
        horizontalTarget: document.getElementById("horizontalTargetDate").value,
        horizontalCompletion: document.getElementById("horizontalCompletionDate").value,

        verification: document.getElementById("verification").value.trim(),
    };

const whyItems = document.querySelectorAll("#whyBox .field-row");
const whyData = [];

whyItems.forEach((row, index) => {
    const whyId = row.querySelector(".whyId")?.value || "";
    const ncReportId = row.querySelector(".ncReportId")?.value || "";
    const whyText = row.querySelector(".whyText")?.value.trim() || "";

    whyData.push({
        whyId: whyId,
        ncReportId: ncReportId,
        whyLevel: index + 1,
        whyText: whyText
    });
});

// attach to final object
formData["whyAnalysis"] = whyData;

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
</script>
