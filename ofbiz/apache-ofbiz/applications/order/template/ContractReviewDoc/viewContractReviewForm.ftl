<#--
  ContractReviewView.ftl
  Contract Review — View / Approval Page
  Matches ViewChangeRegister FTL pattern exactly:
    - Approval form (Approve / Reject buttons)
    - Flow diagram (Prepared By → approver chain)
    - Remarks display
    - Print button
-->

<style>
  .container {
    border: 1px solid #d1d1d1; border-radius: 8px;
    background: white; max-width: 120rem;
    margin: 2rem auto; padding: 2rem;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
  }
  .header {
    display: flex; justify-content: space-between; align-items: flex-start;
    background-color: #0c2d7c; padding: 1.5rem 2rem;
    border-radius: 10px 10px 0 0; color: white;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
  }
  .header h1 { font-size: 2rem; margin: 0; font-weight: 600; }
  .header-info { display: flex; flex-direction: column; align-items: flex-end; gap: 0.4rem; }
  .header-info span { font-size: 1.3rem; color: #dfe6ff; }

  .cr-meta {
    display: grid; grid-template-columns: repeat(3,1fr);
    gap: 1rem; margin: 1.5rem 0;
    background: #f1f4f9; padding: 1rem; border-radius: 8px;
    border-left: 4px solid #0c2d7c;
  }
  .cr-meta div { display: flex; flex-direction: column; gap: 0.3rem; }
  .cr-meta label { font-size: 1.2rem; font-weight: 700; color: #0c2d7c; text-transform: uppercase; letter-spacing: 0.3px; }
  .cr-meta span  { font-size: 1.4rem; color: #1a1a1a; }

  table { width: 100%; border-collapse: collapse; font-size: 1.4rem; margin-top: 1rem; }
  th, td { border: 1px solid #ccc; padding: 0.75rem; text-align: left; vertical-align: middle; }
  th { background-color: #0c2d7c; color: white; font-weight: 600; text-align: center; }
  tbody tr:nth-child(even) { background-color: #f9fafc; }
  tbody tr:hover { background-color: #eef3ff; transition: 0.2s ease; }
  .section-divider td { background-color: #e8edf8 !important; font-weight: 700; color: #0c2d7c; font-size: 1.2rem; text-transform: uppercase; }

  .acc-ok  { color: #1a7a3a; font-weight: 600; }
  .acc-no  { color: #c0392b; font-weight: 600; }
  .acc-nil { color: #888; }

  .footer {
    display: grid; grid-template-columns: repeat(3,1fr);
    gap: 1rem; margin-top: 2rem; padding: 1.5rem;
    border-top: 3px solid #0c2d7c; background-color: #f1f3f8;
    border-radius: 0 0 10px 10px;
  }
  .footer div { display: flex; flex-direction: column; gap: 0.4rem; }
  .footer label { font-weight: 600; color: #0c2d7c; font-size: 1.4rem; }
  .footer input { border: 1px solid #ccc; border-radius: 5px; padding: 5px 8px; font-size: 1.4rem; }

  button {
    background: #0c2d7c; color: white;
    padding: 0.6rem 1.2rem; border: none;
    border-radius: 4px; cursor: pointer;
    font-size: 1.4rem; transition: background 0.3s ease; margin-top: 1rem;
  }
  button:hover { background: #09205a; }
  .btn-reject { background: #c0392b; }
  .btn-reject:hover { background: #a93226; }
  .btn-print { background: #1a7a3a; }
  .btn-print:hover { background: #145d2c; }

  /* Approval action footer */
  .approval-action-footer {
    display: grid; grid-template-columns: repeat(3,1fr);
    gap: 1rem; margin-top: 1.5rem; padding: 1.5rem;
    border-top: 3px solid #0c2d7c; background-color: #f1f3f8;
    border-radius: 8px;
  }
  .approval-action-footer div { display: flex; flex-direction: column; gap: 0.4rem; }
  .approval-action-footer label { font-weight: 600; color: #0c2d7c; font-size: 1.3rem; }
  .approval-action-footer select,
  .approval-action-footer input[type="text"] {
    border: 1px solid #ccc; border-radius: 5px;
    padding: 5px 8px; font-size: 1.3rem;
  }

  /* Flow diagram — same as ChangeRegister */
  .flow-container {
    display: flex; align-items: center;
    justify-content: center; flex-wrap: wrap;
    margin: 2rem 0; gap: 0;
  }
  .flow-item { display: flex; align-items: center; }
  .flow-circle {
    width: 130px; min-height: 80px;
    border: 2px solid #0c2d7c; border-radius: 6px;
    display: flex; flex-direction: column;
    padding: 10px; align-items: center;
    justify-content: center; font-size: 1.2rem;
    font-weight: bold; text-align: center;
    background: #fff;
  }
  .flow-circle p { margin: 0; line-height: 1.5; }
  .flow-line {
    width: 80px; height: 3px;
    background: #0c2d7c; position: relative; margin: 0 6px;
  }
  .flow-text {
    position: absolute; top: -20px; left: 50%;
    transform: translateX(-50%); font-size: 1.1rem;
    font-weight: 600; background: #fff; padding: 0 4px;
    color: #0c2d7c; white-space: nowrap;
  }
  .remarks-box {
    margin-top: 6px; width: 100%; padding: 6px;
    border-radius: 5px; background-color: #f1f3f8;
    border-left: 3px solid #0c2d7c; font-size: 1.1rem;
  }
  .remarks-text { margin-top: 3px; color: #333; }

  .status-badge {
    display: inline-block; padding: 2px 10px;
    border-radius: 12px; font-size: 1.2rem; font-weight: 600;
  }
  .status-approved { background: #d4edda; color: #155724; }
  .status-rejected { background: #f8d7da; color: #721c24; }
  .status-pending  { background: #fff3cd; color: #856404; }

  .top-title-container { display: flex; align-items: center; justify-content: flex-end; }
</style>

<#-- Helper macro -->
<#macro showAcc val>
  <#if val?has_content && val == "ACCEPTABLE"><span class="acc-ok">&#10003; Acceptable</span>
  <#elseif val?has_content && val == "NOT_ACCEPTABLE"><span class="acc-no">&#10007; Not Acceptable</span>
  <#else><span class="acc-nil">-</span></#if>
</#macro>

<#assign cr = contractReview!{} />

<div class="top-title-container">
  <a href="<@ofbizUrl>contractReview</@ofbizUrl>">
    <button>&#8592; Back</button>
  </a>
</div>

<div class="container">

  <header class="header">
    <div>
      <h1 style="color:white;">CONTRACT REVIEW &nbsp;</h1>
      <div style="margin-top:0.5rem;font-size:1.3rem;color:#dfe6ff;">
        ID: ${cr.contractReviewId!""}
        &nbsp;|&nbsp;
        Status:
        <#if cr.status?has_content>
          <span class="status-badge
            <#if cr.status == "Document Approved By MR">status-approved
            <#elseif cr.status == "Rejected">status-rejected
            <#else>status-pending</#if>">
            ${cr.status}
          </span>
        </#if>
      </div>
    </div>
  </header>

  <!-- Reference Numbers -->
  <div class="cr-meta">
    <div>
      <label>Doc No.</label>
      <span>${cr.docNo!"-"}</span>
    </div>
    <div>
      <label>Date</label>
      <span>${cr.reviewDate!"-"}</span>
    </div>  
    <div>
      <label>Customer PO No.</label>
      <span>${cr.customerPoNo!"-"}</span>
    </div>
    <div>
      <label>Our Work Order No.</label>
      <span>${cr.workOrderNo!"-"}</span>
    </div>
    <div>
      <label>Reference of Our Quotation No.</label>
      <span>${cr.quotationRefNo!"-"}</span>
    </div>
  </div>

  <!-- Review Table Page 1 -->
  <table>
    <thead>
      <tr>
        <th style="width:6%;">Sl. No</th>
        <th style="width:40%;">Details of Review</th>
        <th style="width:22%;">Acceptable / Not Acceptable</th>
        <th style="width:32%;">Deviation</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td style="text-align:center;">1</td>
        <td>Description of Item(s)<br/><small style="color:#666;">FBT</small></td>
        <td><@showAcc cr.row1Acceptable!""/></td>
        <td>${cr.row1Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">2</td>
        <td>Drawings</td>
        <td><@showAcc cr.row2Acceptable!""/></td>
        <td>${cr.row2Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">3</td>
        <td>Rate</td>
        <td><@showAcc cr.row3Acceptable!""/></td>
        <td>${cr.row3Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">4</td>
        <td>Payment Terms</td>
        <td><@showAcc cr.row4Acceptable!""/></td>
        <td>${cr.row4Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">5</td>
        <td>Delivery Period</td>
        <td><@showAcc cr.row5Acceptable!""/></td>
        <td>${cr.row5Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">6</td>
        <td>Validity of Quotation</td>
        <td><@showAcc cr.row6Acceptable!""/></td>
        <td>${cr.row6Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">7</td>
        <td><strong>Sales Tax:</strong><br/>GST @ ${cr.gstRate!""}</td>
        <td><@showAcc cr.row7Acceptable!""/></td>
        <td>${cr.row7Deviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;">8</td>
        <td>NTPC Contract GMS Required or Not</td>
        <td><@showAcc cr.row8Acceptable!""/></td>
        <td>${cr.row8Deviation!""}</td>
      </tr>

      <tr class="section-divider">
        <td style="text-align:center;">9</td>
        <td colspan="3">Despatch Details</td>
      </tr>
      <tr>
        <td style="text-align:center;color:#555;">9a</td>
        <td>a. Mode of Despatch<br/><small style="color:#666;">By Road / RPP Courier</small></td>
        <td><@showAcc cr.row9aAcceptable!""/></td>
        <td>${cr.row9aDeviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;color:#555;">9b</td>
        <td>b. Delivery Destination<br/><small style="color:#666;">Go-down / Door Delivery</small></td>
        <td><@showAcc cr.row9bAcceptable!""/></td>
        <td>${cr.row9bDeviation!""}</td>
      </tr>
      <tr>
        <td style="text-align:center;color:#555;">9c</td>
        <td>c. Freight<br/><small style="color:#666;">To-pay / Paid / Prepaid and Claim Basis / None</small></td>
        <td><@showAcc cr.row9cAcceptable!""/></td>
        <td>${cr.row9cDeviation!""}</td>
      </tr>

      <#list [
        {"sl":"10","name":"EMD Paid or Not",                           "accField":"row10Acceptable","devField":"row10Deviation"},
        {"sl":"11","name":"Inspection Authority",                      "accField":"row11Acceptable","devField":"row11Deviation"},
        {"sl":"12","name":"S.D. / PBG",                                "accField":"row12Acceptable","devField":"row12Deviation"},
        {"sl":"13","name":"Bank Guarantee for Advance Payment",        "accField":"row13Acceptable","devField":"row13Deviation"},
        {"sl":"14","name":"Material TC to be given or Not",            "accField":"row14Acceptable","devField":"row14Deviation"},
        {"sl":"15","name":"Sample to be made or Bulk can be made",     "accField":"row15Acceptable","devField":"row15Deviation"},
        {"sl":"16","name":"Transit Insurance (IYAPPAN / PARTY)",       "accField":"row16Acceptable","devField":"row16Deviation"},
        {"sl":"17","name":"Transport Carriers",                        "accField":"row17Acceptable","devField":"row17Deviation"},
        {"sl":"18","name":"Technical Clarifications",                  "accField":"row18Acceptable","devField":"row18Deviation"},
        {"sl":"19","name":"Commercial Clarifications",                 "accField":"row19Acceptable","devField":"row19Deviation"},
        {"sl":"20","name":"Process Scrap Allowance",                   "accField":"row20Acceptable","devField":"row20Deviation"},
        {"sl":"21","name":"Order Acknowledgement No.",                 "accField":"row21Acceptable","devField":"row21Deviation"},
        {"sl":"22","name":"Deviation Accepted By",                     "accField":"row22Acceptable","devField":"row22Deviation"}
      ] as row>
      <tr>
        <td style="text-align:center;">${row.sl}</td>
        <td>${row.name}</td>
        <td><@showAcc cr[row.accField]!""/></td>
        <td>${cr[row.devField]!""}</td>
      </tr>
      </#list>

      <tr>
        <td style="text-align:center;">23</td>
        <td>Remarks</td>
        <td>${cr.row23Acceptable!""}</td>
        <td>${cr.row23Remarks!""}</td>
      </tr>

    </tbody>
  </table>

  <!-- Signatures Footer -->
  <footer class="footer">
    <div>
      <label>Prepared By</label>
      <input type="text" value="${cr.preparedBy!""}" readonly />
    </div>
    <div>
      <label>Reviewed By</label>
      <input type="text" value="${cr.reviewedBy!""}" readonly />
    </div>
    <div>
      <label>Approved By</label>
      <input type="text" value="${cr.approvedBy!""}" readonly />
    </div>
  </footer>

  <!-- Print button -->
  <a href="<@ofbizUrl>printContractReview?contractReviewId=${cr.contractReviewId!""}&printDoc=Y</@ofbizUrl>"
     target="_blank">
    <button class="btn-print">&#128438; Print / PDF</button>
  </a>

  <!-- Edit button -->
  <button id="SaveBtn">Edit</button>

  <#-- ============================================================
       APPROVAL ACTION SECTION
       Only shown when current user has a pending approval 
       ============================================================ -->
  <#if approval?has_content>
  <form id="actionForm" method="post"
        action="<@ofbizUrl>ViewContractReview</@ofbizUrl>">
    <input type="hidden" name="contractReviewId" value="${cr.contractReviewId!""}"/>
    <input type="hidden" name="flowId"           value="${approval.genId!""}"/>
    <input type="hidden" name="approved"         id="approvedFlag"/>

    <div class="approval-action-footer">
      <div>
        <label>Forward To (next approver)</label>
        <select name="senderApprover" id="senderApprover">
          <option value="">-- Select --</option>
          <#if userLoginList?has_content>
            <#list userLoginList as login>
              <option value="${login.userLoginId!""}">
                ${login.partyId!login.userLoginId}
              </option>
            </#list>
          </#if>
        </select>
      </div>
      <div>
        <label>Remarks</label>
        <input type="text" name="remarks" placeholder="Enter remarks..." required />
      </div>
      <div style="align-self:flex-end;">
        <button type="button" id="approveBtn">&#10003; Approve</button>
        <button type="button" id="rejectBtn" class="btn-reject">&#10007; Reject</button>
      </div>
    </div>
  </form>
  </#if>

  <#-- ============================================================
       APPROVAL FLOW DIAGRAM
       Same pattern as ViewChangeRegister flow-container
       ============================================================ -->
  <div class="flow-container">

    <#-- Originator -->
    <#if cr.preparedBy?has_content>
    <div class="flow-item">
      <div class="flow-circle">
        <p>Prepared By<br/>${cr.preparedBy}</p>
      </div>
    </div>
    </#if>

    <#-- Each approval step -->
    <#if approvalList?has_content>
      <#list approvalList as appr>
      <div class="flow-line">
        <span class="flow-text">Send To</span>
      </div>
      <div class="flow-item">
        <div class="flow-circle">
          <p>
            ${appr.partyId!""}
            <br/>
            <#if appr.shiftStatusId?has_content>
              <span class="status-badge
                <#if appr.shiftStatusId == "Document Approved By MR">status-approved
                <#elseif appr.shiftStatusId == "Rejected">status-rejected
                <#else>status-pending</#if>">
                ${appr.shiftStatusId}
              </span>
            <#else>
              <span class="status-badge status-pending">Pending</span>
            </#if>
          </p>
          <#if appr.remarksContent?has_content>
          <div class="remarks-box">
            <strong>Remarks:</strong>
            <div class="remarks-text">${appr.remarksContent}</div>
          </div>
          </#if>
        </div>
      </div>
      </#list>
    </#if>

  </div>
  <#-- END flow diagram -->

</div>
<#-- END container -->

<script>
document.getElementById("approveBtn")?.addEventListener("click", function () {
  document.getElementById("approvedFlag").value = "Approve";
  document.getElementById("actionForm").submit();
});

document.getElementById("rejectBtn")?.addEventListener("click", function () {
  document.getElementById("approvedFlag").value = "reject";
  document.getElementById("actionForm").submit();
});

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
  xhr.open("POST", "<@ofbizUrl>updateContractReview</@ofbizUrl>", true);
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
