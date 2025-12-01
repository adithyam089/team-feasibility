
<style>
body {
    font-family: "Inter", sans-serif;
    padding: 20px;
    background: #eef2f7;
}

.container {
    max-width: 1300px;
    margin: auto;
    background: #fff;
    padding: 24px;
    border-radius: 16px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
}

h2 {
    background: linear-gradient(90deg, #002f63, #0066cc);
    color: #fff;
    padding: 16px;
    border-radius: 10px;
    font-size: 22px;
}

.section {
    margin-bottom: 24px;
    padding: 16px;
    border: 1px solid #d7d7d7;
    border-radius: 12px;
    background: #fafbff;
}

/* Collapsible card styles */
.card {
border: 1px solid #c7c7c7;
border-radius: 12px;
margin-bottom: 16px;
overflow: hidden;
background: #fafbff;
}

.card-header {
background: #dfe8f3;
padding: 14px 18px;
font-size: 14px;
font-weight: 600;
cursor: pointer;
user-select: none;
border-bottom: 1px solid #c7c7c7;
}

.card-content {
display: none;
padding: 18px;
}

/* Table improvements */
table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 8px;
}

th {
    background: #e8edf5;
    font-weight: 700;
    padding: 12px;
    text-align: left;
}

td {
    background: #fff;
    border: 1px solid #ddd;
    padding: 10px 12px;
    vertical-align: middle;
    border-radius: 8px;
}

td label {
    font-weight: 600;
    display: block;
    margin-bottom: 6px;
}

td input,
td select,
td textarea {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
    background: #fafafa;
    transition: 0.2s;
    box-sizing: border-box;
}

