
  <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="background:#f6f7f9;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" width="640" style="background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;font-family:Arial,Helvetica,sans-serif;color:#111827;">
          <tr>
            <td style="padding:24px 28px;">

              <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear Sir/Madam,</p>

              <p style="margin:12px 0 12px;font-size:14px;line-height:22px;">
               We thank you very much for your <strong> Purchase Order No:${formheaderDetails.ponumber!""} </strong> Dated <strong>${(quoteIdDate.poReceiveDate?string("dd/MM/yyyy"))!} </strong>, 
              </p>
                 <p style="margin:12px 0 12px;font-size:14px;line-height:22px;">
               with reference to our <strong> Quotation No: ${formheaderDetails.quotationnumber!""} </strong> Dated <strong>${(quoteDate.createdStamp?string("dd/MM/yyyy"))!}</strong>.
              </p>
              <p style="margin:0 0 16px;font-size:14px;line-height:22px;">
               We are pleased to confirm your Order as per the details given below:
              </p>

              <h3 style="margin:0 0 10px;font-size:16px;line-height:22px;">Order Details</h3>
        
             
                <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin:0 0 16px;">
                   
                    <tr>
                    <td style="padding:6px 0;font-size:14px;"><strong>Sales Order Number:</strong>${(orderId)!}</td>
                    <td style="padding:6px 0;font-size:14px;"><strong>Sales Order Date:</strong>${(orderHeader.orderDate?string("dd/MM/yyyy"))!}</td>
                    </tr>
                    <tr> 
                   
                    <td style="padding:6px 0;font-size:14px;"><strong>Customer Name & Address:</strong> 
                     <#list orderContactMechValueMaps as orderContactMechValueMap>
                            <#assign contactMech = orderContactMechValueMap.contactMech>
                            <#assign contactMechPurpose = orderContactMechValueMap.contactMechPurposeType>
                        <#if "POSTAL_ADDRESS" == contactMech.contactMechTypeId>
                            <#assign postalAddress = orderContactMechValueMap.postalAddress>
                            <#if postalAddress?has_content>
                            <div>
                                ${setContextField("postalAddress", postalAddress)}
                                ${screens.render("component://party/widget/partymgr/PartyScreens.xml#postalAddressHtmlFormatter")}
                            </div>
                            
                        </#if>
                        </#if>
                        </#list>
                    </td>
                    
                    </tr>
                </table>
                


              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                Please review the above details carefully, including all remarks and specifications.
              </p>
              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
               If you require any changes, kindly let us know at the earliest.

              </p>
              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                Our team will keep you updated on the status and progress of your order until delivery. 
                We sincerely appreciate your business and look forward to serving you.
              </p>
    <#if formheaderDetails?has_content>
    <table border="1" cellspacing="0" cellpadding="8" width="100%" 
       style="border-collapse: collapse; font-family: Arial, sans-serif; font-size:14px; color:#333;">
    <tr style="background:#004080; color:#fff; font-size:15px; font-weight:bold; text-align:left;">
        <th style="padding:10px;">Field</th>
        <th style="padding:10px;">Our Quote</th>
        <th style="padding:10px;">Your Order</th>
        <th style="padding:10px;">Remarks</th>
    </tr>
    <tr>
        <td style="padding:8px;">Taxes</td>
        <td style="padding:8px;">${formheaderDetails.taxesQuote!""}</td>
        <td style="padding:8px;">${formheaderDetails.taxesOrder!""}</td>
        <td style="padding:8px;">${formheaderDetails.taxesRemarks!""}</td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Payment Terms</td>
        <td style="padding:8px;">${formheaderDetails.paymentQuote!""}</td>
        <td style="padding:8px;">${formheaderDetails.paymentOrder!""}</td>
        <td style="padding:8px;">${formheaderDetails.paymentRemarks!""}</td>
    </tr>
    <tr>
        <td style="padding:8px;">Mode Of Despatch</td>
        <td style="padding:8px;">${formheaderDetails.despatchQuote!""}</td>
        <td style="padding:8px;">${formheaderDetails.despatchOrder!""}</td>
        <td style="padding:8px;">${formheaderDetails.despatchRemarks!""}</td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Freight</td>
        <td style="padding:8px;">${formheaderDetails.freightQuote!""}</td>
        <td style="padding:8px;">${formheaderDetails.freightOrder!""}</td>
        <td style="padding:8px;">${formheaderDetails.freightRemarks!""}</td>
    </tr>
    <tr>
        <td style="padding:8px;">Notes</td>
        <td colspan="3" style="padding:8px; height:50px;">${formheaderDetails.orderNotes!""}</td>
    </tr>
