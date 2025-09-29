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
 <!-- Terms, conditions, signature and footer -->
<fo:block space-before="10pt">
  <fo:block font-weight="bold" font-size="9pt">Terms and Conditions:</fo:block>
  <fo:block font-size="8pt" space-before="4pt">
    <fo:block>1. DELIVERY: 10 - 12 Days.</fo:block>
    <fo:block>2. PAYMENT TERMS: 100% payment against Proforma Invoice.</fo:block>
    <fo:block>3. MODE OF DESPATCH: To be dispatched through courier to our Stores, courier charges will be paid extra at actual.</fo:block>
  </fo:block>

  <fo:block space-before="15pt">
    <fo:table table-layout="fixed" width="100%" font-size="9pt">
      <fo:table-column column-width="50%"/>
      <fo:table-column column-width="50%"/>
      <fo:table-body>
        <fo:table-row>
           <fo:table-cell padding="6pt" vertical-align="top" font-weight="bold">
           <fo:block space-before="40pt"/>
    <fo:block space-before="40pt">1.Materials will be accepted only upto 4.00 p.m.</fo:block>
    <fo:block>Customer/Accounts/Purchase/Stores</fo:block>
          </fo:table-cell>         

          <fo:table-cell padding="6pt" vertical-align="bottom" text-align="left">
            <fo:block>For <fo:inline font-weight="bold">IYAPPAN ENGINEERING INDUSTRIES PRIVATE LIMITED</fo:inline></fo:block>
            <fo:block space-before="40pt" text-align="right">Authorized Signatory</fo:block>
          </fo:table-cell>
        </fo:table-row>

      </fo:table-body>
    </fo:table>
  </fo:block>

  <fo:block space-before="5pt" font-size="8pt" text-align="center" border-top="0.1pt solid black">

                <fo:block font-size="8pt" padding-top="2pt">Special Instruction : PLEASE MENTION OUR PURCHASE ORDER NUMBER IN ALL YOUR CORRESPONDENCE</fo:block>
            <fo:block font-size="8pt" space-before="4pt">Kindly send your order acceptance on receipt of this P.O</fo:block>
            
  </fo:block>
</fo:block>
<#else>
<#--  <#if orderPaymentPreferences?has_content>
<fo:block space-after="0.1in">
    <fo:block font-weight="bold"  padding="2pt">${uiLabelMap.AccountingPaymentInformation}:</fo:block>
    <#list orderPaymentPreferences as orderPaymentPreference>
        <fo:block text-indent="0.2in"  padding="2pt">
            <#assign paymentMethodType = orderPaymentPreference.getRelatedOne("PaymentMethodType", false)!>
            <#if (orderPaymentPreference?? && ("CREDIT_CARD" == orderPaymentPreference.getString("paymentMethodTypeId")) && (orderPaymentPreference.getString("paymentMethodId")?has_content))>
                <#assign creditCard = orderPaymentPreference.getRelatedOne("PaymentMethod", false).getRelatedOne("CreditCard", false)>
                ${Static["org.apache.ofbiz.party.contact.ContactHelper"].formatCreditCard(creditCard)}
            <#else>
                ${paymentMethodType.get("description",locale)!}
            </#if>
        </fo:block>
    </#list>
</fo:block>
</#if>  -->

<#--  <#if "SALES_ORDER" == orderHeader.getString("orderTypeId") && shipGroups?has_content>
    <fo:block font-weight="bold"  padding="2pt" width="19cm">${uiLabelMap.OrderShipmentInformation}:</fo:block>
    <#list shipGroups as shipGroup>
        <fo:block text-indent="0.2in"  padding="2pt">
            <#if shipGroups.size() gt 1>${shipGroup.shipGroupSeqId} - </#if>
            <#if (shipGroup.shipmentMethodTypeId)??>
                ${(shipGroup.getRelatedOne("ShipmentMethodType", false).get("description", locale))?default(shipGroup.shipmentMethodTypeId)}
            </#if>
            <#if (shipGroup.shipAfterDate)?? || (shipGroup.shipByDate)??>
                <#if (shipGroup.shipAfterDate)??> - ${uiLabelMap.OrderShipAfterDate}: ${Static["org.apache.ofbiz.base.util.UtilDateTime"].toDateString(shipGroup.shipAfterDate)}</#if>
                <#if (shipGroup.shipByDate)??> - ${uiLabelMap.OrderShipBeforeDate}: ${Static["org.apache.ofbiz.base.util.UtilDateTime"].toDateString(shipGroup.shipByDate)}</#if>
            </#if>
        </fo:block>
    </#list>