td input:focus,
td select:focus,
td textarea:focus {
    border-color: #0066cc;
    background: #fff;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

.row-flex {
    display: flex;
    gap: 20px;
}

.col {
    flex: 1;
}

.btn {
    background: #0066cc;
    color: #fff;
    padding: 8px 14px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 14px;
}

.btn:hover {
    background: #004a99;
}

.pdf-btn {
    background: #28a745;
    margin-top: 20px;
}

.pdf-btn:hover {
    background: #1e7e34;
}
</style>

<body>
<form id="mrmForm">
<div class="container" id="contentToPrint">

<h2>Management Review Meeting (MRM) Minutes Entry</h2>

<!-- GENERAL TABLE -->
<div class="card">
 <div class="card-header"></div>
    <div class="row-flex">
    <table id="generalTable">
        <thead>
            <tr>
                <th>MRM Reference No.</th>
                <th>MRM Date</th>
                <th>Review Period</th>
                <th>Time</th>
                <th>Venue</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="mrmHeader_mrmRefNo" name="mrmHeader.mrmRefNo" /></td>
                <td><input type="text" id="mrmHeader_mrmDate" name="mrmHeader.mrmDate" /></td>
                <td><input type="text" id="mrmHeader_reviewPeriod" name="mrmHeader.reviewPeriod" /></td>
                <td><input type="text" id="mrmHeader_time" name="mrmHeader.time" /></td>
                <td><input type="text" id="mrmHeader_venue" name="mrmHeader.venue" /></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- CIRCULATED TABLE -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">Circulated To</div>
    <div class="card-content">
    <table id="circulatedTable">
        <thead>
        <tr>
            <th>Name</th>
            <th>Designation</th>
            <th>Signature</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td><input type="text" id="circulated_0_name" name="circulated[0].name" /></td>
            <td>
              <select id="circulated_0_designation" name="circulated[0].designation">
                <option>Director-commercial</option>
                <option>Director-Operations</option>
                <option>Sales-Engineer</option>
                <option>NPD- Engineer</option>
                <option>Material planning </option>
                <option>Managing Director </option>
                <option>Dy.manager- Production </option>
                <option>Quality Incharge </option>
                <option>Purchase</option>
                <option>Maintenance</option>
              </select>
            </td>
            <td><input type="text" id="circulated_0_signature" name="circulated[0].signature" /></td>
        </tr>
        </tbody>
    </table>
    <button class="btn" onclick="addRow('circulatedTable')">+ Add Row</button>
    </div>
</div>

<!-- DISCUSSION TABLE -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)"> 9.3.2 a.The status of actions from previous management reviews</div>
    <div class="card-content">
    <table id="discussionTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th></th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="discussion_0_slNo" name="discussion[0].slNo" value="1" /></td>
                <td><input type="text"  value="Total number of actions pending" /></td>
                <td><input type="text" id="discussion_0_totalPendingNo" name="discussion[0].totalPendingNo" /></td>
                <td><input type="text" id="discussion_0_actions" name="discussion[0].actions" /></td>
                <td><input type="text" id="discussion_0_responsibility" name="discussion[0].responsibility" /></td>
                <td><input type="text" id="discussion_0_target" name="discussion[0].target" /></td>
                <td>
                    <select id="discussion_0_status" name="discussion[0].status">
                        <option>Open</option>
                        <option>Closed</option>
                        <option>In Progress</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><input type="text" id="discussion_1_slNo" name="discussion[1].slNo" value="2" /></td>
                <td><input type="text" id="discussion_1_points" name="discussion[1].points" value="No. of Decided Actions Completed" /></td>
                <td><input type="text" id="discussion_1_completedActionsNo" name="discussion[1].completedActionsNo" /></td>
                <td><input type="text" id="discussion_1_actions" name="discussion[1].actions" /></td>
                <td><input type="text" id="discussion_1_responsibility" name="discussion[1].responsibility" /></td>
                <td><input type="text" id="discussion_1_target" name="discussion[1].target" /></td>
                <td>
                    <select id="discussion_1_status" name="discussion[1].status">
                        <option>Open</option>
                        <option>Closed</option>
                        <option>In Progress</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><input type="text" id="discussion_2_slNo" name="discussion[2].slNo" value="3" /></td>
                <td><input type="text" id="discussion_2_points" name="discussion[2].points" value="No. of Decided Actions still Pending" /></td>
                <td><input type="text" id="discussion_2_stillPendingNo" name="discussion[2].stillPendingNo" /></td>
                <td><input type="text" id="discussion_2_actions" name="discussion[2].actions" /></td>
                <td><input type="text" id="discussion_2_responsibility" name="discussion[2].responsibility" /></td>
                <td><input type="text" id="discussion_2_target" name="discussion[2].target" /></td>
                <td>
                    <select id="discussion_2_status" name="discussion[2].status">
                        <option>Open</option>
                        <option>Closed</option>
                        <option>In Progress</option>
                    </select>
                </td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- EXTERNAL & INTERNAL ISSUES -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2 b.Changes in external and internal issues that are relevant to the Quality Management System</div>
    <div class="card-content">
    <table id="extIssTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="extIss_0_slNo" name="extIss[0].slNo" value="1" /></td>
                <td><input type="text" id="extIss_0_points" name="extIss[0].points" value="Changes in external and internal issues relevant to QMS are reviewed" /></td>
                <td><input type="text" id="extIss_0_actions" name="extIss[0].actions" /></td>
                <td><input type="text" id="extIss_0_responsibility" name="extIss[0].responsibility" /></td>
                <td><input type="text" id="extIss_0_target" name="extIss[0].target" /></td>
                <td>
                    <select id="extIss_0_status" name="extIss[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select>
                </td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- REVIEW TABLE -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2 b. Review of Changes during last 6 Months   that could affect QMS</div>
    <div class="card-content">
    <table id="reviewTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="review_0_slNo" name="review[0].slNo" value="1" /></td>
                <td><input type="text" id="review_0_points" name="review[0].points" value="Quality policy & objectives reviewed" /></td>
                <td><input type="text" id="review_0_actions" name="review[0].actions" /></td>
                <td><input type="text" id="review_0_responsibility" name="review[0].responsibility" /></td>
                <td><input type="text" id="review_0_target" name="review[0].target" /></td>
                <td><select id="review_0_status" name="review[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="review_1_slNo" name="review[1].slNo" value="2" /></td>
                <td><input type="text" id="review_1_points" name="review[1].points" value="Organization chart reviewed" /></td>
                <td><input type="text" id="review_1_actions" name="review[1].actions" /></td>
                <td><input type="text" id="review_1_responsibility" name="review[1].responsibility" /></td>
                <td><input type="text" id="review_1_target" name="review[1].target" /></td>
                <td><select id="review_1_status" name="review[1].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="review_2_slNo" name="review[2].slNo" value="3" /></td>
                <td><input type="text" id="review_2_points" name="review[2].points" value="Documents reviewed as per quality manual & procedures" /></td>
                <td><input type="text" id="review_2_actions" name="review[2].actions" /></td>
                <td><input type="text" id="review_2_responsibility" name="review[2].responsibility" /></td>
                <td><input type="text" id="review_2_target" name="review[2].target" /></td>
                <td><select id="review_2_status" name="review[2].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="review_3_slNo" name="review[3].slNo" value="4" /></td>
                <td>
                    <input type="hidden" id="review_3_points" name="review[3].points" value="Changes in IA & MRM frequency" />
                    IA Months: <input type="text" id="review_3_iaMonth1" name="review[3].iaMonth1" style="width:80px"> and <input type="text" id="review_3_iaMonth2" name="review[3].iaMonth2" style="width:80px"><br><br>
                    MRM Months: <input type="text" id="review_3_mrmMonth1" name="review[3].mrmMonth1" style="width:80px"> and <input type="text" id="review_3_mrmMonth2" name="review[3].mrmMonth2" style="width:80px">
                </td>
                <td><input type="text" id="review_3_actions" name="review[3].actions" /></td>
                <td><input type="text" id="review_3_responsibility" name="review[3].responsibility" /></td>
                <td><input type="text" id="review_3_target" name="review[3].target" /></td>
                <td><select id="review_3_status" name="review[3].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- QMS TABLE -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2  C. Information on the performance and effectiveness of the QMS, including trends in - KPI</div>
    <div class="card-content">