</table>
    <#else>
   <table border="1" cellspacing="0" cellpadding="8" width="100%" 
       style="border-collapse: collapse; font-family: Arial, sans-serif; font-size:14px; color:#333;">
    <tr style="background:#004080; color:#fff; font-size:15px; font-weight:bold; text-align:left;">
        <th style="padding:10px;">Field</th>
        <th style="padding:10px;">Our Quote</th>
        <th style="padding:10px;">Your Order</th>
        <th style="padding:10px;">Remarks</th>
    </tr>
    <tr>
        <td style="padding:8px;">Taxes</td>
        <td style="padding:8px;">Output</td>
        <td style="padding:8px;">IGST @ 18%</td>
        <td style="padding:8px;"></td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Payment Terms</td>
        <td style="padding:8px;">IN 30 DAYS</td>
        <td style="padding:8px;">IN 30 DAYS</td>
        <td style="padding:8px;"></td>
    </tr>
    <tr>
        <td style="padding:8px;">Mode Of Despatch</td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Freight</td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
    </tr>
    <tr>
        <td style="padding:8px;">Notes</td>
        <td colspan="3" style="padding:8px; height:50px;"></td>
    </tr>
</table>

</#if>
<h3 style="margin:1rem; margin-left:0;">Item Details:</h3>
<#if formItem?has_content>
<#list formItem as data>
     <table border="1" cellspacing="0" cellpadding="8" width="100%" 
       style="border-collapse: collapse; font-family: Arial, sans-serif; font-size:14px; color:#333;">
    <tr style="background:#004080; color:#fff; font-size:15px; font-weight:bold; text-align:left;">
        <th style="padding:10px;">Field</th>
        <th style="padding:10px;">Our Quote</th>
        <th style="padding:10px;">Your Order</th>
        <th style="padding:10px;">Remarks</th>
    </tr>
    <tr>
        <td style="padding:8px;">Item Description</td>
        <td style="padding:8px;">${data.itemDescQuote!""}</td>
        <td style="padding:8px;">${data.itemDescOrder!""}</td>
        <td style="padding:8px;">${data.itemPriceQuote!""}</td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Price</td>
        <td style="padding:8px;">${data.itemPriceQuote!""}</td>
        <td style="padding:8px;">${data.itemPriceOrder!""}</td>
        <td style="padding:8px;">${data.itemPriceRemarks!""}</td>
    </tr>
    <tr>
        <td style="padding:8px;">Quantity</td>
        <td style="padding:8px;">${data.itemQtyQuote!""}</td>
        <td style="padding:8px;">${data.itemQtyOrder!""}</td>
        <td style="padding:8px;">${data.itemQtyRemarks!""}</td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Delivery Date</td>
        <td style="padding:8px;">${data.itemDeliveryQuote!""}</td>
        <td style="padding:8px;">${data.itemDeliveryOrder!""}</td>
        <td style="padding:8px;">${data.itemDeliveryRemarks!""}</td>
    </tr>
    <tr>
        <td style="padding:8px;">Notes</td>
        <td colspan="3" style="padding:8px; height:50px;">${data.itemNotes!""}</td>
    </tr>
</table>
</#list>
<#else>

        
    <table border="1" cellspacing="0" cellpadding="8" width="100%" 
       style="border-collapse: collapse;margin-bottom:1rem; font-family: Arial, sans-serif; font-size:14px; color:#333;">
    <tr style="background:#004080; color:#fff; font-size:15px; font-weight:bold; text-align:left;">
        <th style="padding:10px;">Field</th>
        <th style="padding:10px;">Our Quote</th>
        <th style="padding:10px;">Your Order</th>
        <th style="padding:10px;">Remarks</th>
    </tr>
    <tr>
        <td style="padding:8px;">Item Description</td>
        <td style="padding:8px;">Output</td>
        <td style="padding:8px;">IGST @ 18%</td>
        <td style="padding:8px;"></td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Price</td>
        <td style="padding:8px;">IN 30 DAYS</td>
        <td style="padding:8px;">IN 30 DAYS</td>
        <td style="padding:8px;"></td>
    </tr>
    <tr>
        <td style="padding:8px;">Quantity</td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
    </tr>
    <tr style="background:#f9f9f9;">
        <td style="padding:8px;">Delivery Date</td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
        <td style="padding:8px;"></td>
    </tr>
    <tr>
        <td style="padding:8px;">Notes</td>
        <td colspan="3" style="padding:8px; height:50px;"></td>
    </tr>
</table>
</#if>

              <p style="margin:0 0 4px;font-size:14px;line-height:22px;margin-top:1rem;">Regards,</p>
              <p style="margin:0;font-size:14px;line-height:22px;">
                Marketting Team,<br/>
                IEIPL,<br/>
                Chennai.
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

