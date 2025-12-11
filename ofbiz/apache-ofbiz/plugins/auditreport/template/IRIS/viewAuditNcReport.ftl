<#-- InternalAuditNCReportView.ftl -->

<style>
/* same CSS from your form (trimmed for brevity, paste full if needed) */
body { font-family: Arial; background:#f5f6fa; padding:20px; }
.container { max-width:1000px; margin:auto; background:#fff; padding:25px; border-radius:10px; }
h2 { text-align:center; margin-bottom:20px; }
.section-title { font-weight:700; margin-top:24px; padding-bottom:8px; border-bottom:2px solid #eee; }
.grid { display:grid; grid-template-columns:repeat(2,1fr); gap:16px; margin-top:12px; }
.inline-row { display:flex; gap:16px; margin-bottom:18px; }
.field-row { display:flex; gap:12px; }
label { width:150px; font-weight:600; }
input, textarea { width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; }
textarea { height:100px; }
</style>

<div class="container">
    <h2>Internal Audit NC Report </h2>
    <input type="hidden" class="ncReportId" value="${ncReportHeader.ncReportId!""}" />
    <!-- Rec No / Date / Shift -->
    <div class="inline-row">
        <div class="field-row">
            <label>Rec No</label>
            <input readonly value="${ncReportHeader.recNo!}"/>
        </div>
        <div class="field-row">
            <label>Date</label>
            <input readonly value="${ncReportHeader.recDate!}"/>
        </div>
        <div class="field-row">
            <label>Shift</label>
            <input readonly value="${ncReportHeader.shift!}"/>
        </div>
    </div>

    <!-- grid 2col -->
    <div class="grid">
        <div class="field-row">
            <label>Process</label>
            <input readonly value="${ncReportHeader.process!}"/>
        </div>
        <div class="field-row">
            <label>Department</label>
            <input readonly value="${ncReportHeader.department!}"/>
        </div>

        <div class="field-row">
            <label>Clause No</label>
            <input readonly value="${ncReportHeader.clause!}"/>
        </div>
        <div class="field-row">
            <label>Auditor</label>
            <input readonly value="${ncReportHeader.auditor!}"/>
        </div>

        <div class="field-row">
            <label>Auditee</label>
            <input readonly value="${ncReportHeader.auditee!}"/>
        </div>
        <div class="field-row">
            <label>Criticality</label>
            <input readonly value="${ncReportHeader.criticality!}"/>
        </div>
    </div>

    <!-- Section -->
    <div class="section-title">Section & Requirement</div>
    <div class="field-row"><textarea readonly>${ncReportHeader.section!}</textarea></div>

    <!-- Audit Finding -->
    <div class="section-title">Audit Finding</div>
    <div class="field-row"><textarea readonly>${ncReportHeader.auditFinding!}</textarea></div>

    <!-- Immediate Action -->
    <div class="section-title">Immediate Disposition</div>
    <div class="grid">
        <div class="field-row">
            <label>Action</label>
            <input readonly value="${ncReportHeader.immediateAction!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input readonly value="${ncReportHeader.immediateWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input readonly value="${ncReportHeader.immediateTargetDate!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input readonly value="${ncReportHeader.immediateCompletionDate!}"/>
        </div>
    </div>

    <!-- WHY Analysis -->
    <div class="section-title">Root Cause – 5 WHY Analysis</div>
    <#list whyAnalysis as why>
        <div class="field-row" style="margin-top:10px;">
            <input type="hidden" class="whyId" value="${why.whyId!""}" />
            <input type="hidden" class="ncReportId" value="${why.ncReportId!""}" />        
            <label>${why.whyLevel} WHY</label>
            <input readonly value="${why.whyText!}"/>
        </div>
    </#list>

    <!-- Corrective -->
    <div class="section-title">Corrective Action</div>
    <div class="grid">
        <div class="field-row">
            <label>Corrective Action</label>
            <input readonly value="${ncReportHeader.correctiveAction!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input readonly value="${ncReportHeader.correctiveWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input readonly value="${ncReportHeader.correctiveTargetDate!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input readonly value="${ncReportHeader.correctiveCompletionDate!}"/>
        </div>

        <!-- Preventive -->
        <div class="field-row">
            <label>Preventive Action</label>
            <input readonly value="${ncReportHeader.preventiveAction!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input readonly value="${ncReportHeader.preventiveWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input readonly value="${ncReportHeader.preventiveTargetDate!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input readonly value="${ncReportHeader.preventiveCompletionDate!}"/>
        </div>

        <!-- Horizontal -->
        <div class="field-row">
            <label>Horizontal Deployment</label>
            <input readonly value="${ncReportHeader.horizontal!}"/>
        </div>
        <div class="field-row">
            <label>Who</label>
            <input readonly value="${ncReportHeader.horizontalWho!}"/>
        </div>
        <div class="field-row">
            <label>Target Date</label>
            <input readonly value="${ncReportHeader.horizontalTargetDate!}"/>
        </div>
        <div class="field-row">
            <label>Completion</label>
            <input readonly value="${ncReportHeader.horizontalCompletionDate!}"/>
        </div>
    </div>

    <!-- Verification -->
    <div class="section-title">Verification of Effectiveness</div>
    <div class="field-row"><textarea readonly>${ncReportHeader.verification!}</textarea></div>
</div>

<div>
            <!--<button type="button" class="submit-btn" id="saveBtn">Update Report</button>

             <a href="<@ofbizUrl>printAuditNcReport?printDoc=done&docId=${ncReportHeader.ncReportId}</@ofbizUrl>" class="btn">
                Print Report
            </a> -->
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
    document.getElementById("submitBtn").addEventListener("click", function (e) {
    e.preventDefault();

    // Collect simple input fields
    const formData = {
        ncReportId: document.getElementById("ncReportId").value.trim(),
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

        auditFinding: document.querySelector("textarea[name='audit_finding']").value.trim(),

        immediateAction: document.getElementById("immediate_action").value.trim(),
        immediateWho: document.getElementById("immediate_who").value.trim(),
        immediateTarget: document.getElementById("immediate_target").value,
        immediateCompletion: document.getElementById("immediate_completion").value,

        correctiveAction: document.getElementById("corrective_action").value.trim(),
        correctiveWho: document.getElementById("corrective_who").value.trim(),
        correctiveTarget: document.getElementById("corrective_target").value,
        correctiveCompletion: document.getElementById("corrective_completion").value,

        preventiveAction: document.getElementById("preventive_action").value.trim(),
        preventiveWho: document.getElementById("preventive_who").value.trim(),
        preventiveTarget: document.getElementById("preventive_target").value,
        preventiveCompletion: document.getElementById("preventive_completion").value,

        horizontal: document.getElementById("horizontal").value.trim(),
        horizontalWho: document.getElementById("horizontal_who").value.trim(),
        horizontalTarget: document.getElementById("horizontal_target").value,
        horizontalCompletion: document.getElementById("horizontal_completion").value,

        verification: document.querySelector("textarea[name='verification']").value.trim(),
    };

    // Collect WHY rows (1..n dynamic)
    const whyItems = document.querySelectorAll("#whyBox .why-item input");
    const whyData = {};

    let idx = 1;
    whyItems.forEach(input => {
        const key = "why" + idx;
        whyData[key] = input.value.trim();
        idx++;
    });

    // merge WHYs into main object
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
