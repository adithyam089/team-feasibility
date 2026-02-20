<style>

/* ================= GLOBAL FIX ================= */
* {
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    margin: 0;
    background: linear-gradient(to right, #f4f6f9, #eef2f7);
    font-family: 'Segoe UI', Arial, sans-serif;
    animation: fadeInBody 0.4s ease-in-out;
}

/* Smooth page load */
@keyframes fadeInBody {
    from { opacity: 0; transform: translateY(5px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ================= FORM CONTAINER ================= */
.form-container {
    background: #ffffff;
    max-width: 1150px;
    margin: 30px auto;
    padding: 35px;
    border-radius: 14px;
    box-shadow: 0 10px 35px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
}

.form-container:hover {
    box-shadow: 0 14px 40px rgba(0,0,0,0.12);
}

/* ================= HEADER ================= */
h2 {
    text-align: center;
    font-weight: 600;
    margin-bottom: 30px;
    color: #2c3e50;
    letter-spacing: 0.5px;
}

/* ================= SECTION TITLE ================= */
.section-title {
    background: #d3e4fd;
    padding: 12px 18px;
    border-left: 5px solid #174483;
    font-weight: 600;
    margin-top: 35px;
    margin-bottom: 18px;
    color: #174483;
    border-radius: 6px;
    transition: 0.3s;
}

.section-title:hover {
    background: #e3f0ff;
}

/* ================= TABLE ================= */
table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 25px;
    table-layout: fixed;
}

table th, table td {
    padding: 12px;
    border: 1px solid #d9dbdc;
    vertical-align: top;
    word-wrap: break-word;
    transition: background 0.2s ease;
}

table th {
    background: #174483;
    font-weight: 600;
    color: #ffffff;
}

table tr:hover td {
    background: #fafcff;
}

/* ================= INPUTS ================= */
input[type=text],
input[type=number],
input[type=date],
textarea,
select {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ccd6e0;
    border-radius: 8px;
    font-size: 14px;
    background: #ffffff;
    transition: all 0.25s ease;
    display: block;
}

textarea {
    resize: vertical;
    min-height: 80px;
    background-color: #f9fbff;
}

/* Smooth focus glow */
input:focus,
textarea:focus,
select:focus {
    outline: none;
    border-color: #1e88e5;
    box-shadow: 0 0 0 3px rgba(30,136,229,0.15);
    background: #ffffff;
    transform: scale(1.01);
}

/* ================= CHECKBOX / RADIO ================= */
.checkbox-group,
.radio-group {
    display: flex;
    flex-wrap: wrap;
    gap: 18px;
    align-items: center;
}

.checkbox-group label,
.radio-group label {
    display: flex;
    align-items: center;
    gap: 6px;
    font-weight: 500;
    cursor: pointer;
    transition: 0.2s ease;
}

.checkbox-group label:hover,
.radio-group label:hover {
    color: #1e88e5;
}

/* ================= RISK BOX ================= */
#riskOptions {
    margin-top: 10px;
    padding: 12px;
    background: #f4f9ff;
    border-left: 4px solid #174483;
    border-radius: 6px;
    animation: fadeRisk 0.3s ease-in-out;
}

@keyframes fadeRisk {
    from { opacity: 0; transform: translateY(-3px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ================= DOC BOX ================= */
.doc-box {
    width: 40%;
    float: right;
    margin-bottom: 20px;
    transition: 0.3s ease;
}

.doc-box table td {
    padding: 8px;
}

.clearfix {
    clear: both;
}

/* ================= BUTTON ================= */
.btn-submit {
    background: linear-gradient(135deg, #174483, #174483);
    color: #fff;
    padding: 13px 40px;
    border: none;
    border-radius: 8px;
    font-size: 15px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.btn-submit:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgb(36, 50, 111);
}

.btn-submit:active {
    transform: translateY(0px);
    box-shadow: none;
}

/* ================= SIGNATURE ================= */
.signature-box {
    text-align: right;
    margin-top: 50px;
}

.signature-box input {
    width: 220px;
}

/* ================= RESPONSIVE ================= */
@media (max-width: 768px) {

    .form-container {
        padding: 20px;
    }

    .doc-box {
        width: 100%;
        float: none;
    }

    table th, table td {
        font-size: 13px;
    }

    .checkbox-group,
    .radio-group {
        flex-direction: column;
        align-items: flex-start;
    }

    .signature-box {
        text-align: left;
    }
}
.signature-wrapper {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 30px;
    margin-top: 60px;
    flex-wrap: wrap;
}

.signature-status {
    display: flex;
    gap: 20px;
    font-weight: 500;
}

.signature-field {
    display: flex;
    align-items: center;
    gap: 10px;
}

.signature-field input {
    width: 200px;
}
/* Table Header Alignment */
table th {
    text-align: left;      /* Left align headers */
    vertical-align: middle;
}

/* Table Data Alignment */
table td {
    text-align: left;      /* Left align content */
    vertical-align: middle;
}

/* Only for Serial Number Column (#) */
table th:first-child,
table td:first-child {
    text-align: center;    /* Keep only serial number centered */
    width: 60px;
}

/* ===== HEADER CONTAINER ===== */
.form-header {
    background: linear-gradient(135deg, #173384, #173384);
    padding: 30px 40px;   /* Increased padding */
    border-radius: 12px;
    margin-bottom: 35px;
    color: #fff;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 60px;   /* SPACE BETWEEN TITLE & FIELDS */
    flex-wrap: wrap;
}

/* ===== TITLE ===== */
.header-title {
    font-size: 22px;
    font-weight: 600;
    letter-spacing: 1px;
    margin-right: 40px;   /* Extra breathing space */
}

/* ===== DOC SECTION ===== */
.header-doc {
    display: flex;
    gap: 25px;   /* Space between Doc fields */
    flex-wrap: wrap;
}

.doc-item {
    display: flex;
    flex-direction: column;
    min-width: 200px;
}

.doc-item label {
    font-size: 13px;
    margin-bottom: 6px;
    font-weight: 500;
}

/* Inputs inside header */
.doc-item input {
    padding: 8px 12px;
    border-radius: 6px;
    border: none;
    font-size: 14px;
}

/* Focus effect */
.doc-item input:focus {
    box-shadow: 0 0 0 2px rgba(255,255,255,0.4);
}

</style>

<div class="form-container">

<form method="post" action="<@ofbizUrl>createSupplierEvaluation</@ofbizUrl>">
<!-- HEADER SECTION -->
<div class="form-header">

    <div class="header-title">
        SUPPLIER EVALUATION & ASSESSMENT FORM
    </div>

    <div class="header-doc">
        <div class="doc-item">
            <label>Doc No</label>
            <input type="text" name="docNo" required>
        </div>

        <div class="doc-item">
            <label>Revision No</label>
            <input type="text" name="revisionNo" required>
        </div>

        <div class="doc-item">
            <label>Revision Date</label>
            <input type="date" name="revisionDate" required>
        </div>
    </div>

</div>


<div class="clearfix"></div>

<!-- COMPANY DETAILS -->
<div class="section-title">Company Details</div>

<table border="1">
<tr style="background:#f1f3f6; font-weight:600;">
    <th style="width:35%;">Company Name & Address</th>
    <th style="width:25%;">Contact Person Name</th>
    <th style="width:20%;">Designation</th>
    <th style="width:20%;">Mobile / Phone No.</th>
</tr>

<tr>
    <td rowspan="3">
        <textarea name="companyNameAddress" style="height:100px;"></textarea>
    </td>
    <td><input type="text" name="contactPerson1"/></td>
    <td><input type="text" name="designation1"/></td>
    <td><input type="text" name="mobile1"/></td>
</tr>
<tr>
    <td><input type="text" name="contactPerson2"/></td>
    <td><input type="text" name="designation2"/></td>
    <td><input type="text" name="mobile2"/></td>
</tr>
<tr>
    <td><input type="text" name="contactPerson3"/></td>
    <td><input type="text" name="designation3"/></td>
    <td><input type="text" name="mobile3"/></td>
</tr>

<tr>
    <td><b>Nearest Landmark</b></td>
    <td colspan="3"><input type="text" name="nearestLandmark"/></td>
</tr>
</table>

<!-- GENERAL INFORMATION -->
<div class="section-title">General Information</div>

<table>
<tr>
    <th>#</th>
    <th>Question</th>
    <th>Evaluation</th>
</tr>

<tr>
    <td>1</td>
    <td>Type of Organization</td>
    <td>
        <div class="checkbox-group">
            <label><input type="checkbox" name="organizationType" value="PUBLIC_LTD"/> Public Ltd</label>
            <label><input type="checkbox" name="organizationType" value="LIMITED"/> Limited</label>
            <label><input type="checkbox" name="organizationType" value="PVT_LTD"/> Pvt Ltd</label>
            <label><input type="checkbox" name="organizationType" value="PARTNERSHIP"/> Partnership</label>
            <label><input type="checkbox" name="organizationType" value="PROPRIETOR"/> Proprietor</label>
        </div>
    </td>
</tr>


<tr>
    <td>2</td>
    <td>Size of Organization</td>
    <td><input type="text" name="organizationSize"/></td>
</tr>

<tr>
    <td>3</td>
    <td>No of Shifts per Day</td>
    <td><input type="number" name="shiftsPerDay"/></td>
</tr>

<tr>
    <td>4</td>
    <td>Supply & Quality Performance</td>
    <td><textarea name="supplyPerformance"></textarea></td>
</tr>

<tr>
    <td>5</td>
    <td>Supplying Defence / Aerospace?</td>
    <td>
        <input type="text" name="defenceSupply" 
               style="width:100%;" />
    </td>
</tr>


<tr>
    <td>6</td>
    <td>Material in Godown</td>
    <td><textarea name="godownMaterial"></textarea></td>
</tr>

<tr>
    <td>7</td>
    <td>Typical Materials</td>
    <td><textarea name="typicalMaterial"></textarea></td>
</tr>


<tr>
    <td>8</td>
    <td>Risk Involved</td>
    <td>
        <div class="radio-group">
            <label><input type="radio" name="riskInvolved" value="NO" onclick="toggleRiskOptions(false)" checked/> No</label>
            <label><input type="radio" name="riskInvolved" value="YES" onclick="toggleRiskOptions(true)"/> Yes</label>
        </div>

        <div id="riskOptions" style="display:none;">
            <div class="checkbox-group">
                <label><input type="checkbox" name="riskFinancial" value="Y"/> Financial</label>
                <label><input type="checkbox" name="riskCapacity" value="Y"/> Capacity</label>
                <label><input type="checkbox" name="riskQuality" value="Y"/> Quality</label>
                <label><input type="checkbox" name="riskDelivery" value="Y"/> Delivery</label>
            </div>
        </div>
    </td>
</tr>
</table>

<!-- QUALITY SYSTEM -->
<div class="section-title">Quality & Quality Systems</div>

<table border="1">
<tr style="background:#f1f3f6; font-weight:600;">
    <th>#</th>
    <th>Description</th>
    <th>Observation</th>
</tr>

<tr>
    <td>1</td>
    <td>Certifications Achieved</td>
    <td>
        <div class="checkbox-group">
            <label><input type="checkbox" name="iso9001"/> ISO 9001</label>
            <label><input type="checkbox" name="as9120"/> AS9120</label>
            <label><input type="checkbox" name="iso14001"/> ISO 14001</label>
        </div>
    </td>
</tr>

<tr>
    <td>2</td>
    <td>Quality Policy Available</td>
    <td><textarea name="qualityPolicy"></textarea></td>
</tr>

<tr>
    <td>3</td>
    <td>Mill TC Available</td>
    <td><textarea name="millTc"></textarea></td>
</tr>

<tr>
    <td>4</td>
    <td>NABL Certificate Provided</td>
    <td><textarea name="nablCertificate"></textarea></td>
</tr>

<tr>
    <td>5</td>
    <td>Complaint Analysis</td>
    <td><textarea name="complaintAnalysis"></textarea></td>
</tr>

<tr>
    <td>6</td>
    <td>Storage Cleanliness</td>
    <td><textarea name="storageClean"></textarea></td>
</tr>

<tr>
    <td>7</td>
    <td>FIFO Followed</td>
    <td><textarea name="fifoFollowed"></textarea></td>
</tr>

<tr>
    <td>8</td>
    <td>Calibration System</td>
    <td><textarea name="calibrationSystem"></textarea></td>
</tr>
</table>
<!-- ================= EVALUATION RESULT ================= -->
<div class="section-title">Evaluation Result</div>

<table>
<tr>
    <th style="width:30%;">Criteria</th>
    <th>Selection</th>
</tr>

<!-- SCORE RATING -->
<tr>
    <td>Score Rating</td>
    <td>
        <select name="scoreRating">
            <option value="">-- Select --</option>
            <option value="3">3 - System Fulfilled</option>
            <option value="2">2 - Satisfied</option>
            <option value="1">1 - System Exist</option>
            <option value="0">0 - Not Available</option>
        </select>
    </td>
</tr>

<!-- SELECTION CRITERIA -->
<tr>
    <td>Selection Criteria</td>
    <td>
        <select name="selectionCriteria">
            <option value="">-- Select --</option>
            <option value="ABOVE_80">Above 80% - Selected</option>
            <option value="61_79">61 to 79% - Re-audit after corrective action</option>
            <option value="LESS_60">Less than 60% - Rejected</option>
        </select>
    </td>
</tr>

<!-- SUPPLIER RISK CRITERIA -->
<tr>
    <td>Supplier Risk Criteria</td>
    <td>
        <select name="supplierRiskCriteria">
            <option value="">-- Select --</option>
            <option value="LOW">Low (Score 100% to 80%)</option>
            <option value="MODERATE">Moderate (Score 61 to 79%)</option>
            <option value="HIGH">High (Score Less than 60%)</option>
        </select>
    </td>
</tr>

<!-- PROBABILITY -->
<tr>
    <td>Probability</td>
    <td>
        <select name="probability">
            <option value="">-- Select --</option>
            <option value="LOW">Low</option>
            <option value="MEDIUM">Medium</option>
            <option value="HIGH">High</option>
        </select>
    </td>
</tr>

<!-- OUTCOME -->
<tr>
    <td>Outcome</td>
    <td>
        <select name="outcome">
            <option value="">-- Select --</option>
            <option value="ACCEPTED">Accepted</option>
            <option value="REAUDIT">Re-audit</option>
            <option value="REJECTED">Rejected</option>
        </select>
    </td>
</tr>

</table>
<!-- ================= TRIAL ORDER DETAILS ================= -->
<div class="section-title">Trial Order Details</div>

<table id="trialOrderTable">
    <thead>
        <tr>
            <th style="width:5%;">#</th>
            <th style="width:15%;">Date</th>
            <th style="width:15%;">D.C No</th>
            <th style="width:10%;">Rec Qty</th>
            <th style="width:10%;">Acc Qty</th>
            <th style="width:10%;">Rej Qty</th>
            <th style="width:25%;">Remarks</th>
            <th style="width:10%;">Action</th>
        </tr>
    </thead>

    <tbody id="trialOrderBody">

        <!-- Default 3 Rows -->
        <#list 1..3 as i>
        <tr>
            <td class="serialNo">${i}</td>
            <td><input type="date" name="trialOrderDate"/></td>
            <td><input type="text" name="trialDcNo"/></td>
            <td><input type="number" name="trialRecQty"/></td>
            <td><input type="number" name="trialAccQty"/></td>
            <td><input type="number" name="trialRejQty"/></td>
            <td><input type="text" name="trialRemarks"/></td>
            <td>
                <button type="button"
                        onclick="removeTrialRow(this)"
                        style="background:#d9534f;color:white;border:none;padding:5px 10px;border-radius:4px;">
                    Delete
                </button>
            </td>
        </tr>
        </#list>

    </tbody>
</table>

<br/>

<button type="button" onclick="addTrialRow()" class="btn-submit">
    + Add Row
</button>

<div class="signature-wrapper">

    <div class="signature-field">
        <label>Assessed By:</label>
        <input type="text" name="assessedBy">
    </div>

    <div class="signature-field">
        <label>Head Purchase:</label>
        <input type="text" name="headPurchase">
    </div>

</div>

<br/><br/>

<center>
    <input type="submit" value="Submit Evaluation" class="btn-submit"/>
</center>

</form>
</div>

<script>
function toggleRiskOptions(show) {
    var riskDiv = document.getElementById("riskOptions");
    if (show) {
        riskDiv.style.display = "block";
    } else {
        riskDiv.style.display = "none";
        var checkboxes = riskDiv.querySelectorAll("input[type=checkbox]");
        checkboxes.forEach(function(cb) {
            cb.checked = false;
        });
    }
}

function addTrialRow() {

    const tableBody = document.getElementById("trialOrderBody");

    const row = document.createElement("tr");

    row.innerHTML =
        "<td class='serialNo'></td>" +
        "<td><input type='date' name='trialOrderDate'/></td>" +
        "<td><input type='text' name='trialDcNo'/></td>" +
        "<td><input type='number' name='trialRecQty'/></td>" +
        "<td><input type='number' name='trialAccQty'/></td>" +
        "<td><input type='number' name='trialRejQty'/></td>" +
        "<td><input type='text' name='trialRemarks'/></td>" +
        "<td><button type='button' onclick='removeTrialRow(this)' style='background:#d9534f;color:white;border:none;padding:5px 10px;border-radius:4px;'>Delete</button></td>";

    tableBody.appendChild(row);

    updateSerialNumbers();
}


function removeTrialRow(btn) {
    btn.closest("tr").remove();
    updateSerialNumbers();
}


function updateSerialNumbers() {

    const rows = document.querySelectorAll("#trialOrderBody tr");

    rows.forEach(function(row, index) {
        row.querySelector(".serialNo").innerText = index + 1;
    });
}

</script>