<#assign months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"] />
<#assign sm = (selectedMonth?number)! (parameters.selectedMonth?number)! 1 />
<#if (sm < 1) || (sm > 12)>
  <#assign sm = 1>
</#if>
<#assign sy = (startYear?number) ! 2025 />
<#-- above line for safe fallback; you can replace with real year if needed -->
<#assign scheduleVsDelivery = scheduleVsDelivery![]>
<#assign salesTurnover = salesTurnover![]>
<#assign productionPlanVsActual = productionPlanVsActual![]>
<#assign inhouseRejection = inhouseRejection![]>
<#assign inhouseRework = inhouseRework![]>
<#assign customerComplaints = customerComplaints![]>

<#-- helper to get month index in safe way -->
<#function monthIndex offset>
  <#-- offset: 0..11 -> compute month name index -->
  <#return ((sm - 1 + offset) % 12 + 12) % 12>
</#function>

<#-- helper to format BigDecimal -->
<#function fmt v>
  <#if v?is_number>
    <#return (v?string("0.00"))>
  <#else>
    <#return v!"" >
  </#if>
</#function>

<#-- helper for trend color/arrow -->
<#function trendHtml t>
  <#if t == "Positive">
    <#return "<span style='color:green;font-weight:bold;'> Positive</span>">
  <#elseif t == "Negative">
    <#return "<span style='color:red;font-weight:bold;'> Negative</span>">
  <#else>
    <#return "<span style='color:orange;font-weight:bold;'> Neutral</span>">
  </#if>
</#function>

<!-- Schedule vs Delivery -->
<table id="otdTable">
  <thead>
    <tr>
      <th colspan="12">Schedule vs Delivery (%)</th>
      <th>Target</th>
      <th>Trend</th>
    </tr>
    <tr>
      <#list 0..11 as i>
        <th>${months[(sm + i) % 12]}</th>
      </#list>
      <th>90%</th>
      <th>${(scheduleTrend?string)!""}</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <#if scheduleVsDelivery??>
        <#assign i = 0>
        <#list scheduleVsDelivery as v>
          <#-- color code by value -->
          <#assign pct = (v?number)!0>
          <#if (pct >= 90)>
            <td>
            <input style="background:#d4ffd4; text-align:center;" id="scheduleVsDelivery[${i}]" 
               name="scheduleVsDelivery[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          <#elseif (pct >= 70)>
            <td>
            <input style="background:#fff7c2; text-align:center;" id="scheduleVsDelivery[${i}]" 
               name="scheduleVsDelivery[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          <#else>
            <td>
            <input style="background:#ffd6d6; text-align:center;" id="scheduleVsDelivery[${i}]" 
               name="scheduleVsDelivery[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          </#if>
          <#assign i = i + 1>
        </#list>
      <#else>
        <#list 0..11 as i>
          <td style="text-align:center;">0%</td>
        </#list>
      </#if>
      <td style="text-align:center;">90%</td>
      <td style="text-align:center;">${trendHtml(scheduleTrend)!""}</td>
    </tr>
  </tbody>
</table>

<!-- Sales Turnover -->
<table id="salesTable">
  <thead>
    <tr>
      <th colspan="12">Sales Turnover</th>
      <th>Target</th>
      <th>Trend</th>
    </tr>
    <tr>
      <#list 0..11 as i>
        <th>${months[(sm + i) % 12]}</th>
      </#list>
      <th>1 Cr</th>
      <th>${salesTrend!""}</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <#if salesTurnover??>
        <#assign i = 0>
        <#list salesTurnover as s>
          <#-- color code by value -->
          <#assign pct = (s?number)!0>
          <#if (pct >= 10000000)>
            <td>
            <input style="background:#d4ffd4; text-align:center;" id="salesTurnover[${i}]" 
               name="salesTurnover[${i}]" 
               value="${fmt(pct)!""}" />
            </td>
          <#else>
            <td>
            <input style="background:#ffd6d6; text-align:center;" id="salesTurnover[${i}]" 
               name="salesTurnover[${i}]" 
               value="${fmt(pct)!""}" />
            </td>
          </#if>
          <#assign i = i + 1>
        </#list>
      <#else>
        <#list 0..11 as i>
          <td style="text-align:center;">0%</td>
        </#list>
      </#if>
      <td></td>
      <td style="text-align:center;">${trendHtml(salesTrend)!""}</td>
    </tr>
  </tbody>
