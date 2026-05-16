<style>
.approval-container {
    display: flex;
    gap: 20px;
    justify-content: space-between;
    flex-wrap: wrap;
}

.approval-card {
    flex: 1;
    margin-top:3rem;
    min-width: 250px;
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.08);
    transition: 0.3s ease;
    border-top: 4px solid #1f3c88;
}

.approval-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

.approval-card h3 {
    margin-bottom: 12px;
    color: #1f3c88;
    font-size: 18px;
}

.approval-card input {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 6px;
    outline: none;
    transition: 0.2s;
}

.approval-card input:focus {
    border-color: #1f3c88;
    box-shadow: 0 0 5px rgba(31,60,136,0.2);
}

/* Button */
.submit-btn {
    background: #1f3c88;
    color: #fff;
    padding: 10px 22px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.submit-btn:hover {
    background: #4facfe;
}
body{
    font-size:17px;
}
/* ===== UNIFIED RETRACTABLE SECTION ===== */
.retractable-tab{
    background:linear-gradient(90deg,#173384,#2a56c6);
    color:white;
    padding:14px 18px;
    font-weight:600;
    font-size:15px;
    border-radius:8px;
    cursor:pointer;
    width:100%;
    margin-top:18px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    transition:background 0.25s ease, box-shadow 0.25s ease;
    box-shadow:0 3px 8px rgba(23,51,132,0.2);
    user-select:none;
}

.retractable-tab:hover{
    background:linear-gradient(90deg,#1e4aa8,#3b6ed4);
    box-shadow:0 5px 14px rgba(23,51,132,0.35);
}

.retractable-tab .chevron{
    font-size:13px;
    transition:transform 0.35s ease;
    display:inline-block;
}

.retractable-tab.open .chevron{
    transform:rotate(180deg);
}

.retractable-content{
    max-height:0;
    overflow:hidden;
    transition:max-height 0.45s ease, padding 0.3s ease;
    padding:0 2px;
    border:1px solid #d6dce5;
    border-top:none;
    border-radius:0 0 8px 8px;
    background:#f8faff;
}

.retractable-content.open{
    max-height:2000px;
    padding:16px;
}

/* Keep old classes working for toggle-content (CFT uses it) */
.toggle-content{ display:none; }
.toggle-content.open{ display:block; }

/* ===== UPLOAD ATTACHMENT PANEL ===== */
.upload-area{
    display:flex;
    flex-direction:column;
    gap:14px;
}

.upload-row{
    display:flex;
    align-items:center;
    gap:14px;
    flex-wrap:wrap;
}

.upload-label{
    font-weight:600;
    color:#173384;
    min-width:130px;
    font-size:14px;
}

.upload-file-input{
    flex:1;
    min-width:220px;
    padding:8px 10px;
    border:2px dashed #3b6ed4;
    border-radius:6px;
    background:#f0f4ff;
    font-size:14px;
    cursor:pointer;
    transition:border-color 0.2s, background 0.2s;
}

.upload-file-input:hover{
    border-color:#173384;
    background:#e4eaff;
}

.upload-btn-row{
    display:flex;
    gap:10px;
    flex-wrap:wrap;
}

.upload-btn{
    padding:9px 22px;
    border:none;
    border-radius:6px;
    font-size:14px;
    font-weight:600;
    cursor:pointer;
    transition:background 0.2s, transform 0.15s;
}

.upload-btn.primary{
    background:linear-gradient(90deg,#173384,#3b6ed4);
    color:white;
}

.upload-btn.primary:hover{
    background:linear-gradient(90deg,#1e4aa8,#4a7ee8);
    transform:translateY(-1px);
}

.upload-btn.secondary{
    background:#e8edf8;
    color:#173384;
    border:1px solid #b0bcdf;
}

.upload-btn.secondary:hover{
    background:#d4dcf5;
    transform:translateY(-1px);
}

.upload-btn:disabled{
    opacity:0.5;
    cursor:not-allowed;
    transform:none;
}

.upload-status{
    font-size:13px;
    color:#444;
    display:flex;
    align-items:center;
    gap:8px;
}

.upload-status a{
    color:#173384;
    font-weight:600;
    text-decoration:underline;
}

.upload-status .no-file{
    color:#c0392b;
    font-style:italic;
}
/* ===== GLOBAL FIX ===== */
*{
    box-sizing:border-box;
}

/* ===== MAIN CONTAINER ===== */

.team-container{
    width:98%;
    max-width:1500px;
    margin:30px auto;
    padding:25px;
    background:#ffffff;
    border-radius:10px;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
    font-family:'Segoe UI', Arial, sans-serif;
}

/* ===== HEADER CARD FIX ===== */
.team-info-card{
    padding:0;
    overflow:hidden;
    border-radius:10px;
    transition:0.3s ease;
}

/*  CARD HOVER */
.team-info-card:hover{
    transform:translateY(-4px);
    box-shadow:0 12px 30px rgba(0,0,0,0.15);
}

/* ===== BLUE HEADER BAR ===== */
.team-title{
    background:#173384;
    color:white;
    font-size:22px;
    font-weight:600;
    padding:18px 20px;
    border-radius:10px 10px 0 0;
    transition:0.3s ease;
}

/*  HEADER HOVER */
.team-title:hover{
    background:#1e4aa8;
}

/* ===== TABLE INSIDE HEADER ===== */
.team-info-table{
    width:100%;
    border-collapse:collapse;
    background:#173384;
}

/* remove borders */
.team-info-table td{
    border:none;
    padding:10px 15px;
    font-size:14px;
    color:white;
    transition:0.2s ease;
}

/* 🔥 ROW HOVER */
.team-info-table tr:hover{
    background:rgba(255,255,255,0.08);
}

/* labels */
.team-info-table td:nth-child(1),
.team-info-table td:nth-child(3){
    font-weight:500;
    width:15%;
    color:#dbe6ff;
    transition:0.2s ease;
}

/* 🔥 LABEL HOVER */
.team-info-table tr:hover td:nth-child(1),
.team-info-table tr:hover td:nth-child(3){
    color:#ffffff;
}

/* inputs */
.team-info-table input{
    width:180px;
    padding:6px 8px;
    border-radius:6px;
    border:none;
    background:#e6e6e6;
    color:#000;
    transition:0.25s ease;
}

/* 🔥 INPUT HOVER */
.team-info-table input:hover{
    background:#ffffff;
    transform:scale(1.05);
    box-shadow:0 4px 10px rgba(0,0,0,0.2);
}

/* 🔥 INPUT FOCUS */
.team-info-table input:focus{
    background:#ffffff;
    outline:none;
    box-shadow:0 0 0 2px rgba(255,255,255,0.5);
}

/* spacing */
.team-info-table tr{
    height:45px;
}
/* ===== FEASIBILITY BOX ===== */

.feasibility-box{
    border-radius:6px;
    overflow:hidden;
    margin-top:15px;
    margin-bottom:20px;
    border:1px solid #dcdcdc;
}

.feasibility-box-title{
    background:linear-gradient(90deg,#1f3c88,#3b6ed4);
    color:white;
    padding:10px;
    font-weight:600;
    font-size:14px;
}

.feasibility-box-text{
    padding:12px;
    font-size:13px;
    background:#f4f7ff;
    line-height:1.6;
}

/* ===== QUESTION TABLE ===== */

.team-table{
    width:100%;
    border-collapse:collapse;
    margin-top:10px;
}

.team-table th{
    background:#1f3c88;
    color:white;
    border:1px solid #1a3272;
    padding:10px;
    font-size:18px;
    text-align:left;
}

.team-table td{
    border:1px solid #dcdcdc;
    padding:8px;
    font-size:17px;
    vertical-align:middle;
}

/* serial column */

.team-table td:first-child{
    text-align:center;
    width:50px;
    font-weight:600;
}

/* yes/no column */

.team-table td:nth-child(2){
    width:140px;
}

/* consideration column */

.team-table td:nth-child(3){
    width:auto;
}

/* alternating rows */

.team-table tr:nth-child(even){
    background:#fafcff;
}

/* hover */

.team-table tr:hover{
    background:#eef3ff;
}

/* ===== INPUTS ===== */

input[type=text],
input[type=date],
textarea,
select{
    width:100%;
    padding:10px 12px;
    border:1px solid #cfd6e4;
    border-radius:6px;
    font-size:16px;
    background:white;
}
/* consideration text field */

.team-table input[type=text]{
    border:none;
    background:transparent;
    font-size:13px;
}

/* textarea */

textarea{
    resize:vertical;
}

/* focus */

input:focus,
textarea:focus,
select:focus{
    outline:none;
    border-color:#3b6ed4;
    box-shadow:0 0 3px rgba(59,110,212,0.3);
}

/* ===== BUTTON ===== */

.submit-btn{
    margin-top:20px;
    padding:10px 28px;
    background:linear-gradient(90deg,#1f3c88,#3b6ed4);
    color:white;
    border:none;
    border-radius:6px;
    font-size:14px;
    cursor:pointer;
    transition:0.2s;
}

.submit-btn:hover{
    transform:translateY(-1px);
    box-shadow:0 4px 10px rgba(0,0,0,0.15);
}

/* ===== RESPONSIVE ===== */

@media (max-width:900px){

.team-info-table td{
font-size:13px;
}

.team-table th,
.team-table td{
font-size:12px;
}

}
/* Feasibility Header */

.feasibility-title2{
    background:#f3f6fb;
    border:1px solid #d6dce5;
    border-left:6px solid #2f5597;
    padding:10px 14px;
    font-size:15px;
    font-weight:600;
    color:#2f5597;
}

/* Feasibility Description */

.feasibility-text2{
    border:1px solid #d6dce5;
    border-top:none;
    padding:14px;
    font-size:15px;
    line-height:1.7;
    background:#ffffff;
    color:#444;
}

.sub-options{
padding:12px;
background:#f4f7ff;
border:1px solid #d6dce5;
border-radius:6px;
}

.sub-item{
display:flex;
align-items:center;
gap:10px;
margin:8px 0;
font-size:14px;
}

.sub-label{
font-weight:600;
width:20px;
}

.sub-item select{
width:90px;
padding:6px;
border:1px solid #cfd6e4;
border-radius:4px;
}

.sub-item input{
flex:1;
padding:7px;
border:3px solid #082c74;
border-radius:4px;
background:white;
}
.form-dropdown{
width:100%;
padding:9px;
border:1px solid #cfd6e4;
border-radius:5px;
font-size:14px;
background:white;
transition:0.2s;
}

/* Green */

.conclusion-green{
background:#e6f7e6;
border:1px solid #2ecc71;
color:#1e7e34;
font-weight:600;
}

/* Yellow */

.conclusion-yellow{
background:#fff7cc;
border:1px solid #f1c40f;
color:#8a6d00;
font-weight:600;
}

/* Red */

.conclusion-red{
background:#ffe6e6;
border:1px solid #e74c3c;
color:#a40000;
font-weight:600;
}
</style>

<div class="team-container">

<form id="feasibilityForm">

<!-- HEADER DETAILS -->
<!-- HEADER DETAILS CARD -->

<div class="team-info-card">
<div class="team-title">
TEAM FEASIBILITY COMMITMENT
</div>
<table class="team-info-table">

<tr>
<td>Document No</td>
<td><input type="text" name="documentNo"></td>

<td>Date</td>
<td><input type="date" name="date"></td>
</tr>

<tr>
<td>Customer</td>
<td><input type="text" name="customer"></td>

<td>Part No</td>
<td><input type="text" name="partNo"></td>
</tr>

<tr>
<td>Part Name</td>
<td><input type="text" name="partName"></td>

<td>Rev No</td>
<td><input type="text" name="revNo"></td>
</tr>
<tr>
<td>Feasibility Type</td>
<td>
<select name="feasibilityType" class="form-dropdown">
<option value="">Select</option>
<option value="REGULAR">Regular</option>
<option value="NPD">NPD</option>
</select>
</td>

<td></td>
<td></td>
</tr>
</table>

</div>
<table style="width:100%; border-collapse:collapse; margin-top:10px;">

<tr>
<td class="feasibility-title2">
Feasibility Considerations
</td>
</tr>

<tr>
<td class="feasibility-text2">
Our product quality planning team has considered the following questions, not intended to be all-inclusive in performing a feasibility evaluation.
The drawings and / or specification provided have been used as a basis for analyzing the ability to meet all requirements and expectations.
</td>
</tr>

</table>

<!-- QUESTION TABLE -->
<table class="team-table">

<tr>
<th>#</th>
<th>Yes / No</th>
<th>Consideration</th>
</tr>

<tr>
<td>1</td>

<td>
<select name="q1">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c1"
value="Is product adequately defined(application requirements, etc.) to enable feasibility evaluation?">
</td>
</tr>


<tr>
<td>2</td>

<td>
<select name="q2">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c2"
value="Can engineering performance specifications be met as written?">
</td>
</tr>


<tr>
<td>3</td>

<td>
<select name="q3">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c3"
value="Can product be manufactured to tolerances specified in drawing?">
</td>
</tr>


<tr>
<td>4</td>

<td>
<select name="q4">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c4"
value="Is there adequate capacity to produce product?">
</td>
</tr>


<tr>
<td>5</td>

<td>
<select name="q5">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c5"
value="Does the design allow the use of efficient material handling techniques ?">
</td>
</tr>

<tr>
<td>6</td>

<td></td> <!-- empty Yes/No column -->

<td>
<input type="text" name="c6"
value="Can the product be manufactured without incurring any unusual:">
</td>
</tr>

<tr id="q6Options">
<td></td>
<td></td> <!-- keep structure -->
<td>

<div class="sub-options">

<div class="sub-item">
<span class="sub-label">a)</span>

<select name="q6aAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q6a" value="Costs for Capital Equipment?">
</div>

<div class="sub-item">
<span class="sub-label">b)</span>

<select name="q6bAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q6b" value="Costs for tooling?">
</div>

<div class="sub-item">
<span class="sub-label">c)</span>

<select name="q6cAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q6c" value="Alternative manufacturing method?">
</div>

</div>

</td>
</tr>
<tr>
<td>7</td>

<td>
<select name="q7">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c7"
value="Is statistical process control required on product?">
</td>
</tr>


<tr>
<td>8</td>

<td>
<select name="q8">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>
</td>

<td>
<input type="text" name="c8"
value="Is statistical process control presently used on similar products?">
</td>
</tr>


<tr><tr>
<td>9</td>

<td>
</td>

<td>
<input type="text" name="c9"
value="Can provide Training plan to operators & New Man Power:">
</td>
</tr>

<tr id="q9Options">
<td></td>
<td></td>
<td>

<div class="sub-options">

<div class="sub-item">
<span class="sub-label">a)</span>

<select name="q9aAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q9a"
value="New process/New experience of products? If yes mention training topics in conclusion?">
</div>

<div class="sub-item">
<span class="sub-label">b)</span>

<select name="q9bAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q9b"
value="Its same as existing products.">
</div>

<div class="sub-item">
<span class="sub-label">c)</span>

<select name="q9cAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q9c"
value="If required additional manpower to produce this part?">
</div>

</div>

</td>
</tr>
<tr><tr>
<td>10</td>

<td>
</td>

<td>
<input type="text" name="c10"
value="Pre-Feasibility score">
</td>
</tr>

<tr id="q10Options">
<td></td>
<td></td>
<td>

<div class="sub-options">

<div class="sub-item">
<span class="sub-label">a)</span>

