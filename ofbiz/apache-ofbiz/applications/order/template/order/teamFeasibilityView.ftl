<style>
/* ================= APPROVAL CARD ================= */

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
<table id="revisionTable" class="team-table">

<thead>

<tr>
<th colspan="4" style="text-align:center;font-size:16px;background:#173384;color:white;">
REVISION DETAILS
</th>
</tr>

<tr>
<th>S.No</th>
<th>Rev No</th>
<th>Rev Date</th>
<th>Reason</th>
</tr>

</thead>

<tbody id="revisionBody">

<#assign revisionData = revisionList![]>
<#assign sno = 1>

<#-- EXISTING DATA -->

<#if revisionData?has_content>

<#list revisionData as r>

<tr>

<td>${sno}</td>

<td align="center">
<input type="text" name="revNo"
value="${r.revNo!}"
style="width:100%;text-align:center">

<input type="hidden" name="revisionId" value="${r.revisionId!}">
</td>

<td>
<input type="date"
name="revDate"
value="${(r.revDate?string('yyyy-MM-dd'))!''}"
style="width:100%">
</td>

<td>
<textarea name="revReason" rows="2" style="width:100%">${r.reason!}</textarea>
</td>

</tr>

<#assign sno++>

</#list>

</#if>

<#-- ALWAYS ONE EMPTY ROW -->

<tr>

<td>${sno}</td>

<td>
<input type="text" name="revNo" style="width:100%;text-align:center">
<input type="hidden" name="revisionId" value="">
</td>

<td>
<input type="date" name="revDate" style="width:100%">
</td>

<td>
<textarea name="revReason" rows="2" style="width:100%"></textarea>
</td>

</tr>

</tbody>

</table>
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

        <!-- REVIEWED BY -->
        <div class="form-group">
            <label>Reviewed By</label>
            <input type="text"
                   name="reviewedBy"
                   value="${header.reviewedBy!}"
                   placeholder="Enter Reviewer Name">
        </div>

        <!-- APPROVED BY -->
        <div class="form-group">
            <label>Approved By</label>
            <input type="text"
                   name="approvedBy"
                   value="${header.approvedBy!}"
                   placeholder="Enter Approver Name">
        </div>

    </div>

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
function removeEmptyRevisionRows(){

    var tableBody = document.getElementById("revisionBody");
    var rows = tableBody.rows;

    for(var i = rows.length - 1; i >= 0; i--){

        var revNo = rows[i].querySelector("input[name='revNo']").value.trim();
        var revDate = rows[i].querySelector("input[name='revDate']").value;
        var reason = rows[i].querySelector("textarea[name='revReason']").value.trim();

        if(
            revNo === "" &&
            revDate === "" &&
            reason === ""
        ){
            tableBody.removeChild(rows[i]);
        }

    }

}
function submitFeasibilityUpdate() {
        removeEmptyTrainingRows(); 
 removeEmptyCFTRows(); 
  removeEmptyRevisionRows(); 
    console.log("=== submitFeasibilityUpdate START ===");

    const form = document.getElementById("feasibilityForm");
    const formData = new FormData(form);
    const params = new URLSearchParams();

    console.log("FormData values:");

    for (let [key, value] of formData.entries()) {
        console.log(key + " : " + value);   // DEBUG
        params.append(key, value);
    }

    console.log("URL Params created:");
    console.log(params.toString());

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
            body: params,
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            }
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

        params.set("revNo", "1");

        console.log("Revision reset to:", params.get("revNo"));

        console.log("Calling createTeamFeasibility service");

        fetch("<@ofbizUrl>createTeamFeasibility</@ofbizUrl>", {
            method: "POST",
            body: params,
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            }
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

</script>
