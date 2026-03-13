<style>
.section-bar{
background:#f1f3f6;
padding:12px 18px;
font-size:16px;
font-weight:600;
color:#173384;
border-left:6px solid #173384;
border-radius:4px;
margin-top:18px;
margin-bottom:10px;
box-shadow:0 1px 3px rgba(0,0,0,0.08);
cursor:pointer;
}

.team-table{
width:100%;
border-collapse:separate;
border-spacing:0;
font-family:Arial;
border:1px solid #ddd;
border-radius:10px;
overflow:hidden;
}

.team-table th{
background:#173384;
color:white;
padding:10px;
text-align:center;
font-size:14px;
}

.team-table td{
padding:8px;
border-top:1px solid #e5e5e5;
text-align:center;
}

.team-table tr:nth-child(even){
background:#f8f9fb;
}

.team-table input{
width:95%;
padding:5px;
border:1px solid #ccc;
border-radius:5px;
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
    font-size:28px;
    font-weight:600;
    color:#1f3c88;
    margin-bottom:25px;
    letter-spacing:0.5px;
}

/* ===== HEADER TABLE ===== */

.team-info-table{
    width:100%;
    border-collapse:collapse;
    margin-bottom:20px;
}

.team-info-table td{
    border:1px solid #dcdcdc;
    padding:10px;
    font-size:14px;
    background:#fafafa;
}

.team-info-table td:first-child,
.team-info-table td:nth-child(3){
    font-weight:600;
    width:15%;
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
    font-size:16px;
    text-align:left;
}

