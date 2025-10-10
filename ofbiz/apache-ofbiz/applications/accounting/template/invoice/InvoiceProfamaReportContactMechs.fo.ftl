
<#escape x as x?xml>

<fo:table table-layout="fixed" width="100%" font-size="9pt">
   <fo:table-column column-width="40%"/>
   <fo:table-column column-width="60%"/>
    <fo:table-body>
   
      <fo:table-row border="0.5pt solid black"  >
        
        <fo:table-cell padding="9px" border-right="0.5pt solid black">
            <fo:block font-size="10pt" font-weight="bold">To: </fo:block>
              <#if billingAddress??>
                  <#assign billToPartyNameResult = dispatcher.runSync("getPartyNameForDate", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("partyId", billToParty.partyId, "compareDate", invoice.invoiceDate, "userLogin", userLogin))/>
                  <fo:block>${billToPartyNameResult.fullName?default(billingAddress.toName)?default("Billing Name Not Found")}</fo:block>
                  ${setContextField("postalAddress", billingAddress)}
                  ${screens.render("component://party/widget/partymgr/PartyScreens.xml#postalAddressPdfFormatter")}
              <#else>
                  <fo:block>${uiLabelMap.AccountingNoGenBilAddressFound}${billToParty.partyId}</fo:block>
              </#if>
        </fo:table-cell>
        
        <fo:table-cell>
                <fo:block >
                   <fo:table  font-size="9pt">
                      <fo:table-column column-width="50%"/>
                      <fo:table-column column-width="50%"/>
                        <fo:table-body>
                           <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="10pt" font-weight="bold">PROFORMA Invoice No:</fo:block>
                                <fo:block  line-height="10pt"><#if invoice?has_content>${invoice.invoiceId}</#if></fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="10pt" font-weight="bold">Date :</fo:block>
                                <fo:block  line-height="10pt">${invoiceDate!}</fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="10pt" font-weight="bold">WO No:</fo:block>
                                <fo:block  line-height="10pt"><#if workorderdetails?has_content>${workorderdetails.workOrderId}</#if></fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="10pt" font-weight="bold">WO Date: </fo:block>
                                <fo:block  line-height="10pt"><#if workorderdetails?has_content>${workorderdetails.workOrderDate}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="10pt" font-weight="bold">PO No :</fo:block>
                                <fo:block  line-height="10pt"><#if workorderdetails?has_content>${workorderdetails.customerPo}</#if></fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="10pt" font-weight="bold">PO Date:</fo:block>
                                <fo:block  line-height="10pt"><#if workorderdetails?has_content>${workorderdetails.customerPoDate}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                        </fo:table-body>
                      </fo:table>
                </fo:block>
        </fo:table-cell>
      </fo:table-row>
  </fo:table-body>
