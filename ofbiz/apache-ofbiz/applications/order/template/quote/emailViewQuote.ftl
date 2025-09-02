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
<div class="screenlet">
    <div class="screenlet-title-bar">
        <div class="boxlink">
            <#if "Y" == maySelectItems?default("N")>
                <a href="javascript:document.addCommonToCartForm.add_all.value='true';document.addCommonToCartForm.submit()" class="buttontext">${uiLabelMap.OrderAddAllToCart}</a>
            </#if>
        </div>
    </div>

    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table" style="border-collapse:collapse; width:100%;">
            <colgroup>
                <col style="width:15%">
                <col style="width:35%">
                <col style="width:15%">
                <col style="width:15%">
                <col style="width:20%">
            </colgroup>

            <tr valign="bottom" class="header-row">
                <td align="center" style="border:1px solid black">${uiLabelMap.ProductItem}</td>
                <td align="center" style="border:1px solid black">${uiLabelMap.ProductProduct}</td>
                <td align="center" style="border:1px solid black">${uiLabelMap.ProductQuantity}</td>
                <td align="center" style="border:1px solid black">${uiLabelMap.OrderOrderQuoteUnitPrice}</td>
                <td align="center" style="border:1px solid black">Amount</td>
            </tr>

            <#assign totalQuoteAmount = 0.0>
            <#assign alt_row = false/>
            <#list quoteItems as quoteItem>
                <#assign selectedAmount = quoteItem.selectedAmount?default(1)>
                <#if selectedAmount == 0>
                    <#assign selectedAmount = 1/>
                </#if>
                <#assign quoteItemAmount = quoteItem.quoteUnitPrice?default(0) * quoteItem.quantity?default(0) * selectedAmount>
                <#assign quoteItemAdjustments = quoteItem.getRelated("QuoteAdjustment", null, null, false)>
                <#assign totalQuoteItemAdjustmentAmount = 0.0>
                <#list quoteItemAdjustments as quoteItemAdjustment>
                    <#assign totalQuoteItemAdjustmentAmount = totalQuoteItemAdjustmentAmount + quoteItemAdjustment.amount?default(0)>
                </#list>
                <#assign totalQuoteItemAmount = quoteItemAmount + totalQuoteItemAdjustmentAmount>
                <#assign totalQuoteAmount = totalQuoteAmount + totalQuoteItemAmount>

                <tr <#if alt_row>class="alternate-row"</#if>>
                    <td style="border:1px solid black">
                        <div>
                        <#if showQuoteManagementLinks?? && "N" == quoteItem.isPromo?default("N") && "QUO_CREATED" == quote.statusId>
                            <a href="<@ofbizUrl>EditQuoteItem?quoteId=${quoteItem.quoteId}&amp;quoteItemSeqId=${quoteItem.quoteItemSeqId}</@ofbizUrl>" class="buttontext">${quoteItem.quoteItemSeqId}</a>
                        <#else>
                            ${quoteItem.quoteItemSeqId}
                        </#if>
                        </div>
                    </td>
                    <td valign="top" style="border:1px solid black">
                        <div>
                            <#if quoteItem.productId??>
                                <#assign product = quoteItem.getRelatedOne("Product", false)/>
                                ${(product.internalName)!}&nbsp;
                            </#if>
                            <#if showQuoteManagementLinks??>
                                <a href="<@ofbizUrl controlPath="/catalog/control">EditProduct?productId=${quoteItem.productId!}</@ofbizUrl>" class="buttontext">
                                    <#if quoteItem.productId??>
                                        ${quoteItem.productId}
                                    <#else>
                                        ${uiLabelMap.ProductCreateProduct}
                                    </#if>
                                </a>
                            <#else>
                                <a href="<@ofbizUrl>product?product_id=${quoteItem.productId!}</@ofbizUrl>" class="buttontext">${quoteItem.productId!}</a>
                            </#if>
                        </div>
                    </td>
                    <td align="right" valign="top" style="border:1px solid black">${quoteItem.quantity!}</td>
                    <td align="right" valign="top" style="border:1px solid black"><@ofbizCurrency amount=quoteItem.quoteUnitPrice isoCode=quote.currencyUomId/></td>
                    <td align="right" valign="top" style="border:1px solid black"><@ofbizCurrency amount=totalQuoteItemAmount isoCode=quote.currencyUomId/></td>
                </tr>
                <#assign alt_row = !alt_row>
            </#list>

            <tr><td colspan="5"><hr /></td></tr>
            <tr>
                <td align="right" colspan="4" class="label">${uiLabelMap.CommonSubtotal}</td>
                <td align="right"><@ofbizCurrency amount=totalQuoteAmount isoCode=quote.currencyUomId/></td>
            </tr>
            <tr><td colspan="5"><hr /></td></tr>

            <#assign totalQuoteHeaderAdjustmentAmount = 0.0>
            <#assign findAdjustment = false>
            <#list quoteAdjustments as quoteAdjustment>
                <#assign adjustmentType = quoteAdjustment.getRelatedOne("OrderAdjustmentType", false)>
                <#if !quoteAdjustment.quoteItemSeqId??>
                    <#assign totalQuoteHeaderAdjustmentAmount = totalQuoteHeaderAdjustmentAmount + quoteAdjustment.amount?default(0)>
                    <tr>
                        <td align="right" colspan="4"><span class="label">${adjustmentType.get("description",locale)!}</span></td>
                        <td align="right"><@ofbizCurrency amount=quoteAdjustment.amount isoCode=quote.currencyUomId/></td>
                    </tr>
                </#if>
                <#assign findAdjustment = true>
            </#list>

            <#assign grandTotalQuoteAmount = totalQuoteAmount + totalQuoteHeaderAdjustmentAmount>
            <#if findAdjustment>
                <tr><td colspan="5"><hr /></td></tr>
            </#if>
            <tr>
                <td align="right" colspan="4" class="label">${uiLabelMap.OrderGrandTotal}</td>
                <td align="right"><@ofbizCurrency amount=grandTotalQuoteAmount isoCode=quote.currencyUomId/></td>
            </tr>
        </table>

        <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin:0 0 16px;">
            <tr>
                <td style="padding:6px 0;font-size:14px;">
                    <strong>Total Quotation Value:</strong> 
                    <@ofbizCurrency amount=totalQuoteAmount isoCode=quote.currencyUomId/>
                </td>
            </tr>
        </table>
    </div>
</div>