<select name="q10aAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q10a"
value="Is Pre Feasibility Score Achevied with in the Target Rating ? ">
</div>

<div class="sub-item">
<span class="sub-label">b)</span>

<select name="q10bAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q10b"
value="Score of Pre Feasibility ? ">
</div>

<div class="sub-item">
<span class="sub-label">c)</span>

<select name="q10cAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q10c"
value="Is there any risks involved in this project while Pre Feasibility statge?">
</div>

<div class="sub-item">
<span class="sub-label">d)</span>

<select name="q10dAns">
<option value="">Select</option>
<option value="Y">Yes</option>
<option value="N">No</option>
</select>

<input type="text" name="q10d"
value="If yes are the recommended actions taken /Planned? ">
</div>

</div>

</td>
</tr>

</table>


<!-- CONCLUSION -->

<br>

<table class="team-info-table">
<tr>
<td>Conclusion</td>

<td>
<select name="conclusion" class="form-dropdown" onchange="setConclusionColor(this)">
<option value="">-- Select Conclusion --</option>

<option value="FEASIBLE">
Feasible - Product can be produced as specified with no revisions
</option>

<option value="FEASIBLE_WITH_CONDITION">
Feasible - Change recommended
</option>

<option value="NOT_FEASIBLE">
Not Feasible - Design revision required to produce product within the specified requirements
</option>

