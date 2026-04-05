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
            <fo:table table-layout="fixed" font-size="8pt" >
                <fo:table-column column-width="40pt"/>
                <fo:table-column column-width="230pt"/>
                <fo:table-column column-width="78pt"/>
                <fo:table-column column-width="80pt"/>
                <fo:table-column column-width="119pt"/>
                <fo:table-header>
                    <fo:table-row  >
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" padding-bottom="0pt" border="1pt solid black"><fo:block font-weight="bold">S/No </fo:block></fo:table-cell>
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" border="1pt solid black"><fo:block font-weight="bold" text-align="center">Item Description</fo:block></fo:table-cell>
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" border="1pt solid black"><fo:block font-weight="bold" text-align="right">${uiLabelMap.ProductQuantity}</fo:block></fo:table-cell>
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" border="1pt solid black"><fo:block font-weight="bold" text-align="right">UOM</fo:block></fo:table-cell>
                        <fo:table-cell border-bottom="thin solid black" padding="6.8pt" border="1pt solid black"><fo:block font-weight="bold" text-align="right">Delivery Date</fo:block></fo:table-cell>
                    </fo:table-row>
                </fo:table-header>
                <fo:table-body>
                    
                    <#if workorderItems?has_content>
                    <#list workorderItems as workOrderItem>
                        <#if workOrderItem.productId??>
                            <#assign product = workOrderItem.getRelatedOne("Product", false)>
                        </#if>
                        
                        <fo:table-row>
                            <fo:table-cell padding="6pt"  border="1pt solid black">
                                <fo:block>${workOrderItem_index +1}</fo:block>
                            </fo:table-cell>
                            <fo:table-cell padding="6pt"  border="1pt solid black" >
                                <fo:block>${(product.internalName)!} [${workOrderItem.productId!}] Drawing No: ${(product.productName)!} Description: ${(product.partDescription)!} </fo:block>
                            </fo:table-cell>
                            <fo:table-cell padding="6pt"  border="1pt solid black">
                                <fo:block text-align="right">${workOrderItem.quantity!}</fo:block>
                            </fo:table-cell>
                            
                            <fo:table-cell padding="6pt"  border="1pt solid black">
                                <fo:block text-align="right">${workOrderItem.uomId!""}</fo:block>
                            </fo:table-cell>
                           
                            <fo:table-cell padding="6pt"  border="1pt solid black">
                             <#assign dateFormat = Static["java.text.DateFormat"].LONG/>
                                                <#assign transactionDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((workOrderItem.estimatedDeliveryDate)!)/>
                                <fo:block text-align="right">${transactionDate!}</fo:block>
                            </fo:table-cell>

                        </fo:table-row>
                        
                    </#list>
                    <#else>
                      <fo:table-row>
                         <fo:table-cell number-columns-spanned="5" border='1pt solid black' padding="2pt" >
                             <fo:block>No Item Found</fo:block>
                         </fo:table-cell>
                      </fo:table-row>
                    </#if>
                </fo:table-body>
            </fo:table>
       
        
        
        
</fo:block>         
</#escape>