</table>

<!-- Sales Invoice -->
<table id="invoiceTable">
  <thead>
    <tr>
      <th colspan="12">Sales Invoice Received</th>
    </tr>
    <tr>
      <#list 0..11 as i>
        <th>${months[(sm + i) % 12]}</th>
      </#list>
    </tr>
  </thead>
  <tbody>
    <tr>
      <#if paidSalesTurnover??>
        <#assign i = 0>
        <#list paidSalesTurnover as s>
          <#-- color code by value -->
          <#assign pct = (s?number)!0>
          <#if (pct >= 10000000)>
            <td>
            <input style="background:#d4ffd4; text-align:center;" id="paidSalesTurnover[${i}]" 
               name="paidSalesTurnover[${i}]" 
               value="${fmt(pct)!""}" />
            </td>
          <#else>
            <td>
            <input style="background:#ffd6d6; text-align:center;" id="paidSalesTurnover[${i}]" 
               name="paidSalesTurnover[${i}]" 
               value="${fmt(pct)!""}" />
            </td>
          </#if>
          <#assign i = i + 1>
        </#list>
      <#else>
        <#list 0..11 as i>
          <td style="text-align:center;">0%</td>
        </#list>
      </#if>
    </tr>
  </tbody>
</table>

<!-- Production Plan vs Actual -->
<table id="prodTable">
  <thead>
    <tr>
      <th colspan="12">Production Plan vs Actual (%)</th>
      <th>Target</th>
      <th>Trend</th>
    </tr>
    <tr>
      <#list 0..11 as i>
        <th>${months[(sm + i) % 12]}</th>
      </#list>
      <th>-</th>
      <th>${productionTrend!""}</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <#if productionPlanVsActual??>
        <#assign i = 0>
        <#list productionPlanVsActual as p>
          <#-- color code by value -->
          <#assign pct = (p?number)!0>
          <#if (pct >= 90)>
            <td>
            <input style="background:#d4ffd4; text-align:center;" id="productionPlanVsActual[${i}]" 
               name="productionPlanVsActual[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          <#else>
            <td>
            <input style="background:#ffd6d6; text-align:center;" id="productionPlanVsActual[${i}]" 
               name="productionPlanVsActual[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          </#if>
          <#assign i = i + 1>
        </#list>
      <#else>
        <#list 0..11 as i>
          <td style="text-align:center;">0%</td>
        </#list>
      </#if>
      <td></td>
      <td style="text-align:center;">${trendHtml(productionTrend)!""}</td>
    </tr>
  </tbody>
</table>
    <table id="procValTable">
        <thead>
            <tr>
                <th colspan="12">Process validation Plan Vs Actual</th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="processValidation[${i}]" name="processValidation[${i}]"/></td>
            </#list>
            <td><input id="processValidationTarget" name="processValidationTarget" /></td>
            <td><input id="processValidationTrend" name="processValidationTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="prevMainTable">
        <thead>
            <tr>
                <th colspan="12">Preventive maintenance Plan vs. Actual </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="preventiveMaintenance[${i}]" name="preventiveMaintenance[${i}]"/></td>
            </#list>
            <td><input id="preventiveMaintenanceTarget" name="preventiveMaintenanceTarget" /></td>
            <td><input id="preventiveMaintenanceTrend" name="preventiveMaintenanceTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="breakdownTable">
        <thead>
            <tr>
                <th colspan="12">Breakdown hours </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="breakdownHours[${i}]" name="breakdownHours[${i}]"/></td>
            </#list>
            <td><input id="breakdownHoursTarget" name="breakdownHoursTarget" /></td>
            <td><input id="breakdownHoursTrend" name="breakdownHoursTrend" /></td>
        </tr>
        </tbody>
    </table>