</fo:table>

    <fo:table table-layout="fixed" border-spacing="3pt" border="0.5pt solid black"  font-size="9pt">
            <fo:table-column column-width="5%"/>
            <fo:table-column column-width="35%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>

    <fo:table-header height="14px">
      <fo:table-row border="0.5pt solid black" >
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold">S.No</fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold">DESCRIPTION OF THE ITEM </fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
          <fo:block font-weight="bold" text-align="right">${uiLabelMap.CommonQty}</fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold" text-align="right">${uiLabelMap.AccountingUnitPrice}</fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold" text-align="right">${uiLabelMap.CommonAmount}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-header>


    <fo:table-body font-size="9pt">
        <#assign currentShipmentId = "">
        <#assign newShipmentId = "">
        <#-- if the item has a description, then use its description.  Otherwise, use the description of the invoiceItemType -->
        <#list invoiceItems as invoiceItem>
            <#assign itemType = invoiceItem.getRelatedOne("InvoiceItemType", false)>
            <#assign isItemAdjustment = Static["org.apache.ofbiz.entity.util.EntityTypeUtil"].hasParentType(delegator, "InvoiceItemType", "invoiceItemTypeId", itemType.getString("invoiceItemTypeId"), "parentTypeId", "INVOICE_ADJ")/>

            <#--  <#assign taxRate = invoiceItem.getRelatedOne("TaxAuthorityRateProduct", false)!>  -->
            <#assign itemBillings = invoiceItem.getRelated("OrderItemBilling", null, null, false)!>
            <#if itemBillings?has_content>
                <#assign itemBilling = Static["org.apache.ofbiz.entity.util.EntityUtil"].getFirst(itemBillings)>
                <#if itemBilling?has_content>
                    <#assign itemIssuance = itemBilling.getRelatedOne("ItemIssuance", false)!>
                    <#if itemIssuance?has_content>
                        <#assign newShipmentId = itemIssuance.shipmentId>
                        <#assign issuedDateTime = itemIssuance.issuedDateTime/>
                    </#if>
                </#if>
            </#if>
            <#assign description = Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemDescription(dispatcher, invoiceItem, locale)>

            <#if newShipmentId?? & newShipmentId != currentShipmentId>
                <#-- the shipment id is printed at the beginning for each
                     group of invoice items created for the same shipment
                -->
                <fo:table-row height="14px">
                    <fo:table-cell number-columns-spanned="5">
                            <fo:block></fo:block>
                       </fo:table-cell>
                </fo:table-row>
                <fo:table-row height="14px">
                   <fo:table-cell number-columns-spanned="5">
                        <fo:block font-weight="bold"> ${uiLabelMap.ProductShipmentId}: ${newShipmentId}<#if issuedDateTime??> ${uiLabelMap.CommonDate}: ${Static["org.apache.ofbiz.base.util.UtilDateTime"].toDateString(issuedDateTime)}</#if></fo:block>
                   </fo:table-cell>
                </fo:table-row>
                <#assign currentShipmentId = newShipmentId>
            </#if>
            <#if !isItemAdjustment>
                <fo:table-row height="14px" space-start=".15in">
                    <fo:table-cell padding="5pt" border-right="0.5pt solid black">
                        <fo:block text-align="left">${invoiceItem_index + 1} </fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" border-right="0.5pt solid black">
                    <#assign product = invoiceItem.getRelatedOne("Product", false)>
                        <fo:block text-align="left">${product.internalName}${product.productId!}</fo:block>
                        <fo:block text-align="left">${product.partDescription!}</fo:block>
                    </fo:table-cell>
                      <fo:table-cell padding="5pt"  text-align="left" border-right="0.5pt solid black">
                        <fo:block text-align="center"> <#if invoiceItem.quantity??>${invoiceItem.quantity?string.number}</#if> </fo:block>
                    </fo:table-cell>
                    <fo:table-cell text-align="right" padding="5pt" border-right="0.5pt solid black">
                        <fo:block> <#if invoiceItem.quantity??><@ofbizCurrency amount=invoiceItem.amount! isoCode=invoice.currencyUomId!/></#if> </fo:block>
                    </fo:table-cell>
                    <fo:table-cell text-align="right" padding="5pt" >
                        <fo:block font-family="NotoSans"> <@ofbizCurrency amount=(Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemTotal(invoiceItem)) isoCode=invoice.currencyUomId!/> </fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </#if>
        </#list>
        <fo:table-row >
            <fo:table-cell number-columns-spanned="5" border-top="0.5pt solid black">
               <fo:table table-layout="fixed" border-spacing="3pt" border="0.5pt solid black" border-top="0pt"  font-size="9pt">
                  <fo:table-column column-width="50%"/>
                  <fo:table-column column-width="50%"/>
                  <fo:table-body font-size="9pt">
                    <fo:table-row >
                      <fo:table-cell padding="5pt" border-right="1pt solid black" font-size="9pt"> 
                        <fo:block space-after="4pt"><fo:inline font-weight="bold">Amount in Words : </fo:inline><fo:inline >${amountInWords} </fo:inline></fo:block>
                       
                      </fo:table-cell>
                      <fo:table-cell padding="5pt"> 
                        <fo:block>
                           <fo:table table-layout="fixed" border-spacing="3pt"   font-size="9pt">
                              <fo:table-column column-width="70%"/>
                              <fo:table-column column-width="30%"/>
                              <fo:table-body font-size="9pt">
                                <fo:table-row >
                                  <fo:table-cell padding="3pt" font-size="9pt">
                                  <fo:block text-align="right" >Gross Total :</fo:block>
                                  </fo:table-cell>
                                   <fo:table-cell padding="3pt" font-size="9pt">
                                  <fo:block font-family="NotoSans"><@ofbizCurrency amount=invoiceNoTaxTotal isoCode=invoice.currencyUomId!/></fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                                <#list invoiceItems as invoiceItem>
                                  <#assign itemType = invoiceItem.getRelatedOne("InvoiceItemType", false)>
                                  <#assign isItemAdjustment = Static["org.apache.ofbiz.entity.util.EntityTypeUtil"].hasParentType(delegator, "InvoiceItemType", "invoiceItemTypeId", itemType.getString("invoiceItemTypeId"), "parentTypeId", "INVOICE_ADJ")/>
                                  <#assign description = Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemDescription(dispatcher, invoiceItem, locale)>
                                  <#if isItemAdjustment>
                                  <fo:table-row >
                                          <fo:table-cell padding="3pt">
                                          <fo:block text-align="right" font-size="9pt">${description!} :</fo:block>
                                          </fo:table-cell>
                                          <fo:table-cell padding="3pt">
                                          <fo:block font-family="NotoSans" font-size="9pt"><@ofbizCurrency amount=(Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemTotal(invoiceItem)) isoCode=invoice.currencyUomId!/></fo:block>
                                          </fo:table-cell>
                                        </fo:table-row>
                                 </#if>
                                </#list>
                                 <fo:table-row >
                                  <fo:table-cell padding="3pt">
                                  <fo:block text-align="right" font-size="9pt">Grand Total :</fo:block>
                                  </fo:table-cell>
                                   <fo:table-cell padding="3pt">
                                  <fo:block font-family="NotoSans" font-size="9pt"> <@ofbizCurrency amount=invoiceTotal isoCode=invoice.currencyUomId!/></fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                              </fo:table-body>
                            </fo:table> 
                        </fo:block>
                      </fo:table-cell>
                    </fo:table-row>
                  </fo:table-body>
                </fo:table>
            </fo:table-cell>
        </fo:table-row>
        <#-- the grand total -->
        
    </fo:table-body>
