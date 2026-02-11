<style>
.page-title {
    font-size: 22px;
    font-weight: 600;
    margin-bottom: 15px;
}

.card {
    background: #fff;
    border-radius: 8px;
    padding: 15px;
    margin-bottom: 20px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.meta-table td:first-child {
    font-weight: 600;
    width: 150px;
    color: #555;
}

.table-scroll {
    max-height: 450px;
    overflow: auto;
}

.approval-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
}

.approval-table th {
    position: sticky;
    top: 0;
    background: #f4f6f8;
    z-index: 2;
}

.approval-table th,
.approval-table td {
    padding: 8px 10px;
    border-bottom: 1px solid #e0e0e0;
    vertical-align: top;
}

.approval-table tr:hover {
    background: #fafafa;
}

.action-buttons {
    margin-top: 15px;
    display: flex;
    gap: 15px;
}

.btn {
    padding: 8px 18px;
    font-size: 14px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    background: #1976d2;
    color: white;
}

.btn:hover {
    opacity: 0.9;
}
</style>

<h2 class="page-title">Change Register – Approval Review</h2>

<!-- ================= HEADER ================= -->

<div class="card">
<table class="meta-table">

<#if ramsOutputTitle??>

<tr><td>Document ID</td><td>${ramsOutputTitle.docId!""}</td></tr>

<tr><td>Revision</td><td>${ramsOutputTitle.revision!""}</td></tr>

<tr><td>Date</td><td>${ramsOutputTitle.date!""}</td></tr>

<tr><td>Prepared By</td><td>${ramsOutputTitle.prepared!""}</td></tr>

<tr><td>Reviewed By</td><td>${ramsOutputTitle.reviewer!""}</td></tr>

<tr><td>Approved By</td><td>${ramsOutputTitle.approve!""}</td></tr>

<#else>

<tr>
<td colspan="2" style="color:red">
No Header Data Found – Groovy not loaded
</td>
</tr>

</#if>

</table>
</div>


<!-- ================= TABLE ================= -->

<div class="card">

<div class="table-scroll">

<table class="approval-table">

<thead>
<tr>
<th>Date</th>
<th>Man</th>
<th>Machine</th>
<th>Material</th>
<th>Method</th>

<th>Type</th>
<th>Request By</th>
<th>Approve By</th>

<th>Customer Comm.</th>
<th>Remark</th>
<th>Status</th>
</tr>
</thead>

<tbody>

<#if ramsOutputDetails??>

<#list ramsOutputDetails as row>

<tr>

<td>${row.changeDate!""}</td>

<td>${row.changeMan!""}</td>

<td>${row.changeMachine!""}</td>

<td>${row.changeMaterial!""}</td>

<td>${row.changeMethod!""}</td>

<td>${row.changeType!""}</td>

<td>${row.requestBy!""}</td>

<td>${row.approveBy!""}</td>

<td>${row.custCommunication!""}</td>

<td>${row.remark!""}</td>

<td>${row.status!""}</td>

</tr>

</#list>

<#else>

<tr>
<td colspan="11" style="color:red">
No Table Data Found
</td>
</tr>

</#if>

</tbody>
</table>

</div>
</div>


<!-- ================= APPROVAL ================= -->

<div class="card">

<h3>Approval Decision</h3>

<input type="hidden" id="workflowStepId"
value="${(step.genId)!""}"/>

<label>Comments</label>

<textarea id="comments" rows="4"
style="width:100%"></textarea>

<div class="action-buttons">

<button class="btn"
onclick="performAction('APPROVE')">
Approve
</button>

<button class="btn"
onclick="performAction('REJECT')">
Reject
</button>

</div>
</div>


<!-- ================= SCRIPT ================= -->

<script>

function performAction(action) {

const id =
document.getElementById("workflowStepId").value;

const comments =
document.getElementById("comments").value;

fetch("<@ofbizUrl>performWorkflowAction</@ofbizUrl>", {

method: "POST",

headers: {
"Content-Type":
"application/x-www-form-urlencoded"
},

body: new URLSearchParams({
workflowStepId: id,
action: action,
comments: comments
})

})

.then(r => r.text())

.then(text => {

alert(text);

if (text.toLowerCase()
.includes("success")) {

location.reload();

}

})

.catch(err => {
alert("Server error");
});

}

</script>