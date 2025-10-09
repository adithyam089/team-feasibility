<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->
<#escape x as x?xml>
<#list 1..5 as i>
<#if i == 1>
<fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt">ORIGINAL FOR BUYER</fo:block></#if>
<#if i == 2><fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt">DUPLICATE FOR TRANSPORTER</fo:block></#if>
<#if i == 3><fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt">TRIPLICATE FOR SUPPLIER</fo:block></#if>
<#if i == 4><fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt">QUADRUPLICATE FOR SUPPLIER</fo:block></#if>
<#if i == 5><fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt">EXTRA COPY FOR SUPPLIER.</fo:block></#if>
<fo:table table-layout="fixed" width="100%" font-size="9pt">
   <fo:table-column column-width="30%"/>
   <fo:table-column column-width="30%"/>
   <fo:table-column column-width="40%"/>
    <fo:table-body>
      <fo:table-row border="0.5pt solid black"  >
        <fo:table-cell padding="9px" border-right="0.5pt solid black">
            <fo:block font-size="10pt" font-weight="bold">Buyer: </fo:block>
              <#if billingAddress??>
                  <#assign billToPartyNameResult = dispatcher.runSync("getPartyNameForDate", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("partyId", billToParty.partyId, "compareDate", invoice.invoiceDate, "userLogin", userLogin))/>
                  <fo:block>${billToPartyNameResult.fullName?default(billingAddress.toName)?default("Billing Name Not Found")}</fo:block>
                  ${setContextField("postalAddress", billingAddress)}
                  ${screens.render("component://party/widget/partymgr/PartyScreens.xml#postalAddressPdfFormatter")}
                  <#if customerTaxCode?has_content>
                      <fo:block>${uiLabelMap.PartyTaxId}: ${customerTaxCode.partyTaxId}</fo:block>
                  </#if>
              <#else>
                  <fo:block>${uiLabelMap.AccountingNoGenBilAddressFound}${billToParty.partyId}</fo:block>
              </#if>
        </fo:table-cell>
        <fo:table-cell border-right="0.5pt solid black" padding="9px">
              <#if postalAddress??>
                <fo:block >
                    <#if postalAddress?has_content>
                      <fo:block font-size="10pt"  font-weight="bold" space-after="0.03in">Consignee</fo:block>
                      <#if postalAddress.attnName?has_content>
                        <fo:block font-weight="bold"> ${postalAddress.attnName!}</fo:block>
                      </#if>
                      <fo:block> ${postalAddress.toName!}</fo:block>
                      <fo:block>${postalAddress.address1!}</fo:block>
                      <fo:block>${postalAddress.address2!}</fo:block>
                      <fo:block>
                      ${postalAddress.city!}<#if postalAddress.stateProvinceGeoId?has_content>, ${postalAddress.stateProvinceGeoId}</#if>
                      ${postalAddress.postalCode!} ${postalAddress.countryGeoId!}
                      </fo:block>
                      </#if>
                </fo:block>
              <#else>
                  <fo:block/>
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
                                <fo:block  line-height="12pt">Invoice No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"><#if invoice?has_content>${invoice.invoiceId}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">Invoice Date:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">${invoiceDate!}</fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">Delivery Note No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"><#if shipment?has_content>${shipment.shipmentId}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">Delivery Note Date:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"> <#if shipment?has_content>
                                  <#assign dateFormat = Static["java.text.DateFormat"].LONG/>
                                  <#assign postedDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((shipment.createdDate)!)/>

                                  ${postedDate}</#if>
                                  </fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">PO Number No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"><#if customerPo?has_content> ${customerPo.customerPONumber!""}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">PO Number Date No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"><#if customerPo?has_content> 
                                                        <#assign poReceiveDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((customerPo.poReceiveDate)!)/>
                                                        :  ${poReceiveDate!""}
                                                        </#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">Sale Order No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"><#if orderHeader?has_content>
                                       ${orderHeader.orderId!""}
                                      </#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">Payment Due Date:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"><#if dueDate?has_content>
                                 <#assign dueDatepayment = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((dueDate)!)/>${dueDatepayment!""}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt">Payment Terms:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                <fo:block  line-height="12pt"></fo:block>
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
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="10%"/>
            <fo:table-column column-width="10%"/>
            <fo:table-column column-width="15%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>

    <fo:table-header height="14px">
      <fo:table-row border="0.5pt solid black" >
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold">S.No</fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold">${uiLabelMap.CommonDescription}</fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold">HSN / SAC</fo:block>
        </fo:table-cell>
         <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
          <fo:block font-weight="bold">Tax</fo:block>
        </fo:table-cell>
        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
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


    <fo:table-body font-size="10pt">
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
                    <fo:table-cell padding="5pt" border="0.5pt solid black">
                        <fo:block text-align="left">${invoiceItem_index + 1} </fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" border="0.5pt solid black">
                    <#assign product = invoiceItem.getRelatedOne("Product", false)>
                        <fo:block text-align="left">${product.internalName}${product.productId!}</fo:block>
                        <fo:block text-align="left">${product.partDescription!}</fo:block>
                    </fo:table-cell>
                     <fo:table-cell padding="5pt" border="0.5pt solid black" >
                     <#if taxdetails?has_content>
                     <#list taxdetails as hascode>
                      <#if hascode.productId == invoiceItem.productId>
                          <fo:block text-align="center">${hascode.hsnCode!""}</fo:block>
                      </#if>
                     </#list>
                     </#if> 
                    </fo:table-cell>
                     <fo:table-cell padding="5pt" border="0.5pt solid black">
                     <#if taxautority?has_content>
                       <fo:block text-align="center">${taxautority.taxPercentage!""} %</fo:block>
                      </#if> 
                    </fo:table-cell>
                      <fo:table-cell padding="5pt" border="0.5pt solid black">
                        <fo:block text-align="center"> <#if invoiceItem.quantity??>${invoiceItem.quantity?string.number}</#if> </fo:block>
                    </fo:table-cell>
                    <fo:table-cell text-align="right" padding="5pt" border="0.5pt solid black">
                        <fo:block> <#if invoiceItem.quantity??><@ofbizCurrency amount=invoiceItem.amount! isoCode=invoice.currencyUomId!/></#if> </fo:block>
                    </fo:table-cell>
                    <fo:table-cell text-align="right" padding="5pt" border="0.5pt solid black">
                        <fo:block font-family="NotoSans"> <@ofbizCurrency amount=(Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemTotal(invoiceItem)) isoCode=invoice.currencyUomId!/> </fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </#if>
        </#list>
        <fo:table-row >
            <fo:table-cell number-columns-spanned="7">
               <fo:table table-layout="fixed" border-spacing="3pt" border="0.5pt solid black" border-top="0pt"  font-size="9pt">
                  <fo:table-column column-width="50%"/>
                  <fo:table-column column-width="50%"/>
                  <fo:table-body font-size="10pt">
                    <fo:table-row >
                      <fo:table-cell padding="5pt" border-right="1pt solid black" font-size="9pt"> 
                        <fo:block space-after="4pt"><fo:inline font-weight="bold">Amount in Words : </fo:inline><fo:inline >${amountInWords} </fo:inline></fo:block>
                        <fo:block  font-weight="bold" space-after="8pt">Bank Details:</fo:block>
                        <fo:block font-weight="bold" space-after="2pt">UdyogAadhar : 872051479811</fo:block>
                        <fo:block font-weight="bold" space-after="4pt">EM-2 : 330011202794 Part II - Small</fo:block>
                      </fo:table-cell>
                      <fo:table-cell padding="5pt"> 
                        <fo:block>
                           <fo:table table-layout="fixed" border-spacing="3pt"   font-size="9pt">
                              <fo:table-column column-width="70%"/>
                              <fo:table-column column-width="30%"/>
                              <fo:table-body font-size="10pt">
                                <fo:table-row >
                                  <fo:table-cell padding="6pt" font-size="9pt">
                                  <fo:block text-align="right" >Gross Total :</fo:block>
                                  </fo:table-cell>
                                   <fo:table-cell padding="6pt" font-size="9pt">
                                  <fo:block font-family="NotoSans"><@ofbizCurrency amount=invoiceNoTaxTotal isoCode=invoice.currencyUomId!/></fo:block>
                                  </fo:table-cell>
                                </fo:table-row>
                                <#list invoiceItems as invoiceItem>
                                  <#assign itemType = invoiceItem.getRelatedOne("InvoiceItemType", false)>
                                  <#assign isItemAdjustment = Static["org.apache.ofbiz.entity.util.EntityTypeUtil"].hasParentType(delegator, "InvoiceItemType", "invoiceItemTypeId", itemType.getString("invoiceItemTypeId"), "parentTypeId", "INVOICE_ADJ")/>
                                  <#assign description = Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemDescription(dispatcher, invoiceItem, locale)>
                                  <#if isItemAdjustment>
                                  <fo:table-row >
                                          <fo:table-cell padding="6pt">
                                          <fo:block text-align="right" font-size="9pt">${description!} :</fo:block>
                                          </fo:table-cell>
                                          <fo:table-cell padding="6pt">
                                          <fo:block font-family="NotoSans" font-size="9pt"><@ofbizCurrency amount=(Static["org.apache.ofbiz.accounting.invoice.InvoiceWorker"].getInvoiceItemTotal(invoiceItem)) isoCode=invoice.currencyUomId!/></fo:block>
                                          </fo:table-cell>
                                        </fo:table-row>
                                 </#if>
                                </#list>
                                 <fo:table-row >
                                  <fo:table-cell padding="6pt">
                                  <fo:block text-align="right" font-size="9pt">Grand Total :</fo:block>
                                  </fo:table-cell>
                                   <fo:table-cell padding="6pt">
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

