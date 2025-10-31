<h1>Its working</h3>

<table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="background:#f6f7f9;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" width="640" style="background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;font-family:Arial,Helvetica,sans-serif;color:#111827;">
          <tr>
            <td style="padding:24px 28px;">

              <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear Internal Teams,</p>



              <p style="margin:0 0 16px;font-size:14px;line-height:22px;">
                Please find attached <strongDelivery Challan No. ${shipment.shipmentId!}</strong> dated <strong> ${(shipment.createdDate?string("dd/MM/yyyy"))!}</strong> for the dispatch of the following items to your location through
              </p>

                <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin:0 0 16px;">
                   
                    <tr>
                    <td style="padding:6px 0;font-size:14px;">Item Description: </td>
                    <td style="padding:6px 0;font-size:14px;">Quantity:</td>
                    </tr>
                </table>              
       
                

              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                Kindly acknowledge receipt of the materials upon delivery.

              </p>

              <p style="margin:0 0 4px;font-size:14px;line-height:22px;">Regards,</p>
              <p>Marketting Team,</p>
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