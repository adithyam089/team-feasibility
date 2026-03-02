
<style>
./* ========== CONTAINER ========== */
.form-container.view-container {
  max-width: 1100px;
  margin: 30px auto;
  background: #ffffff;
  padding: 25px 30px;
  border-radius: 14px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.08);
  font-family: "Segoe UI", Arial, sans-serif;
}

/* ========== HEADINGS ========== */
.view-container h2 {
  font-size: 26px;
  font-weight: 700;
  color: #2c7be5;
  margin-bottom: 25px;
  letter-spacing: 1px;
}

.view-container h3 {
  font-size: 18px;
  margin: 20px 0 10px;
  color: #444;
  border-left: 4px solid #2c7be5;
  padding-left: 10px;
}

/* ========== TABLE ========== */
.view-table {
  width: 100%;
  border-collapse: separate;
  border-spacing: 0 10px;
}

.view-table td {
  background: #f7f9fc;
  padding: 12px 14px;
  border-radius: 8px;
  font-size: 14px;
  vertical-align: middle;
}

.view-table b {
  color: #555;
}

/* ========== SECTION BOX ========== */
.section-box {
  border: 1px solid #e0e6ef;
  border-radius: 10px;
  padding: 14px;
  background: #fdfefe;
}

/* ========== DESCRIPTION BOX ========== */
.desc-box {
  margin-top: 10px;
  background: #f1f4fa;
  border-radius: 8px;
  padding: 14px;
  min-height: 90px;
  line-height: 1.6;
  font-size: 14px;
}

/* ========== STATUS BADGES ========== */
.status {
  padding: 5px 14px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 700;
  letter-spacing: .5px;
  color: #fff;
  display: inline-block;
}

.status.approved {
  background: linear-gradient(135deg, #28a745, #20c997);
}

.status.rejected {
  background: linear-gradient(135deg, #dc3545, #ff6b6b);
}

.status.pending {
  background: linear-gradient(135deg, #fd7e14, #ffc107);
  color: #000;
}

/* ========== BUTTON AREA ========== */
.btn-area {
  margin-top: 25px;
  text-align: center;
}

.btn {
  display: inline-block;
  padding: 10px 26px;
  margin: 0 8px;
  background: linear-gradient(135deg, #2c7be5, #1a68d1);
  color: #fff;
  border-radius: 30px;
  text-decoration: none;
  font-size: 14px;
  font-weight: 600;
  transition: all .25s ease;
  box-shadow: 0 6px 14px rgba(44,123,229,.25);
}

.btn:hover {
  transform: translateY(-2px) scale(1.05);
  box-shadow: 0 10px 20px rgba(44,123,229,.35);
}

/* ========== RESPONSIVE ========== */
@media (max-width: 768px) {
  .view-table, .view-table tr, .view-table td {
    display: block;
    width: 100%;
  }

  .view-table td {
    margin-bottom: 8px;
  }

  .btn {
    display: block;
    margin: 10px auto;
    width: 80%;
  }
}

/* ========== PRINT FRIENDLY ========== */
@media print {
  .btn-area {
    display: none;
  }

  body {
    background: #fff;
  }

  .form-container.view-container {
    box-shadow: none;
    border: none;
  }
}

</style>

<#assign cr = changeRequestTitle>

<div class="form-container view-container">

  <h2 style="text-align:center;">CHANGE REQUEST</h2>

  <table class="view-table">
    <tr>
      <td><b>Record No:</b> ${cr.changeRequestId!}</td>
      <td><b>Rev No:</b> ${cr.revNo!}</td>
      <td><b>Rev Date:</b> ${cr.revDate!}</td>
    </tr>

    <tr>
      <td><b>Doc No:</b> ${cr.docNo!}</td>
      <td colspan="2"><b>Doc Name:</b> ${cr.docName!}</td>
      <td><b>DCA NO:</b> ${cr.dcaNO!}</td>
    </tr>
    <tr>
      <td colspan="2"><b>ORIGINATOR:</b> ${cr.originator!}</td>
      <td><b>CHANGE REQUEST NO:</b> ${cr.changeRequestId!}</td>
    </tr>
    <tr>
      <td colspan="2"><b>DEPARTMENT:</b> ${cr.department!}</td>
      <td><b>Document Status:</b> ${cr.docStatus!}</td>
      <td><b>TYPE OF CHANGE:</b> ${cr.changeType!}</td>
    </tr>
  </table>

  <br>

  <div class="section-box">
    <b>CHANGE DESCRIPTION :</b>
    <div class="desc-box">${cr.changeDescription!}</div>
  </div>

  <br>

  <div class="section-box">
    <b>RELEVANT DOCUMENTS AMENDMENT DETAILS</b>
    <table class="view-table">
      <tr>
        <td><b>FROM (Rev No):</b> ${cr.fromRevNo!}</td>
        <td><b>TO (Rev No):</b> ${cr.toRevNo!}</td>
      </tr>
    </table>
  </div>

  <br>

  <table class="view-table">
    <tr>
      <td><b>Date:</b> ${cr.originatorDate!}</td>
      <td><b>Signature of Originator:</b> ${cr.originatorSignature!}</td>
    </tr>
  </table>

  <br>

  <h3>CHANGE REVIEW DETAILS</h3>

  <table class="view-table">
    <tr>
      <td><b>Approval Status:</b>
        <#if (cr.approvalStatus?has_content) && (cr.approvalStatus == "APPROVED")>
          <span class="status approved">APPROVED</span>
        <#elseif (cr.approvalStatus?has_content) && (cr.approvalStatus == "REJECTED")>
          <span class="status rejected">REJECTED</span>
        <#else>
          <span class="status pending">PENDING</span>
        </#if>
      </td>
      <td><b>APPROVED BY (MR):</b> ${cr.approvedByMr!}</td>
      <td><b>APPROVED DATE:</b> ${cr.approvedDate!}</td>
    </tr>
  </table>

  <br>

  <h3>CHANGE INCORPORATED</h3>
  <table class="view-table">
    <tr>
      <td><b>YES / NO:</b> ${cr.changeIncorporated!}</td>
      <td><b>FINAL REV NO:</b> ${cr.finalRevNo!}</td>
      <td><b>FINAL REV DATE:</b> ${cr.finalRevDate!}</td>
    </tr>
  </table>

  <br>

  <table class="view-table">
    <tr>
      <td><b>MASTER COPY UPDATED BY:</b> ${cr.masterCopyUpdatedBy!}</td>
    </tr>
  </table>

  <br>

  <div class="btn-area">
    <a href="<@ofbizUrl>EngineeringChangeNote</@ofbizUrl>" class="btn">Back</a>
    <a href="<@ofbizUrl>printChangeRequest?printdoc=done&changeRequestId=${cr.changeRequestId}</@ofbizUrl>" class="btn">Print</a>
  </div>

</div>
