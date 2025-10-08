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
<fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt"><#if title?has_content>${title}<#else>Invoice</#if></fo:block>
<fo:table table-layout="fixed" width="100%" space-after="0.3in" font-size="9pt">
   <fo:table-column column-width="30%"/>
   <fo:table-column column-width="30%"/>
   <fo:table-column column-width="40%"/>
    <fo:table-body>
      <fo:table-row border="1pt solid black"  >
        <fo:table-cell padding="9px" border-right="1pt solid black">
            <fo:block>Buyer: </fo:block>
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
        <fo:table-cell border-right="1pt solid black" padding="9px">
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
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Invoice No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"><#if invoice?has_content>${invoice.invoiceId}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Invoice Date:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">${invoiceDate!}</fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Delivery Note No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"><#if shipment?has_content>${shipment.shipmentId}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Delivery Note Date:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"> <#if shipment?has_content>
                                  <#assign dateFormat = Static["java.text.DateFormat"].LONG/>
                                  <#assign postedDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((shipment.createdDate)!)/>

                                  ${postedDate}</#if>
                                  </fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">PO Number No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"><#if customerPo?has_content> ${customerPo.customerPONumber!""}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">PO Number Date No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"><#if customerPo?has_content> 
                                                        <#assign poReceiveDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((customerPo.poReceiveDate)!)/>
                                                        :  ${poReceiveDate!""}
                                                        </#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Sale Order No:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"><#if orderHeader?has_content>
                                       ${orderHeader.orderId!""}
                                      </#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Payment Due Date:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt"><#if dueDate?has_content>
                                 <#assign dueDatepayment = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((dueDate)!)/>${dueDatepayment!""}</#if></fo:block>
                              </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                              <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
                                <fo:block  line-height="12pt">Payment Terms:</fo:block>
                              </fo:table-cell>
                               <fo:table-cell  padding="2pt" text-align="left"  border="1pt solid black">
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
</#escape>
