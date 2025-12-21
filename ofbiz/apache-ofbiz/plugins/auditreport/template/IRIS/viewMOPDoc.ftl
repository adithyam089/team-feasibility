
<style>
/* ================= PAGE ================= */
body {
  font-family: "Inter", "Segoe UI", Roboto, Arial, sans-serif;
  background: linear-gradient(135deg, #eef2ff, #f8fafc);
  padding: 28px;
  color: #0f172a;
}

/* Glass-style Wrapper */
.mop-wrapper {
  background: rgba(255,255,255,0.88);
  padding: 20px;
  border-radius: 14px;
  backdrop-filter: blur(10px);
  box-shadow:
    0 10px 25px rgba(0,0,0,0.08),
    inset 0 0 0 1px rgba(255,255,255,0.4);
  transition: box-shadow .3s ease;
}

.mop-wrapper:hover {
  box-shadow:
    0 16px 36px rgba(0,0,0,0.12),
    inset 0 0 0 1px rgba(255,255,255,0.6);
}

/* ================= TABLE ================= */
table {
  width: 100%;
  border-collapse: separate;
  border-spacing: 0;
  background: #ffffff;
  font-size: 13.5px;
  border-radius: 12px;
  overflow: hidden;
}

/* ================= STICKY MODERN HEADER ================= */
thead th {
  position: sticky;
  top: 0;
  z-index: 5;
  background: linear-gradient(180deg, #2563eb, #1e40af);
  /* color: #ffffff; */
  font-weight: 600;
  padding: 11px 7px;
  border-bottom: 2px solid #0f172a;
  text-align: center;
  letter-spacing: .3px;
  box-shadow: 0 2px 0 rgba(0,0,0,0.08);
}

/* ================= BODY ================= */
tbody td {
  border-bottom: 1px solid #e5e7eb;
  border-right: 1px solid #f1f5f9;
  padding: 8px 6px;
  text-align: center;
  vertical-align: middle;
  background: #ffffff;
  transition: background 0.2s ease, transform 0.12s ease;
}

/* Row hover glow */
tbody tr:hover td {
  background: #f0f9ff;
}

/* Subtle row lift */
tbody tr:hover {
  transform: translateY(-1px);
}

/* Parameter column */
tbody td:nth-child(2) {
  text-align: left;
  padding-left: 12px;
  font-weight: 500;
}

/* Frequency & UOM */
tbody td:nth-child(3),
tbody td:nth-child(4) {
  font-size: 12.5px;
  color: #475569;
}

/* ================= PROCESS ROW ================= */
.process-row td {
  background: linear-gradient(90deg, #dbeafe, #eff6ff);
  font-weight: 700;
  text-align: center;
  font-size: 14px;
  padding: 10px;
  color: #1e3a8a;
  border-top: 2px solid #2563eb;
  border-bottom: 2px solid #2563eb;
  text-transform: uppercase;
  letter-spacing: .6px;
}

/* ================= TARGET COLUMN ================= */
tbody td:nth-child(5) {
  background: linear-gradient(180deg, #eef2ff, #e0e7ff);
  font-weight: 700;
  color: #1e3a8a;
}

/* ================= INPUTS ================= */
input {
  width: 66px;
  padding: 6px 7px;
  border-radius: 8px;
  border: 1px solid #c7d2fe;
  text-align: center;
  font-size: 13px;
  background: linear-gradient(180deg, #ffffff, #f8fafc);
  transition: all 0.2s ease;
}

/* Input hover */
input:hover {
  border-color: #60a5fa;
  box-shadow: 0 0 0 3px rgba(59,130,246,0.12);
}

/* Input focus pulse */
input:focus {
  outline: none;
  border-color: #2563eb;
  background: #ffffff;
  box-shadow:
    0 0 0 3px rgba(37,99,235,0.25),
    0 4px 10px rgba(0,0,0,0.12);
}

/* ================= PERFORMANCE STATES ================= */
input.good {
  background: linear-gradient(180deg, #dcfce7, #bbf7d0);
  border-color: #16a34a;
  color: #065f46;
  font-weight: 700;
}

input.warn {
  background: linear-gradient(180deg, #fef3c7, #fde68a);
  border-color: #d97706;
  color: #92400e;
  font-weight: 700;
}

input.bad {
  background: linear-gradient(180deg, #fee2e2, #fecaca);
  border-color: #dc2626;
  color: #7f1d1d;
  font-weight: 700;
  animation: pulseRed 0.6s ease;
}

/* ================= SCROLL CONTAINER ================= */
.table-scroll {
  width: 100%;
  overflow-x: auto;
  overflow-y: hidden;
  position: relative;
  border-radius: 12px;
}

/* Smooth modern scrollbar */
.table-scroll::-webkit-scrollbar {
  height: 10px;
}
.table-scroll::-webkit-scrollbar-track {
  background: #e5e7eb;
  border-radius: 10px;
}
.table-scroll::-webkit-scrollbar-thumb {
  background: linear-gradient(180deg, #2563eb, #1e40af);
  border-radius: 10px;
}
.table-scroll::-webkit-scrollbar-thumb:hover {
  background: linear-gradient(180deg, #1d4ed8, #1e3a8a);
}

/* ================= FIXED COLUMN WIDTHS ================= */
th:nth-child(1), td:nth-child(1) { width: 30px;  min-width: 30px; }
th:nth-child(2), td:nth-child(2) { width: 100px; min-width: 100px; }
th:nth-child(3), td:nth-child(3) { width: 60px; min-width: 60px; }
th:nth-child(4), td:nth-child(4) { width: 40px;  min-width: 40px; }
th:nth-child(5), td:nth-child(5) { width: 30px;  min-width: 30px; }

/* Month columns */
th:nth-child(n+6),
td:nth-child(n+6) {
  min-width: 60px;
  width: 60px;
}



/* ================= COLUMN FOCUS HIGHLIGHT ================= */
td:has(input:focus) {
  background: #eff6ff !important;
}

/* ================= PRINT CLEAN MODE ================= */
@media print {
  body {
    background: #ffffff;
    padding: 0;
  }

  .mop-wrapper {
    box-shadow: none;
    backdrop-filter: none;
  }

  thead th {
    background: #1e3a8a !important;
    color: #000 !important;
    print-color-adjust: exact;
  }

  input {
    border: none;
    background: transparent !important;
    box-shadow: none !important;
    font-weight: 600;
  }
}

/* ================= GLOBAL SOFTENING ================= */
table {
  background: linear-gradient(180deg, #ffffff, #f8fafc);
}

tbody tr {
  transition: box-shadow .2s ease, transform .15s ease;
}

tbody tr:hover {
  box-shadow: 0 6px 16px rgba(0,0,0,.08);
  border-radius: 10px;
}

/* ================= HEADER ELEVATION ================= */
thead th {
  border-bottom: none;
  box-shadow:
    inset 0 -1px 0 rgba(255,255,255,.25),
    0 4px 14px rgba(0,0,0,.25);
}

thead th:first-child {
  border-top-left-radius: 12px;
}

thead th:last-child {
  border-top-right-radius: 12px;
}

/* ================= FROZEN COLUMN DEPTH ================= */
.freeze-enabled th:nth-child(-n+5),
.freeze-enabled td:nth-child(-n+5) {
  background: linear-gradient(180deg, #ffffff, #f1f5f9);
}

.freeze-enabled td:nth-child(5) {
  box-shadow:
    6px 0 14px rgba(0,0,0,.18),
    inset -1px 0 0 rgba(0,0,0,.06);
}

/* ================= MODERN ROW SEPARATORS ================= */
tbody td {
  border-bottom: 1px solid rgba(15,23,42,.06);
  border-right: 1px solid rgba(15,23,42,.04);
}

/* ================= PROCESS ROW – CARD STYLE ================= */
.process-row td {
  border-radius: 10px;
  box-shadow:
    inset 0 0 0 1px rgba(37,99,235,.3),
    0 4px 10px rgba(0,0,0,.12);
}

/* ================= INPUT – APP STYLE ================= */
input {
  background: linear-gradient(180deg, #ffffff, #eef2ff);
  border: 1px solid blue;
  font-weight: 600;
}

input:hover {
  transform: scale(1.05);
}

input:focus {
  transform: scale(1.08);
}

/* ================= PERFORMANCE COLORS – RICHER ================= */
input.good {
  background: linear-gradient(180deg, #bbf7d0, #86efac);
}

input.warn {
  background: linear-gradient(180deg, #fde68a, #facc15);
}

input.bad {
  background: linear-gradient(180deg, #fecaca, #f87171);
}

/* ================= COLUMN HOVER LINE ================= */
tbody td:hover {
  background: #e0f2fe;
}

/* ================= TARGET COLUMN GLOW ================= */
tbody td:nth-child(5) {
  box-shadow: inset 0 0 0 1px rgba(30,58,138,.15);
}

/* ================= SMOOTHER SCROLL FEEL ================= */
.table-scroll {
  scroll-behavior: smooth;
  border: 1px solid rgba(0,0,0,.08);
  background: linear-gradient(180deg, #ffffff, #f1f5f9);
}

/* ================= SUBTLE GLOW ON WRAPPER ================= */
.mop-wrapper {
  box-shadow:
    0 18px 40px rgba(30,64,175,.18),
    inset 0 0 0 1px rgba(99,102,241,.15);
}

/* ================= ULTRA MODERN POLISH ================= */

/* Soft glass background upgrade */
body {
  background: radial-gradient(circle at top, #e0e7ff, #f8fafc 60%);
}

/* Wrapper → Dashboard Card Feel */
.mop-wrapper {
  background: linear-gradient(180deg, rgba(255,255,255,.95), rgba(249,250,251,.9));
  border: 1px solid rgba(148,163,184,.25);
  box-shadow:
    0 30px 60px rgba(30,64,175,.18),
    inset 0 0 0 1px rgba(255,255,255,.65);
}

/* ================= TABLE VISUAL CLEANUP ================= */
table {
  background: linear-gradient(180deg, #ffffff, #f9fafb);
  border-radius: 14px;
}

/* ================= HEADER — PREMIUM LOOK ================= */
thead th {
  background: linear-gradient(180deg, #1d4ed8, #1e3a8a);
  text-shadow: 0 1px 1px rgba(0,0,0,.25);
  font-size: 13px;
}

/* ================= ROW CARD FEEL ================= */
tbody tr {
  border-radius: 12px;
}

tbody tr:hover {
  background: linear-gradient(180deg, #f0f9ff, #e0f2fe);
  box-shadow: 0 10px 22px rgba(0,0,0,.12);
  z-index: 2;
}

/* ================= FROZEN COLUMN — SOFT SEPARATOR ================= */
.freeze-enabled td:nth-child(5),
.freeze-enabled th:nth-child(5) {
  box-shadow:
    8px 0 18px rgba(30,58,138,.18),
    inset -1px 0 0 rgba(0,0,0,.08);
  background: linear-gradient(180deg,#ffffff,#eef2ff);
}

/* ================= PROCESS ROW — SECTION CARD ================= */
.process-row td {
  background: linear-gradient(90deg, #e0e7ff, #f8fafc);
  color: #1e3a8a;
  text-shadow: 0 1px 0 rgba(255,255,255,.7);
  box-shadow:
    inset 0 0 0 1px rgba(37,99,235,.35),
    0 6px 18px rgba(0,0,0,.18);
}

/* ================= INPUTS — TRUE APP STYLE ================= */
input {
  border-radius: 10px;
  background: linear-gradient(180deg, #ffffff, #f1f5f9);
  border: 1px solid rgba(99,102,241,.35);
  box-shadow:
    inset 0 1px 2px rgba(0,0,0,.08),
    0 1px 3px rgba(0,0,0,.12);
}

input:hover {
  border-color: #2563eb;
  box-shadow:
    0 0 0 3px rgba(37,99,235,.15),
    inset 0 1px 2px rgba(0,0,0,.05);
}

input:focus {
  background: #ffffff;
  box-shadow:
    0 0 0 3px rgba(37,99,235,.25),
    0 10px 20px rgba(0,0,0,.18);
}

/* ================= VALUE STATUS — NEON APP FEEL ================= */
input.good {
  background: linear-gradient(180deg,#dcfce7,#86efac);
  box-shadow: 0 0 12px rgba(34,197,94,.45);
}

input.warn {
  background: linear-gradient(180deg,#fef3c7,#fde047);
  box-shadow: 0 0 12px rgba(245,158,11,.45);
}

input.bad {
  background: linear-gradient(180deg,#fee2e2,#f87171);
  box-shadow: 0 0 14px rgba(239,68,68,.45);
}

/* ================= COLUMN HOVER INDICATOR ================= */
tbody tr:hover td::after {
  content: "";
  position: absolute;
  inset: 0;
  border-radius: 8px;
  box-shadow: inset 0 0 0 1px rgba(59,130,246,.18);
  pointer-events: none;
}

/* ================= SCROLL BAR — MAC STYLE ================= */
.table-scroll::-webkit-scrollbar-thumb {
  background: linear-gradient(180deg, #3b82f6, #1d4ed8);
  box-shadow: inset 0 0 0 2px rgba(255,255,255,.4);
}

/* ================= TARGET COLUMN — PREMIUM BADGE LOOK ================= */
tbody td:nth-child(5) {
  background: linear-gradient(180deg,#eef2ff,#e0e7ff);
  border-radius: 8px;
  box-shadow:
    inset 0 0 0 1px rgba(30,58,138,.25),
    0 2px 6px rgba(0,0,0,.12);
}

/* ================= MICRO ANIMATION ================= */
tbody tr,
input {
  will-change: transform;
}

.btn-edit, .btn-save {
  padding: 8px 16px;
  border-radius: 10px;
  border: none;
  font-weight: 600;
  cursor: pointer;
}

.btn-edit {
  background: #2563eb;
  color: #fff;
}

.btn-save {
  background: #2563eb;
  color: #fff;
}


</style>

<#assign months = ["Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec","Jan","Feb","Mar"] />

<#-- Map: parameterCode -> month -> value -->
<#assign mopMap = {} />

<#list mopDetails as d>
    <#assign p = d.parameterCode />
    <#assign m = d.mopMonth />

    <#assign innerMap = mopMap[p]!{} />
    <#assign innerMap = innerMap + { (m) : (d.actualValue!"") } />
    <#assign mopMap = mopMap + { (p) : innerMap } />
</#list>

<#macro monthInputs paramCode>
  <#list months as m>
    <td>
      <input
        type="text"
        name="${paramCode}[${m}]"
        data-parameter="${paramCode}"
        data-month="${m}"
        value="${(mopMap[paramCode][m])!""}"
        readonly
      />
    </td>
  </#list>
</#macro>

<div class="mop-wrapper">
    <h3 style="text-align:center;margin-bottom:15px;">
        Management Objective Plan (MOP)
    </h3>

    <table class="basic-table" style="margin-bottom:20px;">
        <tr>
            <td><b>MOP ID</b></td>
            <td>${mopHeader.mopId}</td>
            <td><b>Financial Year</b></td>
            <td>${mopHeader.financialYear}</td>
        </tr>
        <tr>
            <td><b>Status</b></td>
            <td>${mopHeader.statusId}</td>
            <td><b>Created Date</b></td>
            <td>${mopHeader.createdDate}</td>
        </tr>
    </table>

    <div class="table-scroll freeze-enabled">
        <table>
            <thead>
                <tr>
                    <th>SI No.</th>
                    <th>Parameter</th>
                    <th>Frequency</th>
                    <th>UOM</th>
                    <th>Target</th>
                    <#list months as m>
                        <th>${m}</th>
                    </#list>
                </tr>
            </thead>

            <tbody>
                <#-- HR & Training Process -->
                <tr class="process-row">
                    <td colspan="17">Process : HR & Training</td>
                </tr>
                <tr>
                    <td>1</td>
                    <td>Absenteeism</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>2</td>
                    <@monthInputs paramCode="absenteeism"/>
                </tr>
                <tr>
                    <td>2</td>
                    <td>Accident</td>
                    <td>Monthly</td>
                    <td>Nos</td>
                    <td>0</td>
                    <@monthInputs paramCode="accident"/>
                </tr>
                <tr>
                    <td>3</td>
                    <td>Training Plan vs Actual</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>100</td>
                    <@monthInputs paramCode="training"/>
                </tr>

                <#-- MR Process -->
                <tr class="process-row">
                    <td colspan="17">Process : MR</td>
                </tr>
                <tr>
  <td>4</td>
  <td>No Of NC’s</td>
  <td>Once in 6 Months</td>
  <td>Nos</td>
  <td>0</td>
                   <@monthInputs paramCode="ncs"/>
                </tr>
                <tr>
  <td>5</td>
  <td>MRM Plan vs Actual</td>
  <td>Once in 6 Months</td>
  <td>%</td>
  <td>100</td>
                    <@monthInputs paramCode="mrm"/>
                </tr>

                <#-- Supplier Process -->
                <tr class="process-row">
                    <td colspan="17">Process : Supplier</td>
                </tr>
                <tr>
                    <td>6</td>
                    <td>Supplier Performance</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>100</td>
                    <@monthInputs paramCode="sp"/>
                </tr>
<tr>
  <td>7</td>
  <td>Supplier audit plan vs actual</td>
  <td>Yearly</td>
  <td>%</td>
  <td>100</td>
                    <@monthInputs paramCode="sap"/>
</tr>                
                <tr>
                    <td>8</td>
                    <td>Inventory Turnover</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>100</td>
                    <@monthInputs paramCode="inventryTurover"/>
                </tr>
<tr>
  <td>9</td>
  <td>Excess freight</td>
  <td>Monthly</td>
  <td>RS</td>
  <td>0.1%</td>
                    <@monthInputs paramCode="excessFreight"/>
</tr>


                <#-- Production Process -->
                <tr class="process-row">
                    <td colspan="17">Process : Production</td>
                </tr>
                <tr>
                    <td>10</td>
                    <td>Production Plan vs Actual</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>90</td>
                    <@monthInputs paramCode="productionPlanVsActual"/>
                </tr>
<tr>
  <td>11</td>
  <td>Process validation Plan vs Actual</td>
  <td>Yearly</td>
  <td>%</td>
  <td>100</td>
                    <@monthInputs paramCode="processValidation"/>
</tr>                
                <tr>
                    <td>12</td>
                    <td>Capacity Utilisation</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>70</td>
                    <@monthInputs paramCode="capacity"/>
                </tr>
                <tr>
                    <td>13</td>
                    <td>OEE Calculation</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>70</td>
                    <@monthInputs paramCode="oeeCalc"/>
                </tr>

                <#-- Maintenance Process -->

<tr class="process-row"><td colspan="17">Process :  Maintenance</td></tr>

<tr>
  <td>14</td>
  <td>Preventive Maintenan Plan vs Actual</td>
  <td>Quaterly & Yearly</td>
  <td>Nos</td>
  <td>0</td>
                    <@monthInputs paramCode="preventive"/>
</tr>

<tr>
  <td>15</td>
  <td>Break down Hrs</td>
  <td>Monthly</td>
  <td>Hours</td>
  <td>4</td>
                    <@monthInputs paramCode="breakdownHrs"/>
</tr>

                <#-- Quality Process -->
                <tr class="process-row">
                    <td colspan="17">Process : Quality</td>
                </tr>
                <tr>
                    <td>16</td>
                    <td>In-House Rejection</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>2</td>
                    <@monthInputs paramCode="inhouseRejection"/>
                </tr>
<tr>
  <td>17</td>
  <td>In-House Rework</td>
  <td>Monthly</td>
  <td>%</td>
  <td>1</td>
                    <@monthInputs paramCode="inhouseRework"/>
</tr>              
<tr>
  <td>18</td>
  <td>Calibration Plan vs Actual</td>
  <td>Year</td>
  <td>%</td>
  <td>100</td>
                    <@monthInputs paramCode="calibration"/>
</tr>  
                <tr>
                    <td>19</td>
                    <td>Customer Complaints</td>
                    <td>Monthly</td>
                    <td>Nos</td>
                    <td>0</td>
                    <@monthInputs paramCode="customerComplaints"/>
                </tr>

                <#-- Marketing Process -->
                <tr class="process-row">
                    <td colspan="17">Process : Marketing</td>
                </tr>
<tr>
  <td>20</td>
  <td>Customer Satisfaction survey</td>
  <td>Once in year</td>
  <td>%</td>
  <td>85</td>
                    <@monthInputs paramCode="custSatisfaction"/>
</tr>

<tr>
  <td>21</td>
  <td>Enquiry Vs Order Conversion</td>
  <td>Yearly</td>
  <td>Nos</td>
  <td>10</td>
                    <@monthInputs paramCode="enquiry"/>
</tr>                
                <tr>
                    <td>22</td>
                    <td>Schedule vs Delivery</td>
                    <td>Monthly</td>
                    <td>%</td>
                    <td>100</td>
                    <@monthInputs paramCode="scheduleVsDelivery"/>
                </tr>
                <tr>
                    <td>23</td>
                    <td>Sales Turnover</td>
                    <td>Monthly</td>
                    <td>Cr</td>
                    <td>1.0</td>
                    <@monthInputs paramCode="salesTurnover"/>
                </tr>
<!-- ================= Process : Stores ================= -->

<tr class="process-row"><td colspan="17">Process : Stores</td></tr>

<tr>
  <td>24</td>
  <td>Physical stock Vs Book stock  Variation (allowable)</td>
  <td>Monthly</td>
  <td>%</td>
  <td>1</td>
                    <@monthInputs paramCode="stock"/>
</tr>

<!-- ================= Process : New Product Development ================= -->

<tr class="process-row"><td colspan="17">Process : New Product Development</td></tr>

<tr>
  <td>25</td>
  <td>NPD Plan vs Actual</td>
  <td>Once in 3 months </td>
  <td>%</td>
  <td>90</td>
                    <@monthInputs paramCode="npd"/>
</tr>

<!-- ================= Process : Continual Improvements ================= -->

<tr class="process-row"><td colspan="17">Process : Continual Improvements</td></tr>

<tr>
  <td>26</td>
  <td>No. of Continual Improvements/ Dip.</td>
  <td>Once in 6 months </td>
  <td>Nos</td>
  <td>2</td>
                    <@monthInputs paramCode="noOfContinual"/>
</tr>                
            </tbody>
        </table>
    </div>
</div>

<div style="display:flex;justify-content:flex-end;gap:10px;margin-bottom:12px;">
  <button ><a style="color:white;font-size:1.2rem;" href="MopReportPdf?printdoc=done&mopId=${mopHeader.mopId}">Print</a></button>
  <button id="editBtn" type="button" class="btn-edit">Edit</button>
  <button id="saveBtn" type="button" class="btn-save" style="display:none;">Save</button>
</div>

<script>
  const editBtn = document.getElementById("editBtn");
  const saveBtn = document.getElementById("saveBtn");
  const inputs = document.querySelectorAll(".mop-wrapper input");

  editBtn.addEventListener("click", () => {
    inputs.forEach(i => i.removeAttribute("readonly"));
    editBtn.style.display = "none";
    saveBtn.style.display = "inline-block";
  });

  saveBtn.addEventListener("click", () => {
    const payload = {};

    inputs.forEach(input => {
      const param = input.dataset.parameter;
      const month = input.dataset.month;
      const value = input.value;

      if (!payload[param]) {
        payload[param] = {};
      }
      payload[param][month] = value;
    });

    console.log("MOP Payload:", payload);

    //  Option 1: AJAX
    fetch("saveMop", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload)
    })
    .then(res => res.json())
    .then(data => {
      alert("MOP Saved Successfully");
      inputs.forEach(i => i.setAttribute("readonly", true));
      saveBtn.style.display = "none";
      editBtn.style.display = "inline-block";
    })
    .catch(err => {
      alert("Save failed");
      console.error(err);
    });
  });
</script>
