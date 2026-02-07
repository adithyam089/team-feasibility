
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
        background: #ffffff;
        border-radius: 12px;
        padding: 22px;
        margin-bottom: 28px;
        border: 1px solid #e5e5e5;
        box-shadow: 0 4px 10px rgba(0,0,0,0.06);
        transition: 0.3s ease;
    }

    .card:hover {
        box-shadow: 0 6px 14px rgba(0,0,0,0.10);
    }

    .card-title {
        font-size: 20px;
        font-weight: 600;
        margin-bottom: 18px;
        color: #2c3e50;
        border-left: 4px solid #007bff;
        padding-left: 10px;
    }

    .form-row {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 18px;
        margin-bottom: 15px;
    }

    .form-group label {
        font-weight: 600;
        font-size: 14px;
        color: #444;
        margin-bottom: 6px;
        display: block;
    }

    input, select, textarea {
        width: 100%;
        padding: 10px 12px;
        font-size: 14px;
        border: 1px solid #bbb;
        border-radius: 8px;
        background: #fafafa;
        transition: 0.3s;
    }

    input:focus, textarea:focus, select:focus {
        border-color: #007bff;
        background: #fff;
        box-shadow: 0 0 4px rgba(0,123,255,0.3);
        outline: none;
    }

    textarea { resize: vertical; }

    /* Buttons */
    .add-row-btn {
        background: #1e3a8a;
        color: white;
        padding: 8px 16px;
        border-radius: 6px;
        cursor: pointer;
        border: none;
        font-size: 14px;
        margin-bottom: 15px;
        transition: 0.3s;
    }

    .add-row-btn:hover {
        background: #0056b3;
    }

    .remove-row-btn {
        background: #ff4d4f;
        color: white;
        padding: 6px 12px;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        font-size: 12px;
        transition: 0.3s;
    }

    .remove-row-btn:hover {
        background: #d9363e;
    }

    /* Table Styling */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 12px;
        overflow: hidden;
        border-radius: 8px;
        border: 1px solid #e0e0e0;
    }

    th {
        background: #f1f3f5;
        padding: 12px;
        text-align: left;
        color: #333;
        font-weight: 600;
        border-bottom: 1px solid #ddd;
    }

    td {
        padding: 10px;
        border-bottom: 1px solid #eee;
    }

    tr:hover td {
        background: #fafafa;
    }

    /* Submit button */
    .submit-btn {
        background: #1e3a8a;
        color: white;
        padding: 12px 22px;
        border-radius: 8px;
        cursor: pointer;
        border: none;
        font-size: 17px;
        font-weight: 600;
        display: inline-block;
        transition: 0.3s;
    }

    .submit-btn:hover {
        background: #1e3a8a;
    }


.form-row .form-group {
    margin-bottom: 12px;   
}


.card .form-row {
    row-gap: 20px;         
    column-gap: 32px;     
}
#senderApprover{
        width: auto;
}

</style>

<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Internal Audit Observation</h1>
    </header>

    <main class="form-wrapper"> 
    <div class="card">
        <div class="card-title">Audit Information</div>

        <div class="form-row">
            <div class="form-group">
                <label>Record No</label>
                <input type="text" name="recordNo" />
            </div>

            <div class="form-group">
                <label>Audit No</label>
                <input type="text" name="auditNo" />
            </div>

            <div class="form-group">
                <label>Audit Date</label>
                <input type="date" name="auditDate" />
            </div>            
        </div>

        <div class="form-row">
            <div class="form-group">
                <label>Process</label>
                <input type="text" name="process" />
            </div>

            <div class="form-group">
                <label>Department</label>
                <input type="text" name="dept" />
            </div>

            <div class="form-group">
                <label>Auditor Name</label>
                <input type="text" name="auditorName" />
            </div>

            <div class="form-group">
                <label>Auditee Name</label>
                <input type="text" name="auditeeName" />
            </div>
        </div>
    </div>



    <!-- OBSERVATIONS SECTION -->
    <div class="card">
        <div class="card-title">Observation Details</div>

        <button type="button" id="addRowBtn" class="add-row-btn">+ Add Observation</button>

        <table id="obsTable">
            <thead>
            <tr>
                <th>SI No</th>
                <th>Clause Ref</th>
                <th>Observation</th>
                <th>Category</th>
            </tr>
            </thead>
            <tbody id="tableBody"></tbody>
        </table>
    </div>



    <!-- SIGNATURE SECTION -->
    <div class="card">
        <div class="card-title">Approvals </div>

        <div class="form-row">
            <div class="form-group">
                <label>Prepared By</label>
                <input type="text" name="preparedBy" />
            </div>
        </div>
    </div>

     <section class="card">
        <h2 class="card-title">Approval Details</h2>
    <div class="grid">
        <label for="preparer">Send This Document To</label>
        <select id="senderApprover">
            <#list userLoginList as login>
            <option value="${login.userLoginId}">${login.partyId}</option>
            </#list>
        </select>
    </div>
    </section>
    <button type="submit" id="submitBtn" class="submit-btn">Submit Report</button>

    </main>
