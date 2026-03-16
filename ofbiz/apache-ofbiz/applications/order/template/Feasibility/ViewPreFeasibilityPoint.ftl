<style>
.feasibility-container{
    width:100%;
    overflow-x:auto;
}

.feasibility-table{
    width:100%;
    border-collapse:collapse;
    font-size:13px;
}

.feasibility-table th,
.feasibility-table td{
    border:1px solid #d0d0d0;
    padding:6px 8px;
    text-align:center;
}

.feasibility-table th{
    background:#f4f6f8;
    font-weight:600;
}

.feasibility-header-top th{
    background:#e9eef3;
}

.feasibility-table td:nth-child(2){
    text-align:left;
    width:30%;
}

.feasibility-table tr:nth-child(even){
    background:#fafafa;
}

.feasibility-table tr:hover{
    background:#f1f7ff;
}

.sl-column{
    width:60px;
}

.risk-column{
    width:80px;
}

.criteria-column{
    width:90px;
}
</style>


<div class="screenlet">

<div class="screenlet-title-bar">
<div class="h3">Feasibility Check Point & Evaluation</div>
</div>

<div class="screenlet-body feasibility-container">

<table class="feasibility-table">

<tr class="feasibility-header-top">
<th rowspan="2" class="sl-column">Sl No.</th>
<th rowspan="2">Feasibility Check Point & Evaluation</th>
<th rowspan="2">Status</th>
<th colspan="4">Feasibility Risk Factor</th>
<th rowspan="2">Responsibility</th>
<th rowspan="2">Clarification Req</th>
<th rowspan="2">Remarks</th>
</tr>

<tr class="feasibility-header-top">
<th class="risk-column">Occurrence</th>
<th class="risk-column">Consequence</th>
<th class="risk-column">RPN</th>
<th class="criteria-column">Criteria</th>
</tr>

<#assign slNo = 1>

<#if pointsList?has_content>
<#list pointsList as item>

<tr>
<td>${slNo}</td>
<td>${item.evaluationPoint!}</td>
<td>${item.status!}</td>
<td>${item.occurence!}</td>
<td>${item.consequence!}</td>
<td>${item.rpn!}</td>
<td>${item.criteria!}</td>
<td>${item.responsibility!}</td>
<td>${item.clarification!}</td>
<td>${item.remarks!}</td>
</tr>

<#assign slNo = slNo + 1>

</#list>
</#if>

</table>

</div>
</div>