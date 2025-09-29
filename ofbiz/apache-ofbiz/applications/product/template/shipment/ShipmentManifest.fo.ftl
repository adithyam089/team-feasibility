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
    <#if hasPermission>
        <#list shipmentPackageDatas as shipmentPackageData>
        
            <#assign shipmentRouteSegment = shipmentPackageData.get("shipmentRouteSegment")>
            <#assign shipmentPackage = shipmentPackageData.get("shipmentPackage")>
            <#assign shipmentItemsDatas = shipmentPackageData.get("shipmentItemsDatas")>
                    <fo:block><fo:leader/></fo:block>
                    <#--  Header Section  -->
                    <fo:table>
                        <fo:table-column column-width="60%"/>
                        <fo:table-column column-width="40%"/>
                        <fo:table-body>
                            <fo:table-row border="1pt solid black">
                                <fo:table-cell  padding="2pt" border-right="1pt solid black">
                                    <fo:block>
                                        <fo:table>
                                            <fo:table-column column-width="55%"/>
                                            <fo:table-column column-width="45%"/>
                                             <fo:table-body>
                                                <fo:table-row border="1pt solid black" number-rows-spanned="4">
                                                    <fo:table-cell  padding="2pt"  border-right="1pt solid black">
                                                        <fo:block font-size="9pt"> 
                                                            <fo:block font-weight="bold" line-height="12pt">IYAPPAN ENGINEERING INDUSTRIES</fo:block>
                                                            <fo:block font-weight="bold" line-height="12pt">PRIVATE LIMITED</fo:block>
                                                            <fo:block font-size="8pt" line-height="12pt">DEV. PLOT NO. 107/A, SIDCO INDUSTRIAL</fo:block>
                                                            <fo:block font-size="8pt" line-height="19pt"> ESTATE, AMBATTUR, CHENNAI - 600 098</fo:block>
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell   border-right="1pt solid black">
                                                        <fo:block>
                                                        <fo:table text-align="center" font-size="9pt">
                                                                <fo:table-column column-width="100%"/>
                                                                <fo:table-body>
                                                                    <fo:table-row >
                                                                        <fo:table-cell  padding="2pt"  border-bottom="1pt solid black">
                                                                                <fo:block font-weight="bold" line-height="12pt">DC No:</fo:block>
                                                                                <fo:block font-weight="bold" line-height="12pt"> ${shipmentId}</fo:block>
                                                                        </fo:table-cell>
                                                                    </fo:table-row>
                                                                    <fo:table-row >
                                                                            <fo:table-cell  padding="2pt" >
                                                                            <#assign dateFormat = Static["java.text.DateFormat"].LONG/>
                                                                            <#assign postedDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((shipment.createdDate)!)/>
                                                                      
                                                                                <fo:block font-weight="bold" line-height="12pt">Dc Date:</fo:block>
                                                                                <fo:block font-weight="bold" line-height="12pt">${postedDate}</fo:block>
                                                                            </fo:table-cell>
                                                                    </fo:table-row>          
                                                                </fo:table-body>
                                                            </fo:table>
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                            </fo:table-body>
                                            </fo:table>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                    <fo:block>
                                        <fo:table text-align="center" font-size="9pt">
                                            <fo:table-column column-width="100%"/>
                                            <fo:table-body>
                                                <fo:table-row >
                                                    <fo:table-cell  padding="2pt"  border="1pt solid black">
                                                        <fo:block font-weight="bold" space-after="0.09in" >DELIVERY CHALLAN</fo:block>
                                                            <fo:block font-weight="bold"  visibility="hidden">ink</fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row >
                                                    <fo:table-cell  padding="2pt" border="1pt solid black">
                                                        <fo:block  line-height="12pt">Issue Date:</fo:block>
                                                        <fo:block  line-height="12pt">${shipment.createdDate}</fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>          
                                            </fo:table-body>
                                        </fo:table>                   
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </fo:table-body>
                    </fo:table>
                    <#--  Customer Address Details  -->
                    <fo:table font-size="9pt">
                        <fo:table-column column-width="60%"/>
                        <fo:table-column column-width="40%"/>
                        <fo:table-body>
                            <fo:table-row border="1pt solid black">
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                    <fo:block >
                                        <#if postalAddress?has_content>
                                          <fo:block font-size="10pt"  font-weight="bold" space-after="0.03in">Consignee</fo:block>
                                          <#if postalAddress.attnName?has_content>
                                            <fo:block font-weight="bold"> ${postalAddress.attnName!}</fo:block>
                                          </#if>
                                           <fo:block> ${postalAddress.toName!}</fo:block>
                                          <fo:block>${postalAddress.address1!}</fo:block>
                                          <fo:block>${postalAddress.address2!}</fo:block>
                                          <fo:block>
                                            ${postalAddress.city!}<#if postalAddress.stateProvinceGeoId?has_content>, ${postalAddress.stateProvinceGeoId}</#if>
                                            ${postalAddress.postalCode!} ${postalAddress.countryGeoId!}
                                          </fo:block>
                                        </#if>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell  border-right="1pt solid black">
                                     <fo:block>
                                        <fo:table text-align="center" font-size="9pt">
                                            <fo:table-column column-width="100%"/>
                                            <fo:table-body>
                                                <fo:table-row >
                                                    <fo:table-cell  padding="4pt"  border-bottom="1pt solid black">
                                                        <fo:block  font-weight="bold" >Vendor Code : <#if vendorCode?has_content> ${vendorCode.idValue!""}</#if> </fo:block>   
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row >
                                                    <fo:table-cell  padding="2pt" >
                                                        <fo:block  line-height="12pt" font-weight="bold" space-after="0.09in">PRE AUTHENTICATION</fo:block>
                                                        <fo:block font-weight="bold"  visibility="hidden">ink</fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>          
                                            </fo:table-body>
                                        </fo:table>                   
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row border="1pt solid black">
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                    <fo:block >
                                        <fo:table>
                                            <fo:table-column column-width="50%"/>
                                            <fo:table-column column-width="50%"/>
                                             <fo:table-body>
                                                <fo:table-row >
                                                    <fo:table-cell  >
                                                        <fo:block font-size="9pt"> 
                                                            PURCHASE ORDER NO
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell >
                                                        <fo:block>
                                                            : <#if customerPo?has_content> ${customerPo.customerPONumber!""}</#if>
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row >
                                                    <fo:table-cell  >
                                                        <fo:block font-size="9pt"> 
                                                            PURCHASE DATE
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell >
                                                        <fo:block><#if customerPo?has_content> 
                                                        <#assign poReceiveDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((customerPo.poReceiveDate)!)/>
                                                        :  ${poReceiveDate!""}
                                                        </#if>
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row >
                                                    <fo:table-cell  >
                                                        <fo:block font-size="9pt"> 
                                                            INVOICE NO
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell >
                                                        <fo:block>
                                                        : ${invoice.invoiceId!""}
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row >
                                                    <fo:table-cell  >
                                                        <fo:block font-size="9pt"> 
                                                            INVOICE DATE
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell >
                                                        <fo:block>
                                                        <#assign invoiceDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((invoice.invoiceDate)!)/>
                                                        : ${invoiceDate!""}
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                            </fo:table-body>
                                        </fo:table>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                     <fo:block>
                                      <fo:table>
                                            <fo:table-column column-width="50%"/>
                                            <fo:table-column column-width="50%"/>
                                             <fo:table-body>
                                                <fo:table-row >
                                                    <fo:table-cell  >
                                                        <fo:block font-size="9pt"> 
                                                            Customer CST No
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell >
                                                        <fo:block>
                                                            : 
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row >
                                                    <fo:table-cell  >
                                                        <fo:block font-size="9pt"> 
                                                            Customer GSTIN No
                                                        </fo:block>
                                                    </fo:table-cell>
                                                    <fo:table-cell >
                                                        <fo:block>
                                                            :<#if customerTaxCode?has_content> ${customerTaxCode.partyTaxId!""}</#if> 
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                            </fo:table-body>
                                        </fo:table>
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                            <#--  shipment detail  -->
                            <fo:table-row border="1pt solid black">
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                    <fo:block >
                                    Dispatch Through :<#if shipmentDetailsDispatch?has_content> ${shipmentDetailsDispatch.attrDescription!""}</#if>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                     <fo:block>
                                        Vehicle No  :<#if shipmentDetailsVehicle?has_content> ${shipmentDetailsVehicle.attrDescription!""} </#if>
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                            <#--  sale order details  -->
                            <fo:table-row border="1pt solid black">
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                    <fo:block >
                                    <#if primaryOrderHeader.orderTypeId == "SALES_ORDER">
                                      Sales Order No : ${primaryOrderHeader.orderId!""}
                                      <#else>
                                      Purchase Order No: ${primaryOrderHeader.orderId!""}
                                      </#if>
                                      
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                     <fo:block>
                                        <#if primaryOrderHeader.orderTypeId == "SALES_ORDER">
                                        Sales Order Date  : 
                                        <#assign ordersaleDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((primaryOrderHeader.orderDate)!)/>
                                        ${ordersaleDate!""}
                                        <#else>
                                        Purchase Order Date :
                                        <#assign ordersaleDate = Static["java.text.DateFormat"].getDateInstance(dateFormat, locale).format((primaryOrderHeader.orderDate)!)/>
                                        ${ordersaleDate!""}
                                        </#if>    
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </fo:table-body>
                    </fo:table>
                    <#--  List of Items  -->
                    <fo:table border="1pt solid black" font-size="9pt" >
                        <fo:table-column column-width="10%"/>
                        <fo:table-column column-width="50%"/>
                        <fo:table-column column-width="20%"/>
                        <fo:table-column column-width="20%"/>
                        <fo:table-header>
                            <fo:table-row font-weight="bold" border="1pt solid black" text-align="center">
                                <fo:table-cell padding="2pt" background-color="#D4D0C8" border-right="1pt solid black">
                                    <fo:block>S.No</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" background-color="#D4D0C8" border-right="1pt solid black">
                                    <fo:block>Item Description</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" background-color="#D4D0C8" border-right="1pt solid black">
                                    <fo:block>UOM</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" background-color="#D4D0C8" border-right="1pt solid black">
                                    <fo:block>Quantity</fo:block>
                                </fo:table-cell> 
                            </fo:table-row>
                        </fo:table-header>
                        <fo:table-body>
                               <#list shipmentItemsDatas as shipmentItemsData>
                                <#assign shipmentItem = shipmentItemsData.get("shipmentItem")>
                                <#assign shippedQuantity = shipmentItemsData.get("shippedQuantity")>
                                <#assign packageQuantity = shipmentItemsData.get("packageQuantity")>
                                <#assign product = shipmentItem.getRelatedOne("Product", false)>
                                <#assign itemIssuances = shipmentItem.getRelated("ItemIssuance", null, null, false)>
                                <fo:table-row border="1pt solid black" border-bottom="0pt">
                                     <fo:table-cell padding="2pt" border-right="1pt solid black" text-align="center">
                                        <fo:block >${shipmentItemsData_index + 1}</fo:block>
                                        </fo:table-cell>
                                       <fo:table-cell padding="2pt" border-right="1pt solid black" border-bottom="1pt solid black">
                                        <fo:block>${product.internalName} [${shipmentItem.productId}]</fo:block>
                                    </fo:table-cell>
                                    <fo:table-cell padding="2pt" border-right="1pt solid black" text-align="center" border-bottom="1pt solid black">
                                        <fo:block text-align="center"></fo:block>
                                    </fo:table-cell>
                                    <fo:table-cell padding="2pt" border-right="1pt solid black" text-align="center">
                                        <fo:block >${shippedQuantity}</fo:block>
                                    </fo:table-cell>
                                </fo:table-row>
                            </#list>
                        </fo:table-body>
                    </fo:table> 
                    <#--  Footer Items List  -->
                    <fo:table font-size="9pt">
                        <fo:table-column column-width="50%"/>
                        <fo:table-column column-width="50%"/>
                        <fo:table-body>
                            <fo:table-row>
                                <fo:table-cell  padding="8pt" border="1pt solid black">
                                    <fo:block font-weight="bold">
                                        REMARKS: <#if shipmentDetailsRemarks?has_content> ${shipmentDetailsRemarks.attrDescription!""} </#if>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" border-right="1pt solid black">
                                    <fo:block>
                                                          
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                                <fo:table-cell  padding="8pt" border="1pt solid black">
                                    <fo:block >
                                        CERTIFIED THAT THE PARTICULARS GIVEN ABOVE ARE TRUE AND CORRECT
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="2pt" border-top="0pt" border="1pt solid black" text-align="center">
                                   
                                             <fo:block space-before="1in">
                                        <fo:block font-weight="bold"  visibility="hidden">ink</fo:block>
                                        Signature of Registered Person or His Authorised Agent             
                                    </fo:block>             
                                    
                                </fo:table-cell>
                            </fo:table-row>
                            <fo:table-row >
                                <fo:table-cell  padding="8pt" border="1pt solid black" number-columns-spanned="2">
                                    <fo:block font-weight="bold">
                                        GST NO: 33AAACI0926J1ZV
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </fo:table-body>
                    </fo:table>                   
        </#list>
    <#else>
        <fo:block font-size="14pt">
            ${uiLabelMap.ProductFacilityViewPermissionError}
        </fo:block>
    </#if>
</#escape>
