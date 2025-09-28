<table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="background:#f6f7f9;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" width="640" style="background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;font-family:Arial,Helvetica,sans-serif;color:#111827;">
          <tr>
            <td style="padding:24px 28px;">

              <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear ${supplierName},</p>

                <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin:0 0 16px;">
                   
                    <tr>
                    <td style="padding:6px 0;font-size:14px;">Ref PO no: ${requirement.requirementId!""}</td>
                    <td style="padding:6px 0;font-size:14px;">Date:${(requirement.createdDate?string("dd/MM/yyyy"))!}</td>
                    </tr>
                </table>              

              <h3 style="margin:0 0 10px;font-size:16px;line-height:22px;">Order Items:</h3>
            
    
                <#include "component://order/template/workorder/RequirementItem.ftl"/>
             
                
              
                <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                        Expected Delivery Date:${parameters.deliverydate!}
                </p>
                 <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                    Kindly review and initiate the procurement process accordingly.
                </p>
                <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                    In case of any concerns regarding availability or delivery, please let us know.
                </p>
              <p style="margin:0 0 4px;font-size:14px;line-height:22px;">Regards,</p>
              <p>Production Team,</p>
              <p>IEIPL,</p>
              <p>Chennai.</p>
            </td>
          </tr>
        </table>
        <div style="font-family:Arial,Helvetica,sans-serif;color:#6b7280;font-size:11px;margin-top:10px;">
          <!-- Optional footer note -->
        </div>
      </td>
    </tr>
  </table>