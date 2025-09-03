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

              <p style="margin:0 0 6px;font-size:14px;line-height:22px;">
                <#if  quote.referenceId?has_content>
                  <strong>Ref:</strong>
                  ${quote.referenceId!}
                </#if>
                &nbsp;&nbsp;
                <#if  quote.referenceDate?has_content>
                  <strong>Date:</strong> <span style="white-space:nowrap;"> 
                  ${(quote.referenceDate?string("dd/MM/yyyy"))!}</span>
                </#if>
              </p>

              <p style="margin:12px 0 12px;font-size:14px;line-height:22px;">
                We thank you very much for your above referred enquiry and are glad to submit our quotation.
              </p>

              <p style="margin:0 0 16px;font-size:14px;line-height:22px;">
                Please find attached <strong>Quotation No.${quote.quoteId!}</strong> dated <strong> ${(quote.issueDate?string("dd/MM/yyyy"))!}</strong> for your reference.
              </p>

              <h3 style="margin:0 0 10px;font-size:16px;line-height:22px;">Quoted Items:</h3>
            
    
                <#include "component://order/template/quote/emailViewQuote.ftl"/>
             
                <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin:0 0 16px;">
                   
                    <tr>
                    <td style="padding:6px 0;font-size:14px;"><strong>Validity of Quotation:</strong>${(quote.validThruDate?string("dd/MM/yyyy"))!}</td>
                    </tr>
                    <tr>
                    <td style="padding:6px 0;font-size:14px;"><strong>Expected Delivery / Lead Time:</strong> </td>
                    </tr>
                </table>
                

              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                Kindly review the quotation and revert with your confirmation or any clarifications required.
              </p>

              <p style="margin:0 0 4px;font-size:14px;line-height:22px;">Regards,</p>
              <p style="margin:0;font-size:14px;line-height:22px;">
                Marketting Team,<br/>
                IEIPL,<br/>
                chennai.
              </p>

            </td>
          </tr>
        </table>
        <div style="font-family:Arial,Helvetica,sans-serif;color:#6b7280;font-size:11px;margin-top:10px;">
          <!-- Optional footer note -->
        </div>
      </td>
    </tr>
  </table>