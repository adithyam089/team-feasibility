
<table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="background:#f6f7f9;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" width="640" style="background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;font-family:Arial,Helvetica,sans-serif;color:#111827;">
          <tr>
            <td style="padding:24px 28px;">

              <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear ${supplierName},</p>



              <p style="margin:0 0 16px;font-size:14px;line-height:22px;">
               <#assign dateFormat = Static["java.text.DateFormat"].LONG/>
               <#assign transactionDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((custRequest.createdDate)!)/>
                Please find attached <strong>Purchase Request No.${custRequestId}</strong> Dated <strong> ${transactionDate!""}</strong> for your reference and action.
              </p>             

              <h3 style="margin:0 0 10px;font-size:16px;line-height:22px;">Items:</h3>
            
    
                <#include "component://order/template/request/emailViewRequestItem.ftl"/>
             
                

              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                We request you to kindly review the requirement and share your quotation at the earliest.

                In case of any concerns regarding availability, specifications, or delivery timelines, please let us know so that we may address them promptly.
                Looking forward to your quotation.
              </p>

              <p style="margin:0 0 4px;font-size:14px;line-height:22px;">Regards,</p>
              <p>Purchase Team,</p>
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