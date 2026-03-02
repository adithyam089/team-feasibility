<style>
.top-title-container{
    display: flex;
    align-items: center;
    justify-content: flex-end;
  }
  .top-title-container h1{
      font-size:25px !important;
  } .flow-container {
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 2rem 0;
  }

  .flow-item {
      display: flex;
      align-items: center;
  }

  .flow-circle {
      width: 120px;
      height: 120px;
      border: 3px solid #000;
      border-radius: 5%;
      display: flex;
      padding:10px;
      align-items: center;
      justify-content: center;
      font-weight: bold;
      text-align: center;
      background: #fff;
  }

  .flow-line {
      width: 120px;
      height: 3px;
      background: #000;
      position: relative;
      margin: 0 10px;
  }

  .flow-text {
      position: absolute;
      top: -22px;
      left: 50%;
      transform: translateX(-50%);
      font-size: 13px;
      font-weight: 600;
      background: #fff;
      padding: 0 6px;
  }

  .remarks-box {
    margin-top: 8px
    width: 220px;
    padding: 8px;
    border-radius: 6px;
    background-color: #f1f3f8;
    border-left: 4px solid #0c2d7c;
    font-size: 1.2rem;
  }

  .remarks-text {
    margin-top: 4px;
    color: #333;
  }

  .flex{
    flex-direction:column;
  }
  .footer {
    margin-bottom: 25px;
    padding: 20px;
    background: white;
    border-radius: 6px;
    box-shadow: 0 0 3px rgba(0, 0, 0, 0.08);
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
}
.footer div {
    display: flex;
    flex-direction: column;
    gap: 0.4rem;
  }

</style>
<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="CongifMangement"><button id="printBtn">Back</button></a> 
  </div>
    <#include "component://AuditReport/template/As9100/ConfigManagement/viewAuditCheck.ftl">


    <#include "component://AuditReport/template/As9100/ConfigManagement/viewPhysicalAudit.ftl">


    <#include "component://AuditReport/template/IRIS/viewCmAudit.ftl">

<#if approver?has_content>
<#else>
    <section class="card">
        <form method="post" id="sendForm" action="ViewCmAuditCombined">
            <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
            <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
            <input type="hidden" name="printDoc" value="done" />
            <input type="hidden" name="approver" value="done" />
            <input type="hidden" name="createApprover" value="done" />
            <div class="grid">
                <div class="form-group">
                <label for="preparer">Submit for review/ approval</label>
                <select name="senderApprover">
                    <#list userLoginList as login>
                    <option value="${login.userLoginId}">${login.partyId}</option>
                    </#list>
                </select>
                </div>   
            </div>
            <button type="submit" >Send</button>
        </form>
    </section>
</#if>
<#if docStatus?has_content>
    <#if docStatus == "Open">
        <#if approvalBox?has_content>
            <form id="actionForm"
                    method="post"
                    action="ViewCmAuditCombined">
                <input type="hidden" name="flowId" value="${approvalBox.genId}" />  
                <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="printDoc" value="done" />
               <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <input type="hidden" name="open" value="done" />
                <footer class="footer">
                    <div>
                        <label>Submit for review/ approval</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                                <option value="${login.userLoginId}">
                                    ${login.partyId}
                                </option>
                            </#list>
                        </select>
                    </div>
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <label>Clearence/Closed</label>
                        <input type="text" name="role" required placeholder="Enter the Role"/>
                        <input type="text" name="roleName" placeholder="Enter the Name" required/>
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                </footer>
                <button type="button" id="approveBtn">Clearence</button>
                <button type="button" id="rejectBtn">Reject</button>
            </form>
        <#else>
        <#if approvals?has_content>
            <form id="actionForm"
                method="post"
                action="ViewCmAuditCombined">
                <input type="hidden" name="flowId" value="${approvals.genId}" />  
                <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="printDoc" value="done" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <footer class="footer">
                    <div>
                        <label>Send Document To</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">
                                ${login.partyId}
                            </option>
                            </#list>
                        </select>
                    </div>
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <label>Approver/Reviewer</label>
                        <input type="text" name="role" required placeholder="Enter the Role"/>
                        <input type="text" name="roleName" placeholder="Enter the Name" required/>
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                </footer>
                <button type="button" id="approveBtn"> Accept</button>
                <button type="button" id="rejectBtn">Reject</button>
            </form>
        </#if>
        <#if closedRequest?has_content>
            <form id="actionForm"
                method="post"
                action="ViewCmAuditCombined">
                <input type="hidden" name="flowId" value="${closedRequest.genId}" />  
                <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="printDoc" value="done" />
                <input type="hidden" name="closedDoc" value="done" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <footer class="footer">
                    <div>
                        <label>Submit for Close Request</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">
                                ${login.partyId}
                            </option>
                            </#list>
                        </select>
                    </div>
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                </footer>
                <button type="button" id="approveBtn"> Send</button>
                <button type="button" id="rejectBtn" style="display:none">Reject</button>
            </form>
        </#if>
        </#if>
    </#if>
</#if>

<#if docSender?has_content>
    <section class="card">
        <form method="post" action="ViewCmAuditCombined">
            <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
            <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
            <input type="hidden" name="printDoc" value="done" />
            <input type="hidden" name="approver" value="done" />
            <input type="hidden" name="viewer" value="done" />
            <div class="grid">
                <div class="form-group">
                <label for="preparer">Send the Document To View</label>
                <select name="senderApprover">
                    <option value=""></option>
                    <#list userLoginList as login>
                    <option value="${login.userLoginId}">${login.partyId}</option>
                    </#list>
                </select>
                </div>   
            </div>
            <button type="submit" >Send</button>
        </form>
    </section>
</#if>
<div class="flow-container">
     <#if cmAuditListTitle?has_content>
    <#if cmAuditListTitle.auditor?has_content>
        <div class="flow-item">
            <div class="flow-circle">Auditor  ${cmAuditListTitle.auditor!''}</div>
        </div>
        </#if>
    </#if>
    <#if approvalList?has_content>
  <#list approvalList as approval>

    <div class="flow-line">
      <span class="flow-text">Send To -</span>
    </div>

    <div class="flow-item">
      <div class="flow-circle flex">
        <p>
        ${approval.partyId}
        <br/>
        <#if approval.shiftStatusId?has_content>
          Approved
        <#else>
          ${approval.statusId}
        </#if>
        </p>
        
      
      <#if approval.remarksContent?has_content>
        <div class="remarks-box">
          <strong>Remarks:</strong>
          <div class="remarks-text">
            ${approval.remarksContent!""}
          </div>
        </div>
      </#if>
      </div>
    </div>

  </#list>
    </#if>
</div>

<script>
document.getElementById("approveBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "ti";
        console.log("work here")
        document.getElementById("actionForm").submit();
    });
    document.getElementById("rejectBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "re"; // reject
        document.getElementById("actionForm").submit();
    });
</script>