<style>
.top-title-container{
    display: flex;
    align-items: center;
    justify-content: flex-end;
  }
  .top-title-container h1{
      font-size:25px !important;
  }
</style>
<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="CongifMangement"><button id="printBtn">Back</button></a> 
  </div>
    <#include "component://AuditReport/template/As9100/ConfigManagement/viewAuditCheck.ftl">


    <#include "component://AuditReport/template/As9100/ConfigManagement/viewPhysicalAudit.ftl">


    <#include "component://AuditReport/template/IRIS/viewCmAudit.ftl">

    <#--  <#if approver?has_content>
    <#else>  -->
    <section class="card">
            <form method="post" id="sendForm" action="ViewCmAuditCombined">
                <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="printDoc" value="done" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="createApprover" value="done" />
                <div class="grid">
                    <div class="form-group">
                        <label for="preparer">Send Document To</label>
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
    <#--  </#if>  -->

    <#if approvals?has_content>
        <section class="card">
        
            <form id="actionForm" method="post" action="ViewCmAuditCombined">
                <input type="hidden" name="flowId" value="${approvals.genId}" />  
                <input type="hidden" name="docId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="formateId" value="${auditCheckList.formateId}" />
                <input type="hidden" name="printDoc" value="done" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <div class="grid">
                <div class="form-group">
                        <label for="preparer">Send Document To</label>
                        <select name="senderApprover">
                        <option value=""></option>
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">${login.partyId}</option>
                            </#list>
                        </select>
                    </div>   
                    <div class="form-group">
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    
                </div>
            </form>
            <button type="button" id="approveBtn">Accept</button>
            <button type="button" id="rejectBtn">Reject</button>
         </section>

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
                        <label for="preparer">Send Document To</label>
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