</select>
</td>

</tr>
<tr>
<td>Target Date</td>
<td><input type="date" name="targetDate"></td>
</tr>

<tr>
<td>Responsibility</td>
<td><input type="text" name="responsibility"></td>
</tr>

</table>

<!-- ================= TRAINING ================= -->

<div class="retractable-tab" id="trainingTab" onclick="toggleRetractable('trainingFormSection','trainingTab')">
  <span>&#128203; New Training Requirement</span>
  <span class="chevron">&#9660;</span>
</div>

<div id="trainingFormSection" class="retractable-content">

<table id="trainingTable" class="team-table" width="100%" border="1" style="margin-top:8px;">
<thead>
<tr>
<th>S.No</th>
<th>Training Purpose</th>
<th>Training Date</th>
<th>Trainee</th>
<th>Training Manual</th>
<th>Completion Date</th>
<th>Signature</th>
<th>Action</th>
</tr>
</thead>
<tbody id="trainingBody">
<tr>
<td align="center">1</td>
<td><textarea id="trainingPurpose1" name="trainingPurpose" rows="2" style="width:100%"></textarea></td>
<td><input id="trainingDate1" type="date" name="trainingDate" style="width:100%"></td>
<td><textarea id="trainee1" name="trainee" rows="2" style="width:100%"></textarea></td>
<td><textarea id="trainingManual1" name="trainingManual" rows="2" style="width:100%"></textarea></td>
<td><input id="completionDate1" type="date" name="completionDate" style="width:100%"></td>
<td><textarea id="signature1" name="signature" rows="2" style="width:100%"></textarea></td>
<td align="center"><button type="button" onclick="deleteRow(this)">Delete</button></td>
</tr>
</tbody>
</table>

