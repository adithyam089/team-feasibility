<style>
/* Main Scroll Container */
.container-table{
    width:100%;
    max-height:500px;
    overflow:auto;
    border:1px solid #ccc;
    margin-top:15px;
}

/* Main Table */
.points-table{
    width:100%;
    border-collapse:collapse;
    font-size:13px;
}

/* Table Cells */
.points-table th,
.points-table td{
    border:1px solid #ccc;
    padding:6px 8px;
    vertical-align:middle;
}

/* Table Header */
.points-table th{
    background:#f4f6f8;
    text-align:left;
    font-weight:600;
}

/* Inputs */
.points-table input,
.points-table textarea,
.points-table select{
    width:100%;
    padding:4px;
    font-size:12px;
    box-sizing:border-box;
}

/* Evaluation Column */
.eval-point{
    min-width:280px;
}

/* Word Wrap */
.eval-point div{
    max-width:260px;
    word-wrap:break-word;
}

/* Number Fields */
input[type="number"]{
    width:60px;
    text-align:center;
}

/* RPN */
.rpn-field{
    width:70px;
    text-align:center;
}

/* Criteria */
.criteria-field{
    width:100px;
    text-align:center;
}

/* Risk Colors */
.risk-low{
    background:#00b050;
    color:#fff;
    font-weight:bold;
    text-align:center;
}

.risk-medium{
    background:#ffff00;
    font-weight:bold;
    text-align:center;
}

.risk-high{
    background:#ff0000;
    color:#fff;
    font-weight:bold;
    text-align:center;
}

/* Rating Tables Wrapper */
.rating-wrapper{
    display:flex;
    gap:40px;
    margin-bottom:20px;
}

/* Rating Tables */
.rating-table{
    border-collapse:collapse;
    font-size:13px;
    min-width:420px;
}

/* Rating Table Cells */
.rating-table th,
.rating-table td{
    border:1px solid #ccc;
    padding:6px 10px;
}

.rating-table th{
    background:#e9ecef;
    font-weight:600;
}

/* Rating Number Column */
.rating-table td:nth-child(2){
    text-align:center;
    width:60px;
    font-weight:bold;
}

/* Update Button */
.points-table button{
    padding:4px 10px;
    font-size:12px;
    cursor:pointer;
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
<th>Range</th>
<th>Rating</th>
<th>Description</th>
</tr>

<tr>
<td>< 100
</td>
<td>Feasibile
</td>
<td>Product Can be Produced as specified with no revisions								
</td>
</tr>

<tr>
<td>100 to 200
</td>
<td>Attention Required
</td>
<td>Management Approval								
</td>
</tr>

<tr>
<td>> 200
</td>
<td>Not Feasible
</td>
<td>Design revision required to produce product within the specified requirements								
</td>
</tr>

</table>

<!-- Consequence Table -->
<table class="rating-table">

<tr>
<th>PRE FEASIBILITY STATUS</th>
<th>${totalRpn}</th>
</tr>

</table>

</div>
<div class="container-table">
<table class="points-table">

<thead>
<tr>
    <th style="display:none">PreFeasibility Id</th>
    <th style="display:none">Point Id</th>
 
    <th class="eval-point">Title</th>
    <th>Details</th>
       <th>Action</th>
</tr>
</thead>

<tbody>

<#if conclusionList?has_content>
<#list conclusionList as point>
<form method="post" action="<@ofbizUrl>updatePreFeasibilityPoint</@ofbizUrl>">

<tr>

<td style="display:none">
<input type="hidden" name="preFeasibilityId" value="${point.preFeasibilityId!}">
</td>

<td style="display:none">
<input type="hidden" name="preFeasibilityConId" value="${point.preFeasibilitypointId!}">
</td>

<td class="eval-point">
<div>${point.AttrHeader!}</div>
</td>

<#if point.AttrHeader?trim == "Training">

<td>
<select name="AttrValue">
<option value=""></option>

<option value="Qc - Testing Training"
<#if point.AttrValue?has_content && point.AttrValue == "Qc - Testing Training">selected</#if>>
Qc - Testing Training
</option>

<option value="Production - Assembly Training"
<#if point.AttrValue?has_content && point.AttrValue == "Production - Assembly Training">selected</#if>>
Production - Assembly Training
</option>

<option value="Product Training"
<#if point.AttrValue?has_content && point.AttrValue == "Product Training">selected</#if>>
Product Training
</option>

<option value="Not Required"
<#if point.AttrValue?has_content && point.AttrValue == "Not Required">selected</#if>>
Not Required
</option>

</select>
</td>


<#elseif point.AttrHeader?trim == "Conclusion">

<td>
<select name="AttrValue">

<option value=""></option>

<option value="Feasible"
<#if point.AttrValue?has_content && point.AttrValue == "Feasible">selected</#if>>
Feasible (RPN < 100)
</option>

<option value="Attention Required"
<#if point.AttrValue?has_content && point.AttrValue == "Attention Required">selected</#if>>
Attention Required (RPN 100 - 200)
</option>

<option value="Not Feasible"
<#if point.AttrValue?has_content && point.AttrValue == "Not Feasible">selected</#if>>
Not Feasible (RPN > 200)
</option>

</select>
</td>


<#else>

<td>
<textarea name="AttrValue">${point.AttrValue!}</textarea>
</td>

</#if>
<td>
<button type="submit">Update</button>
</td>
</tr>
</form>
</#list>
</#if>

</tbody>
</table>
</div>

