<style>
/* ================= MAIN CONTENT FIX (PREVENT IMAGE OVERLAP) ================= */
.main-content {
    position: relative;
    z-index: 10;
    background: #ffffff;
    padding: 20px;
}

/* ================= FLOW CONTAINER ================= */
.flow-container {
    display: flex;
    align-items: center;
    gap: 20px;
    flex-wrap: nowrap;              /* 🔥 force horizontal */
    overflow-x: auto;
}

/* ================= FLOW BOX ================= */
.flow-box {
    width: 200px;
    min-height: 150px;
    flex-shrink: 0;

    border: 2px solid #000;
    border-radius: 12px;
    background: #f5f5f5;

    padding: 12px;
    text-align: center;

    display: flex;
    flex-direction: column;
    justify-content: center;
}

/* ================= TITLES ================= */
.flow-title {
    font-weight: bold;
    margin-bottom: 6px;
}

/* ================= USERS ================= */
.flow-users {
    font-weight: bold;
    font-size: 14px;
    margin: 3px 0;
}

/* ================= INNER ARROW ================= */
.flow-mid {
    font-size: 18px;
    margin: 5px 0;
}

/* ================= STATUS ================= */
.flow-status {
    font-size: 12px;
    margin-top: 5px;
    font-weight: bold;
}

/* ================= BETWEEN ARROW ================= */
.flow-arrow {
    font-size: 22px;
    font-weight: bold;
    flex-shrink: 0;
}

/* ================= REMARK BOX ================= */
.remark-box {
    margin-top: 10px;
    padding: 8px;
    background: #e9ecef;
    border-radius: 10px;
    border: 1px solid #ccc;
    font-size: 12px;
}

/* REMOVE BLUE BAR */
.remark-box::before {
    display: none;
}

.remark-title {
    font-weight: bold;
    margin-bottom: 3px;
}

.remark-text {
    font-size: 12px;
}

/* ================= SCROLLBAR ================= */
.flow-container::-webkit-scrollbar {
    height: 6px;
}

.flow-container::-webkit-scrollbar-thumb {
    background: #bbb;
    border-radius: 10px;
}
/* ================= APPROVAL CARD ================= */
.flow-container {
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 20px 0;
    gap: 20px;
}

.flow-box {
    padding: 15px 25px;
    border-radius: 10px;
    text-align: center;
    min-width: 180px;
    font-weight: 600;
    box-shadow: 0 3px 8px rgba(0,0,0,0.1);
}

.prepared {
    background:#fff ;
    border: 2px solid #000000;
}

.sent {
    background: #fff;
    border: 2px solid #000000;
}

.flow-title {
    font-size: 13px;
    color: #555;
}

.flow-name {
    font-size: 16px;
    margin-top: 5px;
}

.flow-arrow {
    font-size: 24px;
    font-weight: bold;
}
.approval-card {
    background: #ffffff;
    padding: 22px;
    margin-top: 20px;
    border-radius: 12px;
    border-left: 5px solid #173384;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    transition: 0.3s ease;
}

.approval-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(0,0,0,0.12);
}

/* Title */
.approval-title {
    font-size: 18px;
    font-weight: 600;
    color: #173384;
    margin-bottom: 18px;
    position: relative;
}

.approval-title::after {
    content: "";
    width: 45px;
    height: 3px;
    background: #173384;
    display: block;
    margin-top: 6px;
    border-radius: 2px;
}

/* Grid Layout */
.approval-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 18px;
}

/* Form Group */
.form-group {
    display: flex;
    flex-direction: column;
}

/* Label */
.form-group label {
    font-size: 13px;
    font-weight: 600;
    color: #444;
    margin-bottom: 6px;
}

/* Input Box */
.form-group input {
    width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid #dcdcdc;
    font-size: 14px;
    background: #fafafa;
    transition: all 0.25s ease;
}

/* Hover Effect */
.form-group input:hover {
    border-color: #999;
}

/* Focus Effect (Important ✨) */
.form-group input:focus {
    background: #fff;
    border-color: #173384;
    outline: none;
    box-shadow: 0 0 0 3px rgba(23, 51, 132, 0.12);
}