<br>
<button type="button" onclick="addRow()">+ Add Row</button>

</div>

<!-- ================= CFT ================= -->

<div class="retractable-tab" id="cftTab" onclick="toggleRetractable('cftSection','cftTab')">
  <span>&#9998; CFT MOM Sign Off</span>
  <span class="chevron">&#9660;</span>
</div>

<div id="cftSection" class="retractable-content">

<table id="cftTable" class="team-table" width="100%" border="1" style="margin-top:8px;">
<thead>
<tr>
<th>S.No</th>
<th>CFT MOM Sign Off</th>
<th>Action</th>
</tr>
</thead>
<tbody id="cftBody">
<tr>
<td align="center">1
  <input type="hidden" name="cftSignOffId" value="">
</td>
<td><textarea name="cftSignOff" rows="3" style="width:100%"></textarea></td>
<td align="center"><button type="button" onclick="removeCftRow(this)">Remove</button></td>
</tr>
</tbody>
</table>

<br>
<button type="button" onclick="addCftRow()">+ Add Row</button>

</div>

<!-- ================= UPLOAD ATTACHMENT ================= -->

<div class="retractable-tab" id="uploadTab" onclick="toggleRetractable('uploadSection','uploadTab')">
  <span>&#128206; Upload Attachment</span>
  <span class="chevron">&#9660;</span>
