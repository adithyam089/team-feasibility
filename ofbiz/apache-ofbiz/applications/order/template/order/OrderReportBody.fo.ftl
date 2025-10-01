<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements. See the NOTICE file
distributed with this work for additional information
regarding copyright ownership. The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License. You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied. See the License for the
specific language governing permissions and limitations
under the License.
-->
<#escape x as x?xml>
    <#if "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
    <!-- Item table: S.NO | Make Part/Drawing No | Item Description | HSN | Tax | UOM | Qty | Delivery Date | Unit Rate | Value -->
    <fo:block>
    <fo:table table-layout="fixed" width="100%" font-size="8pt" keep-together="auto">
        <!-- Adjusted column widths to sum 100% -->
        <fo:table-column column-width="6%"/>   <!-- S.NO -->
        <fo:table-column column-width="12%"/>  <!-- Make Part/ Drawing No -->
        <fo:table-column column-width="25%"/>  <!-- Item Description -->
        <fo:table-column column-width="8%"/>   <!-- HSN Code -->
        <fo:table-column column-width="8%"/>   <!-- Tax -->
        <fo:table-column column-width="6%"/>   <!-- UOM -->
        <fo:table-column column-width="6%"/>   <!-- Qty -->
        <fo:table-column column-width="9%"/>   <!-- Delivery Date -->
        <fo:table-column column-width="10%"/>   <!-- Unit Rate -->
        <fo:table-column column-width="10%"/>   <!-- Value/Item -->

        <fo:table-header>
            <fo:table-row font-weight="bold" keep-together="auto">
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>S.NO</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block wrap-option="wrap">Make Part/ Drawing No</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block wrap-option="wrap">Item Description</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>HSN Code</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Tax</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>UOM</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Qty</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Delivery Date</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Unit Rate</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Value/Item</fo:block></fo:table-cell>
            </fo:table-row>
        </fo:table-header>

        <fo:table-body>
        <#assign lineNo = 0>
        <#list orderItems as orderItem>
        <#assign product = orderItem.getRelatedOne("Product", false)>
        <#assign productCategoryMemberList = delegator.findByAnd("ProductCategoryMember",{"productId": orderItem.productId},null,false) />
            <#if productCategoryMemberList?has_content>
                <#assign pcm = productCategoryMemberList[0]>
                <#assign categoryId = pcm.productCategoryId>
            <#else>
                <#assign categoryId = "">
            </#if>

            <#if categoryId?has_content>
                <#assign taxsDetils = delegator.findByAnd("TaxAuthorityRateProduct", {"productCategoryId": categoryId,"taxAuthorityRateTypeId": "SALES_TAX"},null,false) /> 

                    <#if taxsDetils?has_content>
                        <#assign tax = taxsDetils[0]>
                        ${tax.taxAuthorityRateSeqId} : ${tax.taxPercentage!""}%
                        <#else>
                        (No Sales Tax Found)
                    </#if>
            <#else>
                (No Category Found)
            </#if>
            <#assign lineNo = lineNo + 1>
            <fo:table-row keep-together="auto">
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>${lineNo}</fo:block></fo:table-cell>
                <fo:table-cell border="0.8pt solid lightgrey" padding="6pt"><fo:block wrap-option="wrap"> ${product.productName!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.8pt solid lightgrey" padding="6pt"><fo:block wrap-option="wrap">${orderItem.productId!""} - ${product.internalName!""} : ${product.partDescription!""}</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt">
                    <fo:block>

                        <#assign productId = orderItem.productId>
                        <#if productCategoryMemberList?has_content>
                            <#list productCategoryMemberList as pcm>
                                <#-- take productCategoryId like "HSN_89011111" -->
                                <#assign parts = pcm.productCategoryId?split("_")>
                                ${parts[1]!""}
                            </#list>
                        <#else>
                            (No HSN Found)
                        </#if>

                    </fo:block>
                </fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt">
                    <fo:block>
                        Input IGST <#if tax?has_content>${tax.taxPercentage!""}%</#if>
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>NOS</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>${orderItem.quantity!""}</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block> ${(orderItem.get("estimatedDeliveryDate")?string("dd/MM/yyyy"))!" "}</fo:block></fo:table-cell>
                <fo:table-cell text-align="right" border="0.8pt solid lightgrey" padding="6pt"><fo:block font-family="NotoSans"><@ofbizCurrency amount=orderItem.unitPrice isoCode=currencyUomId/></fo:block></fo:table-cell>
                <fo:table-cell text-align="right" border="0.8pt solid lightgrey" padding="6pt"><fo:block>
                <#assign itemValue = (orderItem.unitPrice?number * (orderItem.quantity?number))>
                <fo:block><fo:block font-family="NotoSans"><@ofbizCurrency amount=itemValue isoCode=currencyUomId/></fo:block></fo:block>           
                </fo:block></fo:table-cell>
            </fo:table-row>
            </#list>
        </fo:table-body>
    </fo:table>

    <fo:block space-before="8pt"/>
        <fo:table table-layout="fixed" width="100%" font-size="9pt">
        <fo:table-column column-width="70%"/>
        <fo:table-column column-width="30%"/>
        <fo:table-body>
            <fo:table-row>
            <fo:table-cell padding="6pt" vertical-align="top" font-weight="bold">  
    <fo:block font-size="9pt">Amount in words : <fo:inline font-weight="bold">${amountInWords} INR</fo:inline></fo:block>
            </fo:table-cell>         

            <fo:table-cell padding-right="6pt" vertical-align="bottom" text-align="right"> 
                <fo:block font-family="NotoSans">
                    <#if orderItem.statusId != "ITEM_CANCELLED">
                        <@ofbizCurrency amount=orderSubTotal isoCode=currencyUomId/>
                    <#else>
                        <@ofbizCurrency amount=0.00 isoCode=currencyUomId/>
                    </#if>
                </fo:block>
            </fo:table-cell>
            </fo:table-row>

        </fo:table-body>
        </fo:table> 


        <fo:table table-layout="fixed" width="100%">
        <fo:table-column column-width="50%"/>
        <fo:table-column column-width="50%"/>
        <fo:table-body>
            <fo:table-row>
            <fo:table-cell padding="6pt" vertical-align="top" font-weight="bold">  
            <fo:block/>
            </fo:table-cell>         

            <fo:table-cell padding-right="6pt" border-top="1pt solid black" vertical-align="bottom" text-align="right"> 
            <fo:block/>
            </fo:table-cell>
            </fo:table-row>

        </fo:table-body>
        </fo:table>    

    <fo:block text-align="right">
    <fo:table table-layout="fixed" width="100%" font-size="9pt" margin-left="auto">
        <fo:table-column column-width="80%"/>
        <fo:table-column column-width="20%"/>      
        <fo:table-body>        
        <fo:table-row>   
            <fo:table-cell padding="3pt"><fo:block>Input GST @ <#if tax?has_content>${tax.taxPercentage!""}%</#if> :</fo:block></fo:table-cell>
            <fo:table-cell padding-right="7pt"><fo:block><fo:block font-family="NotoSans" text-align="right"><@ofbizCurrency amount=taxAmount isoCode=currencyUomId/></fo:block></fo:block></fo:table-cell>
        </fo:table-row>
        <fo:table-row>           
            <fo:table-cell padding="3pt"><fo:block font-weight="bold">Final Total :</fo:block></fo:table-cell>
            <fo:table-cell padding-right="7pt"><fo:block font-weight="bold"><fo:block font-family="NotoSans" text-align="right"><@ofbizCurrency amount=grandTotal isoCode=currencyUomId/></fo:block></fo:block></fo:table-cell>
        </fo:table-row>
        </fo:table-body>
    </fo:table>
    </fo:block>
    </fo:block>
    <#else>
    <#if orderHeader?has_content>
        <fo:table table-layout="fixed" font-size="9pt" border-spacing="3pt"  width="100%" space-after="0.1in">
            <fo:table-column column-width="20.2%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-header>
                <fo:table-row border="0.5pt solid black" background-color="#D3D3D3">
                    <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderProduct}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" >
                        <fo:block></fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderQuantity}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderUnitList}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderSubTotal}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </fo:table-header>
            <fo:table-body>
                <#list orderItemList as orderItem>
                    <#assign orderItemType = orderItem.getRelatedOne("OrderItemType", false)!>
                    <#assign productId = orderItem.productId!>
                    <#assign remainingQuantity = (orderItem.quantity?default(0) - orderItem.cancelQuantity?default(0))>
                    <#assign itemAdjustment = Static["org.apache.ofbiz.order.order.OrderReadHelper"].getOrderItemAdjustmentsTotal(orderItem, orderAdjustments, true, false, false)>
                    <#assign internalImageUrl = Static["org.apache.ofbiz.product.imagemanagement.ImageManagementHelper"].getInternalImageUrl(request, productId!)!>
                    <fo:table-row border="0.5pt solid black">
                        <fo:table-cell padding="5pt" border="0.5pt solid black" number-columns-spanned="2">
                            <fo:block>
                                <#if orderItem.supplierProductId?has_content>
                                    ${orderItem.supplierProductId} - ${orderItem.itemDescription!}
                                <#elseif productId??>
                                    ${orderItem.productId?default("N/A")} - ${orderItem.itemDescription!}
                                <#elseif orderItemType??>
                                    ${orderItemType.get("description",locale)} - ${orderItem.itemDescription!}
                                <#else>
                                    ${orderItem.itemDescription!}
                                </#if>
                            </fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black">
                            <fo:block>${remainingQuantity}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-family="NotoSans">
                            <fo:block><@ofbizCurrency amount=orderItem.unitPrice isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black">
                            <fo:block font-family="NotoSans">
                                <#if orderItem.statusId != "ITEM_CANCELLED">
                                    <@ofbizCurrency amount=Static["org.apache.ofbiz.order.order.OrderReadHelper"].getOrderItemSubTotal(orderItem, orderAdjustments) isoCode=currencyUomId/>
                                <#else>
                                    <@ofbizCurrency amount=0.00 isoCode=currencyUomId/>
                                </#if>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row >
                    <#--  <#if itemAdjustment != 0>
                        <fo:table-row border="0.5pt solid black">
                            <fo:table-cell number-columns-spanned="5" padding="5pt" >
                                <fo:block text-indent="0.2in" text-align="left">
                                    <fo:inline font-style="italic">${uiLabelMap.OrderAdjustments}</fo:inline>
                                    : <@ofbizCurrency amount=itemAdjustment isoCode=currencyUomId/>
                                </fo:block>
                            </fo:table-cell>
                        </fo:table-row>
                    </#if>  -->
                </#list>
                <#list orderHeaderAdjustments as orderHeaderAdjustment>
                    <#assign adjustmentType = orderHeaderAdjustment.getRelatedOne("OrderAdjustmentType", false)>
                    <#assign adjustmentAmount = Static["org.apache.ofbiz.order.order.OrderReadHelper"].calcOrderAdjustment(orderHeaderAdjustment, orderSubTotal)>
                    <#if adjustmentAmount != 0>
                        <fo:table-row >
                            <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell number-columns-spanned="2" padding="5pt">
                                <fo:block font-weight="bold">
                                    ${adjustmentType.get("description",locale)} :
                                    <#if orderHeaderAdjustment.get("description")?has_content>
                                        (${orderHeaderAdjustment.get("description")!})
                                    </#if>
                                </fo:block>
                            </fo:table-cell>
                            <fo:table-cell padding="5pt" text-align="right">
                                <fo:block font-family="NotoSans"><@ofbizCurrency amount=adjustmentAmount isoCode=currencyUomId/></fo:block>
                            </fo:table-cell>
                        </fo:table-row>
                    </#if>
                </#list>
                <#-- summary of order amounts -->
                <fo:table-row >
                    <fo:table-cell padding="5pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="5pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell number-columns-spanned="2" padding="5pt" >
                        <fo:block font-weight="bold">${uiLabelMap.OrderItemsSubTotal}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" >
                        <fo:block font-family="NotoSans"><@ofbizCurrency amount=orderSubTotal isoCode=currencyUomId/></fo:block>
                    </fo:table-cell>
                </fo:table-row>
                <#if otherAdjAmount != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="2" padding="5pt">
                            <fo:block font-weight="bold">${uiLabelMap.OrderTotalOtherOrderAdjustments}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"> <@ofbizCurrency amount=otherAdjAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#if shippingAmount != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="2" padding="5pt">
                            <fo:block font-weight="bold">${uiLabelMap.OrderTotalShippingAndHandling}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=shippingAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#if taxAmount != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="2" padding="5pt">
                            <fo:block font-weight="bold">${uiLabelMap.OrderTotalSalesTax}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=taxAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#if grandTotal != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="2" padding="5pt" >
                            <fo:block font-weight="bold">${uiLabelMap.OrderTotalDue}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=grandTotal isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#-- notes -->
                <#if orderNotes?has_content>
                    <#if showNoteHeadingOnPDF>
                        <fo:table-row>
                            <fo:table-cell number-columns-spanned="3">
                                <fo:block>
                                    <fo:leader leader-length="19cm" leader-pattern="rule"/>
                                </fo:block>
                                <fo:block font-weight="bold">${uiLabelMap.OrderNotes}</fo:block>
                                <fo:block>
                                    <fo:leader leader-length="19cm" leader-pattern="rule"/>
                                </fo:block>
                            </fo:table-cell>
                        </fo:table-row>
                    </#if>
                    <#list orderNotes as note>
                        <#if (note.internalNote?has_content) && (note.internalNote != "Y")>
                            <fo:table-row>
                                <fo:table-cell number-columns-spanned="1" padding="5pt">
                                    <fo:block>${note.noteInfo!}</fo:block>
                                </fo:table-cell>
                                <fo:table-cell number-columns-spanned="2" padding="5pt">
                                    <fo:block>
                                    <#if note.noteParty?has_content>
                                        <#assign notePartyNameResult = dispatcher.runSync("getPartyNameForDate", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("partyId", note.noteParty, "compareDate", note.noteDateTime, "lastNameFirst", "Y", "userLogin", userLogin))/>
                                        ${uiLabelMap.CommonBy}: ${notePartyNameResult.fullName?default("${uiLabelMap.OrderPartyNameNotFound}")}
                                    </#if>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell number-columns-spanned="1" padding="5pt">
                                    <fo:block>${uiLabelMap.CommonAt}: ${note.noteDateTime?string!}</fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </#if>
                    </#list>
                </#if>
            </fo:table-body>
        </fo:table>
    </#if>
    </#if>
</#escape>