<!-- In-house Rejection -->
<table id="rejectionTable">
  <thead>
    <tr>
      <th colspan="12">In-house Rejection (qty)</th>
      <th>Target</th>
      <th>Trend</th>
    </tr>
    <tr>
      <#list 0..11 as i>
        <th>${months[(sm + i) % 12]}</th>
      </#list>
      <th>-</th>
      <th>${rejectionTrend!""}</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <#if inhouseRejection??>
        <#assign i = 0>
        <#list inhouseRejection as  r>
          <#-- color code by value -->
          <#assign pct = ( r?number)!0>
          <#if (pct >= 90)>
            <td>
            <input style="background:#d4ffd4; text-align:center;" id="inhouseRejection[${i}]" 
               name="inhouseRejection[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          <#else>
            <td>
            <input style="background:#ffd6d6; text-align:center;" id="inhouseRejection[${i}]" 
               name="inhouseRejection[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          </#if>
          <#assign i = i + 1>
        </#list>
      <#else>
        <#list 0..11 as i>
          <td style="text-align:center;">0%</td>
        </#list>
      </#if>    
      <td></td>
      <td style="text-align:center;">${trendHtml(rejectionTrend)!""}</td>
    </tr>
  </tbody>
</table>

<!-- In-house Rework -->
<table id="reworkTable">
  <thead>
    <tr>
      <th colspan="12">In-house Rework (qty)</th>
      <th>Target</th>
      <th>Trend</th>
    </tr>
    <tr>
      <#list 0..11 as i>
        <th>${months[(sm + i) % 12]}</th>
      </#list>
      <th>-</th>
      <th>${reworkTrend!""}</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <#if inhouseRework??>
        <#assign i = 0>
        <#list inhouseRework as rw>
          <#-- color code by value -->
          <#assign pct = (rw?number)!0>
          <#if (pct >= 90)>
            <td>
            <input style="background:#d4ffd4; text-align:center;" id="inhouseRework[${i}]" 
               name="inhouseRework[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          <#else>
            <td>
            <input style="background:#ffd6d6; text-align:center;" id="inhouseRework[${i}]" 
               name="inhouseRework[${i}]" 
               value="${fmt(pct)!""}%" />
            </td>
          </#if>
          <#assign i = i + 1>
        </#list>
      <#else>
        <#list 0..11 as i>
          <td style="text-align:center;">0%</td>
        </#list>
      </#if>    
      <td></td>
      <td style="text-align:center;">${trendHtml(reworkTrend)!""}</td>
    </tr>
  </tbody>
</table>
    <table id="processAuditTable">
        <thead>
            <tr>
                <th colspan="12">Process Audit plan Vs Actual </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="processAudit[${i}]" name="processAudit[${i}]"/></td>
            </#list>
            <td><input id="processAuditTarget" name="processAuditTarget" /></td>
            <td><input id="processAuditTrend" name="processAuditTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="prodAuditTable">
        <thead>
            <tr>
                <th colspan="12">Product Audit Plan vs Actual </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="productAudit[${i}]" name="productAudit[${i}]"/></td>
            </#list>
            <td><input id="productAuditTarget" name="productAuditTarget" /></td>
            <td><input id="productAuditTrend" name="productAuditTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="calibrationTable">
        <thead>
            <tr>
                <th colspan="12">Calibration Plan Vs Actual </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="calibration[${i}]" name="calibration[${i}]"/></td>
            </#list>
            <td><input id="calibrationTarget" name="calibrationTarget" /></td>
            <td><input id="calibrationTrend" name="calibrationTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="custComplaintTable">
        <thead>
            <tr>
                <th colspan="12">Customer complaints </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#if customerComplaints??>
                <#list customerComplaints as c>
                    <td style="
                        text-align:center;
                        <#if c == 0>
                            background:#f2f2f2;
                        <#elseif c <= 2>
                            background:#d4edda; /* green */
                        <#elseif c <= 5>
                            background:#fff3cd; /* yellow */
                        <#else>
                            background:#f8d7da; /* red */
                        </#if>
                    ">
                        ${c}
                    </td>
                </#list>
            <#else>
                <#list 0..11 as i>
                    <td style="text-align:center;">0</td>
                </#list>
            </#if>
            <td>0</td>
            <td>${complaintsTrend}</td>
        </tr>
        </tbody>
    </table>
    <table id="stockTable">
        <thead>
            <tr>
                <th colspan="12">Physical stock vs book stock </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="stock[${i}]" name="stock[${i}]"/></td>
            </#list>
            <td><input id="stockTarget" name="stockTarget" /></td>
            <td><input id="stockTrend" name="stockTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="npdTable">
        <thead>
            <tr>
                <th colspan="12">NPD Plan vs Actual </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="npd[${i}]" name="npd[${i}]"/></td>
            </#list>
            <td><input id="npdTarget" name="npdTarget" /></td>
            <td><input id="npdTrend" name="npdTrend" /></td>
        </tr>
        </tbody>
    </table>
    <table id="conImpTable">
        <thead>
            <tr>
                <th colspan="12">No of continual improvement projects </th>
            <th rowspan="2">Target</th>
            <th rowspan="2">Trend</th>
        </tr>
        <tr>
            <#list 0..11 as i>
                <th>${months[(sm + i) % 12]}</th>
            </#list>
        </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="conImp[${i}]" name="conImp[${i}]"/></td>
            </#list>
            <td><input id="conImpTarget" name="conImpTarget" /></td>
            <td><input id="conImpTrend" name="conImpTrend" /></td>
        </tr>
        </tbody>
    </table>

    </div>