<#--  <#if vatTaxIds?has_content>
 <fo:table>
    <fo:table-column column-width="105mm"/>
    <fo:table-column column-width="40mm"/>
    <fo:table-column column-width="25mm"/>

    <fo:table-header>
      <fo:table-row>
        <fo:table-cell>
          <fo:block/>
        </fo:table-cell>
        <fo:table-cell border-bottom-style="solid" border-bottom-width="thin" border-bottom-color="black">
          <fo:block font-weight="bold">${uiLabelMap.AccountingVat}</fo:block>
        </fo:table-cell>
        <fo:table-cell text-align="right" border-bottom-style="solid" border-bottom-width="thin" border-bottom-color="black">
          <fo:block font-weight="bold">${uiLabelMap.AccountingAmount}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-header>

    <fo:table-body font-size="10pt">

    <#list vatTaxIds as vatTaxId>
    <#assign taxRate = delegator.findOne("TaxAuthorityRateProduct", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("taxAuthorityRateSeqId", vatTaxId), true)/>
    <fo:table-row>
        <fo:table-cell>
          <fo:block/>
        </fo:table-cell>
        <fo:table-cell number-columns-spanned="1">
            <fo:block>${taxRate.description}</fo:block>
        </fo:table-cell>
        <fo:table-cell number-columns-spanned="1" text-align="right">
            <fo:block font-weight="bold"><@ofbizCurrency amount=vatTaxesByType[vatTaxId] isoCode=invoice.currencyUomId!/></fo:block>
        </fo:table-cell>
    </fo:table-row>
    </#list>
    </fo:table-body>
 </fo:table>
