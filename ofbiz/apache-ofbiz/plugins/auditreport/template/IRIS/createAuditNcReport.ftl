
    <style>
:root {
    --container-max: 1000px;
    --label-w: 150px;
    --gap: 18px;
        :root{
            --container-max:1000px;
            --label-w:150px;
            --gap:16px;
        }
        
        .container {
            max-width: var(--container-max);
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #222;
        }
        .section-title {
            font-weight: 700;
            margin-top: 24px;
            padding-bottom: 8px;
            border-bottom: 2px solid #eee;
            color: #333;
        }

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
    <h2>Internal Audit NC Report Form</h2>

    <form id="ncForm" onsubmit="return handleSubmit(event)">

        <!-- Rec No - Date - Shift in one line -->
        <div class="inline-row">
            <div class="field field-row">
                <label for="rec_no">Rec No</label>
                <input id="rec_no" type="text" name="rec_no" id="rec_no" value="${rec_no!}" />
            </div>
            <div class="field field-row">
                <label for="rec_date">Date</label>
                <input id="rec_date" type="date" name="rec_date" id="rec_date" value="${rec_date!}" />
            </div>
            <div class="field field-row">
                <label for="shift">Shift</label>
                <input id="shift" type="text" name="shift" id="shift" value="${shift!}" />
            </div>
        </div>

        <!-- Two-column grid for other fields -->
        <div class="grid">
            <div class="field field-row">
                <label for="process">Process / Department</label>
                <input id="process" type="text" name="process" id="process" value="${process!}" />
            </div>
            <div class="field field-row">
                <label for="dept">Department</label>
                <input id="dept" type="text" name="dept" id="dept" value="${dept!}" />
            </div>

            <div class="field field-row">
                <label for="clause">Non-Conformity Clause No</label>
                <input id="clause" type="text" name="clause" id="clause" value="${clause!}" />
            </div>
            <div class="field field-row">
                <label for="auditor">Auditor</label>
                <input id="auditor" type="text" name="auditor" id="auditor" value="${auditor!}" />
            </div>

            <div class="field field-row">
                <label for="auditee">Dept. Representative (Auditee)</label>
                <input id="auditee" type="text" name="auditee" id="auditee" value="${auditee!}" />
            </div>
            <div class="field field-row">
                <label for="criticality">Criticality of NC</label>
                <select id="criticality" name="criticality">
                    <option value="Major">Major</option>
                    <option value="Minor">Minor</option>
                </select>
            </div>
        </div>

        <div class="section-title">Section & Requirement</div>
        <div style="margin-top:10px;">
            <div class="field-row">
                <label style="width:auto; min-width:var(--label-w);">&nbsp;</label>
                <textarea name="section" id="section">${section!}</textarea>
            </div>
        </div>

        <div class="section-title">Audit Findings - Non-Conformance</div>
        <div style="margin-top:10px;">
            <div class="field-row">
                <label style="width:auto; min-width:var(--label-w);">&nbsp;</label>
                <textarea name="audit_finding" id="audit_finding">${audit_finding!}</textarea>
            </div>
        </div>

        <div class="section-title">Immediate Disposition of Non-Conformity</div>
        <div class="grid">
            <div class="field field-row">
                <label for="immediate_action">Action</label>
                <input id="immediate_action" type="text" name="immediate_action" value="${immediate_action!}" />
            </div>
            <div class="field field-row">
                <label for="immediate_who">Who</label>
                <input id="immediate_who" type="text" name="immediate_who" value="${immediate_who!}" />
            </div>
            <div class="field field-row">
                <label for="immediate_target">Target Date</label>
                <input id="immediate_target" type="date" name="immediate_target" value="${immediate_target!}" />
            </div>
            <div class="field field-row">
                <label for="immediate_completion">Completion Date</label>
                <input id="immediate_completion" type="date" name="immediate_completion" value="${immediate_completion!}" />
            </div>
        </div>

        <div class="section-title">Root Cause (5 WHY Analysis)
            <button type="button" class="btn-add-row" onclick="addWhyRow()">Add Row</button>
        </div>
        <div class="why-box" id="whyBox">
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">1 WHY</div>
                <input type="text" name="why1" id="why1" placeholder="1 WHY" value="${why1!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">2 WHY</div>
                <input type="text" name="why2" id="why2" placeholder="2 WHY" value="${why2!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">3 WHY</div>
                <input type="text" name="why3" id="why3" placeholder="3 WHY" value="${why3!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">4 WHY</div>
                <input type="text" name="why4" id="why" placeholder="4 WHY" value="${why4!}" />
            </div>
            <div class="why-item">
                <div style="width:var(--label-w); font-weight:600;">5 WHY</div>
                <input type="text" name="why5" id="why5" placeholder="5 WHY" value="${why5!}" />
            </div>
        </div>

        <div class="section-title">Corrective Action Report</div>
        <div class="grid">
            <div class="field field-row">
                <label for="corrective_action">Corrective Action</label>
                <input id="corrective_action" type="text" name="corrective_action" value="${corrective_action!}" />
            </div>
            <div class="field field-row">
                <label for="corrective_who">Who</label>
                <input id="corrective_who" type="text" name="corrective_who" value="${corrective_who!}" />
            </div>
            <div class="field field-row">
                <label for="corrective_target">Target Date</label>
                <input id="corrective_target" type="date" name="corrective_target" value="${corrective_target!}" />
            </div>
            <div class="field field-row">
                <label for="corrective_completion">Completion Date</label>
                <input id="corrective_completion" type="date" name="corrective_completion" value="${corrective_completion!}" />
            </div>

            <div class="field field-row">
                <label for="preventive_action">Preventive Action</label>
                <input id="preventive_action" type="text" name="preventive_action" value="${preventive_action!}" />
            </div>
            <div class="field field-row">
                <label for="preventive_who">Who</label>
                <input id="preventive_who" type="text" name="preventive_who" value="${preventive_who!}" />
            </div>
            <div class="field field-row">
                <label for="preventive_target">Target Date</label>
                <input id="preventive_target" type="date" name="preventive_target" value="${preventive_target!}" />
            </div>
            <div class="field field-row">
                <label for="preventive_completion">Completion Date</label>
                <input id="preventive_completion" type="date" name="preventive_completion" value="${preventive_completion!}" />
            </div>

            <div class="field field-row">
                <label for="horizontal">Horizontal Deployment</label>
                <input id="horizontal" type="text" name="horizontal" value="${horizontal!}" />
            </div>
            <div class="field field-row">
                <label for="horizontal_who">Who</label>
                <input id="horizontal_who" type="text" name="horizontal_who" value="${horizontal_who!}" />
            </div>
            <div class="field field-row">
                <label for="horizontal_target">Target Date</label>
                <input id="horizontal_target" type="date" name="horizontal_target" value="${horizontal_target!}" />
            </div>
            <div class="field field-row">
                <label for="horizontal_completion">Completion Date</label>
                <input id="horizontal_completion" type="date" name="horizontal_completion" value="${horizontal_completion!}" />
            </div>
        </div>

        <div class="section-title">Verification of Implementation & Effectiveness</div>
        <div style="margin-top:10px;">
            <div class="field-row">
                <label style="width:auto; min-width:var(--label-w);">&nbsp;</label>
                <textarea name="verification" id="verification">${verification!}</textarea>
            </div>
        </div>

        <button class="btn-submit" id="submitBtn" type="submit">Submit</button>
    </form>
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

// Collect WHY rows as a LIST (not a map)
const whyItems = document.querySelectorAll("#whyBox .why-item input");
const whyData = [];

whyItems.forEach(input => {
    const value = input.value.trim();
    if (value) whyData.push(value);
});

// merge into main object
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
    xhr.open("POST", "/AuditReport/control/createAuditNC", true); 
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
<<<<<<< HEAD
=======

>>>>>>> 019dd939eec111b95cf8d58076f9d9af549f532e