/* Placeholder Style */
.form-group input::placeholder {
    color: #aaa;
    font-size: 13px;
}

/* Responsive Fix */
@media (max-width: 600px) {
    .approval-card {
        padding: 15px;
    }
}
body{
    font-size:17px;
}
.training-tab{
    background:#2f6fad;
    color:#fff;
    padding:10px;
    cursor:pointer;
    font-weight:bold;
    margin-top:10px;
}

.toggle-content{
    display:none;
    padding:10px;
    border:1px solid #ccc;
    background:#f9f9f9;
}

.toggle-content.open{
    display:block;
}
.training-tab{
    background:#173384;
    color:white;
    padding:12px 18px;
    font-weight:bold;
    border-radius:10px;
    cursor:pointer;
    width:100%;
    margin-top:15px;
}

.training-tab:hover{
    background:#155fa0;
}

.training-content{
    max-height:0;
    overflow:hidden;
    transition:max-height 0.5s ease;
}

.training-content.open{
    max-height:500px;
    margin-top:10px;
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

/* ===== TITLE ===== */

.team-title{
    text-align:center;
    font-size:35px;
    font-weight:600;
    color:#1f3c88;
    margin-bottom:25px;
    letter-spacing:0.5px;
}

/* CARD STYLE */

.team-info-card{
    background:#ffffff;
    border-radius:16px;
    padding:20px;
    margin-bottom:25px;
    border:1px solid #e5e7eb;

    /* elevation shadow */
    box-shadow:0 10px 25px rgba(0,0,0,0.08);

    transition:all .3s ease;
    overflow:hidden;
}

/* hover animation */

.team-info-card:hover{
    transform:translateY(-4px);
    box-shadow:0 18px 40px rgba(0,0,0,0.12);
}


/* TABLE */

.team-info-table{
    width:100%;
    border-collapse:collapse;
}

.team-info-table td{
    border:1px solid #e6e6e6;
    padding:10px;
    font-size:14px;
}

.team-info-table td:first-child,
.team-info-table td:nth-child(3){
    font-weight:600;
    width:15%;
    background:#f7f8fb;
}


/* INPUT */

.team-info-table input{
    width:100%;
    padding:6px 8px;
    border:1px solid #dcdcdc;
    border-radius:6px;
    outline:none;
}

.team-info-table input:focus{
    border-color:#173384;
    box-shadow:0 0 0 2px rgba(23,51,132,0.08);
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

<div class="team-title">
TEAM FEASIBILITY DETAILS
</div>

<form id="feasibilityForm" method="post">

<#-- ================= HEADER ================= -->

<#if header??>

<input type="hidden" name="feasibilityId" value="${header.feasibilityId!}">

<table class="team-info-table">

<tr>
<td>Document No</td>
<td>
<input type="text" name="documentNo" value="${header.documentNo!}">
</td>

<td>Date</td>
<td>
<input type="date" name="date" value="${header.date?string('yyyy-MM-dd')!}">
</td>
</tr>

<tr>
<td>Customer</td>
<td>
<input type="text" name="customer" value="${header.customer!}">
</td>

<td>Part No</td>
<td>
<input type="text" name="partNo" value="${header.partNo!}">
</td>
</tr>

<tr>
<td>Part Name</td>
<td>
<input type="text" name="partName" value="${header.partName!}">
</td>

<td>Revision</td>
<td>
<input type="text" name="revNo" value="${header.revNo!}" readonly>
</td>
</tr>
<tr>
<td>Feasibility Type</td>
<td>

<select name="feasibilityType" class="form-dropdown">

<option value="">Select</option>

<option value="REGULAR"
<#if (header.feasibilityType!"") == "REGULAR">selected</#if>>
Regular
</option>

<option value="NPD"
<#if (header.feasibilityType!"") == "NPD">selected</#if>>
NPD
</option>

</select>

</td>
</tr>
</table>

<#else>
<h3>No Header Data Found</h3>
</#if>


<#-- ================= QUESTIONS ================= -->
<div class="feasibility-title2">
Feasibility Questions
</div>

<div class="feasibility-text2">

<table class="team-table">

<tr>
<th>Question No</th>
<th>Answer</th>
<th>Consideration</th>
</tr>

<#if dataList?? && dataList?size gt 0>

<#list dataList as item>

<tr>

<td>
<#if item.subQuestionCode?? && item.subQuestionCode?has_content>
&nbsp;&nbsp;&nbsp; ${item.subQuestionCode}
<#else>
${item.questionNo}
</#if>
</td>

<td>

<#-- MAIN QUESTION -->
<#if !(item.subQuestionCode??)>

    <#assign qNo = (item.questionNo!0)?string>

    <#if qNo == "6" || qNo == "9" || qNo == "10">
        <!-- No dropdown for 6,9,10 -->
    <#else>

        <select name="q${item.questionNo}" class="form-dropdown">
            <option value="">--Select--</option>
            <option value="Y" <#if item.answer == "Y">selected</#if>>Y</option>
            <option value="N" <#if item.answer == "N">selected</#if>>N</option>
        </select>

    </#if>

<#-- SUB QUESTION -->
<#else>

    <select name="q${item.subQuestionCode}Ans" class="form-dropdown">
        <option value="">--Select--</option>
        <option value="Y" <#if item.subAnswer == "Y">selected</#if>>Y</option>
        <option value="N" <#if item.subAnswer == "N">selected</#if>>N</option>
    </select>

</#if>

</td>

<td>

<#-- MAIN -->
<#if !(item.subQuestionCode??)>

<input type="text"
name="c${item.questionNo}"
value="${item.consideration!}">

<#-- SUB -->
<#else>

<input type="text"
name="q${item.subQuestionCode}"
value="${item.subConsideration!}"
style="margin-left:20px;">  <!-- indent -->

</#if>

</td>

</tr>
</#list>

<#else>

<tr>
<td colspan="3" align="center">
No Feasibility Questions Found
</td>
</tr>

</#if>

</table>

</div>
<br>

<table class="team-info-table">

<tr>
<td style="width:20%">Conclusion</td>

<td style="width:30%">

<select name="conclusion"
        id="conclusionSelect"
        class="form-dropdown"
        onchange="updateConclusionBar()">

<option value="FEASIBLE"
<#if header.conclusion == "FEASIBLE">selected</#if>>
FEASIBLE
</option>

<option value="CONDITIONALLY FEASIBLE"
<#if header.conclusion == "CONDITIONALLY FEASIBLE">selected</#if>>
CONDITIONALLY FEASIBLE
</option>

<option value="NOT FEASIBLE"
<#if header.conclusion == "NOT FEASIBLE">selected</#if>>
NOT FEASIBLE
</option>

</select>

</td>

</tr>

<tr>
<td colspan="2">

<div id="conclusionBar" class="conclusion-box"></div>

</td>
</tr>

<td style="width:20%">Target Date</td>
<td style="width:30%">
<input type="date" name="targetDate" value="${header.targetDate?string('yyyy-MM-dd')!}">
</td>
</tr>

<tr>
<td>Responsibility</td>
<td colspan="3">
<input type="text" name="responsibility" value="${header.responsibility!}">
</td>
</tr>

</table>
</div>

<!-- ================= TRAINING ================= -->
<div class="section-bar" onclick="toggleSection('trainingSection')">
Training Details
</div>

<div id="trainingSection">

<table class="team-table">
<thead>
<tr>
<th>S.No</th>
<th>Purpose</th>
<th>Training Date</th>
<th>Trainee</th>
<th>Manual</th>
<th>Completion Date</th>
<th>Signature</th>

</tr>
</thead>

<tbody id="trainingBody">

<#assign trainingData = trainingList![]>
<#assign sno = 1>

<#if trainingData?has_content>
    <#list trainingData as t>
    <tr>
        <td>${sno}</td>
        <td><textarea name="trainingPurpose" rows="2" style="width:100%">${t.trainingPurpose!""}</textarea></td>
        <td><input type="date" name="trainingDate" value="${(t.trainingDate?string('yyyy-MM-dd'))!''}"></td>
        <td><textarea name="trainee" rows="2" style="width:100%">${t.trainee!""}</textarea></td>
        <td><textarea name="trainingManual" rows="2" style="width:100%">${t.trainingManual!""}</textarea></td>
        <td><input type="date" name="completionDate" value="${(t.completionDate?string('yyyy-MM-dd'))!''}"></td>
        <td><textarea name="signature" rows="2" style="width:100%">${t.signature!""}</textarea></td>
       
    </tr>
    <#assign sno++>
    </#list>
</#if>

<!-- ALWAYS ONE EMPTY ROW -->

<tr>
    <td>${sno}</td>
    <td><textarea name="trainingPurpose" rows="2" style="width:100%"></textarea></td>
    <td><input type="date" name="trainingDate"></td>
    <td><textarea name="trainee" rows="2" style="width:100%"></textarea></td>
    <td><textarea name="trainingManual" rows="2" style="width:100%"></textarea></td>
    <td><input type="date" name="completionDate"></td>
    <td><textarea name="signature" rows="2" style="width:100%"></textarea></td>
    <td></td>
</tr>

</tbody>
</table>

<br>


</div>
<br>

<!-- ================= CFT ================= -->

<div class="section-bar" onclick="toggleSection('cftSection')">
CFT MOM SIGN OFF
</div>

<div id="cftSection">

<table class="team-table">

<thead>
<tr>
<th>S.No</th>
<th>CFT Sign Off</th>
</tr>
</thead>
<tbody id="cftBody">

<#assign cftData = cftList![]>
<#assign sno = 1>

<#if cftData?has_content>

    <#list cftData as c>

    <#-- skip empty backend rows -->
    <#if c.signOff?has_content>

    <tr>
        <td>${sno}</td>
        <td>
            <input type="text" name="cftSignOff" value="${c.signOff!''}" style="width:100%">
        </td>
    </tr>

    <#assign sno++>

    </#if>

    </#list>

</#if>

<!-- ALWAYS ONE EMPTY ROW -->

<tr>
<td>${sno}</td>
<td>
<input type="text" name="cftSignOff" style="width:100%">
</td>
</tr>

</tbody>
</table>

</div>

<br>

<!-- ================= UPLOAD ATTACHMENT ================= -->

<div class="section-bar" onclick="toggleSection('uploadSection')">
Upload Attachment
</div>

<div id="uploadSection" style="padding: 15px; border: 1px solid #ccc; background-color: #f9f9f9;">

    <div style="display: flex; flex-direction: column; gap: 15px;">

      <div style="display: flex; align-items: center; gap: 20px;">
        <span style="font-weight: bold; width: 100px;">Select File</span>
        <input type="file"
               name="attachmentFile"
               id="attachmentFile"
               style="padding: 8px; border: 1px dashed #0c2d7c; border-radius: 4px; flex: 1; max-width: 400px;"
               accept=".pdf,.doc,.docx,.xls,.xlsx,.png,.jpg,.jpeg"
               onchange="handleFileSelection(this)">
      </div>

      <div style="display: flex; align-items: center; gap: 20px;">
        <span style="font-weight: bold; width: 100px;">Current File</span>
        <span style="flex: 1;" id="uploadStatus">
          <#if header?? && header.attachmentFileName?has_content>
            <a href="<@ofbizUrl>downloadFeasibilityAttachment?feasibilityId=${header.feasibilityId}</@ofbizUrl>" style="color: #0c2d7c; text-decoration: underline; font-weight: 500;">
              &#128196; ${header.attachmentFileName}
            </a>
          <#else>
            <span style="color: #666; font-style: italic;">No file uploaded</span>
          </#if>
        </span>
      </div>

      <div style="display: flex; align-items: center; gap: 20px; margin-top: 10px;">
        <span style="width: 100px;"></span>
        <button type="button" class="submit-btn" onclick="uploadAttachment()" style="background-color: #28a745; color: white;">
          &#8679; Upload File
        </button>
        <button type="button"
                class="submit-btn"
                id="viewDownloadBtn"
                <#if !(header?? && header.attachmentFileName?has_content)>disabled style="background-color: #ccc; cursor: not-allowed;"<#else>style="background-color: #17a2b8; color: white;"</#if>
                onclick="window.location.href='<@ofbizUrl>downloadFeasibilityAttachment?feasibilityId=${(header?? && header.feasibilityId??)?then(header.feasibilityId, '')}</@ofbizUrl>'">
          &#128065; View / Download
        </button>
      </div>

      <div id="uploadMsg" style="font-size:14px; font-weight: bold; display:none; margin-left: 120px;"></div>

    </div>

</div>

<br>



<!-- ================= APPROVAL ================= -->

<div class="approval-card">

    <div class="approval-title">Approval Details</div>

    <div class="approval-grid">

        <!-- PREPARED BY (Editable + Default Value) -->
        <div class="form-group">
            <label>Prepared By</label>

            <input type="text"
                   name="preparedBy"
                   value="${(header.preparedBy)!userLogin.userLoginId}"
                   placeholder="Enter Prepared By">
        </div>

        <!-- REVIEWED BY 
        <div class="form-group">
            <label>Reviewed By</label>
            <input type="text"
                   name="reviewedBy"
                   value="${header.reviewedBy!}"
                   placeholder="Enter Reviewer Name">
        </div>

  
        <div class="form-group">
            <label>Approved By</label>
            <input type="text"
                   name="approvedBy"
                   value="${header.approvedBy!}"
                   placeholder="Enter Approver Name">
        </div>-->

    </div>
<!-- ================= SEND TO ================= -->

<#assign userList = context.userList![]>

<div class="team-info-table" style="margin-top:20px;">

<table>

<tr>
<td style="width:20%">Send Document To</td>

<td style="width:80%">
<select name="sendToUserLoginId" id="sendToUserLoginId" class="form-dropdown">
    <option value="">-- Select User --</option>
    <#list userList as u>
        <option value="${u.userLoginId!}">
            ${u.userLoginId!}
        </option>
    </#list>
</select>
</td>
</tr>

<tr>
<td></td>
<td>
<button type="button" class="submit-btn" onclick="sendForApproval()">
Send for Approval
</button>
</td>
</tr>

</table>
</div>

 <#-- ================= APPROVAL FLOW ================= -->

<#assign approvalList = approvalList![]>

<div class="main-content">

<div class="flow-container">

    <!-- PREPARED -->
    <div class="flow-box prepared">
        <div class="flow-title">Prepared By</div>
        <div class="flow-users">
            ${(header.get("preparedBy"))!userLogin.userLoginId}
        </div>
    </div>

    <div class="flow-arrow">&#8594;</div>

    <#if approvalList?has_content>

        <#list approvalList as flow>

            <#-- Previous step -->
            <#assign prev = approvalList[flow_index-1]!>

            <#-- Detect reverse -->
            <#assign isReverse = false>
            <#if flow_index gt 0>
                <#if flow.toUserLoginId == prev.fromUserLoginId>
                    <#assign isReverse = true>
                </#if>
            </#if>

            <!-- STEP BOX -->
            <div class="flow-box ${flow.statusId!''}">

                <div class="flow-title">
                    Step ${flow.stepSeq}
                </div>

                <!-- FROM -->
                <div class="flow-users">
                    ${flow.fromUserLoginId}
                </div>

                <!-- ARROW -->
                <div class="flow-mid">
                    <#if isReverse>
                        &#8617;   <!-- ↩ -->
                    <#else>
                        &#8595;   <!-- ↓ -->
                    </#if>
                </div>

                <!-- TO -->
                <div class="flow-users">
                    ${flow.toUserLoginId}
                </div>

                <!-- STATUS -->
                <div class="flow-status">
                    ${flow.statusId}
                </div>

                <!-- REMARK BOX -->
                <#if flow.remarks?? && flow.remarks?has_content>
                    <div class="remark-box">
                        <div class="remark-title">Remarks:</div>
                        <div class="remark-text">
                            ${flow.remarks}
                        </div>
                    </div>
                </#if>

            </div>

            <!-- BETWEEN ARROW -->
            <#if flow_has_next>
                <div class="flow-arrow">
                    <#if isReverse>
                        &#8617;
                    <#else>
                        &#8594;
                    </#if>
                </div>
            </#if>

        </#list>

    <#else>

        <div class="flow-box">
            No Approval Flow Found
        </div>

    </#if>

</div>

</div>
<div style="margin-top:20px;">

    <textarea id="approvalRemarks"
              placeholder="Enter remarks..."
              style="width:300px;height:80px;"></textarea>

    <br><br>

    <button type="button" class="submit-btn" onclick="approveDoc()">
        Approve
    </button>
<button type="button" class="submit-btn" onclick="rejectDoc()">
    Reject
</button>
</div>
<#-- ================= BUTTONS ================= -->

<button type="button" onclick="submitFeasibilityUpdate()" class="submit-btn">
Update
</button>
<button onclick="window.open('<@ofbizUrl>printTeamFeasibility?feasibilityId=${header.feasibilityId!}</@ofbizUrl>')">
Print PDF
</button>
<a href="<@ofbizUrl>FindTeamFeasibility</@ofbizUrl>">
<button class="submit-btn" type="button">
Back
</button>
</a>

</div>

</div>
</form>

<script>
function approveDoc() {

    const remarks = document.getElementById("approvalRemarks").value;

    if (!remarks) {
        alert("Please enter remarks");
        return;
    }

    fetch("approveTeamFeasibility", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: new URLSearchParams({
            feasibilityId: "${feasibilityId}",
            remarks: remarks
        })
    })
    .then(() => {
        // ✅ no JSON parsing
        alert("Approved successfully");
        location.reload();
    })
    .catch(err => {
        console.error(err);
        alert("Error approving document");
    });
}
function rejectDoc() {

    let remarks = document.getElementById("approvalRemarks").value;

    if (!remarks) {
        alert("Please enter remarks");
        return;
    }

    let formData = {
        feasibilityId: "${parameters.feasibilityId!}",
        remarks: remarks
    };

    $.ajax({
        url: "rejectTeamFeasibility",
        type: "POST",
        data: formData,
        success: function () {
            alert("Rejected and sent back");
            location.reload();
        },
        error: function () {
            alert("Error rejecting document");
        }
    });
}
function removeEmptyTrainingRows(){

    var tableBody = document.getElementById("trainingBody");
    var rows = tableBody.rows;

    for(var i = rows.length - 1; i >= 0; i--){

        var purpose = rows[i].querySelector("textarea[name='trainingPurpose']").value.trim();
        var trainee = rows[i].querySelector("textarea[name='trainee']").value.trim();
        var manual = rows[i].querySelector("textarea[name='trainingManual']").value.trim();
        var signature = rows[i].querySelector("textarea[name='signature']").value.trim();
        var trainingDate = rows[i].querySelector("input[name='trainingDate']").value;
        var completionDate = rows[i].querySelector("input[name='completionDate']").value;

        if(
            purpose === "" &&
            trainee === "" &&
            manual === "" &&
            signature === "" &&
            trainingDate === "" &&
            completionDate === ""
        ){
            tableBody.removeChild(rows[i]);
        }

    }
}

function removeEmptyCFTRows(){

    var tableBody = document.getElementById("cftBody");
    var rows = tableBody.rows;

    for(var i = rows.length - 1; i >= 0; i--){

        var signOff = rows[i].querySelector("input[name='cftSignOff']").value.trim();

        if(signOff === ""){
            tableBody.removeChild(rows[i]);
        }

    }

    /* keep one empty row in UI */

    if(tableBody.rows.length === 0){
        addCFTRow();
    }

}

function submitFeasibilityUpdate() {
        removeEmptyTrainingRows(); 
 removeEmptyCFTRows(); 

    console.log("=== submitFeasibilityUpdate START ===");

    const form = document.getElementById("feasibilityForm");
    const formData = new FormData(form);

    console.log("FormData values:");

    for (let [key, value] of formData.entries()) {
        console.log(key + " : " + value);   // DEBUG
    }

    /* ===== FIRST CONFIRM ===== */

    let updateConfirm = confirm(
        "Do you want to UPDATE the current document?"
    );

    console.log("Update confirm result:", updateConfirm);

    /* ================= UPDATE CURRENT DOC ================= */

    if (updateConfirm) {

        let revisionConfirm = confirm(
            "Revision number will increase by 1.\nDo you want to continue?"
        );

        console.log("Revision confirm result:", revisionConfirm);

        if (!revisionConfirm) {
            console.log("User cancelled revision increase");
            return;
        }

        console.log("Calling updateTeamFeasibility service");

        fetch("<@ofbizUrl>updateTeamFeasibility</@ofbizUrl>", {
            method: "POST",
            body: formData
        })
        .then(res => {
            console.log("Update response received");
            return res.text();
        })
        .then(data => {

            console.log("Update response data:", data);

            alert("Current document updated successfully.\nRevision increased.");

            window.location.href = "<@ofbizUrl>FindTeamFeasibility</@ofbizUrl>";

        })
        .catch(err => {
            console.error("Update error:", err);
            alert("Update failed");
        });

    }

    /* ================= CREATE NEW DOC ================= */

    else {

        console.log("User chose CREATE new document");

        let createConfirm = confirm(
            "Do you want to CREATE a new document with the same data?"
        );

        console.log("Create confirm result:", createConfirm);

        if (!createConfirm) {
            console.log("User cancelled create");
            return;
        }

        /* ===== RESET REVISION NUMBER ===== */

        formData.set("revNo", "1");

        console.log("Revision reset to:", formData.get("revNo"));

        console.log("Calling createTeamFeasibility service");

        fetch("<@ofbizUrl>createTeamFeasibility</@ofbizUrl>", {
            method: "POST",
            body: formData
        })
        .then(res => {
            console.log("Create response received");
            return res.text();
        })
        .then(data => {

            console.log("Create response data:", data);

            alert("New document created successfully.\nRevision reset to 1.");

            window.location.href = "<@ofbizUrl>FindTeamFeasibility</@ofbizUrl>";

        })
        .catch(err => {
            console.error("Create error:", err);
            alert("Create failed");
        });

    }

}

window.onload = function(){

    /* ===== SUB QUESTION SHOW / HIDE ===== */

    document.querySelectorAll("select[name^='q']").forEach(function(sel){

        if(!sel.name.includes("Ans")){

            var qNo = sel.name.replace("q","");
            toggleSubQuestion(qNo, sel.value);

        }

    });

    /* ===== CONCLUSION BAR ===== */

    updateConclusionBar();

};

function updateConclusionBar(){

let val = document.getElementById("conclusionSelect").value;
let bar = document.getElementById("conclusionBar");

bar.className = "conclusion-box";

if(val === "FEASIBLE"){
bar.classList.add("feasible");
bar.innerHTML = "Feasible - Product can be produced as specified with no revisions";
}

else if(val === "CONDITIONALLY FEASIBLE"){
bar.classList.add("conditional");
bar.innerHTML = "Conditionally Feasible - Product can be produced with conditions";
}

else if(val === "NOT FEASIBLE"){
bar.classList.add("notfeasible");
bar.innerHTML = "Not Feasible - Product cannot be produced with current specification";
}

}


function deleteRow(btn){
var row = btn.parentNode.parentNode;
row.parentNode.removeChild(row);
}


// Add row dynamically
function addTrainingRow(){
    var tableBody = document.getElementById("trainingBody");
    var rowCount = tableBody.rows.length + 1;
    var row = tableBody.insertRow();
    row.innerHTML =
        '<td>'+rowCount+'</td>'+
        '<td><textarea name="trainingPurpose" rows="2" style="width:100%"></textarea></td>'+
        '<td><input type="date" name="trainingDate"></td>'+
        '<td><textarea name="trainee" rows="2" style="width:100%"></textarea></td>'+
        '<td><textarea name="trainingManual" rows="2" style="width:100%"></textarea></td>'+
        '<td><input type="date" name="completionDate"></td>'+
        '<td><textarea name="signature" rows="2" style="width:100%"></textarea></td>'+
        '<td><button type="button" onclick="deleteRow(this,\'trainingBody\')">Delete</button></td>';
}

function addCFTRow(){
    var tableBody = document.getElementById("cftBody");
    var rowCount = tableBody.rows.length + 1;
    var row = tableBody.insertRow();
    row.innerHTML =
        '<td>'+rowCount+'</td>'+
        '<td><input type="text" name="cftSignOff" style="width:100%"></td>'+
        '<td><button type="button" onclick="deleteRow(this,\'cftBody\')">Delete</button></td>';
}

function deleteRow(btn, tableId){
    var row = btn.parentNode.parentNode;
    var tableBody = document.getElementById(tableId);
    tableBody.removeChild(row);

    // Recalculate S.No
    var rows = tableBody.rows;
    for(var i=0;i<rows.length;i++){
        rows[i].cells[0].innerHTML = i + 1;
    }
}

function deleteRow(btn, tableBodyId){
    var row = btn.parentNode.parentNode;
    var tableBody = document.getElementById(tableBodyId);
    tableBody.removeChild(row);

    // Update S.No
    var rows = tableBody.rows;
    for(var i=0; i<rows.length; i++){
        rows[i].cells[0].innerHTML = i + 1;
    }
}

function sendForApproval() {

    const form = document.getElementById("feasibilityForm");
    const formData = new FormData(form);
    const params = new URLSearchParams();

    // Convert form data
    for (let [key, value] of formData.entries()) {
        params.append(key, value);
    }

    let selectedUser = formData.get("sendToUserLoginId");

    if (!selectedUser) {
        alert("Please select a user to send document");
        return;
    }

    let confirmSend = confirm(
        "Send this document to " + selectedUser + " for approval?"
    );

    if (!confirmSend) return;

    console.log("Sending to:", selectedUser);

    fetch("<@ofbizUrl>sendTeamFeasibilityForApproval</@ofbizUrl>", {
        method: "POST",
        body: params,
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        }
    })
    .then(res => res.text())
    .then(data => {

        console.log("Response:", data);

        alert("Document sent for approval successfully");

        // Optional redirect
        window.location.href = "<@ofbizUrl>FindTeamFeasibility</@ofbizUrl>";

    })
    .catch(err => {
        console.error("Error:", err);
        alert("Failed to send document");
    });

}
document.addEventListener("DOMContentLoaded", function(){

    const dropdown = document.querySelector("select[name='sendToUserLoginId']");
    const flowText = document.getElementById("flowSendTo");

    dropdown.addEventListener("change", function(){

        let selected = dropdown.value;

        if(selected){
            flowText.innerText = selected;
        } else {
            flowText.innerText = "Select User";
        }

    });

});

