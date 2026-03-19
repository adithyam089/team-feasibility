<style>
.container-table {
    width: 100%;
    overflow-x: auto;
    overflow-y: auto;
    max-height: 500px;
    border: 1px solid #ccc;
}

.points-table {
    border-collapse: collapse;
    width: 2000px;
    font-size: 13px;
}

.points-table th,
.points-table td {
    border: 1px solid #ccc;
    padding: 6px;
    text-align: left;
}

.points-table th {
    background:#f4f6f8;
    position: sticky;
    top: 0;
    z-index: 2;
}

.points-table input,
.points-table textarea {
    width: 100%;
    box-sizing: border-box;
}

/* Wider column */
.eval-point {
    min-width: 350px;
}

/* readonly look */
.readonly-field {
    background: #f7f7f7;
    border: none;
}
.eval-point {
    min-width: 250px;
}
input[type="number"]{
    width: 60px !important;
    text-align: center;
}
.rpn-field{
    width:60px !important;
    text-align:center;
}

.criteria-field{
    width:90px !important;
    text-align:center;
}
.eval-point div{
    max-width: 220px;
    word-wrap: break-word;
    white-space: normal;
}
.risk-low{
background:#00b050;
color:white;
font-weight:bold;
}

.risk-medium{
background:#ffff00;
font-weight:bold;
}

.risk-high{
background:#ff0000;
color:white;
font-weight:bold;
}
.rating-wrapper{
display:flex;
gap:30px;
margin-bottom:15px;
}

.rating-table{
border-collapse:collapse;
font-size:13px;
min-width:420px;
}

.rating-table th,
.rating-table td{
border:1px solid #ccc;
padding:6px 8px;
}

.rating-table th{
background:#f2f2f2;
text-align:left;
}

.rating-table td:nth-child(2){
text-align:center;
width:60px;
font-weight:bold;
}
</style>

<div class="rating-wrapper">

<!-- Occurrence Table -->
<table class="rating-table">
<tr>
<th>Occurrence</th>
<th>Rating</th>
</tr>

<tr>
<td>So far not occurred</td>
<td>1</td>
</tr>

<tr>
<td>In new projects some time possible</td>
<td>2</td>
</tr>

<tr>
<td>In all projects possibility is there</td>
<td>3</td>
</tr>

<tr>
<td>Already multiple times occurred</td>
<td>4</td>
</tr>

<tr>
<td>In all types of projects faced the difficulty</td>
<td>5</td>
</tr>

</table>


<!-- Consequence Table -->
<table class="rating-table">

<tr>
<th>Consequence</th>
<th>Rating</th>
</tr>

<tr>
<td>Nil or no consequence</td>
<td>1</td>
</tr>

<tr>
<td>Tolerable financial consequence</td>
<td>2</td>
</tr>

<tr>
<td>Financial trouble and planning collapse</td>
<td>3</td>
</tr>

<tr>
<td>Operational and competency (feasibility) problems</td>
<td>4</td>
</tr>

<tr>
<td>Organisation image and large scale finance related business problems</td>
<td>5</td>
</tr>

</table>

</div>
<div class="container-table">
<table class="points-table">

<thead>
<tr>
    <th style="display:none">PreFeasibility Id</th>
    <th style="display:none">Point Id</th>
    <th>Update</th>
    <th class="eval-point">Evaluation Point</th>
    <th>Status</th>
    <th>Occurence</th>
    <th>Consequence</th>
    <th>RPN</th>
    <th>Criteria</th>
    <th>Responsibility</th>
    <th>Clarification</th>
    <th>Remarks</th>
    
</tr>
</thead>

<tbody>

<#if pointsList?has_content>
<#list pointsList as point>
<form method="post" action="<@ofbizUrl>updatePreFeasibilityPoint</@ofbizUrl>">

<tr>

<td style="display:none">
<input type="hidden" name="preFeasibilityId" value="${point.preFeasibilityId!}">
</td>

<td style="display:none">
<input type="hidden" name="preFeasibilitypointId" value="${point.preFeasibilitypointId!}">
</td>
<td>
<button type="submit">Update</button>
</td>
<td class="eval-point">
<div>${point.evaluationPoint!}</div>
</td>
<td>
<select name="status">
    <option value="" <#if !(point.status?has_content)>selected</#if>></option>
    <option value="Y" <#if point.status?has_content && point.status == "Y">selected</#if>>Yes</option>
    <option value="N" <#if point.status?has_content && point.status == "N">selected</#if>>No</option>
</select>
</td>

<td>
<select name="occurence" class="occurence">
    <option value=""></option>
    <#list 0..5 as i>
        <option value="${i}" <#if point.occurence?has_content && point.occurence == i?string>selected</#if>>${i}</option>
    </#list>
</select>
</td>

<td>
<select name="consequence" class="consequence">
    <option value=""></option>
    <#list 0..5 as i>
        <option value="${i}" <#if point.consequence?has_content && point.consequence == i?string>selected</#if>>${i}</option>
    </#list>
</select>
</td>

<td>
<input type="text" name="rpn" class="rpn rpn-field" value="${point.rpn!}">
</td>

<td>
<input type="text" name="criteria"  class="criteria criteria-field" value="${point.criteria!}">
</td>

<td>
<input type="text" name="responsibility" value="${point.responsibility!}">
</td>

<td>
<textarea name="clarification">${point.clarification!}</textarea>
</td>

<td>
<textarea name="remarks">${point.remarks!}</textarea>
</td>



</tr>
</form>
</#list>
</#if>

</tbody>
</table>
</div>

<script>

function calculateRow(row){

    let occ = parseInt(row.querySelector(".occurence").value) || 0;
    let cons = parseInt(row.querySelector(".consequence").value) || 0;

    let rpn = occ * cons;

    let rpnField = row.querySelector(".rpn");
    let criteriaField = row.querySelector(".criteria");

    rpnField.value = rpn;

    // remove old colors
    rpnField.classList.remove("risk-low","risk-medium","risk-high");

    let criteria = "";

    if (rpn <= 4) {
        criteria = "Low";
        rpnField.classList.add("risk-low");
    }
    else if (rpn >= 5 && rpn <= 9) {
        criteria = "Medium";
        rpnField.classList.add("risk-medium");
    }
    else if (rpn >= 10) {
        criteria = "High";
        rpnField.classList.add("risk-high");
    }

    criteriaField.value = criteria;
}


document.addEventListener("input", function(e){

    if(e.target.classList.contains("occurence") || 
       e.target.classList.contains("consequence")){

        let row = e.target.closest("tr");
        calculateRow(row);

    }

});


/* Run calculation when page loads */
document.addEventListener("DOMContentLoaded", function(){

    document.querySelectorAll(".points-table tbody tr").forEach(function(row){
        calculateRow(row);
    });

});

</script>