</div>

<!-- PREVENTIVE ACTION TABLE -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2 -c. 4. Nonconformities  Corrective/Preventive Actions results and follow-up </div>
    <div class="card-content">
    <table id="prevActTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="prevAct_0_slNo" name="prevAct[0].slNo" value="1" /></td>
                <td><input type="text" id="prevAct_0_points" name="prevAct[0].points" value="Customer complaints – No pending corrective actions" /></td>
                <td><input type="text" id="prevAct_0_actions" name="prevAct[0].actions" /></td>
                <td><input type="text" id="prevAct_0_responsibility" name="prevAct[0].responsibility" /></td>
                <td><input type="text" id="prevAct_0_target" name="prevAct[0].target" /></td>
                <td><select id="prevAct_0_status" name="prevAct[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="prevAct_1_slNo" name="prevAct[1].slNo" value="2" /></td>
                <td><input type="text" id="prevAct_1_points" name="prevAct[1].points" value="In-house problems – No pending actions" /></td>
                <td><input type="text" id="prevAct_1_actions" name="prevAct[1].actions" /></td>
                <td><input type="text" id="prevAct_1_responsibility" name="prevAct[1].responsibility" /></td>
                <td><input type="text" id="prevAct_1_target" name="prevAct[1].target" /></td>
                <td><select id="prevAct_1_status" name="prevAct[1].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="prevAct_2_slNo" name="prevAct[2].slNo" value="3" /></td>
                <td><input type="text" id="prevAct_2_points" name="prevAct[2].points" value="Supplier problems – No pending actions" /></td>
                <td><input type="text" id="prevAct_2_actions" name="prevAct[2].actions" /></td>
                <td><input type="text" id="prevAct_2_responsibility" name="prevAct[2].responsibility" /></td>
                <td><input type="text" id="prevAct_2_target" name="prevAct[2].target" /></td>
                <td><select id="prevAct_2_status" name="prevAct[2].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="prevAct_3_slNo" name="prevAct[3].slNo" value="4" /></td>
                <td><input type="text" id="prevAct_3_points" name="prevAct[3].points" value="Internal audit actions are closed" /></td>
                <td><input type="text" id="prevAct_3_actions" name="prevAct[3].actions" /></td>
                <td><input type="text" id="prevAct_3_responsibility" name="prevAct[3].responsibility" /></td>
                <td><input type="text" id="prevAct_3_target" name="prevAct[3].target" /></td>
                <td><select id="prevAct_3_status" name="prevAct[3].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
            <tr>
                <td><input type="text" id="prevAct_4_slNo" name="prevAct[4].slNo" value="5" /></td>
                <td><input type="text" id="prevAct_4_points" name="prevAct[4].points" value="Previous MRM meeting actions – No pending" /></td>
                <td><input type="text" id="prevAct_4_actions" name="prevAct[4].actions" /></td>
                <td><input type="text" id="prevAct_4_responsibility" name="prevAct[4].responsibility" /></td>
                <td><input type="text" id="prevAct_4_target" name="prevAct[4].target" /></td>
                <td><select id="prevAct_4_status" name="prevAct[4].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- NC TABLE -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">Non-Conformances</div>
    <div class="card-content">
    <table id="ncTable">
        <thead>
            <tr>
                <th>NC No</th>
                <th>Non Conformance Details</th>
                <th>Corrective Action</th>
                <th>Status</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="nc_0_ncNo" name="nc[0].ncNo" /></td>
                <td><textarea id="nc_0_details" name="nc[0].details"></textarea></td>
                <td><textarea id="nc_0_corrective" name="nc[0].corrective"></textarea></td>
                <td><input type="text" id="nc_0_status" name="nc[0].status" /></td>
                <td><input type="text" id="nc_0_responsibility" name="nc[0].responsibility" /></td>
                <td><input type="text" id="nc_0_target" name="nc[0].target" /></td>
                <td><input type="text" id="nc_0_fieldStatus" name="nc[0].fieldStatus" /></td>
            </tr>
        </tbody>
    </table>
    <button class="btn" onclick="addRow('ncTable')">+ Add Row</button>
    </div>
