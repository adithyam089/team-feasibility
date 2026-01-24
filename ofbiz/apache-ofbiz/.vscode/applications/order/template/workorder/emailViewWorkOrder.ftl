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
                <col style="width:10%">
                <col style="width:10%">
                <col style="width:35%">
                <col style="width:15%">
                <col style="width:10%">
                <col style="width:20%">
            </colgroup>

            <tr valign="bottom" class="header-row">
                <td align="center" style="border:1px solid black">S/No</td>
                <td align="center" style="border:1px solid black">Item no</td>
                <td align="center" style="border:1px solid black">Item Name & Description</td>
                <td align="center" style="border:1px solid black">${uiLabelMap.ProductQuantity}</td>
                <td align="center" style="border:1px solid black">UOM</td>
                <td align="center" style="border:1px solid black">Delivery Date</td>
            </tr>

            <#if workorderItems?has_content>
                <#list workorderItems as workOrderItem>
                    <#if workOrderItem.productId??>
                        <#assign product = workOrderItem.getRelatedOne("Product", false) />
                    </#if>

                    <tr>
                        <td align="center" style="border:1px solid black; padding:6px;">
                            ${workOrderItem.workorderItemSeqId}
                        </td>
                        <td align="center" style="border:1px solid black; padding:6px;">
                            ${(workOrderItem.productId)!}
                        </td>
                        <td style="border:1px solid black; padding:6px;">
                            ${(product.internalName)!} 
                            [${(product.productId)!}] 
                            Drawing No: ${(product.productName)!} 
                            Description: ${(product.partDescription)!}
                        </td>
                        <td align="right" style="border:1px solid black; padding:6px;">
                            ${(workOrderItem.quantity)!}
                        </td>
                        <td align="center" style="border:1px solid black; padding:6px;">
                            NOS
                        </td>
                        <td align="center" style="border:1px solid black; padding:6px;">
                            ${(workOrderItem.estimatedDeliveryDate)!}
                        </td>
                    </tr>
                </#list>
            <#else>
                <tr>
                    <td colspan="6" style="border:1px solid black; padding:6px; text-align:center;">
                        No Item Found
                    </td>
                </tr>
            </#if>
        </table>
    </div>
</div>