.team-table td{
    border:1px solid #dcdcdc;
    padding:8px;
    font-size:15px;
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
    padding:7px 8px;
    border:1px solid #cfd6e4;
    border-radius:5px;
    font-size:13px;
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
    font-size:13px;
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


.conclusion-box{
padding:12px 18px;
border-radius:6px;
font-weight:600;
margin-top:10px;
border:1px solid;
}

.feasible{
background:#d4edda;
color:#155724;
border-color:#28a745;
}

.conditional{
background:#fff3cd;
color:#856404;
border-color:#ffc107;
}

.notfeasible{
background:#f8d7da;
color:#721c24;
border-color:#dc3545;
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

<tr <#if item.subQuestionCode??>class="subq subq-${item.questionNo}"</#if>>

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

<select name="q${item.questionNo}"
        class="form-dropdown"
        onchange="toggleSubQuestion('${item.questionNo}', this.value)">

<option value="">--Select--</option>

<option value="Y"
<#if item.answer == "Y">selected</#if>>
Y
</option>

<option value="N"
<#if item.answer == "N">selected</#if>>
N
</option>

</select>

<#-- SUB QUESTION -->

<#else>

<select name="q${item.subQuestionCode}Ans"
class="form-dropdown">

<option value="">--Select--</option>

<option value="Y"
<#if item.subAnswer == "Y">selected</#if>>
Y
</option>

<option value="N"
<#if item.subAnswer == "N">selected</#if>>
N
</option>

</select>

</#if>

</td>


<td>

<#-- MAIN QUESTION -->

<#if !(item.subQuestionCode??)>

<input type="text"
name="c${item.questionNo}"
value="${item.consideration!}">

<#-- SUB QUESTION -->

<#else>

<input type="text"
name="q${item.subQuestionCode}"
value="${item.subConsideration!}">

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
<th>Action</th>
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
        <td><button type="button" onclick="deleteRow(this,'trainingBody')">Delete</button></td>
    </tr>
    <#assign sno++>
    </#list>
</#if>

</tbody>
</table>

<br>
<button type="button" onclick="addTrainingRow()">+ Add Row</button>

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
    <th style="width:30px;">Action</th> 
</tr>
</thead>
<tbody id="cftBody">

<#assign cftData = cftList![]>
<#assign sno = 1>

<#if cftData?has_content>

    <#list cftData as c>

    <tr>

        <td>${sno}</td>

        <td>
        <input type="text" name="cftSignOff" value="${c.signOff!''}" style="width:100%">
        </td>

    </tr>

    <#assign sno++>

    </#list>

</#if>

<!-- Always one empty row -->

<tr>

<td>${sno}</td>

<td>
<input type="text" name="cftSignOff" style="width:100%">
</td>

</tr>

</tbody>
</table>

</div>
<button type="button" onclick="addCFTRow()">+ Add Row</button>

<br>

<table id="revisionTable" class="team-table">

<thead>

<tr>
<th colspan="3" style="text-align:center;font-size:16px;background:#173384;color:white;">
REVISION DETAILS
</th>
</tr>

<tr>
<th>Rev No</th>
<th>Rev Date</th>
<th>Reason</th>
</tr>

</thead>

<tbody id="revisionBody">

<#assign revisionData = revisionList![]>

<#if revisionData?size gt 0>

<#list revisionData as r>

<tr>

<td align="center">
#${r.revNo!}
<input type="hidden" name="revisionId" value="${r.revisionId!}">
</td>

<td>
<input type="date" name="revDate"
value="${(r.revDate?string('yyyy-MM-dd'))!}"
style="width:100%">
</td>

<td>
<textarea name="revReason" rows="2" style="width:100%">${r.reason!}</textarea>
</td>

</tr>

</#list>

<#else>

<tr>
<td colspan="3" align="center">
No Revision Data Found
</td>
</tr>

</#if>

</tbody>

</table>

<#-- ================= BUTTONS ================= -->

<button type="button" onclick="submitFeasibilityUpdate()" class="submit-btn">
Update
</button>
<button type="button" class="submit-btn" onclick="printFeasibilityA3()">Print</button>
<a href="<@ofbizUrl>FindTeamFeasibility</@ofbizUrl>">
<button class="submit-btn" type="button">
Back
</button>
</a>

</div>

</form>

</div>
<script>
function submitFeasibilityUpdate() {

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
function toggleSubQuestion(qNo, value) {

    var rows = document.querySelectorAll(".subq-" + qNo);

    rows.forEach(function(row){

        if(value === "Y"){
            row.style.display = "table-row";
        }else{
            row.style.display = "none";
        }

    });

}


window.onload = function(){

    document.querySelectorAll("select[name^='q']").forEach(function(sel){

        if(!sel.name.includes("Ans")){

            var qNo = sel.name.replace("q","");
            toggleSubQuestion(qNo, sel.value);

        }

    });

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

window.onload = updateConclusionBar;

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

function printFeasibilityA3() {
    // Get the main container
    const container = document.querySelector(".team-container");
    if (!container) {
        alert("Feasibility form not found!");
        return;
    }

    // Clone the container to avoid modifying the page
    const clone = container.cloneNode(true);

    // Remove all buttons (delete, add, submit, print)
    clone.querySelectorAll("button").forEach(btn => btn.remove());

    // Expand all sections
    clone.querySelectorAll(".section-bar").forEach(bar => {
        const match = bar.getAttribute('onclick')?.match(/toggleSection\('(.+?)'\)/);
        if (match) {
            const section = clone.querySelector('#' + match[1]);
            if (section) section.style.display = 'block';
        }
    });

    // Convert all selects to plain text
    clone.querySelectorAll("select").forEach(sel => {
        const text = sel.options[sel.selectedIndex]?.text || "";
        const span = document.createElement("span");
        span.textContent = text;
        sel.parentNode.replaceChild(span, sel);
    });

    // Convert all input and textarea to plain text
    clone.querySelectorAll("input, textarea").forEach(el => {
        if(el.type === "hidden") return;
        const span = document.createElement("span");
        span.textContent = el.value;
        el.parentNode.replaceChild(span, el);
    });

    // Open a new print window
    const printWindow = window.open("", "_blank", "width=1600,height=900");
    printWindow.document.write(`
        <html>
        <head>
            <title>Team Feasibility</title>
            <style>
                @page { size: A3 landscape; margin: 12mm; }
                body { font-family: Arial; font-size: 13px; line-height: 1.4; }
                .team-title { font-size:22px; font-weight:600; color:#1f3c88; margin-bottom:20px; text-align:center; }
                
                /* Hide non-needed elements */
                .section-bar, .submit-btn { display:none; }

                /* Table styling */
                table { width:100%; border-collapse:collapse; margin-bottom:15px; table-layout:fixed; }
                th, td { border:1px solid #000; padding:6px 8px; vertical-align:top; word-wrap:break-word; }
                th { background:#174483; color:#fff; text-align:left; }
                td:first-child { text-align:center; width:50px; }
                tr { page-break-inside: avoid; }

                textarea, input { width:100%; border:none; font-size:13px; }
                
                /* Conclusion Box */
                .feasible { background:#d4edda; color:#155724; border:1px solid #28a745; padding:4px; display:inline-block; }
                .conditional { background:#fff3cd; color:#856404; border:1px solid #ffc107; padding:4px; display:inline-block; }
                .notfeasible { background:#f8d7da; color:#721c24; border:1px solid #dc3545; padding:4px; display:inline-block; }
            </style>
        </head>
        <body>
            ${clone.innerHTML}
        </body>
        </html>
    `);
    printWindow.document.close();
    printWindow.focus();

    // Delay to ensure content renders before print
    setTimeout(() => {
        printWindow.print();
        printWindow.close();
    }, 500);
}

</script>