</#if>  -->

 <#-- a block with the invoice message-->
 <fo:table table-layout="fixed" border-spacing="3pt" border="0.5pt solid black" padding="5pt" font-size="9pt">
    
            <fo:table-column column-width="50%"/>
            <fo:table-column column-width="50%"/>
            
      <fo:table-body font-size="10pt">
      <fo:table-row>
           <fo:table-cell  padding="10pt">
           <fo:block font-weight="bold">Terms And Conditions:</fo:block>
           <#if terms?has_content>
              <fo:table table-layout="fixed" border-spacing="3pt"  font-size="9pt">
                  <fo:table-column column-width="50%"/>
                  <fo:table-column column-width="50%"/>
                  <fo:table-body font-size="10pt">
                    <#list terms as term>
                    <#assign termType = term.getRelatedOne("TermType", false)/>
                      <fo:table-row>
                        <fo:table-cell>
                          <fo:block font-size ="10pt" font-weight="bold">${term_index + 1}${termType.description!} </fo:block>
                        </fo:table-cell>
                        <fo:table-cell>
                          <fo:block font-size ="10pt" font-weight="bold">${termType.description!} ${term.description!} ${term.termDays!} ${term.textValue!}</fo:block>
                        </fo:table-cell>
                      </fo:table-row>
                      </#list>
                  </fo:table-body>
              </fo:table> 
             </#if>
           </fo:table-cell>
           <fo:table-cell padding="10pt"> 
              <fo:block space-after="0.6in" text-align="right" font-size="8.6pt" font-weight="bold">For IYAPPAN ENGINEERING INDUSTRIES PRIVATE LIMITED</fo:block>
              <fo:block space-after="1.5in" text-align="right">Authorized Signatory</fo:block>
              <fo:block visibility="hidden">Authorized Signatory</fo:block>
           </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
 </fo:table>
 <#if invoice.invoiceMessage?has_content><fo:block>${invoice.invoiceMessage}</fo:block></#if>

 <#if i < 5>
    <fo:block break-after="page"/>
  </#if>
 </#list>
</#escape>