</div>

<!-- ============================
     JS for Add/Remove Rows
     ============================ -->
<script>



document.getElementById("addRowBtn").addEventListener("click", function () {
    const tbody = document.querySelector("table tbody");
    const newRow = document.createElement("tr");
    const snoTd = document.createElement("td");
    snoTd.textContent = tbody.rows.length + 1;
    snoTd.style.textAlign = "center";
    newRow.appendChild(snoTd);
    for (let i = 0; i < 3; i++) {
        const td = document.createElement("td");

        // 🔹 First 3 columns → editable div
        if (i < 2) {
            const div = document.createElement("div");
            div.className = "cell-editable";
            div.contentEditable = "true";
            div.style.padding = "0.7rem";
            div.addEventListener("click", () => openEditor(div));
            td.appendChild(div);
        }
        // 🔹 4th column → select option
        else {
            const select = document.createElement("select");
            select.className = "form-control";
            select.style.width = "auto";

            const options = [
                { value: "", text: "Select" },
                { value: "O+", text: "Conformance - O+" },
                { value: "OI", text: "Opportunity for Improvement - OI" },
                { value: "NC", text: "Non-conformance - NC" }
            ];

            options.forEach(opt => {
                const option = document.createElement("option");
                option.value = opt.value;
                option.textContent = opt.text;
                select.appendChild(option);
            });

            td.appendChild(select);
        }

        newRow.appendChild(td);
    }

    tbody.appendChild(newRow);
});


    function removeRow(btn) {
        const row = btn.closest("tr");
        row.remove();
    }

document.getElementById("submitBtn").addEventListener("click", function () {

    // ---------------- HEADER INPUTS ----------------
    const recordNo      = document.querySelector("input[name='recordNo']").value.trim();
    const auditNo   = document.querySelector("input[name='auditNo']").value.trim();
    const auditDate   = document.querySelector("input[name='auditDate']").value.trim();
    const process   = document.querySelector("input[name='process']").value.trim();
    const dept   = document.querySelector("input[name='dept']").value.trim();
    const auditorName   = document.querySelector("input[name='auditorName']").value.trim();
    const auditeeName   = document.querySelector("input[name='auditeeName']").value.trim();
    /*
    const auditeeSign   = document.querySelector("input[name='auditeeSign']").value.trim();
    const auditorSign   = document.querySelector("input[name='auditorSign']").value.trim();*/
    const preparedBy    = document.querySelector("input[name='preparedBy']").value.trim()
    const senderApprover= document.getElementById("senderApprover").value;

    // ---------------- TABLE ROWS ----------------
    const tableRows = [];
     document.querySelectorAll("table tbody tr").forEach((row, index) => {
        const cells = row.querySelectorAll("td");
        if (cells.length === 0) return;

        tableRows.push({
            clause: cells[1]?.innerText.trim() || "",
            observation: cells[2]?.innerText.trim() || "",
            category: cells[3]?.querySelector("select")?.value || ""
        });
    });

    // ---------------- HEADER PAYLOAD (MATCHING ENTITY) ----------------
const header = {
    docId: recordNo,
    auditNo: auditNo,
    docDate: auditDate,
    process: process,
    department: dept,
    auditorName: auditorName,
    auditeeName: auditeeName,
    preparedBy: preparedBy,
    senderApprover:senderApprover,
};

    const payload = {
    auditPayload: {
        auditHeader: header,
        auditObservationList: tableRows

    }
};

    console.log("Payload submitted:", payload);
    // ---------------- VALIDATION ----------------
    if (!recordNo || !auditNo) {
        alert("Record No and Audit No/Date are mandatory!");
        return;
    }

    if (tableRows.length === 0) {
        alert("Please add at least one observation!");
        return;
    }

    // Optional loading overlay
    if (document.getElementById("loadingOverlay")) {
        document.getElementById("loadingOverlay").style.display = "flex";
    }

   / // ---------------- AJAX CALL ----------------
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/createAuditObservation", true);
    xhr.setRequestHeader("Content-Type", "application/json");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            if (document.getElementById("loadingOverlay")) {
                document.getElementById("loadingOverlay").style.display = "none";
            }

            if (xhr.status === 200) {
                alert("Internal Audit Observation saved successfully!");
                window.location.href = "/AuditReport/control/ViewAuditObservation?printDoc=done&docId=" + encodeURIComponent(recordNo);
                console.log("Response:", xhr.responseText);
            } else {
                alert("Failed to save data.");
            }
        }
    };

    xhr.send(JSON.stringify(payload));

});



</script>