function uploadAttachment() {
    const form = document.getElementById('feasibilityForm');
    const formData = new FormData(form);

    const fileInput = document.getElementById('attachmentFile');
    if (!fileInput.files || fileInput.files.length === 0) {
        alert("Please select a file to upload.");
        return;
    }

    const feasibilityId = formData.get('feasibilityId');
    if (!feasibilityId) {
        alert("Feasibility ID is missing. Please save the document first.");
        return;
    }

    const msgDiv = document.getElementById('uploadMsg');
    msgDiv.style.display = 'block';
    msgDiv.style.color = '#173384';
    msgDiv.innerHTML = '&#9203; Uploading file...';

    fetch('<@ofbizUrl>uploadFeasibilityAttachment</@ofbizUrl>', {
        method: 'POST',
        body: formData
    })
    .then(response => response.text())
    .then(text => {
        console.log("Upload Response:", text);
        if (text.includes("error") && !text.includes("success")) {
            msgDiv.style.color = 'red';
            msgDiv.innerHTML = '&#10060; Upload failed. ' + text;
        } else {
            msgDiv.style.color = 'green';
            msgDiv.innerHTML = '&#10004; File uploaded successfully!';
            setTimeout(() => {
                location.reload();
            }, 1000);
        }
    })
    .catch(error => {
        console.error("Upload error:", error);
        msgDiv.style.color = 'red';
        msgDiv.innerHTML = '&#10060; Upload failed. See console for details.';
    });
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
        viewBtn.style.backgroundColor = '#17a2b8';
        viewBtn.style.cursor = 'pointer';
        viewBtn.onclick = function() {
            window.open(currentPreviewUrl, '_blank');
        };
        
        const statusSpan = document.getElementById('uploadStatus');
        if (statusSpan) {
            statusSpan.innerHTML = '<span style="color: #0c2d7c; font-weight: bold;">&#128196; ' + file.name + ' (Ready to upload)</span>';
        }
    }
}

</script>
