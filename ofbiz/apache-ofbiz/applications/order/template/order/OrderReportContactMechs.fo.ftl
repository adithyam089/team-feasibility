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
<fo:block>
 <fo:table table-layout="fixed" width="100%" border="0.7pt solid lightgrey">
    <fo:table-column column-width="100%"/>
  <fo:table-body>

    <!-- Title row -->
    <fo:table-row>
      <fo:table-cell padding="4pt">
        <fo:block text-align="center" font-weight="bold" font-size="10pt">
          PURCHASE ORDER
        </fo:block>
      </fo:table-cell>
    </fo:table-row>

    <!-- Details row in single line -->
<fo:table-row> 
  <fo:table-cell padding="4pt" border-top="0.7pt solid lightgrey">
    <!-- Nested table for PO details -->
    <fo:table table-layout="fixed" width="100%">
      <fo:table-column column-width="25%"/>
      <fo:table-column column-width="25%"/>
      <fo:table-column column-width="23%"/>
      <fo:table-column column-width="27%"/>
      <fo:table-body>
        <fo:table-row>
          <!-- PO Number -->
          <fo:table-cell padding="6pt">
            <fo:block font-size="9pt"><fo:inline font-weight="bold">PO Number:</fo:inline>
            <fo:inline font-size="9pt">${orderId!""}</fo:inline>
            </fo:block>
          </fo:table-cell>

          <!-- PO Date -->
          <fo:table-cell padding="6pt">
            <fo:block font-size="9pt"><fo:inline font-weight="bold">PO Date:</fo:inline>
            <fo:inline font-size="9pt">${(orderHeader.get("orderDate")?string("dd/MM/yyyy"))!" "}</fo:inline></fo:block>
          </fo:table-cell>

          <!-- PO Status -->
          <fo:table-cell padding="6pt">
            <fo:block font-size="9pt"><fo:inline font-weight="bold">PO Status:</fo:inline>
            <fo:inline font-size="9pt">${currentStatus.get("description",locale)}</fo:inline></fo:block>
          </fo:table-cell>

          <!-- GSTIN No -->
          <fo:table-cell padding="6pt">
            <fo:block font-weight="bold" font-size="9pt">GSTIN No:
            <fo:inline font-size="9pt">33AAACI0926J1ZV</fo:inline></fo:block>
          </fo:table-cell>
        </fo:table-row>
      </fo:table-body>
    </fo:table>
  </fo:table-cell>
</fo:table-row>
  </fo:table-body>
</fo:table>
</fo:block>
<#else>
 <fo:block  font-weight="bold"  font-size="17pt"  text-align="center">SALES ORDER</fo:block>
<#if "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
    <#if supplierGeneralContactMechValueMap??>
        <#assign contactMech = supplierGeneralContactMechValueMap.contactMech>
        <fo:block font-weight="bold"  padding="2pt" width="19cm">${uiLabelMap.OrderPurchasedFrom}:</fo:block>
        <#assign postalAddress = supplierGeneralContactMechValueMap.postalAddress>
        <#if postalAddress?has_content>
            <fo:block text-indent="0.2in" padding="2pt">
                <#if postalAddress.toName?has_content><fo:block>${postalAddress.toName}</fo:block></#if>
                <#if postalAddress.attnName?has_content><fo:block>${postalAddress.attnName!}</fo:block></#if>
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
</#if>

<#-- List all postal addresses of the order -->
<#list orderContactMechValueMaps as orderContactMechValueMap>
    <#assign contactMech = orderContactMechValueMap.contactMech>
    <#assign contactMechPurpose = orderContactMechValueMap.contactMechPurposeType>
    <#if "POSTAL_ADDRESS" == contactMech.contactMechTypeId>
        <#assign postalAddress = orderContactMechValueMap.postalAddress>
        <fo:block font-weight="bold" space-before="0.3in"  padding="2pt">${contactMechPurpose.get("description",locale)}:</fo:block>
        <fo:block text-indent="0.2in"  padding="2pt">
            <#if postalAddress?has_content>
                <#if postalAddress.toName?has_content><fo:block>${postalAddress.toName!}</fo:block></#if>
                <#if postalAddress.attnName?has_content><fo:block>${postalAddress.attnName!}</fo:block></#if>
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
            </#if>
        </fo:block>
    </#if>
</#list>
<fo:block space-after="0.2in"/>
</#if>


<#include "component://order/template/order/OrderReportHeaderInfo.fo.ftl"/>

</#escape>
