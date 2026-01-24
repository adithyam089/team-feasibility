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
            <fo:table-row>
              <fo:table-cell padding="4pt">
                <fo:block text-align="center" font-weight="bold" font-size="10pt">
                  PURCHASE ORDER
                </fo:block>
              </fo:table-cell>
            </fo:table-row> 
            <fo:table-row> 
              <fo:table-cell padding="4pt" border-top="0.7pt solid lightgrey">
      
              <fo:table table-layout="fixed" width="100%">
                <fo:table-column column-width="25%"/>
                <fo:table-column column-width="25%"/>
                <fo:table-column column-width="23%"/>
                <fo:table-column column-width="27%"/>
                <fo:table-body>
                  <fo:table-row>
                
                  <fo:table-cell padding="6pt">
                    <fo:block font-size="9pt"><fo:inline font-weight="bold">PO Number:</fo:inline>
                    <fo:inline font-size="9pt">${orderId!""}</fo:inline>
                    </fo:block>
                  </fo:table-cell>

                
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
    <fo:block>
    <fo:table table-layout="fixed" width="100%" border="0.7pt solid lightgrey">
        <fo:table-column column-width="100%"/>
          <fo:table-body>
            <fo:table-row>
              <fo:table-cell padding="4pt">
                <fo:block text-align="center" font-weight="bold" font-size="10pt">
                  SALE ORDER
                </fo:block>
              </fo:table-cell>
            </fo:table-row> 
            <fo:table-row> 
              <fo:table-cell padding="4pt" border-top="0.7pt solid lightgrey">
                <fo:table table-layout="fixed" width="100%">
                  <fo:table-column column-width="25%"/>
                  <fo:table-column column-width="25%"/>
                  <fo:table-column column-width="23%"/>
                  <fo:table-column column-width="27%"/>
                  <fo:table-body>
                      <fo:table-row>
                      <fo:table-cell padding="6pt">
                        <fo:block font-size="9pt"><fo:inline font-weight="bold">SO Number:</fo:inline>
                        <fo:inline font-size="9pt">${orderId!""}</fo:inline>
                        </fo:block>
                      </fo:table-cell>
                      <fo:table-cell padding="6pt">
                        <fo:block font-size="9pt"><fo:inline font-weight="bold">SO Date:</fo:inline>
                        <fo:inline font-size="9pt">${(orderHeader.get("orderDate")?string("dd/MM/yyyy"))!" "}</fo:inline></fo:block>
                      </fo:table-cell>
                      <!-- PO Status -->
                      <fo:table-cell padding="6pt">
                        <fo:block font-size="9pt"><fo:inline font-weight="bold">SO Status:</fo:inline>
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
            <fo:table-row> 
              <fo:table-cell padding="4pt" border-top="0.7pt solid lightgrey">
                <fo:table table-layout="fixed" width="100%">
                  <fo:table-column column-width="25%"/>
                  <fo:table-column column-width="25%"/>
                  <fo:table-column column-width="23%"/>
                  <fo:table-column column-width="27%"/>
                  <fo:table-body>
                      <fo:table-row>
                        <fo:table-cell padding="6pt">
                            <fo:block font-size="9pt"><fo:inline font-weight="bold">Customer Po No:</fo:inline>
                              <fo:inline font-size="9pt"><#if quoteIdDate?has_content>${quoteIdDate.customerPONumber!""}</#if></fo:inline>
                            </fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="6pt">
                          <fo:block font-size="9pt"><fo:inline font-weight="bold">Customer Po Date:</fo:inline>
                          <fo:inline font-size="9pt"><#if customerDate?has_content>${customerDate!""}</#if></fo:inline></fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="6pt">
                          <fo:block font-size="9pt"><fo:inline font-weight="bold">Ref QTN no:</fo:inline>
                              <fo:inline font-size="9pt"><#if quoteIdDate?has_content>${quoteIdDate.quoteId!""}</#if></fo:inline>
                            </fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="6pt">
                          <fo:block font-size="9pt"><fo:inline font-weight="bold">QTN Date:</fo:inline>
                              <fo:inline font-size="9pt"><#if quoteIdDate?has_content>${quoteIdDate.createdStamp!""}</#if></fo:inline>
                            </fo:block>
                        </fo:table-cell>
                      </fo:table-row>
                  </fo:table-body>
                </fo:table>
              </fo:table-cell>
            </fo:table-row>
      </fo:table-body>
    </fo:table>
  </fo:block>
</#if>
<#include "component://order/template/order/OrderReportHeaderInfo.fo.ftl"/>
</#escape>
