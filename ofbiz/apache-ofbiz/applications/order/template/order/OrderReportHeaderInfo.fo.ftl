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
<#if "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
 <!-- Supplier (Purchased From) | Buyer (Deliver To) | Our Bankers -->
<fo:block>
  <fo:table table-layout="fixed" width="100%" font-size="9pt" border-top="1pt solid lightgrey" border-left="1pt solid lightgrey" space-after="4pt">
    <fo:table-column column-width="33.5%"/>
    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="33.5%"/>
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
            <#if supplierGeneralContactMechValueMap??>
                <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
                <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
                <#if postalAddress?has_content>
                    <fo:block padding="2pt">
                        <#if postalAddress.toName?has_content><fo:block font-weight="bold" line-height="12pt">${postalAddress.toName}</fo:block></#if>
                        <fo:block line-height="12pt">${postalAddress.address1!}</fo:block>
                        <#if postalAddress.address2?has_content><fo:block line-height="12pt">${postalAddress.address2!}</fo:block></#if>
                        <fo:block line-height="12pt">
                            <#assign stateGeo = (delegator.findOne("Geo", {"geoId", postalAddress.stateProvinceGeoId!}, false))! />
                            ${postalAddress.city}<#if stateGeo?has_content>, ${stateGeo.geoName!}</#if> ${postalAddress.postalCode!}
                        </fo:block>
                        <fo:block line-height="12pt">
                            <#assign countryGeo = (delegator.findOne("Geo", {"geoId", postalAddress.countryGeoId!}, false))! />
                            <#if countryGeo?has_content>${countryGeo.geoName!}</#if>
                        </fo:block>
                    </fo:block>                
                </#if>
            <#else>
                <#assign vendorParty = orderReadHelper.getBillFromParty()>
                <fo:block padding="2pt" >
                    <fo:inline font-weight="bold">${uiLabelMap.OrderPurchasedFrom}:</fo:inline> ${Static['org.apache.ofbiz.party.party.PartyHelper'].getPartyName(vendorParty)}
                </fo:block>
            </#if>
        </fo:table-cell>
        <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
        <#if orderNotes?has_content>
            <#list orderNotes as note>
                            <#if (note.internalNote?has_content) && (note.internalNote != "Y") && (note.noteName == 'Ref')>
                            <fo:block font-weight="bold" line-height="12pt"> ${note.noteName!""}</fo:block>
                            <fo:block>${note.noteInfo!}</fo:block>
                            </#if>
            </#list> 
         <#else>
            <fo:block></fo:block>
        </#if>
         <fo:block></fo:block>
        </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="0.5pt solid lightgrey">
          <fo:block font-weight="bold">Our Banker's :</fo:block>
          <fo:block line-height="12pt">State Bank of India</fo:block>
          <fo:block line-height="12pt">SIDCO Industrial Estate Branch</fo:block>
          <fo:block line-height="12pt">Ambattur, Chennai - 600098</fo:block>
        </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
                <fo:block padding="2pt">
                    <#if supplierGeneralContactMechValueMap??>
                    <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
                    <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
                    <#if postalAddress?has_content>
                        <fo:block line-height="12pt">GSTIN No.: <#if taxDetails?has_content>${taxDetails.partyTaxId!""}</#if></fo:block>
                        <fo:block font-weight="bold" line-height="12pt">Kind Attn: ${postalAddress.attnName!}</fo:block>
                            <fo:block >Email ID: 
                                <#if emailAddresses?has_content> 
                                    <#list emailAddresses as email>
                                   
                                        ${email}<#if email_has_next>, </#if>
                                      
                                    </#list>
                                </#if>
                            </fo:block>
                            <fo:block >Ph: 
                                <#if phoneNumbers?has_content>
                                    <#list phoneNumbers as phone>
                                   
                                        +${phone.countryCode}-${phone.areaCode}${phone.contactNumber}<#if phone_has_next>, </#if>
                                     
                                    </#list>
                                </#if>
                            </fo:block>
                    </#if>
                    </#if>       
                </fo:block>
            </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
         <#if orderNotes?has_content>
         <#list orderNotes as note>
                        <#if (note.internalNote?has_content) && (note.internalNote != "Y") && (note.noteName == 'Remarks')>
                         <fo:block font-weight="bold"> ${note.noteName!""}</fo:block>
                         <fo:block>${note.noteInfo!}</fo:block>
                        </#if>
         </#list>
         <#else>
            <fo:block></fo:block>
        </#if>

        </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="0.5pt solid lightgrey">
          <fo:block/>
        </fo:table-cell>

      </fo:table-row>
    </fo:table-body>
  </fo:table>
