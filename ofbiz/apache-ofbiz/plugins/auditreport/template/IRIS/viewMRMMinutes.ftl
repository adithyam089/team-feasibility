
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
  <input type="hidden" name="mrmId" value="${mrmHeader.mrmId!}"/>

  <h2>Management Review Meeting (MRM)</h2>

  <div class="card">
    <div class="card-header">General Info</div>
    <table>
      <thead>
        <tr><th>MRM Ref No</th><th>MRM Date</th><th>Review Period</th><th>Time</th><th>Venue</th></tr>
      </thead>
      <tbody>
        <tr>
          <td><input type="text" name="mrmHeader.mrmRefNo" value="${mrmHeader.mrmRefNo!}"/></td>
          <td><input type="text" name="mrmHeader.mrmDate" value="${(mrmHeader.mrmDate?string('yyyy-MM-dd'))!}"/></td>
          <td><input type="text" name="mrmHeader.reviewPeriod" value="${mrmHeader.reviewPeriod!}"/></td>
          <td><input type="text" name="mrmHeader.time" value="${mrmHeader.time!}"/></td>
          <td><input type="text" name="mrmHeader.venue" value="${mrmHeader.venue!}"/></td>
        </tr>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">Circulated To</div>
    <table>
      <thead><tr><th>Name</th><th>Designation</th><th>Signature</th></tr></thead>
      <tbody>
        <#if circulatedList?? && circulatedList?size gt 0>
          <#list circulatedList as c>
            <tr>
              <td><input type="text" name="circulated[${c_index}].name" value="${c.name!}"/></td>
              <td>
                <select name="circulated[${c_index}].designation">
                  <option ${(c.designation=="Director-commercial")?then("selected","")}>Director-commercial</option>
                  <option ${(c.designation=="Director-Operations")?then("selected","")}>Director-Operations</option>
                  <option ${(c.designation=="Sales-Engineer")?then("selected","")}>Sales-Engineer</option>
                  <option ${(c.designation=="NPD- Engineer")?then("selected","")}>NPD- Engineer</option>
                  <option ${(c.designation=="Material planning ")?then("selected","")}>Material planning</option>
                  <option ${(c.designation=="Managing Director ")?then("selected","")}>Managing Director</option>
                  <option ${(c.designation=="Dy.manager- Production ")?then("selected","")}>Dy.manager- Production</option>
                  <option ${(c.designation=="Quality Incharge ")?then("selected","")}>Quality Incharge</option>
                  <option ${(c.designation=="Purchase")?then("selected","")}>Purchase</option>
                  <option ${(c.designation=="Maintenance")?then("selected","")}>Maintenance</option>
                </select>
              </td>
              <td><input type="text" name="circulated[${c_index}].signature" value="${c.signature!}"/></td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="3" style="text-align:center;color:gray">No circulated records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">Status of Actions from Previous MRM (Discussion)</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points / Issues Discussed</th><th>Total Pending No</th><th>Actions / Decisions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if discussionList?? && discussionList?size gt 0>
          <#list discussionList as d>
            <tr>
              <td><input type="text" name="discussion[${d_index}].slNo" value="${d.slNo!}"/></td>
              <td><input type="text" name="discussion[${d_index}].points" value="${d.points!}"/></td>
              <td><input type="text" name="discussion[${d_index}].totalPendingNo" value="${d.totalPendingNo!}"/></td>
              <td><input type="text" name="discussion[${d_index}].actions" value="${d.actions!}"/></td>
              <td><input type="text" name="discussion[${d_index}].responsibility" value="${d.responsibility!}"/></td>
              <td><input type="text" name="discussion[${d_index}].target" value="${d.target!}"/></td>
              <td>
                <select name="discussion[${d_index}].status">
                  <option ${(d.status=="Open")?then("selected","")}>Open</option>
                  <option ${(d.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(d.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="7" style="text-align:center;color:gray">No discussion records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">External & Internal Issues</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points / Issues Discussed</th><th>Actions / Decisions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if externalIssuesList?? && externalIssuesList?size gt 0>
          <#list externalIssuesList as e>
            <tr>
              <td><input type="text" name="extIss[${e_index}].slNo" value="${e.slNo!}"/></td>
              <td><input type="text" name="extIss[${e_index}].points" value="${e.points!}"/></td>
              <td><input type="text" name="extIss[${e_index}].actions" value="${e.actions!}"/></td>
              <td><input type="text" name="extIss[${e_index}].responsibility" value="${e.responsibility!}"/></td>
              <td><input type="text" name="extIss[${e_index}].target" value="${e.target!}"/></td>
              <td>
                <select name="extIss[${e_index}].status">
                  <option ${(e.status=="Open")?then("selected","")}>Open</option>
                  <option ${(e.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(e.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">Review of Last 6 Months</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if reviewList?? && reviewList?size gt 0>
          <#list reviewList as r>
            <tr>
              <td><input type="text" name="review[${r_index}].slNo" value="${r.slNo!}"/></td>
              <td>
                <input type="text" name="review[${r_index}].points" value="${r.points!}"/>
                <div style="margin-top:6px">
                  IA Months:
                  <input type="text" style="width:90px" name="review[${r_index}].iaMonth1" value="${r.iaMonth1!}"/>
                  and
                  <input type="text" style="width:90px" name="review[${r_index}].iaMonth2" value="${r.iaMonth2!}"/>
                  <br/>
                  MRM Months:
                  <input type="text" style="width:90px" name="review[${r_index}].mrmMonth1" value="${r.mrmMonth1!}"/>
                  and
                  <input type="text" style="width:90px" name="review[${r_index}].mrmMonth2" value="${r.mrmMonth2!}"/>
                </div>
              </td>
              <td><input type="text" name="review[${r_index}].actions" value="${r.actions!}"/></td>
              <td><input type="text" name="review[${r_index}].responsibility" value="${r.responsibility!}"/></td>
              <td><input type="text" name="review[${r_index}].target" value="${r.target!}"/></td>
              <td>
                <select name="review[${r_index}].status">
                  <option ${(r.status=="Open")?then("selected","")}>Open</option>
                  <option ${(r.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(r.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No review records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

<#assign months = ["Dec","Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov"]>

<#if kpiList?? && kpiList?size gt 0>

  <#-- 1. Collect unique parameters -->
  <#assign paramMap = {} />
  <#list kpiList as k>
    <#assign paramMap = paramMap + { k.parameterName : true } />
  </#list>

  <#-- 2. Loop per parameter -->
  <#list paramMap?keys as param>

    <table border="1" width="100%" style="border-collapse:collapse; margin-bottom:20px; text-align:center;">
      
      <!-- PARAMETER TITLE -->
      <tr style="background:#f2f2f2; font-weight:bold;">
        <td colspan="12">${param}</td>
        <td>Target</td>
        <td>Trend</td>
      </tr>

      <!-- MONTH HEADER -->
      <tr>
        <#list months as m>
          <th>${m}</th>
        </#list>
        <th>
          <#assign tgt = "" />
          <#list kpiList as k>
            <#if k.parameterName == param && k.target??>
              <#assign tgt = k.target />
            </#if>
          </#list>
          ${tgt!""}
        </th>
        <th>
          <#assign trd = "" />
          <#list kpiList as k>
            <#if k.parameterName == param && k.trend??>
              <#assign trd = k.trend />
            </#if>
          </#list>
          ${trd!""}
        </th>
      </tr>

      <!-- VALUES ROW -->
      <tr>
        <#list 1..12 as mon>
          <#assign cellValue = "0" />

          <#list kpiList as k>
            <#if k.parameterName == param && k.monthNo?number == mon>
              <#assign cellValue = k.value!"0" />
            </#if>
          </#list>

          <td>${cellValue}</td>
        </#list>

        <!-- Target Repeat -->
        <td>
          ${tgt!""}
        </td>

        <!-- Trend Repeat -->
        <td>
          ${trd!""}
        </td>
      </tr>

    </table>

  </#list>

<#else>
  <div style="color:gray;">No KPI Records Found</div>
</#if>

  <div class="card">
    <div class="card-header">Preventive Actions / Nonconformities</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if preventiveList?? && preventiveList?size gt 0>
          <#list preventiveList as p>
            <tr>
              <td><input type="text" name="prevAct[${p_index}].slNo" value="${p.slNo!}"/></td>
              <td><input type="text" name="prevAct[${p_index}].points" value="${p.points!}"/></td>
              <td><input type="text" name="prevAct[${p_index}].actions" value="${p.actions!}"/></td>
              <td><input type="text" name="prevAct[${p_index}].responsibility" value="${p.responsibility!}"/></td>
              <td><input type="text" name="prevAct[${p_index}].target" value="${p.target!}"/></td>
              <td>
                <select name="prevAct[${p_index}].status">
                  <option ${(p.status=="Open")?then("selected","")}>Open</option>
                  <option ${(p.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(p.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No preventive action records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">Non-Conformances</div>
    <table>
      <thead><tr><th>NC No</th><th>Details</th><th>Corrective</th><th>Status</th><th>Responsibility</th><th>Target</th></tr></thead>
      <tbody>
        <#if ncList?? && ncList?size gt 0>
          <#list ncList as n>
            <tr>
              <td><input type="text" name="nc[${n_index}].ncNo" value="${n.ncNo!}"/></td>
              <td><textarea name="nc[${n_index}].details">${n.details!}</textarea></td>
              <td><textarea name="nc[${n_index}].corrective">${n.corrective!}</textarea></td>
              <td><input type="text" name="nc[${n_index}].status" value="${n.status!}"/></td>
              <td><input type="text" name="nc[${n_index}].responsibility" value="${n.responsibility!}"/></td>
              <td><input type="text" name="nc[${n_index}].target" value="${n.target!}"/></td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No NC records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">Review of Customer / Supplier Audits</div>
    <table>
      <thead><tr><th>Customer/Supplier</th><th>Audit Date</th><th>NC Raised</th><th>NC Closed</th><th>NC Pending</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if auditList?? && auditList?size gt 0>
          <#list auditList as a>
            <tr>
              <td><input type="text" name="audit[${a_index}].party" value="${a.party!}"/></td>
              <td><input type="text" name="audit[${a_index}].date" value="${a.date!}"/></td>
              <td><input type="text" name="audit[${a_index}].ncRaised" value="${a.ncRaised!}"/></td>
              <td><input type="text" name="audit[${a_index}].ncClosed" value="${a.ncClosed!}"/></td>
              <td><input type="text" name="audit[${a_index}].ncPending" value="${a.ncPending!}"/></td>
              <td><input type="text" name="audit[${a_index}].responsibility" value="${a.responsibility!}"/></td>
              <td><input type="text" name="audit[${a_index}].target" value="${a.target!}"/></td>
              <td><input type="text" name="audit[${a_index}].status" value="${a.status!}"/></td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="8" style="text-align:center;color:gray">No audit records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">9.3.2 (d) The adequacy of resources</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if resourcesList?? && resourcesList?size gt 0>
          <#list resourcesList as r>
            <tr>
              <td><input type="text" name="resr[${r_index}].slNo" value="${r.slNo!}"/></td>
              <td><input type="text" name="resr[${r_index}].points" value="${r.points!}"/></td>
              <td><input type="text" name="resr[${r_index}].actions" value="${r.actions!}"/></td>
              <td><input type="text" name="resr[${r_index}].responsibility" value="${r.responsibility!}"/></td>
              <td><input type="text" name="resr[${r_index}].target" value="${r.target!}"/></td>
              <td>
                <select name="resr[${r_index}].status">
                  <option ${(r.status=="Open")?then("selected","")}>Open</option>
                  <option ${(r.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(r.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No preventive action records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">9.3.2 (e) The effectiveness of actions taken to address risks and opportunities</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if riskList?? && riskList?size gt 0>
          <#list riskList as r>
            <tr>
              <td><input type="text" name="addrRisk[${r_index}].slNo" value="${r.slNo!}"/></td>
              <td><input type="text" name="addrRisk[${r_index}].points" value="${r.points!}"/></td>
              <td><input type="text" name="addrRisk[${r_index}].actions" value="${r.actions!}"/></td>
              <td><input type="text" name="addrRisk[${r_index}].responsibility" value="${r.responsibility!}"/></td>
              <td><input type="text" name="addrRisk[${r_index}].target" value="${r.target!}"/></td>
              <td>
                <select name="addrRisk[${r_index}].status">
                  <option ${(r.status=="Open")?then("selected","")}>Open</option>
                  <option ${(r.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(r.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No preventive action records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header"> Review of Warrenty performance status</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if warrantyList?? && warrantyList?size gt 0>
          <#list warrantyList as w>
            <tr>
              <td><input type="text" name="warr[${w_index}].slNo" value="${w.slNo!}"/></td>
              <td><input type="text" name="warr[${w_index}].points" value="${w.points!}"/></td>
              <td><input type="text" name="warr[${w_index}].actions" value="${w.actions!}"/></td>
              <td><input type="text" name="warr[${w_index}].responsibility" value="${w.responsibility!}"/></td>
              <td><input type="text" name="warr[${w_index}].target" value="${w.target!}"/></td>
              <td>
                <select name="warr[${w_index}].status">
                  <option ${(w.status=="Open")?then("selected","")}>Open</option>
                  <option ${(w.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(w.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No preventive action records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">9.3.2 (f) opportunities for Improvement</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if improvementList?? && improvementList?size gt 0>
          <#list improvementList as i>
            <tr>
              <td><input type="text" name="opprImp[${i_index}].slNo" value="${i.slNo!}"/></td>
              <td><input type="text" name="opprImp[${i_index}].points" value="${i.points!}"/></td>
              <td><input type="text" name="opprImp[${i_index}].actions" value="${i.actions!}"/></td>
              <td><input type="text" name="opprImp[${i_index}].responsibility" value="${i.responsibility!}"/></td>
              <td><input type="text" name="opprImp[${i_index}].target" value="${i.target!}"/></td>
              <td>
                <select name="opprImp[${i_index}].status">
                  <option ${(i.status=="Open")?then("selected","")}>Open</option>
                  <option ${(i.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(i.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No preventive action records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div class="card">
    <div class="card-header">Next MRM Plan</div>
    <table>
      <thead><tr><th>Sl.No</th><th>Points</th><th>Actions</th><th>Responsibility</th><th>Target</th><th>Status</th></tr></thead>
      <tbody>
        <#if nextPlanList?? && nextPlanList?size gt 0>
          <#list nextPlanList as n>
            <tr>
              <td><input type="text" name="nxtMrm[${n_index}].slNo" value="${n.slNo!}"/></td>
              <td><input type="text" name="nxtMrm[${n_index}].points" value="${n.points!}"/></td>
              <td><input type="text" name="nxtMrm[${n_index}].actions" value="${n.actions!}"/></td>
              <td><input type="text" name="nxtMrm[${n_index}].responsibility" value="${n.responsibility!}"/></td>
              <td><input type="text" name="nxtMrm[${n_index}].target" value="${n.target!}"/></td>
              <td>
                <select name="nxtMrm[${n_index}].status">
                  <option ${(n.status=="Open")?then("selected","")}>Open</option>
                  <option ${(n.status=="In Progress")?then("selected","")}>In Progress</option>
                  <option ${(n.status=="Closed")?then("selected","")}>Closed</option>
                </select>
              </td>
            </tr>
          </#list>
        <#else>
          <tr><td colspan="6" style="text-align:center;color:gray">No preventive action records</td></tr>
        </#if>
      </tbody>
    </table>
  </div>

  <div style="text-align:center; margin:18px;">
    <button class="btn" type="submit" name="save" value="save">Edit</button>
    <button ><a style="color:white;font-size:1.2rem;" href="MRMMinutesReport?printdoc=done&mrmId=${mrmHeader.mrmId}">Print Document</a></button>
  </div>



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
