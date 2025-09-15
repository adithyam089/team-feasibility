<table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="background:#f6f7f9;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" width="640" style="background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;font-family:Arial,Helvetica,sans-serif;color:#111827;">
          <tr>
            <td style="padding:24px 28px;">

              <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear <strong>
              <#if toParty?has_content>
                        <#if toParty.groupName?has_content>
                            ${toParty.groupName}
                        <#elseif toParty.firstName?has_content && toParty.lastName?has_content>
                            ${toParty.firstName} ${toParty.lastName}
                        </#if>
                    </#if></strong>,</p>



              <p style="margin:0 0 16px;font-size:14px;line-height:22px;">
                Please find attached <strong>Work Order No.${workorder.workOrderId!}</strong> dated <strong> ${(workorder.workOrderDate?string("dd/MM/yyyy"))!}</strong> for the customer ${toParty.firstName!""} ${toParty.lastName!""} for your reference and records.
              </p>

                <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin:0 0 16px;">
                   
                    <tr>
                    <td style="padding:6px 0;font-size:14px;">Ref PO no: ${workorder.customerPo!""}</td>
                    <td style="padding:6px 0;font-size:14px;">Date:${(workorder.customerPoDate?string("dd/MM/yyyy"))!}</td>
                    </tr>
                    <tr>
                    <td style="padding:6px 0;font-size:14px;">Ref SO no: </td>
                    <td style="padding:6px 0;font-size:14px;">Date:${(workorder.customerPoDate?string("dd/MM/yyyy"))!}</td>
                    </tr>
                </table>              

              <h3 style="margin:0 0 10px;font-size:16px;line-height:22px;">Order Items:</h3>
            
    
                <#include "component://order/template/workorder/emailViewWorkOrder.ftl"/>
             
                

              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                Kindly revert back if any clarifications are needed.

              </p>

              <p style="margin:0 0 4px;font-size:14px;line-height:22px;">Regards,</p>

            </td>
          </tr>
        </table>
        <div style="font-family:Arial,Helvetica,sans-serif;color:#6b7280;font-size:11px;margin-top:10px;">
          <!-- Optional footer note -->
        </div>
      </td>
    </tr>
  </table>