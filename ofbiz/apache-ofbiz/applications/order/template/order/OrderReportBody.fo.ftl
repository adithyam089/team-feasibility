
<#escape x as x?xml>
<#assign taxGroup = {}>
<#assign cgstMap = {}>
<#assign sgstMap = {}>
<#assign igstMap = {}>
<#assign totalTaxAmount =0 >
<#assign gstTotal = 0>

<#list orderAdjustments as adj>
     <#if adj.orderItemSeqId?? && adj.orderItemSeqId == orderItem.orderItemSeqId
        && (adj.orderAdjustmentTypeId == "IGST"
        || adj.orderAdjustmentTypeId == "CGST"
        || adj.orderAdjustmentTypeId == "SGST")>

        <#assign gstTotal = gstTotal + (adj.amount!0)>

    </#if>

</#list>
<#assign totalTaxAmount = totalTaxAmount + gstTotal>
<#list orderAdjustments as adj>
    
    <#assign percent = adj.sourcePercentage!0>
    <#assign key = percent?string>

    <#if adj.orderAdjustmentTypeId == "CGST">

        <#if cgstMap[key]?has_content>
            <#assign cgstMap = cgstMap + {key : cgstMap[key] + adj.amount}>
        <#else>
            <#assign cgstMap = cgstMap + {key : adj.amount}>
        </#if>

    </#if>

    <#if adj.orderAdjustmentTypeId == "SGST">

        <#if sgstMap[key]?has_content>
            <#assign sgstMap = sgstMap + {key : sgstMap[key] + adj.amount}>
        <#else>
            <#assign sgstMap = sgstMap + {key : adj.amount}>
        </#if>

    </#if>

    <#if adj.orderAdjustmentTypeId == "IGST">

        <#if igstMap[key]?has_content>
            <#assign igstMap = igstMap + {key : igstMap[key] + adj.amount}>
        <#else>
            <#assign igstMap = igstMap + {key : adj.amount}>
        </#if>

    </#if>

