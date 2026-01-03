
<style>
/* Page */
.page-title {
    font-size: 22px;
    font-weight: 600;
    margin-bottom: 15px;
}

/* Cards */
.card {
    background: #fff;
    border-radius: 8px;
    padding: 15px;
    margin-bottom: 20px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

/* Summary */
.meta-table td:first-child {
    font-weight: 600;
    width: 150px;
    color: #555;
}

/* Readonly */
.readonly {
    opacity: 0.96;
}

.readonly::before {
    position: absolute;
    right: 20px;
    top: 10px;
    font-size: 12px;
    color: #999;
}

/* Table */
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

/* Actions */
.approval-actions textarea {
    width: 100%;
    padding: 8px;
    font-size: 14px;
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
}

.btn.approve {
    background: #1976d2;
    color: white;
}

.btn.reject {
    background: #1976d2;
    color: white;
}

.btn:hover {
    opacity: 0.9;
}

</style>

<#assign readOnly = true>

<h2 class="page-title">Risk Assessment &#45; Approval Review</h2>

<div class="card summary-card">
    <table class="meta-table">
        <tr><td>Document ID</td><td>${ramsOutputTitle.docId}</td></tr>
        <tr><td>Revision</td><td>${ramsOutputTitle.revision}</td></tr>
        <tr><td>Date</td><td>${ramsOutputTitle.date}</td></tr>
        <tr><td>Prepared By</td><td>${ramsOutputTitle.prepared}</td></tr>
    </table>
</div>

<div class="card readonly document-container">

<div class="table-scroll">
<table class="approval-table">
    <thead>
        <tr>
            <th>Si</th>
            <th>Interested Parties</th>
            <th>Risk</th>
            <th>Consequences</th>
            <th>Opportunities</th>
            <th>O1</th>
            <th>C1</th>
            <th>RPN1</th>
            <th>Controls</th>
            <th>O2</th>
            <th>C2</th>
            <th>RPN2</th>
            <th>Acceptability</th>
            <th>Action Plan</th>
            <th>Responsibility</th>
            <th>Target Date</th>
        </tr>
    </thead>
    <tbody>
    <#list ramsOutputDetails as row>
        <tr>
            <td>${row.serialNo}</td>
            <td>${row.interestedParties}</td>
            <td>${row.riskIdentified}</td>
            <td>${row.consequences}</td>
            <td>${row.opportunities}</td>
            <td>${row.O1}</td>
            <td>${row.C1}</td>
            <td>${row.rpn1}</td>
            <td>${row.controlsMitigation}</td>
            <td>${row.O2}</td>
            <td>${row.C2}</td>
            <td>${row.rpn2}</td>
            <td>${row.riskAcceptability}</td>
            <td>${row.actionPlan}</td>
            <td>${row.responsibility}</td>
            <td>
                <#if row.targetDate?has_content>
                    ${row.targetDate?string("dd MMM yyyy")}
                </#if>
            </td>
        </tr>
    </#list>
    </tbody>
</table>
</div>
</div>

<div class="card approval-actions">

<h3>Approval Decision</h3>

<input type="hidden" id="workflowStepId" value="${step.workflowStepId}"/>

<label class="label">Comments</label>
<textarea id="comments"
          rows="4"
          placeholder="Enter approval / rejection remarks"></textarea>

<div class="action-buttons">
    <button type="button"
            class="btn approve"
            onclick="performAction('APPROVE')">
        Approve
    </button>

    <button type="button"
            class="btn reject"
            onclick="performAction('REJECT')">
        Reject
    </button>
</div>

</div>

<script>
function performAction(action) {

    const workflowStepId = document.getElementById("workflowStepId").value;
    const comments = document.getElementById("comments").value;

    fetch("<@ofbizUrl>performWorkflowAction</@ofbizUrl>", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: new URLSearchParams({
            workflowStepId: workflowStepId,
            action: action,
            comments: comments
        })
    })
    .then(response => {response.text();
    console.log(response); })
.then(text => {
    console.log(text);
        alert(text);
        if (text.toLowerCase().includes("success")) {
            location.reload();
        }
})
    .catch(err => {
        console.error(err);
        alert("Server error");
    });
}
</script>
