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
<fo:block space-after="0.3in">
            <fo:table table-layout="fixed" font-size="9pt" >
                <fo:table-column column-width="90pt"/>
                <fo:table-column column-width="330pt"/>
                <fo:table-column column-width="122pt"/>
               
                <fo:table-header>
                    <fo:table-row  >
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" padding-bottom="0pt" border="1pt solid black"><fo:block font-weight="bold">S/NO</fo:block></fo:table-cell>
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" border="1pt solid black"><fo:block font-weight="bold" text-align="center">Item </fo:block></fo:table-cell>
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" border="1pt solid black"><fo:block font-weight="bold" text-align="center">${uiLabelMap.ProductQuantity}</fo:block></fo:table-cell>
                    </fo:table-row>
                </fo:table-header>
                <fo:table-body>
                    
                    <#if itemData?has_content>
                        <#list itemData as quoteItem>
                            <#if quoteItem.productId??>
                                <#assign product = quoteItem.getRelatedOne("Product", false)>  
                            <fo:table-row>
                                <fo:table-cell padding="6pt" border="1pt solid black">
                                    <fo:block>${quoteItem.custRequestItemSeqId}</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="6pt"  border="1pt solid black" >
                                    <fo:block>${(product.internalName)!} [${quoteItem.productId!}] Drawing No: ${(product.productName)!} Description: ${(product.partDescription)!} </fo:block>
                                
                                </fo:table-cell>
                                <fo:table-cell padding="6pt" border="1pt solid black">
                                    <fo:block text-align="center">${quoteItem.quantity!}</fo:block>
                                </fo:table-cell>
                            
                            </fo:table-row>
                             <#else>
                            <fo:table-row>
                               <fo:table-cell padding="6pt" border="1pt solid black">
                                    <fo:block>${quoteItem.custRequestItemSeqId}</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="6pt"  border="1pt solid black" >
                                    <fo:block>${quoteItem.story!""} </fo:block>
                                
                                </fo:table-cell>
                                <fo:table-cell padding="6pt" border="1pt solid black">
                                     <fo:block/>
                                </fo:table-cell>
                            </fo:table-row>
                            <#--  <#else>
                            <fo:table-row>
                                <fo:table-cell padding="6pt" number-columns-spanned="3" border="1pt solid black" >
                                    <fo:block></fo:block>
                                </fo:table-cell>
                            </fo:table-row>  -->
                            </#if>
                        </#list>
                    <#else>
                      <fo:table-row>
                         <fo:table-cell number-columns-spanned="3" border='1pt solid black' padding="2pt" >
                             <fo:block>No Item Found</fo:block>
                         </fo:table-cell>
                      </fo:table-row>
                    </#if>
                </fo:table-body>
            </fo:table>
        <fo:list-block provisional-distance-between-starts="45mm" font-size="9.8pt" space-before="0.2in">
            <fo:list-item >
                <fo:list-item-label>
                    <fo:block font-weight="bold"  padding="6.3pt" border-bottom="0pt">Status</fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="body-start()">
                    <#--  <fo:block font-weight="bold" border="1pt solid black" padding="6.3pt">${(quoteType.get("description",locale))?default(quote.quoteTypeId!)}</fo:block>  -->
                    <fo:block font-weight="bold" padding="6.3pt" border-bottom="0pt">${status.description}</fo:block>

                </fo:list-item-body>
            </fo:list-item>
            <fo:list-item>
                <fo:list-item-label>
                    <fo:block  padding="6.3pt" border-bottom="0pt">Request Response Date: </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="body-start()">
                    <fo:block  <#if custom.responseRequiredDate?has_content>padding="6.3pt" border-bottom="0pt"<#else>padding="6.3pt" padding-bottom="16.3pt" border-bottom="0pt"</#if>>${(custom.responseRequiredDate?string("dd/MM/yyyy"))!}</fo:block>
                </fo:list-item-body>
            </fo:list-item>
             <fo:list-item>
                <fo:list-item-label>
                    <fo:block  padding="6.3pt" border-bottom="0pt">Sales Channel: </fo:block>
                </fo:list-item-label>
                <fo:list-item-body start-indent="body-start()">
                    <fo:block  <#if saleChannel?has_content>padding="6.3pt" border-bottom="0pt"<#else>padding="6.3pt" padding-bottom="16.3pt" border-bottom="0pt"</#if>>${(saleChannel.description)!}</fo:block>
                </fo:list-item-body>
            </fo:list-item>
            
        </fo:list-block>   
        </fo:block>                          
</#escape>