</#if>  -->
<#if "SALES_ORDER" == orderHeader.getString("orderTypeId")>
<#if quoteIdDate?has_content>
  <fo:block  font-weight="bold" space-after="0.09in">Ref QTN no:<fo:inline >${quoteDate.quoteId!""}</fo:inline></fo:block>
  <fo:block  font-weight="bold">QTN Date:<fo:inline>${quoteDate.createdStamp!""}</fo:inline>
  </fo:block>
</#if>
<#elseif "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
  <fo:block font-size="8pt">
    <#-- Here is a good place to put boilerplate terms and conditions for a purchase order. -->
  </fo:block>
</#if>
<#if orderTerms?has_content && orderTerms.size() gt 0>
    <fo:block font-weight="bold"  padding="2pt">TERMS AND CONDITIONS:</fo:block>
    <#list orderTerms as orderTerm>
        <fo:block text-indent="0.2in"  padding="2pt">
            ${orderTerm.getRelatedOne("TermType", false).get("description",locale)} : ${orderTerm.description?default("")} 
        </fo:block>
    </#list>
</#if>
<#--  <#if shipGroups?? && shipGroups.size() gt 1>
    <fo:table table-layout="fixed" border-spacing="3pt" space-before="0.3in" font-size="9pt">
        <fo:table-column column-width="1in"/>
        <fo:table-column column-width="1in"/>
        <fo:table-column column-width="0.5in"/>
        <fo:table-header>
            <fo:table-row font-weight="bold">
                <fo:table-cell><fo:block>${uiLabelMap.OrderShipGroup}</fo:block></fo:table-cell>
                <fo:table-cell><fo:block>${uiLabelMap.OrderProduct}</fo:block></fo:table-cell>
                <fo:table-cell text-align="right"><fo:block>${uiLabelMap.OrderQuantity}</fo:block></fo:table-cell>
            </fo:table-row>
        </fo:table-header>
        <fo:table-body>
            <#list shipGroups as shipGroup>
                <#assign orderItemShipGroupAssocs = shipGroup.getRelated("OrderItemShipGroupAssoc", null, null, false)!>
                <#if orderItemShipGroupAssocs?has_content>
                    <#list orderItemShipGroupAssocs as shipGroupAssoc>
                        <#assign orderItem = shipGroupAssoc.getRelatedOne("OrderItem", false)!>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${shipGroup.shipGroupSeqId}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${orderItem.productId!}</fo:block></fo:table-cell>
                            <fo:table-cell text-align="right"><fo:block>${shipGroupAssoc.quantity?string.number}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                </#if>
            </#list>
        </fo:table-body>
    </fo:table>
</#if>
  -->
<#if orderHeader.createdBy?has_content>
    <fo:block  font-weight="bold" space-before="0.09in">Prepared By:<fo:inline >${orderHeader.createdBy}</fo:inline></fo:block>           
 </#if>

<fo:block space-after="40pt"/>
<#if "SALES_ORDER" == orderHeader.getString("orderTypeId")>
  <fo:block font-size="14pt" font-weight="bold" text-align="center">THANK YOU FOR YOUR PATRONAGE!</fo:block>
  <fo:block font-size="8pt">
    <#--    Here is a good place to put policies and return information. -->
  </fo:block>
<#elseif "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
  <fo:block font-size="8pt">
    <#-- Here is a good place to put boilerplate terms and conditions for a purchase order. -->
  </fo:block>
</#if>
</#if>
</#escape>