</div>

<div id="uploadSection" class="retractable-content">
  <div class="upload-area">

    <div class="upload-row">
      <span class="upload-label">Select File</span>
      <input type="file"
             name="attachmentFile"
             id="attachmentFile"
             class="upload-file-input"
             accept=".pdf,.doc,.docx,.xls,.xlsx,.png,.jpg,.jpeg"
             onchange="handleFileSelection(this)">
    </div>

    <div class="upload-row">
      <span class="upload-label">Current File</span>
      <span class="upload-status">
        <#if header?? && header.attachmentFileName?has_content>
          <a href="<@ofbizUrl>downloadFeasibilityAttachment?feasibilityId=${header.feasibilityId}</@ofbizUrl>">
            &#128196; ${header.attachmentFileName}
          </a>
        <#else>
          <span class="no-file">&#10060; No file uploaded yet</span>
        </#if>
      </span>
    </div>

    <div class="upload-btn-row">
      <button type="button" class="upload-btn primary" onclick="handleUploadClick()" style="background-color: #28a745; color: white;">
        &#8679; Upload File
      </button>
      <button type="button"
              class="upload-btn secondary"
              id="viewDownloadBtn"
              <#if !(header?? && header.attachmentFileName?has_content)>disabled</#if>
              onclick="window.location.href='<@ofbizUrl>downloadFeasibilityAttachment?feasibilityId=${(header?? && header.feasibilityId??)?then(header.feasibilityId, '')}</@ofbizUrl>'">
        &#128065; View / Download
      </button>
    </div>

    <div id="uploadMsg" style="font-size:14px; font-weight: bold; display:none; margin-left: 120px;"></div>

  </div>
