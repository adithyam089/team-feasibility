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
    
    <fo:block font-weight="bold" space-after="10pt" font-size="9pt">
        Terms and Conditions:
    </fo:block>

    <#if orderTerms?has_content && orderTerms?size gt 0>
        <#list orderTerms as orderTerm>

            <#assign termType = orderTerm.getRelatedOne("TermType", false)!>

            <fo:block 
                font-size="9pt"
                start-indent="0.2in"
                text-indent="-0.2in"
                space-after="5pt">

                <!-- Number -->
                <fo:inline font-weight="bold">
                    ${orderTerm_index + 1}.
                </fo:inline>

                <!-- Title -->
                <fo:inline font-weight="bold">
                    ${termType.description!""}
                </fo:inline>

                <!-- Separator -->
                <fo:inline> : </fo:inline>

                <!-- Description -->
                <fo:inline>
                    ${orderTerm.description!""}
                </fo:inline>

            </fo:block>

        </#list>
    </#if>
      <fo:block space-before="15pt">
        <fo:table table-layout="fixed" width="100%" font-size="8pt">
          <fo:table-column column-width="50%"/>
          <fo:table-column column-width="50%"/>
          <fo:table-body>
            <fo:table-row>
              <fo:table-cell padding="6pt" vertical-align="top" font-weight="bold">
              <fo:block space-before="40pt"/>
        <fo:block space-before="40pt">1.Materials will be accepted only upto 4.00 p.m.</fo:block>
        <fo:block>Customer/Accounts/Purchase/Stores</fo:block>
              </fo:table-cell>         

              <fo:table-cell padding="6pt" vertical-align="bottom" text-align="right">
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

  <#if "SALES_ORDER" == orderHeader.getString("orderTypeId")>

    <fo:block font-weight="bold" font-size="8pt">
        Terms and Conditions:
    </fo:block>

    <#if orderTerms?has_content && orderTerms?size gt 0>
        <#list orderTerms as orderTerm>

            <#assign termType = orderTerm.getRelatedOne("TermType", false)!>

            <fo:block 
                font-size="8pt"
                start-indent="0.2in"
                text-indent="-0.2in"
                space-after="2pt">

                <!-- Number -->
                <fo:inline font-weight="bold">
                    ${orderTerm_index + 1}.
                </fo:inline>

                <!-- Title -->
                <fo:inline font-weight="bold">
                    ${termType.description!""}
                </fo:inline>

                <!-- Separator -->
                <fo:inline> : </fo:inline>

                <!-- Description -->
                <fo:inline>
                    ${orderTerm.description!""}
                </fo:inline>

            </fo:block>

        </#list>
    </#if>
    <#if orderHeader.createdBy?has_content>
        <fo:block  font-weight="bold" text-align="right" font-size="11pt" space-before="0.09in">Prepared By:<fo:inline >${orderHeader.createdBy}</fo:inline></fo:block>           
    </#if>
    <fo:block space-after="40pt"/>
    <#if "SALES_ORDER" == orderHeader.getString("orderTypeId")>
        <fo:block font-size="11pt" font-weight="bold" text-align="center">THANK YOU FOR YOUR PATRONAGE!</fo:block>
        <fo:block font-size="8pt">
          <#--    Here is a good place to put policies and return information. -->
        </fo:block>
      <#elseif "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
        <fo:block font-size="8pt">
          <#-- Here is a good place to put boilerplate terms and conditions for a purchase order. -->
        </fo:block>
    </#if>
  </#if>
</#if>
</#escape>
