<#--
  ContractReviewCreate.ftl
  Contract Review — Create Form
  Matches ChangeRegister create page pattern.
-->

<style>
  .container {
    border: 1px solid #d1d1d1;
    border-radius: 8px;
    background: white;
    max-width: 120rem;
    margin: 2rem auto;
    padding: 2rem;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
  }
  .header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    background-color: #0c2d7c;
    padding: 1.5rem 2rem;
    border-radius: 10px 10px 0 0;
    color: white;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
  }
  .header h1 { font-size: 2rem; margin: 0; font-weight: 600; letter-spacing: 0.5px; }
  .header-info { display: flex; flex-direction: column; align-items: flex-end; gap: 0.6rem; }
  .header-info label { font-size: 1.4rem; font-weight: 500; color: #dfe6ff; }
  .header-info input { border: 1px solid #ccc; border-radius: 5px; padding: 4px 8px; font-size: 1.4rem; width: 13rem; }

  .cr-meta {
    display: grid;
    grid-template-columns: repeat(3,1fr);
    gap: 1rem;
    margin: 1.5rem 0;
  }
  .cr-meta div { display: flex; flex-direction: column; gap: 0.4rem; }
  .cr-meta label { font-size: 1.3rem; font-weight: 600; color: #0c2d7c; }
  .cr-meta input { border: 1px solid #ccc; border-radius: 5px; padding: 5px 8px; font-size: 1.4rem; }

  table { width: 100%; border-collapse: collapse; font-size: 1.4rem; margin-top: 1rem; }
  th, td { border: 1px solid #ccc; padding: 0.75rem; text-align: left; vertical-align: middle; }
  th { background-color: #0c2d7c; color: white; font-weight: 600; text-align: center; }
  tbody tr:nth-child(even) { background-color: #f9fafc; }
  tbody tr:hover { background-color: #eef3ff; transition: 0.2s ease; }

  select.acc-select {
    width: 100%; padding: 5px; border-radius: 4px;
    border: 1px solid #aaa; font-size: 1.3rem;
  }
  input.dev-input {
    width: 100%; border: 1px solid #ccc; border-radius: 4px;
    padding: 5px 7px; font-size: 1.3rem;
  }
  .section-divider td {
    background-color: #e8edf8 !important;
    font-weight: 700; color: #0c2d7c;
    font-size: 1.2rem; letter-spacing: 0.5px;
    text-transform: uppercase;
  }
  .gst-input {
    width: 80px; border: 1px solid #ccc; border-radius: 4px;
    padding: 4px 6px; font-size: 1.3rem; margin-top: 4px;
  }

  .approval-section {
    background: #f1f4f9; border-radius: 10px;
    padding: 16px 20px; margin-top: 15px;
    border-top: 3px solid #0b2a8f;
    box-shadow: 0 2px 6px rgba(0,0,0,0.08);
  }
  .approval-section h3 { margin: 0 0 10px 0; color: #0b2a8f; font-size: 15px; font-weight: 600; }
  .approval-row { display: flex; align-items: center; gap: 12px; margin-bottom: 8px; }
  .approval-row label { width: 180px; font-size: 1.3rem; color: #222; }
  .approval-row select { min-width: 220px; padding: 6px 8px; border-radius: 6px; border: 1px solid #c5cde3; background: white; font-size: 1.3rem; }

  .footer {
    display: grid; grid-template-columns: repeat(3,1fr);
    gap: 1rem; margin-top: 2rem; padding: 1.5rem;
    border-top: 3px solid #0c2d7c;
    background-color: #f1f3f8; border-radius: 0 0 10px 10px;
  }
  .footer div { display: flex; flex-direction: column; gap: 0.4rem; }
  .footer label { font-weight: 600; color: #0c2d7c; font-size: 1.4rem; }
  .footer input { border: 1px solid #ccc; border-radius: 5px; padding: 5px 8px; font-size: 1.4rem; }

  button {
    background: #0c2d7c; color: white;
    padding: 0.6rem 1.2rem; border: none;
    border-radius: 4px; cursor: pointer;
    font-size: 1.4rem; transition: background 0.3s ease;
    margin-top: 1rem;
  }
  button:hover { background: #09205a; }

  .loading-overlay {
    display: none; position: fixed; top: 0; left: 0;
    width: 100vw; height: 100vh; background: rgba(0,0,0,0.5);
    z-index: 9999; justify-content: center; align-items: center;
  }
  .loading-box { background: white; padding: 2rem; border-radius: 10px; text-align: center; }
  .spinner {
    border: 6px solid #f3f3f3; border-top: 6px solid #0c2d7c;
    border-radius: 50%; width: 40px; height: 40px;
    margin: 0 auto 1rem; animation: spin 1s linear infinite;
  }
  @keyframes spin { 0%{transform:rotate(0deg);} 100%{transform:rotate(360deg);} }
  .loading-text { font-size: 1.2rem; color: #0c2d7c; }
</style>

<button type="button" class="buttontext create"
  onclick="location.href='<@ofbizUrl>contractReview</@ofbizUrl>'">
  &#8592; Back
</button>

<div class="container">

  <header class="header">
    <h1 style="color:white;">CONTRACT REVIEW &nbsp;</h1>
      <div class="header-info">
        <div>
          <label>Doc No.</label>
          <input type="text" name="docNo" id="docNo"/>
        </div>
        <div>
          <label>Date</label>
          <!-- FIX 2: date picker -->
          <input type="date" name="reviewDate" id="reviewDate"/>
        </div>
      </div>
  </header>

  <!-- Reference Numbers -->
  <div class="cr-meta">
    <div>
      <label>Customer PO No.</label>
      <input type="text" id="customerPoNo" placeholder="Enter Customer PO No." />
    </div>
    <div>
      <label>Our Work Order No.</label>
      <input type="text" id="workOrderNo" placeholder="Enter Work Order No." />
    </div>
    <div>
      <label>Reference of Our Quotation No.</label>
      <input type="text" id="quotationRefNo" placeholder="Enter Quotation Ref. No." />
    </div>
  </div>

  <!-- Review Table -->
  <table>
    <thead>
      <tr>
        <th style="width:6%;">Sl. No</th>
        <th style="width:36%;">Details of Review</th>
        <th style="width:22%;">Acceptable / Not Acceptable</th>
        <th style="width:36%;">Deviation</th>
      </tr>
    </thead>
    <tbody>

      <#list [
        {"sl":"1",  "name":"Description of Item(s)",          "sub":"FBT",                                        "field":"row1"},
        {"sl":"2",  "name":"Drawings",                        "sub":"",                                           "field":"row2"},
        {"sl":"3",  "name":"Rate",                            "sub":"",                                           "field":"row3"},
        {"sl":"4",  "name":"Payment Terms",                   "sub":"",                                           "field":"row4"},
        {"sl":"5",  "name":"Delivery Period",                 "sub":"",                                           "field":"row5"},
        {"sl":"6",  "name":"Validity of Quotation",           "sub":"",                                           "field":"row6"}
      ] as row>
      <tr>
        <td style="text-align:center;">${row.sl}</td>
        <td>${row.name}<#if row.sub?has_content><br/><small style="color:#666;">${row.sub}</small></#if></td>
        <td>
          <select class="acc-select" id="${row.field}Acceptable">
            <option value="">-- Select --</option>
            <option value="ACCEPTABLE">Acceptable</option>
            <option value="NOT_ACCEPTABLE">Not Acceptable</option>
          </select>
        </td>
        <td><input class="dev-input" type="text" id="${row.field}Deviation" /></td>
      </tr>
      </#list>

      <!-- Row 7 — GST -->
      <tr>
        <td style="text-align:center;">7</td>
        <td>
          <strong>Sales Tax:</strong><br/>
          GST @ <input class="gst-input" type="text" id="gstRate" placeholder="%" />
        </td>
        <td>
          <select class="acc-select" id="row7Acceptable">
            <option value="">-- Select --</option>
            <option value="ACCEPTABLE">Acceptable</option>
            <option value="NOT_ACCEPTABLE">Not Acceptable</option>
          </select>
        </td>
        <td><input class="dev-input" type="text" id="row7Deviation" /></td>
      </tr>

      <!-- Row 8 -->
      <tr>
        <td style="text-align:center;">8</td>
        <td>NTPC Contract GMS Required or Not</td>
        <td>
          <select class="acc-select" id="row8Acceptable">
            <option value="">-- Select --</option>
            <option value="ACCEPTABLE">Acceptable</option>
            <option value="NOT_ACCEPTABLE">Not Acceptable</option>
          </select>
        </td>
        <td><input class="dev-input" type="text" id="row8Deviation" /></td>
      </tr>

          <#-- Row 9 header -->
          <tr class="section-divider">
            <td>9</td>
            <td colspan="3">Despatch Details</td>
          </tr>

          <#-- Row 9a — Mode of Despatch: options in the "Acceptable" column -->
          <tr>
            <td style="color:#555;">9a</td>
            <td><strong>a. Mode of Despatch</strong></td>
            <td>
              <select class="acc-select" name="row9aAcceptable">
                <option value="">-- Select --</option>
                <option value="By Road">By Road</option>
                <option value="By Air">By Air</option>
                <option value="RPP Courier">RPP Courier</option>
              </select>
            </td>
            <td><input class="dev-input" type="text" name="row9aDeviation"/></td>
          </tr>

          <#-- Row 9b — Delivery Destination: options in the "Acceptable" column -->
          <tr>
            <td style="color:#555;">9b</td>
            <td><strong>b. Delivery Destination</strong></td>
            <td>
              <select class="acc-select" name="row9bAcceptable">
                <option value="">-- Select --</option>
                <option value="Go-down">Go-down</option>
                <option value="Door Delivery">Door Delivery</option>
              </select>
            </td>
            <td><input class="dev-input" type="text" name="row9bDeviation"/></td>
          </tr>

          <#-- Row 9c — Freight: options in the "Acceptable" column -->
          <tr>
            <td style="color:#555;">9c</td>
            <td><strong>c. Freight</strong></td>
            <td>
              <select class="acc-select" name="row9cAcceptable">
                <option value="">-- Select --</option>
                <option value="To-pay">To-pay</option>
                <option value="Paid">Paid</option>
                <option value="Prepaid and Claim Basis">Prepaid and Claim Basis</option>
                <option value="None">None</option>
              </select>
            </td>
            <td><input class="dev-input" type="text" name="row9cDeviation"/></td>
          </tr>

      <#list [
        {"sl":"10", "name":"EMD Paid or Not",                             "field":"row10"},
        {"sl":"11", "name":"Inspection Authority",                        "field":"row11"},
        {"sl":"12", "name":"S.D. / PBG",                                  "field":"row12"},
        {"sl":"13", "name":"Bank Guarantee for Advance Payment",          "field":"row13"},
        {"sl":"14", "name":"Material TC to be given or Not",              "field":"row14"},
        {"sl":"15", "name":"Sample to be made or Bulk can be made",       "field":"row15"},
        {"sl":"16", "name":"Transit Insurance (IYAPPAN / PARTY)",         "field":"row16"},
        {"sl":"17", "name":"Transport Carriers",                          "field":"row17"},
        {"sl":"18", "name":"Technical Clarifications",                    "field":"row18"},
        {"sl":"19", "name":"Commercial Clarifications",                   "field":"row19"},
        {"sl":"20", "name":"Process Scrap Allowance",                     "field":"row20"},
        {"sl":"21", "name":"Order Acknowledgement No.",                   "field":"row21"},
        {"sl":"22", "name":"Deviation Accepted By",                       "field":"row22"}
      ] as row>
      <tr>
        <td style="text-align:center;">${row.sl}</td>
        <td>${row.name}</td>
        <td>
          <select class="acc-select" id="${row.field}Acceptable">
            <option value="">-- Select --</option>
            <option value="ACCEPTABLE" <#if row.sl == "18">selected</#if>>Acceptable</option>
            <option value="NOT_ACCEPTABLE">Not Acceptable</option>
          </select>
        </td>
        <td><input class="dev-input" type="text" id="${row.field}Deviation" <#if row.sl == "20">value="-"</#if>/></td>
      </tr>
      </#list>

      <!-- Row 23 — Remarks -->
      <tr>
        <td style="text-align:center;">23</td>
        <td>Remarks</td>
        <td><input class="dev-input" type="text" id="row23Acceptable" /></td>
        <td><textarea id="row23Remarks" rows="3" style="width:100%;border:1px solid #ccc;border-radius:4px;padding:5px;font-size:1.3rem;"></textarea></td>
      </tr>

    </tbody>
  </table>

  <!-- Send To Approver -->
  <div class="approval-section">
    <h3>Send To Approver</h3>
    <div class="approval-row">
      <label>Select Approver:</label>
      <select id="senderApprover">
        <option value="">-- Select --</option>
        <#if userLoginList?has_content>
          <#list userLoginList as login>
            <option value="${login.userLoginId!""}">${login.partyId!login.userLoginId}</option>
          </#list>
        </#if>
      </select>
    </div>
  </div>

  <!-- Footer Signatures -->
  <footer class="footer">
    <div>
      <label>Prepared By</label>
      <input type="text" id="preparedBy" value="${userLogin.userLoginId!""}" />
    </div>
    <div>
      <label>Reviewed By</label>
      <input type="text" id="reviewedBy" placeholder="Reviewer name" />
    </div>
    <div>
      <label>Approved By</label>
      <input type="text" id="approvedBy" placeholder="Approver name" />
    </div>
  </footer>

  <button id="SaveBtn">Save Contract Review</button>

</div>

<!-- Loading Overlay -->
<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving...</div>
  </div>
</div>

<script>
document.getElementById("SaveBtn").addEventListener("click", function () {

  const fields = [
    "docNo","reviewDate","customerPoNo","workOrderNo","quotationRefNo","gstRate",
    "row1Acceptable","row1Deviation",
    "row2Acceptable","row2Deviation",
    "row3Acceptable","row3Deviation",
    "row4Acceptable","row4Deviation",
    "row5Acceptable","row5Deviation",
    "row6Acceptable","row6Deviation",
    "row7Acceptable","row7Deviation",
    "row8Acceptable","row8Deviation",
    "row9aAcceptable","row9aDeviation",
    "row9bAcceptable","row9bDeviation",
    "row9cAcceptable","row9cDeviation",
    "row10Acceptable","row10Deviation",
    "row11Acceptable","row11Deviation",
    "row12Acceptable","row12Deviation",
    "row13Acceptable","row13Deviation",
    "row14Acceptable","row14Deviation",
    "row15Acceptable","row15Deviation",
    "row16Acceptable","row16Deviation",
    "row17Acceptable","row17Deviation",
    "row18Acceptable","row18Deviation",
    "row19Acceptable","row19Deviation",
    "row20Acceptable","row20Deviation",
    "row21Acceptable","row21Deviation",
    "row22Acceptable","row22Deviation",
    "row23Acceptable",
    "preparedBy","reviewedBy","approvedBy"
  ];

  const payload = {};
  fields.forEach(f => {
    const el = document.getElementById(f);
    if (el) payload[f] = el.value;
  });

  payload["row23Remarks"]    = document.getElementById("row23Remarks").value;
  payload["sendToApprover"]  = document.getElementById("senderApprover").value;
  payload["action"]          = "create";

  console.log("Payload"+payload)

  document.getElementById("loadingOverlay").style.display = "flex";

  const xhr = new XMLHttpRequest();
  xhr.open("POST", "<@ofbizUrl>createContractReview</@ofbizUrl>", true);
  xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

  xhr.onreadystatechange = function () {
    if (xhr.readyState === 4) {
      document.getElementById("loadingOverlay").style.display = "none";
      if (xhr.status === 200) {
        alert("Contract Review saved successfully.");
      } else {
        alert("Failed to save. Please try again.");
      }
    }
  };

  const params = Object.keys(payload)
    .map(k => encodeURIComponent(k) + "=" + encodeURIComponent(payload[k]))
    .join("&");

  xhr.send(params);
});
</script>
