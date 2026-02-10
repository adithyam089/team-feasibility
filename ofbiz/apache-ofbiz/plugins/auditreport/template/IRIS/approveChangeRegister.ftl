<style>
.page-title {
    margin-bottom: 15px;
    font-size: 22px;
    font-weight: 600;
}

.card {
    background: #ffffff;
    border-radius: 8px;
    padding: 15px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.08);
}

.approval-table {
    width: 100%;
    border-collapse: collapse;
}

.approval-table thead {
    background: #f4f6f8;
    position: sticky;
    top: 0;
}

.approval-table th,
.approval-table td {
    padding: 12px 14px;
    text-align: left;
    border-bottom: 1px solid #eaeaea;
    font-size: 14px;
}

.approval-table tr:hover {
    background: #fafafa;
}

/* Badges */
.badge {
    padding: 5px 10px;
    border-radius: 12px;
    font-size: 12px;
    font-weight: 500;
}

.badge-warning {
    background: #fff3cd;
    color: #856404;
}

.badge-info {
    background: #e3f2fd;
    color: #0d47a1;
}

.badge-success {
    background: #e8f5e9;
    color: #1b5e20;
}

/* Buttons */
.btn-review {
    background: #1976d2;
    color: #fff;
    padding: 6px 14px;
    border-radius: 4px;
    text-decoration: none;
    font-size: 13px;
}

.btn-review:hover {
    background: #125aa3;
}

/* Empty state */
.empty-state {
    text-align: center;
    padding: 30px;
    font-size: 15px;
    color: #666;
}

/* Mobile */
@media (max-width: 768px) {
    .approval-table thead {
        display: none;
    }

    .approval-table tr {
        display: block;
        margin-bottom: 15px;
        border: 1px solid #ddd;
        border-radius: 6px;
    }

    .approval-table td {
        display: flex;
        justify-content: space-between;
        padding: 10px;
        border-bottom: none;
    }

    .approval-table td::before {
        content: attr(data-label);
        font-weight: 600;
        color: #555;
    }
}
</style>

<h2 class="page-title">Change Management Approvals</h2>

<div class="card">
<table class="approval-table">
<thead>
<tr>
    <th>Document ID</th>
    <th>Revision</th>
    <th>Current Stage</th>
    <th>Submitted On</th>
    <th>Action</th>
</tr>
</thead>

<tbody>

<#-- ===== LIST FROM GROOVY: approvalTasks ===== -->

<#if approvalTasks?has_content>

<#list approvalTasks as task>

<tr>

<td data-label="Document ID">
    <strong>${task.docId!""}</strong>
</td>

<td data-label="Revision">
    ${task.revision!""}
</td>

<td data-label="Stage">

    <#-- MAP YOUR STATUS -->

    <#if task.statusId == "Send Approval to HOD">
        <span class="badge badge-warning">HOD Review</span>

    <#elseif task.statusId == "APPROVED">
        <span class="badge badge-success">Approved</span>

    <#elseif task.statusId == "REJECTED">
        <span class="badge badge-info">Rejected</span>

    <#else>
        <span class="badge badge-warning">${task.statusId!""}</span>
    </#if>

</td>

<td data-label="Date">
    <#if task.createdStamp??>
        ${task.createdStamp?string("dd MMM yyyy")}
    </#if>
</td>

<td data-label="Action">

<a class="btn-review"
   href="<@ofbizUrl>approveChangeDetail?genId=${task.genId}&docId=${task.docId}</@ofbizUrl>">
   Review
</a>

</td>

</tr>

</#list>

<#else>

<tr>
<td colspan="5" class="empty-state">
    No pending approvals
</td>
</tr>

</#if>

</tbody>
</table>
</div>