</div>
<!-- ================= APPROVAL ================= -->


<div class="approval-container">

  <div class="approval-card">
    <h3>Prepared By</h3>
    <input type="text" id="preparedBy" name="preparedBy" placeholder="Enter name">
  </div>

 <!-- <div class="approval-card">
    <h3>Reviewed By</h3>
    <input type="text" id="reviewedBy" name="reviewedBy" placeholder="Enter name">
  </div>

  <div class="approval-card">
    <h3>Approved By</h3>
    <input type="text" id="approvedBy" name="approvedBy" placeholder="Enter name">
  </div>-->

</div>

<br>


<input type="button" value="Submit Feasibility" class="submit-btn" onclick="submitFeasibility()">

</form>

</div>
<script>
function validateHeaderFields(){

var documentNo = document.querySelector('[name="documentNo"]').value.trim();
    var date = document.querySelector('[name="date"]').value.trim();
    var customer = document.querySelector('[name="customer"]').value.trim();
    var partNo = document.querySelector('[name="partNo"]').value.trim();
    var partName = document.querySelector('[name="partName"]').value.trim();
    var revNo = document.querySelector('[name="revNo"]').value.trim();

    var conclusion = document.querySelector('[name="conclusion"]').value.trim();
    var targetDate = document.querySelector('[name="targetDate"]').value.trim();
    var responsibility = document.querySelector('[name="responsibility"]').value.trim();


    if(documentNo === ""){
        alert("Please enter Document No");
        return false;
    }

    if(date === ""){
        alert("Please select Date");
        return false;
    }

    if(customer === ""){
        alert("Please enter Customer");
        return false;
    }

    if(partNo === ""){
        alert("Please enter Part No");
        return false;
    }

    if(partName === ""){
        alert("Please enter Part Name");
        return false;
    }

    if(revNo === ""){
        alert("Please enter Revision No / Date");
        return false;
    }

    if(conclusion === ""){
        alert("Please select Conclusion");
        return false;
    }

    if(targetDate === ""){
        alert("Please select Target Date");
        return false;
    }

    if(responsibility === ""){
        alert("Please enter Responsibility");
        return false;
    }

    return true;
}

