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
  <fo:table table-layout="fixed" width="100%" font-size="9pt" border-top="0.1pt solid lightgrey" border-left="0.1pt solid black" space-after="4pt">
    <fo:table-column column-width="33.5%"/>
    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="33.5%"/>
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell padding="4pt" border-right="0.1pt solid lightgrey">
        <#if supplierGeneralContactMechValueMap??>
        <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
        <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
        <#if postalAddress?has_content>
            <fo:block padding="2pt">
                <#if postalAddress.toName?has_content><fo:block font-weight="bold">${postalAddress.toName}</fo:block></#if>
                <fo:block>${postalAddress.address1!}</fo:block>
                <#if postalAddress.address2?has_content><fo:block>${postalAddress.address2!}</fo:block></#if>
                <fo:block>
                    <#assign stateGeo = (delegator.findOne("Geo", {"geoId", postalAddress.stateProvinceGeoId!}, false))! />
                    ${postalAddress.city}<#if stateGeo?has_content>, ${stateGeo.geoName!}</#if> ${postalAddress.postalCode!}
                </fo:block>
                <fo:block>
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

        

        <fo:table-cell padding="4pt" border-right="0.1pt solid lightgrey">
          <fo:block font-weight="bold">Your Ref :</fo:block>
          <fo:block>YOUR EMAIL QUOTE REF NO: ,DT:</fo:block>
        </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="0.5pt solid lightgrey">
          <fo:block font-weight="bold">Our Banker's :</fo:block>
          <fo:block>State Bank of India</fo:block>
          <fo:block>SIDCO Industrial Estate Branch</fo:block>
          <fo:block>Ambattur, Chennai - 600098</fo:block>
        </fo:table-cell>
        </fo:table-row>
   
        <fo:table-row>
        <fo:table-cell padding="4pt" border-right="0.1pt solid lightgrey">
        
            <fo:block padding="2pt">
         <#if supplierGeneralContactMechValueMap??>
        <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
        <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
        <#if postalAddress?has_content>
                <fo:block>GSTIN No.: 29ABYPK6986G1ZK</fo:block>
                <fo:block font-weight="bold">Kind Attn: </fo:block><#if postalAddress.attnName?has_content><fo:block>${postalAddress.attnName!}</fo:block></#if>
                <fo:block>Email ID: ${emailContactMechList!}</fo:block>
                <fo:block>Ph: </fo:block>
                <fo:block>Mobile: 080-41328152, 41234150</fo:block>
                            
        </#if>
        </#if>       
        </fo:block>
        </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="0.1pt solid lightgrey">
          <fo:block>Remarks:</fo:block>
          <fo:block>Material Requisition Form - Stores - Request. No. </fo:block>
        </fo:table-cell>

        <fo:table-cell padding="4pt" border-right="0.5pt solid lightgrey">
          <fo:block/>
        </fo:table-cell>

      </fo:table-row>
    </fo:table-body>
  </fo:table>
</fo:block>
<#else>
    <fo:table padding="5pt" table-layout="fixed" space-after="0.1in">
    <fo:table-column column-width="20%"/>
    <fo:table-column column-width="50%"/>
        <fo:table-body>
        <#if orderHeader.getRelatedOne("OrderType", false).get("description",locale) == "Sales Order">
        <#if quoteIdDate?has_content>
            <fo:table-row>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold" text-align="right">Customer PO No:</fo:block>
                    </fo:table-cell>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold">${quoteIdDate.customerPONumber!""}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                <#assign dateFormat = Static["java.text.DateFormat"].LONG>
                <#assign customerDate = Static["java.text.DateFormat"].getDateInstance(dateFormat,locale).format(quoteIdDate.poReceiveDate)>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold" text-align="right">Customer PO Date:</fo:block>
                    </fo:table-cell>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold">${customerDate!""}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
                <#else>
                <fo:table-row>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold" text-align="right">Customer PO No:</fo:block>
                    </fo:table-cell>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold"></fo:block>
                    </fo:table-cell>
                </fo:table-row>
                <fo:table-row>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold" text-align="right">Customer PO Date:</fo:block>
                    </fo:table-cell>
                    <fo:table-cell  padding="3.6pt">
                        <fo:block font-weight="bold"></fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </#if>
        </#if>
            <fo:table-row>
                <fo:table-cell  padding="3.6pt">
                    <fo:block font-weight="bold" text-align="right">${uiLabelMap.OrderOrder} ${uiLabelMap.CommonNbr} :</fo:block>
                </fo:table-cell>
                <fo:table-cell  padding="3.6pt">
                    <fo:block>${orderId}</fo:block>
                </fo:table-cell>
            </fo:table-row>
            <fo:table-row>
                <fo:table-cell  padding="3.8pt">
                    <fo:block font-weight="bold" text-align="right">${uiLabelMap.OrderDateOrdered} :</fo:block>
                </fo:table-cell>
                <#assign dateFormat = Static["java.text.DateFormat"].LONG>
                <#assign orderDate = Static["java.text.DateFormat"].getDateInstance(dateFormat,locale).format(orderHeader.get("orderDate"))>
                <fo:table-cell  padding="3.8pt">
                    <fo:block>${orderDate}</fo:block>
                </fo:table-cell>
            </fo:table-row>
            <#--  <fo:table-row>
                <fo:table-cell padding="3.6pt">
                    <fo:block font-weight="bold">${uiLabelMap.OrderCurrentStatus}: </fo:block>
                </fo:table-cell>
                <fo:table-cell padding="3.6pt">
                    <fo:block font-weight="bold">${currentStatus.get("description",locale)}</fo:block>
                </fo:table-cell>
            </fo:table-row>
   <#if orderItem.cancelBackOrderDate??>
                <fo:table-row>
                    <fo:table-cell border="1pt solid black" padding="3.3pt">
                        <fo:block font-weight="bold">${uiLabelMap.FormFieldTitle_cancelBackOrderDate}</fo:block>
                    </fo:table-cell>
                    <#assign dateFormat = Static["java.text.DateFormat"].LONG>
                    <#assign cancelBackOrderDate = Static["java.text.DateFormat"].getDateInstance(dateFormat,locale).format(orderItem.get("cancelBackOrderDate"))>
                    <fo:table-cell border="1pt solid black" padding="3.3pt">
                        <#if cancelBackOrderDate?has_content>
                            <fo:block>${cancelBackOrderDate}</fo:block>
                        </#if>
                    </fo:table-cell>
                </fo:table-row>
            </#if>  -->
        </fo:table-body>
    </fo:table>
    </#if>
</#escape>
