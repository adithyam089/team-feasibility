<table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="background:#f6f7f9;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" width="640" style="background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;font-family:Arial,Helvetica,sans-serif;color:#111827;">
          <tr>
            <td style="padding:24px 28px;">

              <#if destinationPostalAddress?? && destinationPostalAddress?has_content>
                <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear ${destinationPostalAddress.toName!},</p>
              <#else>
                <p style="margin:0 0 12px;font-size:16px;line-height:24px;">Dear Customer,</p>
              </#if>


              <p style="margin:0 0 16px;font-size:14px;line-height:22px;">
                  Please find attached <strong>Delivery Challan No. ${shipment.shipmentId!}</strong>
                  dated <strong>${(shipment.createdDate?string("dd/MM/yyyy"))!}</strong> for the dispatch of the following items 
                  to your location through
                  <#if shipmentDetailsDispatch?? && shipmentDetailsDispatch?has_content>
                    <strong>${shipmentDetailsDispatch.attrDescription!}</strong>
                  </#if>
                  <#if shipmentDetailsVehicle?? && shipmentDetailsVehicle?has_content>
                    (Vehicle No: <strong>${shipmentDetailsVehicle.attrDescription!}</strong>)
                  </#if>
                  dispatched on <strong>${(shipment.createdDate?string("dd/MM/yyyy"))!}</strong>.
              </p>
 
              <#assign shipmentPackageData = shipmentPackageDatas?first>
              <#assign shipmentItemsDatas = shipmentPackageData.get("shipmentItemsDatas")>
              <table border="1" style="width:100%; border-collapse: collapse; font-size: 12px;">
                <thead>
                  <tr style="background-color:#D4D0C8; text-align:center; font-weight:bold;">
                    <th style="width:10%; padding:4px; border:1px solid black;">S.No</th>
                    <th style="width:50%; padding:4px; border:1px solid black;">Item Description</th>
                    <th style="width:20%; padding:4px; border:1px solid black;">Quantity</th>
                  </tr>
                </thead>
                <tbody>
                  <#list shipmentItemsDatas as shipmentItemsData>
                    <#assign shipmentItem = shipmentItemsData.get("shipmentItem")>
                    <#assign shippedQuantity = shipmentItemsData.get("shippedQuantity")>
                    <#assign packageQuantity = shipmentItemsData.get("packageQuantity")>
                    <#assign product = shipmentItem.getRelatedOne("Product", false)>
                    <#assign itemIssuances = shipmentItem.getRelated("ItemIssuance", null, null, false)>

                    <tr style="border:1px solid black;">
                      <td style="text-align:center; border:1px solid black; padding:4px;">
                        ${shipmentItemsData_index + 1}
                      </td>
                      <td style="border:1px solid black; padding:4px;">
                        ${product.internalName} [${shipmentItem.productId}]
                      </td>
                      <td style="text-align:center; border:1px solid black; padding:4px;">
                        ${shippedQuantity}
                      </td>
                    </tr>
                  </#list>
                </tbody>
              </table>

              <p style="margin:8px 0 16px;font-size:14px;line-height:22px;">
                Kindly acknowledge receipt of the materials upon delivery.

              </p>

              <p style="margin:0 0 4px;font-size:14px;line-height:22px;">Regards,</p>
              <p>Sales Team,</p>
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