</fo:block>
<#else>
    <fo:block>
  <fo:table table-layout="fixed" width="100%" font-size="9pt" border-top="1pt solid lightgrey" border-left="1pt solid lightgrey" space-after="4pt">
    <fo:table-column column-width="33.5%"/>
    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="33.5%"/>
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
            <#if supplierGeneralContactMechValueMap??>
                <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
                <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
                <#if postalAddress?has_content>
                    <fo:block padding="2pt">
                        <#if postalAddress.toName?has_content><fo:block font-weight="bold" line-height="12pt">${postalAddress.toName}</fo:block></#if>
                        <fo:block line-height="12pt">${postalAddress.address1!}</fo:block>
                        <#if postalAddress.address2?has_content><fo:block line-height="12pt">${postalAddress.address2!}</fo:block></#if>
                        <fo:block line-height="12pt">
                            <#assign stateGeo = (delegator.findOne("Geo", {"geoId", postalAddress.stateProvinceGeoId!}, false))! />
                            ${postalAddress.city}<#if stateGeo?has_content>, ${stateGeo.geoName!}</#if> ${postalAddress.postalCode!}
                        </fo:block>
                        <fo:block line-height="12pt">
                            <#assign countryGeo = (delegator.findOne("Geo", {"geoId", postalAddress.countryGeoId!}, false))! />
                            <#if countryGeo?has_content>${countryGeo.geoName!}</#if>
                        </fo:block>
                    </fo:block>                
                </#if>
            <#else>
                <#assign vendorParty = orderReadHelper.getBillFromParty()>
                <fo:block padding="2pt" >
                    <fo:inline font-weight="bold">${uiLabelMap.OrderPurchasedFrom}:</fo:inline> 
                </fo:block>
                <fo:block>
                ${Static['org.apache.ofbiz.party.party.PartyHelper'].getPartyName(vendorParty)}</fo:block>
            </#if>
        </fo:table-cell>
        <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
        <#if orderNotes?has_content>
            <#list orderNotes as note>
                <#if (note.internalNote?has_content) && (note.internalNote != "Y") && (note.noteName == 'Ref')>
                    <fo:block font-weight="bold"> ${note.noteName!""}</fo:block>
                    <fo:block>${note.noteInfo!}</fo:block>
                </#if>
            </#list>
         <#else>
            <fo:block>Remark:</fo:block>
         </#if>
        </fo:table-cell>
        <fo:table-cell padding="4pt" border-right="0.5pt solid lightgrey">
            <#if orderPaymentPreferences?has_content>
                <fo:block space-after="0.1in">
                    <fo:block font-weight="bold" padding="2pt">
                    ${uiLabelMap.AccountingPaymentInformation}:
                    </fo:block>
                    <#list orderPaymentPreferences as orderPaymentPreference>
                    <fo:block text-indent="0.2in" padding="2pt">
                        <#assign paymentMethodTypeId = orderPaymentPreference.paymentMethodTypeId!"" />
                        <#assign paymentMethodType = orderPaymentPreference.getRelatedOne("PaymentMethodType", false)! />

                        <#if paymentMethodTypeId == "CREDIT_CARD" && orderPaymentPreference.paymentMethodId?has_content>
                        <#assign paymentMethod = orderPaymentPreference.getRelatedOne("PaymentMethod", false)! />
                        <#if paymentMethod??>
                            <#assign creditCard = paymentMethod.getRelatedOne("CreditCard", false)! />
                            <#if creditCard??>
                            ${Static["org.apache.ofbiz.accounting.payment.PaymentWorker"].getCreditCardDisplay(creditCard)}
                            </#if>
                        </#if>
                        <#else>
                        ${paymentMethodType.description!}
                        </#if>
                    </fo:block>
                    </#list>
                </fo:block>
            </#if>
        </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
                <fo:block padding="2pt">
                    <#if supplierGeneralContactMechValueMap??>
                    <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
                    <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
                    <#if postalAddress?has_content>
                        <fo:block line-height="12pt">GSTIN No.: <#if taxDetails?has_content>${taxDetails.partyTaxId!""}</#if></fo:block>
                        <fo:block font-weight="bold" line-height="12pt">Kind Attn: ${postalAddress.attnName!}</fo:block>
                            <fo:block >Email ID: 
                                <#if emailAddresses?has_content> 
                                    <#list emailAddresses as email>
                                   
                                        ${email}<#if email_has_next>, </#if>
                                      
                                    </#list>
                                </#if>
                            </fo:block>
                            <fo:block >Ph: 
                                <#if phoneNumbers?has_content>
                                    <#list phoneNumbers as phone>
                                   
                                        +${phone.countryCode}-${phone.areaCode}${phone.contactNumber}<#if phone_has_next>, </#if>
                                     
                                    </#list>
                                </#if>
                            </fo:block>
                    </#if>
                    </#if>       
                </fo:block>
            </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="1pt solid lightgrey">
         <#if orderNotes?has_content>
            <#list orderNotes as note>
                            <#if (note.internalNote?has_content) && (note.internalNote != "Y") && (note.noteName == 'Remarks')>
                            <fo:block font-weight="bold"> ${note.noteName!""}</fo:block>
                            <fo:block>${note.noteInfo!}</fo:block>
                            </#if>
            </#list>
         <#else>
            <fo:block></fo:block>
         </#if>
        </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="0.5pt solid lightgrey">
           <fo:block></fo:block>
        </fo:table-cell>

      </fo:table-row>
    </fo:table-body>
  </fo:table>
</fo:block>
</#if>
</#escape>