</#list>
    <#if "PURCHASE_ORDER" == orderHeader.getString("orderTypeId")>
    <!-- Item table: S.NO | Make Part/Drawing No | Item Description | HSN | Tax | UOM | Qty | Delivery Date | Unit Rate | Value -->
    <fo:block>
    <#assign productTotalAmount = 0>
    <fo:table table-layout="fixed" width="100%" font-size="8pt" >
        <!-- Adjusted column widths to sum 100% -->
        <fo:table-column column-width="6%"/>   <!-- S.NO -->
        <fo:table-column column-width="25%"/>  <!-- Item Description -->
        <fo:table-column column-width="12%"/>   <!-- HSN Code -->
        <fo:table-column column-width="11%"/>    <!-- UOM -->
        <fo:table-column column-width="10%"/>   <!-- Qty -->
          <!-- Delivery Date -->
        <fo:table-column column-width="12%"/>   <!-- Unit Rate -->
        <fo:table-column column-width="12%"/>   <!-- Value/Item -->
        <fo:table-column column-width="12%"/> 
        <fo:table-header>
            <fo:table-row font-weight="bold" >
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>S.NO</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block wrap-option="wrap">Item Description</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>HSN Code</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Tax</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Qty</fo:block></fo:table-cell>
                
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Unit Rate</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Value/Item</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>Delivery Date</fo:block></fo:table-cell>
            </fo:table-row>
        </fo:table-header>

        <fo:table-body>
        <#assign lineNo = 0>
        <#assign discountTotalAmount = 0>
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
            <fo:table-row >
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>${lineNo}</fo:block></fo:table-cell>
                <fo:table-cell border="0.8pt solid lightgrey" padding="6pt"><fo:block wrap-option="wrap">${orderItem.productId!""} - ${product.internalName!""} : ${product.partDescription!""}</fo:block></fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt">
                    <fo:block>
                        ${product.hsnCode!""}
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt">
                    <fo:block>
                         <#list orderAdjustments as adj>
                         <#if adj.orderItemSeqId?? && adj.orderItemSeqId == orderItem.orderItemSeqId
                                     && adj.orderAdjustmentTypeId == "DISCOUNT_ADJUSTMENT">

                                    <#assign percent = adj.sourcePercentage!0>
                                    <#assign discountTotalAmount = discountTotalAmount+adj.amount>
                                    

                                </#if>
                                <#if adj.orderItemSeqId?? && adj.orderItemSeqId == orderItem.orderItemSeqId
                                    && (adj.orderAdjustmentTypeId == "IGST"
                                    || adj.orderAdjustmentTypeId == "CGST"
                                    || adj.orderAdjustmentTypeId == "SGST")>

                                    <#assign percent = adj.sourcePercentage!0>
                                    <fo:block font-family="NotoSans">
                                        GST ${percent}% (
                                        <@ofbizCurrency amount=adj.amount isoCode=currencyUomId/>
                                        )
                                    </fo:block>

                                </#if>
                            </#list>
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block>${orderItem.quantity!""} NOS</fo:block></fo:table-cell>
                <fo:table-cell text-align="right" border="0.8pt solid lightgrey" padding="6pt"><fo:block font-family="NotoSans"><@ofbizCurrency amount=orderItem.unitPrice isoCode=currencyUomId/></fo:block></fo:table-cell>
                <fo:table-cell text-align="right" border="0.8pt solid lightgrey" padding="6pt"><fo:block>
                <#assign itemValue = (orderItem.unitPrice?number * (orderItem.quantity?number))>
                <fo:block><fo:block font-family="NotoSans"><@ofbizCurrency amount=itemValue isoCode=currencyUomId/></fo:block></fo:block>           
                </fo:block></fo:table-cell>
                <#assign productTotalAmount = productTotalAmount+itemValue>
                <fo:table-cell text-align="center" border="0.8pt solid lightgrey" padding="6pt"><fo:block> ${(orderItem.get("estimatedDeliveryDate")?string("dd/MM/yyyy"))!" "}</fo:block></fo:table-cell>

            </fo:table-row>
            </#list>
        </fo:table-body>
    </fo:table>

    <fo:block space-before="8pt"/>
        <#--  <fo:table table-layout="fixed" width="100%" font-size="9pt">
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
        </fo:table>   -->
    
    </fo:block>
    <fo:block >
            <fo:table table-layout="fixed" width="100%" font-size="9pt" >
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="40%"/>
                <fo:table-column column-width="40%"/>
                <fo:table-body>   
                    <fo:table-row >
                            <fo:table-cell  padding="5pt" text-align="right"  number-columns-spanned="2">
                                <fo:block font-weight="bold">${uiLabelMap.OrderItemsSubTotal}</fo:block>
                            </fo:table-cell>
                            <fo:table-cell padding="5pt" text-align="right">
                            
                                <fo:block font-family="NotoSans"><@ofbizCurrency amount=productTotalAmount isoCode=currencyUomId/></fo:block>
                            </fo:table-cell>
                        </fo:table-row>
                        
                <#if shippingAmount != 0>
                    <fo:table-row>
                        <#--  <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>  -->
                        <fo:table-cell  padding="5pt" number-columns-spanned="2" text-align="right">
                            <fo:block font-weight="bold">${uiLabelMap.OrderTotalShippingAndHandling}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=shippingAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#assign taxAmountPurchase = 0>
                <#list igstMap?keys as p>

                <fo:table-row>
                <#--  <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>  -->
                    <fo:table-cell  padding="5pt" number-columns-spanned="2" text-align="right">
                        <fo:block font-weight="bold">IGST @ ${p}%</fo:block>
                    </fo:table-cell>

                    <fo:table-cell padding="5pt" text-align="right">
                        <fo:block font-family="NotoSans">
                            <@ofbizCurrency amount=igstMap[p] isoCode=currencyUomId/>
                        </fo:block>
                    </fo:table-cell>
                    <#assign taxAmountPurchase = taxAmountPurchase+igstMap[p]>
                </fo:table-row>

                </#list>
                <#list cgstMap?keys as p>

                    <fo:table-row>
                    <#--  <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>  -->
                        <fo:table-cell  padding="5pt" number-columns-spanned="2" text-align="right">
                            <fo:block font-weight="bold">CGST @ ${p}%</fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans">
                                <@ofbizCurrency amount=cgstMap[p] isoCode=currencyUomId/>
                            </fo:block>
                            <#assign taxAmountPurchase = taxAmountPurchase+cgstMap[p]>
                        </fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                    <#--  <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>  -->
                        <fo:table-cell padding="5pt" number-columns-spanned="2" text-align="right">
                            <fo:block font-weight="bold">SGST @ ${p}%</fo:block>
                        </fo:table-cell>

                        <fo:table-cell >
                            <fo:block font-family="NotoSans" text-align="right">
                                <@ofbizCurrency amount=sgstMap[p] isoCode=currencyUomId/>
                                <#assign taxAmountPurchase = taxAmountPurchase+sgstMap[p]>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    </#list>
                
                <#if discountTotalAmount != 0>
                    <fo:table-row>
                        <#--  <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>  -->
                        <fo:table-cell  padding="5pt" number-columns-spanned="2" text-align="right">
                            <fo:block font-weight="bold">Discount</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=discountTotalAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#if grandTotal != 0>
                    <fo:table-row>
                        <fo:table-cell number-columns-spanned="2" padding="5pt" text-align="right">
                            <fo:block font-weight="bold">Total Amount:</fo:block>
                        </fo:table-cell>
                        <#assign steer=orderSubTotal+taxAmountPurchase+shippingAmount>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=steer?string["0"] isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
        </fo:table-body>
    </fo:table>
    </fo:block>
    <#else>
    <#if orderHeader?has_content>
        <fo:table table-layout="fixed" font-size="9pt" border-spacing="3pt"  width="100%" space-after="0.1in">
            <fo:table-column column-width="20.2%"/>
            <fo:table-column column-width="10%"/>
            <fo:table-column column-width="15%"/>
            <fo:table-column column-width="15%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-header>
                <fo:table-row border="0.5pt solid black" background-color="#D3D3D3">
                    <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderProduct}</fo:block>
                    </fo:table-cell>
                    
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderQuantity}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderUnitList}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block >Discount</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block >GST</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-weight="bold">
                        <fo:block>${uiLabelMap.OrderSubTotal}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </fo:table-header>
            <fo:table-body>
                <#assign productTotalAmount = 0>
                <#assign discountTotalAmount = 0>
                <#list orderItemList as orderItem>
                    <#assign orderItemType = orderItem.getRelatedOne("OrderItemType", false)!>
                    <#assign productId = orderItem.productId!>
                    <#assign remainingQuantity = (orderItem.quantity?default(0) - orderItem.cancelQuantity?default(0))>
                    <#assign itemAdjustment = Static["org.apache.ofbiz.order.order.OrderReadHelper"].getOrderItemAdjustmentsTotal(orderItem, orderAdjustments, true, false, false)>
                    <#assign internalImageUrl = Static["org.apache.ofbiz.product.imagemanagement.ImageManagementHelper"].getInternalImageUrl(request, productId!)!>
                    <fo:table-row border="0.5pt solid black">
                        <fo:table-cell padding="5pt" border="0.5pt solid black">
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
                        <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-family="NotoSans">
                            <fo:block><#list orderAdjustments as adj>
                               <#if adj.orderItemSeqId?? && adj.orderItemSeqId == orderItem.orderItemSeqId
                                     && adj.orderAdjustmentTypeId == "DISCOUNT_ADJUSTMENT">

                                    <#assign percent = adj.sourcePercentage!0>
                                    <#assign discountTotalAmount = discountTotalAmount+adj.amount>
                                    <fo:block>
                                         ${percent}% (
                                        <@ofbizCurrency amount=adj.amount isoCode=currencyUomId/>
                                        )
                                    </fo:block>

                                </#if>
                            </#list></fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right" border="0.5pt solid black" font-family="NotoSans">
                            <fo:block>

                            <#list orderAdjustments as adj>
                                <#if adj.orderItemSeqId?? && adj.orderItemSeqId == orderItem.orderItemSeqId
                                    && (adj.orderAdjustmentTypeId == "IGST"
                                    || adj.orderAdjustmentTypeId == "CGST"
                                    || adj.orderAdjustmentTypeId == "SGST")>

                                    <#assign percent = adj.sourcePercentage!0>

                                    <fo:block>
                                        GST ${percent}% (
                                        <@ofbizCurrency amount=adj.amount isoCode=currencyUomId/>
                                        )
                                    </fo:block>

                                </#if>
                            </#list>

                            </fo:block>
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
               
                <#-- summary of order amounts -->
                <fo:table-row >
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell number-columns-spanned="1" padding="5pt" >
                        <fo:block font-weight="bold">${uiLabelMap.OrderItemsSubTotal}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="5pt" text-align="right" >
                    <#assign productTotalAmount = productTotalAmount+orderSubTotal>
                        <fo:block font-family="NotoSans"><@ofbizCurrency amount=orderSubTotal isoCode=currencyUomId/></fo:block>
                    </fo:table-cell>
                </fo:table-row>
                
                <#if shippingAmount != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="1" padding="5pt">
                            <fo:block font-weight="bold">${uiLabelMap.OrderTotalShippingAndHandling}</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=shippingAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#list igstMap?keys as p>

                <fo:table-row>
                <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell number-columns-spanned="1" padding="5pt">
                        <fo:block font-weight="bold">IGST @ ${p}%</fo:block>
                    </fo:table-cell>

                    <fo:table-cell padding="5pt" text-align="right">
                        <fo:block font-family="NotoSans">
                            <@ofbizCurrency amount=igstMap[p] isoCode=currencyUomId/>
                        </fo:block>
                    </fo:table-cell>

                </fo:table-row>

                </#list>
                <#list cgstMap?keys as p>

                    <fo:table-row>
                    <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                    <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="1" padding="5pt">
                            <fo:block font-weight="bold">CGST @ ${p}%</fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans">
                                <@ofbizCurrency amount=cgstMap[p] isoCode=currencyUomId/>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                    <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="1" padding="5pt">
                            <fo:block font-weight="bold">SGST @ ${p}%</fo:block>
                        </fo:table-cell>

                        <fo:table-cell text-align="right">
                            <fo:block font-family="NotoSans">
                                <@ofbizCurrency amount=sgstMap[p] isoCode=currencyUomId/>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    </#list>
                
                <#if discountTotalAmount != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="1" padding="5pt">
                            <fo:block font-weight="bold">Discount</fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=discountTotalAmount isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
                <#if grandTotal != 0>
                    <fo:table-row>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="5pt"><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        <fo:table-cell number-columns-spanned="1" padding="5pt" >
                            <fo:block font-weight="bold">Total Amount:</fo:block>
                        </fo:table-cell>
                        <#assign value=productTotalAmount+totalTaxAmount+shippingAmount>
                        <fo:table-cell padding="5pt" text-align="right">
                            <fo:block font-family="NotoSans"><@ofbizCurrency amount=value?string["0"] isoCode=currencyUomId/></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </#if>
            </fo:table-body>
        </fo:table>
    </#if>
    </#if>
    
</#escape>