</div>

<!-- CUSTOMER & SUPPLIER AUDIT -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">   Review of Customer Audit/Visits Results</div>
    <div class="card-content">
    <table id="auditTable">
        <thead>
            <tr>
                <th>Customer/Supplier</th>
                <th>Audit Date</th>
                <th>NC Raised</th>
                <th>NC Closed</th>
                <th>NC Pending</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="audit_0_party" name="audit[0].party" /></td>
                <td><input type="text" id="audit_0_date" name="audit[0].date" /></td>
                <td><input type="text" id="audit_0_ncRaised" name="audit[0].ncRaised" /></td>
                <td><input type="text" id="audit_0_ncClosed" name="audit[0].ncClosed" /></td>
                <td><input type="text" id="audit_0_ncPending" name="audit[0].ncPending" /></td>
                <td><input type="text" id="audit_0_responsibility" name="audit[0].responsibility" /></td>
                <td><input type="text" id="audit_0_target" name="audit[0].target" /></td>
                <td><input type="text" id="audit_0_status" name="audit[0].status" /></td>
            </tr>
        </tbody>
    </table>
    <button class="btn" onclick="addRow('auditTable')">+ Add Row</button>
    </div>
</div>

<div class="card">
  <div class="card-header" onclick="toggleCard(this)">  9.3.2 c. 7.the performance of  external providers </div>
    <div class="card-content">
    <table id="supPerTable">
        <thead>
            <tr>
                <th>Supplier Performance  Rating </th>
                <th>Target</th>
                <th>Trend</th>
            </tr>
        </thead>
        <tbody>
        <tr>
            <#list 0..11 as i>
                <td><input id="supplierPerformance[${i}]" name="supplierPerformance[${i}]"/></td>
            </#list>
            <td><input id="supplierPerformanceTarget" name="supplierPerformanceTarget" /></td>
            <td><input id="supplierPerformanceTrend" name="supplierPerformanceTrend" /></td>
        </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- ADEQUACY OF RESOURCES -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2 d.The Adequacy of Resources</div>
    <div class="card-content">
    <table id="resrTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="resr_0_slNo" name="resr[0].slNo" value="1" /></td>
                <td><input type="text" id="resr_0_points" name="resr[0].points" value="Personnel reviewed and adequate. Work environment good." /></td>
                <td><input type="text" id="resr_0_actions" name="resr[0].actions" /></td>
                <td><input type="text" id="resr_0_responsibility" name="resr[0].responsibility" /></td>
                <td><input type="text" id="resr_0_target" name="resr[0].target" /></td>
                <td><select id="resr_0_status" name="resr[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- RISK & OPPORTUNITIES -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2 e. Effectiveness of Actions Taken to Address Risks & Opportunities</div>
    <div class="card-content">
    <table id="addrRiskTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="addrRisk_0_slNo" name="addrRisk[0].slNo" value="1" /></td>
                <td><input type="text" id="addrRisk_0_points" name="addrRisk[0].points" value="Risk assessment registers reviewed. COVID-19 risks addressed." /></td>
                <td><input type="text" id="addrRisk_0_actions" name="addrRisk[0].actions" /></td>
                <td><input type="text" id="addrRisk_0_responsibility" name="addrRisk[0].responsibility" /></td>
                <td><input type="text" id="addrRisk_0_target" name="addrRisk[0].target" /></td>
                <td><select id="addrRisk_0_status" name="addrRisk[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- WARRANTY -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">Review of Warranty Performance Status</div>
    <div class="card-content">
    <table id="warrTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="warr_0_slNo" name="warr[0].slNo" value="1" /></td>
                <td><input type="text" id="warr_0_points" name="warr[0].points" value="Warranty performance reviewed" /></td>
                <td><input type="text" id="warr_0_actions" name="warr[0].actions" /></td>
                <td><input type="text" id="warr_0_responsibility" name="warr[0].responsibility" /></td>
                <td><input type="text" id="warr_0_target" name="warr[0].target" /></td>
                <td><select id="warr_0_status" name="warr[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- OPPORTUNITIES -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">9.3.2 f.Opportunities for Improvement</div>
    <div class="card-content">
    <table id="opprImpTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="opprImp_0_slNo" name="opprImp[0].slNo" value="1" /></td>
                <td><input type="text" id="opprImp_0_points" name="opprImp[0].points" value="Top management continuously monitors AS 9100 implementation." /></td>
                <td><input type="text" id="opprImp_0_actions" name="opprImp[0].actions" /></td>
                <td><input type="text" id="opprImp_0_responsibility" name="opprImp[0].responsibility" /></td>
                <td><input type="text" id="opprImp_0_target" name="opprImp[0].target" /></td>
                <td><select id="opprImp_0_status" name="opprImp[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