function setConclusionColor(select){

select.classList.remove("conclusion-green","conclusion-yellow","conclusion-red");

if(select.value === "FEASIBLE"){
select.classList.add("conclusion-green");
}

else if(select.value === "FEASIBLE_WITH_CONDITION"){
select.classList.add("conclusion-yellow");
}

else if(select.value === "NOT_FEASIBLE"){
select.classList.add("conclusion-red");
}

}

function submitFeasibility() {
      if(!validateHeaderFields()){
        return;
    }

    const form = document.getElementById("feasibilityForm");
    const formData = new FormData(form);

    // Log all form entries to console
    console.log("Form Data being sent to backend:");
    for (let [key, value] of formData.entries()) {
        console.log(key + " = " + value);
    }

    fetch("<@ofbizUrl>createTeamFeasibility</@ofbizUrl>", {
        method: "POST",
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Backend Response:", data);
        alert("Feasibility & File Saved Successfully");
        window.location.href = "<@ofbizUrl>FindTeamFeasibility</@ofbizUrl>";
    })
    .catch(error => {
        console.error("Error:", error);
        alert("Error saving data");
    });
}

function handleUploadClick() {
    const fileInput = document.getElementById('attachmentFile');
    if (!fileInput.files || fileInput.files.length === 0) {
        alert("Please select a file to upload.");
        return;
    }
    // Since we are creating a new record, we must submit the whole form to generate a feasibilityId
    submitFeasibility();
}

let currentPreviewUrl = null;

function handleFileSelection(input) {
    const viewBtn = document.getElementById('viewDownloadBtn');
    
    if (input.files && input.files.length > 0) {
        const file = input.files[0];
        
        if (currentPreviewUrl) {
            URL.revokeObjectURL(currentPreviewUrl);
        }
        
        currentPreviewUrl = URL.createObjectURL(file);
        
        viewBtn.disabled = false;
        viewBtn.onclick = function() {
            window.open(currentPreviewUrl, '_blank');
        };
        
        const statusSpan = document.querySelector('.upload-status');
        if (statusSpan) {
            statusSpan.innerHTML = '<span style="color: #0c2d7c; font-weight: 500;">&#128196; ' + file.name + ' (Ready to upload)</span>';
        }
    }
}
// Unified retractable toggle — works for all three panels
function toggleRetractable(sectionId, tabId) {
    var section = document.getElementById(sectionId);
    var tab = document.getElementById(tabId);
    if (section.classList.contains('open')) {
        section.classList.remove('open');
        tab.classList.remove('open');
    } else {
        section.classList.add('open');
        tab.classList.add('open');
    }
}

function addRow(){

    var tableBody = document.getElementById("trainingBody");

    var rowCount = tableBody.rows.length + 1;

    var row = tableBody.insertRow();

    row.innerHTML =
        '<td>' + rowCount + '</td>' +

        '<td><textarea name="trainingPurpose" rows="2" style="width:100%"></textarea></td>' +

        '<td><input type="date" name="trainingDate" style="width:100%"></td>' +

        '<td><textarea name="trainee" rows="2" style="width:100%"></textarea></td>' +

        '<td><textarea name="trainingManual" rows="2" style="width:100%"></textarea></td>' +

        '<td><input type="date" name="completionDate" style="width:100%"></td>' +

        '<td><textarea name="signature" rows="2" style="width:100%"></textarea></td>' +

        '<td>' +
        '<button type="button" onclick="deleteRow(this)">Delete</button>' +
        '</td>';
}