</fo:table>

 <#-- a block with the invoice message-->
 <fo:table table-layout="fixed" border-spacing="3pt" border="0.5pt solid black"  font-size="9pt">
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="50%"/>
    <fo:table-body font-size="9pt">
      <fo:table-row>
        <fo:table-cell   number-columns-spanned="2" border="0.5pt solid black" padding="10pt">
           <fo:block font-size ="10pt" text-align="center" font-weight="bold">OUR BANKERS NAME</fo:block>
        </fo:table-cell>
      </fo:table-row>
      <fo:table-row>
           <fo:table-cell   border="0.5pt solid black">
              <fo:table table-layout="fixed" border-spacing="3pt"  font-size="9pt">
                    <fo:table-column column-width="50%"/>
                    <fo:table-column column-width="50%"/>
                    <fo:table-body font-size="8pt">
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >Name of the Bank : <fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.Bank!}</#if></fo:inline>  </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >Branch :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.Branch!}</#if></fo:inline></fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >Branch Code :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.BranchCode!}</#if></fo:inline> </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >MICR Code :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.MICRCode!}</#if></fo:inline></fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell number-columns-spanned="2"  padding="6pt " border="0.5pt solid black">
                            <fo:block font-size ="9pt" >Account No :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.AccountNo!}</#if></fo:inline> </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                    </fo:table-body>
                </fo:table> 
           </fo:table-cell>
           <fo:table-cell  border="0.5pt solid black"> 
               <fo:table table-layout="fixed" border-spacing="3pt"  font-size="9pt">
                    <fo:table-column column-width="50%"/>
                    <fo:table-column column-width="50%"/>
                    <fo:table-body font-size="8pt">
                        <fo:table-row>
                          <fo:table-cell number-columns-spanned="2"  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >Address :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.Address!}</#if></fo:inline> </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                         <fo:table-row>
                          <fo:table-cell number-columns-spanned="2"  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >IFSC Code :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.IFSCCode!}</#if></fo:inline> </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell number-columns-spanned="2"  padding="3pt" border="0.5pt solid black">
                            <fo:block font-size ="9pt" >Account Type :<fo:inline font-weight="bold"><#if bankDetail?has_content>${bankDetail.AccountType!}</#if></fo:inline> </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                    </fo:table-body>
                </fo:table>
           </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
           <fo:table-cell   border="0.5pt solid black">
              <fo:table table-layout="fixed" border-spacing="3pt"  font-size="9pt">
                    <fo:table-column column-width="50%"/>
                    <fo:table-column column-width="50%"/>
                    <fo:table-body font-size="8pt">
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">Dispatch through</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >:<#if bankDetail?has_content>${bankDetail.dispatchthrough!}</#if></fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">Payment Terms</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >:<#if bankDetail?has_content>${bankDetail.paymentTerms!}</#if></fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">Party's GSTIN No </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >: <#if customerTaxCode?has_content> ${customerTaxCode.partyTaxId} </#if></fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">Date &amp; time of Preparation  of invoice</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >:${invoiceDate!}</fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">Date &amp; Time of Dispatch of goods</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >: <#if bankDetail?has_content>${bankDetail.dateofDispatch!}</#if></fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        
                    </fo:table-body>
                </fo:table> 
           </fo:table-cell>
           <fo:table-cell  border="0.5pt solid black"> 
               <fo:table table-layout="fixed" border-spacing="3pt"  font-size="8pt">
                    <fo:table-column column-width="50%"/>
                    <fo:table-column column-width="50%"/>
                    <fo:table-body font-size="8pt">
                       <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">OUR CST No</fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >:</fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                         <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">TNGST NO </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >:</fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                       <fo:table-row>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" font-weight="bold">GSTIN NO  </fo:block>
                          </fo:table-cell>
                          <fo:table-cell  padding="3pt" >
                            <fo:block font-size ="9pt" >: 33AAACI0926J1ZV</fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                        <fo:table-row>
                          <fo:table-cell number-columns-spanned="2"  padding="3pt" border="0.5pt solid black" border-bottom="0pt">
                            <fo:block font-size ="9pt" >Certified that the particulars given above are true and correct and the
                                amount indicted represents the price charged and that there is no
                                cash flow of additional consideration directly or indirectly from the
                                buyer.
                            </fo:block>
                          </fo:table-cell>
                        </fo:table-row>
                    </fo:table-body>
                </fo:table>
           </fo:table-cell>
        </fo:table-row>
       
        
    </fo:table-body>
 </fo:table>
 <fo:block break-after="page"/>
 <fo:table table-layout="fixed" border-spacing="3pt" border="0.5pt solid black"  font-size="9pt">
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="50%"/>
    <fo:table-body font-size="9pt">
     <fo:table-row>
          <fo:table-cell   number-columns-spanned="2" border="0.5pt solid black" padding="5pt">
            <fo:block font-size ="9pt" text-align="right" font-weight="bold" line-height="1in">For IYAPPAN ENGINEERING INDUSTRIES PRIVATE LIMITED</fo:block>
            <fo:block font-size ="9pt" text-align="right" font-weight="bold">Authorized Signatory</fo:block>
          </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
 </fo:table>
 <#if invoice.invoiceMessage?has_content><fo:block>${invoice.invoiceMessage}</fo:block></#if>

</#escape>