<!-- NEXT MRM PLAN -->
<div class="card">
  <div class="card-header" onclick="toggleCard(this)">Next MRM Plan</div>
    <div class="card-content">
    <table id="nxtMrmTable">
        <thead>
            <tr>
                <th>Sl.No</th>
                <th>Points / Issues Discussed</th>
                <th>Actions / Decisions</th>
                <th>Responsibility</th>
                <th>Target</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><input type="text" id="nxtMrm_0_slNo" name="nxtMrm[0].slNo" value="1" /></td>
                <td><input type="text" id="nxtMrm_0_points" name="nxtMrm[0].points" value="Next MRM Plan" /></td>
                <td><input type="text" id="nxtMrm_0_actions" name="nxtMrm[0].actions" /></td>
                <td><input type="text" id="nxtMrm_0_responsibility" name="nxtMrm[0].responsibility" /></td>
                <td><input type="text" id="nxtMrm_0_target" name="nxtMrm[0].target" /></td>
                <td><select id="nxtMrm_0_status" name="nxtMrm[0].status"><option>Open</option><option>Closed</option><option>In Progress</option></select></td>
            </tr>
        </tbody>
    </table>
    </div>
</div>

</div>

<button id="SaveBtn" type="button" onclick="saveMRM()">Save</button>

</form>
</body>

<script>

function toggleCard(header) {
  let content = header.nextElementSibling;
  content.style.display = content.style.display === "block" ? "none" : "block";
}

/* improved addRow: clone then reindex all name attributes for that table's tbody */
function addRow(tableId) {
    event.preventDefault();
    const tbody = document.getElementById(tableId).getElementsByTagName('tbody')[0];
    const newRow = tbody.rows[0].cloneNode(true);

    // clear values in cloned row
    newRow.querySelectorAll('input, textarea, select').forEach(el => el.value = '');

    tbody.appendChild(newRow);

    // reindex names and ids for every row in this tbody
    Array.from(tbody.rows).forEach((row, rowIndex) => {
        row.querySelectorAll('input, textarea, select').forEach(el => {
            // original name pattern examples:
            // circulated[0].name  => circulated[0].name
            // review[3].iaMonth1  => review[3].iaMonth1
            const name = el.getAttribute('name');
            if (name) {
                // replace section[index] with new index
                const updatedName = name.replace(/([a-zA-Z0-9_]+)\[\d+\]\.(.+)/, function(_, section, field) {
                    return section + '[' + rowIndex + '].' + field;
                });
                el.setAttribute('name', updatedName);

                // update id: use underscores: section_index_field
                const id = updatedName.replace(/\./g, '_').replace(/\[/g, '_').replace(/\]/g, '');
                el.setAttribute('id', id);
            }
        });

        // also handle hidden inputs or other attributes if present
    });
}

function downloadPDF() {
    const element = document.getElementById('contentToPrint');
    html2pdf().from(element).set({
        margin: 10,
        filename: 'MRM_Minutes.pdf',
        html2canvas: { scale: 2 },
        jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
    }).save();
}

function saveMRM() {

    let formData = {};

    // 1) Collect all "header" fields using your IDs
    document.querySelectorAll("#mrmForm [id]").forEach(el => {
        if (!el.id.includes("[")) {  // Not a table row field
            formData[el.id] = el.value;
        }
    });

    // 2) Collect table row fields (array-style)
    document.querySelectorAll("#mrmForm input[id*='[']").forEach(el => {
        formData[el.id] = el.value;
    });

    console.log("formdata"+formData);

    const payload = JSON.stringify({ mrmData : formData });
    //document.getElementById("loadingOverlay").style.display = "flex";
console.log("formdata"+payload);
      // Prepare the XHR request
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/AuditReport/control/createMRMData", true);
      xhr.setRequestHeader("Content-Type", "application/json");
      setTimeout
      xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
           //document.getElementById("loadingOverlay").style.display = "none";
           document.getElementById("SaveBtn").style.display="none";
           //document.getElementById("addRowBtn").style.display="none";
          if (xhr.status === 200) {
           
            console.log("Success:", xhr.responseText);
            alert("Data Stored successfully.");
          } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
            document.getElementById("SaveBtn").style.display="block";
          }
        }
      };
  
      // Send the request
      xhr.send(payload);

}
</script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.9.2/html2pdf.bundle.min.js"></script>