function deleteRow(btn){

var row = btn.parentNode.parentNode;

row.parentNode.removeChild(row);

updateSerialNumbers();

}

function updateSerialNumbers(){

var table = document.getElementById("trainingTable");

for(var i=1;i<table.rows.length;i++){

table.rows[i].cells[0].innerHTML = i;

}

}

// CFT TABLE
function addCftRow() {

    var tableBody = document.getElementById("cftBody");

    // Remove "No Records" row if present
    if (tableBody.rows.length === 1 &&
        tableBody.rows[0].cells.length === 1) {
        tableBody.innerHTML = "";
    }

    var rowCount = tableBody.rows.length + 1;
    var row = tableBody.insertRow();

    row.innerHTML =
        '<td>' + rowCount +
        '<input type="hidden" name="cftSignOffId" value=""></td>' +

        '<td>' +
        '<textarea name="cftSignOff" rows="3" style="width:100%"></textarea>' +
        '</td>' +

        '<td align="center">' +
        '<button type="button" onclick="removeCftRow(this)">Remove</button>' +
        '</td>';
}


// REMOVE ROW
function removeCftRow(btn) {

    var row = btn.parentNode.parentNode;
    var tableBody = document.getElementById("cftBody");

    tableBody.removeChild(row);

    updateCftSerial();
}


// UPDATE SERIAL NUMBER
function updateCftSerial() {

    var tableBody = document.getElementById("cftBody");

    for (var i = 0; i < tableBody.rows.length; i++) {

        tableBody.rows[i].cells[0].innerHTML =
            (i + 1) + '<input type="hidden" name="cftSignOffId" value="">';

    }
}



// UPDATE REVISION NUMBER
function updateRevisionSerial(){

    var tableBody = document.getElementById("revisionBody");

    for(var i=0;i<tableBody.rows.length;i++){

        var revNo = "#0" + (i+1);

        tableBody.rows[i].cells[0].innerHTML =
        revNo + '<input type="hidden" name="revisionId" value="">';

    }

}

function toggleSection(sectionId){

    var section = document.getElementById(sectionId);

    if(section.classList.contains("open")){
        section.classList.remove("open");
    }else{
        section.classList.add("open");
    }

}

function uploadAttachment() {
    const form = document.getElementById('attachmentForm');
    const formData = new FormData(form);
    const fileInput = document.getElementById('attachmentFile');
    const msgEl = document.getElementById('uploadMsg');

    if (!fileInput.files.length) {
        alert('Please select a file first.');
        return;
    }

    const feasibilityId = formData.get('feasibilityId');
    if (!feasibilityId) {
        // Warn but still allow upload (create flow may not have ID yet)
        console.warn('No feasibilityId set — file will upload without linking.');
    }

    // Show in-progress message
    msgEl.style.display = 'block';
    msgEl.textContent = '\u23F3 Uploading, please wait...';

    fetch('<@ofbizUrl>uploadFeasibilityAttachment</@ofbizUrl>', {
        method: 'POST',
        body: formData
    })
    .then(res => {
        if (!res.ok) throw new Error('Server returned ' + res.status);
        return res.text();
    })
    .then(data => {
        msgEl.style.color = '#1a7f37';
        msgEl.textContent = '\u2705 File uploaded successfully!';
        // Refresh the page after short delay so the file link appears
        setTimeout(() => location.reload(), 1500);
    })
    .catch(err => {
        msgEl.style.color = '#c0392b';
        msgEl.textContent = '\u274C Upload failed: ' + err.message;
        console.error('Upload error:', err);
    });
}

</script>