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

<script>
function lookupOrders(click) {
    orderIdValue = document.lookuporder.orderId.value;
    if (orderIdValue.length > 1) {
        document.lookuporder.action = "<@ofbizUrl>orderview</@ofbizUrl>";
        document.lookuporder.method = "get";
    } else {
        document.lookuporder.action = "<@ofbizUrl>searchorders</@ofbizUrl>";
    }

    if (click) {
        document.lookuporder.submit();
    }
    return true;
}
function toggleOrderId(master) {
    var form = document.massOrderChangeForm;
    var orders = form.elements.length;
    for (var i = 0; i < orders; i++) {
        var element = form.elements[i];
        if ("orderIdList" == element.name) {
            element.checked = master.checked;
        }
    }
    toggleOrderIdList();
}
function setServiceName(selection) {
    document.massOrderChangeForm.action = selection.value;
}
function runAction() {
    var form = document.massOrderChangeForm;
    form.submit();
}

function toggleOrderIdList() {
    var form = document.massOrderChangeForm;
    var orders = form.elements.length;
    var isAllSelected = true;
    var isSingle = true;
    for (var i = 0; i < orders; i++) {
        var element = form.elements[i];
        if ("orderIdList" == element.name) {
            if (element.checked) {
                isSingle = false;
            } else {
                isAllSelected = false;
            }
        }
    }
    if (isAllSelected) {
        jQuery('#checkAllOrders').attr('checked', true);
    } else {
        jQuery('#checkAllOrders').attr('checked', false);
    }
    jQuery('#checkAllOrders').attr("checked", isAllSelected);
    if (!isSingle && jQuery('#serviceName').val() != "") {
        jQuery('#submitButton').removeAttr("disabled");
    } else {
        jQuery('#submitButton').attr('disabled', true);
    }
}

function paginateOrderList(viewSize, viewIndex, hideFields) {
    document.paginationForm.viewSize.value = viewSize;
    document.paginationForm.viewIndex.value = viewIndex;
    document.paginationForm.hideFields.value = hideFields;
    document.paginationForm.submit();
}
</script>

<#if security.hasEntityPermission("ORDERMGR", "_VIEW", session)>
    <#if parameters.hideFields?has_content>
        <form name="lookupandhidefields${requestParameters.hideFields?default('Y')}" method="post" action="<@ofbizUrl>searchorders</@ofbizUrl>">
            <#if parameters.hideFields?default("N") == 'Y'>
                <input type="hidden" name="hideFields" value="N"/>
            <#else>
                <input type="hidden" name="hideFields" value="Y"/>
            </#if>
            <input type="hidden" name="viewSize" value="${viewSize}"/>
            <input type="hidden" name="viewIndex" value="${viewIndex}"/>
            <input type="hidden" name="productId" value="${requestParameters.productId!}"/>
            <input type="hidden" name="inventoryItemId" value="${requestParameters.inventoryItemId!}"/>
            <input type="hidden" name="partyId" value="${requestParameters.partyId!}"/>
            <input type="hidden" name="minDate" value="${requestParameters.minDate!}"/>
            <input type="hidden" name="maxDate" value="${requestParameters.maxDate!}"/>
            <input type="hidden" name="roleTypeId" value="${requestParameters.roleTypeId!}"/>
            <input type="hidden" name="orderTypeId" value="${requestParameters.orderTypeId!}"/>
            <input type="hidden" name="orderStatusId" value="${requestParameters.orderStatusId!}"/>
            <input type="hidden" name="countryGeoId" value="${requestParameters.countryGeoId!}"/>
            <input type="hidden" name="includeCountry" value="${requestParameters.includeCountry!}"/>
            <input type="hidden" name="shipmentMethod" value="${requestParameters.shipmentMethod!}"/>
        </form>
    </#if>

    <form class="basic-form" method="post" name="lookuporder" id="lookuporder" action="<@ofbizUrl>searchorders</@ofbizUrl>" onsubmit="javascript:lookupOrders();">
        <input type="hidden" name="lookupFlag" value="Y"/>
        <input type="hidden" name="hideFields" value="Y"/>
        <input type="hidden" name="viewSize" value="${viewSize}"/>
        <input type="hidden" name="viewIndex" value="${viewIndex}"/>

        <div id="findOrders" class="screenlet">
            <div class="screenlet-title-bar">
                <ul>
                    <li class="h3">${uiLabelMap.OrderFindOrder}</li>
                    <div class="basic-nav">
                        <ul>
                            <#if "Y" == requestParameters.hideFields?default("N")>
                                <li><a href="javascript:document.lookupandhidefields${requestParameters.hideFields}.submit()">${uiLabelMap.CommonShowLookupFields}</a></li>
                            <#else>
                                <#if orderList??>
                                    <li><a href="javascript:document.lookupandhidefields${requestParameters.hideFields?default('Y')}.submit()">${uiLabelMap.CommonHideFields}</a></li>
                                </#if>
                                <li><a href="<@ofbizUrl controlPath='/partymgr/control'>findparty?externalLoginKey=${requestAttributes.externalLoginKey!}</@ofbizUrl>">${uiLabelMap.PartyLookupParty}</a></li>
                                <li><a href="javascript:lookupOrders(true);">${uiLabelMap.OrderLookupOrder}</a></li>
                            </#if>
                        </ul>
                    </div>
                </ul>
                <br class="clear"/>
            </div>

            <#if parameters.hideFields?default("N") != "Y">
                <div class="screenlet-body">
                    
                    <style type="text/css">
                        /* Increase the size of all text inputs and select dropdowns in the search form */
                        #lookuporder .basic-table input[type="text"],
                        #lookuporder .basic-table select {
                            width: 280px;            /* Makes the fields wider */
                            padding: 6px;            /* Makes the fields taller and easier to click */
                            font-size: 13px;         /* Slightly larger text inside the inputs */
                            box-sizing: border-box;
                            border-radius: 3px;      /* Softens the edges slightly */
                        }
                        
                        /* Make the multi-select role box specifically taller so you can see more options */
                        #lookuporder .basic-table select[multiple="multiple"] {
                            height: 100px;
                        }
                    </style>

                    <table class="basic-table" cellspacing="0">
                        <tr>
                            <td class="label"><label for="orderId">${uiLabelMap.OrderOrderId}</label></td>
                            <td><input id="orderId" type="text" name="orderId"/></td>
                            <td class="label"><label for="orderName">${uiLabelMap.OrderOrderName}</label></td>
                            <td><input id="orderName" type="text" name="orderName"/></td>
                        </tr>
                        <tr>
                            <td class="label"><label for="orderTypeId">${uiLabelMap.OrderOrderType}</label></td>
                            <td>
                                <select id="orderTypeId" name="orderTypeId">
                                    <#if currentType?has_content>
                                        <option value="${currentType.orderTypeId}">${currentType.get("description", locale)}</option>
                                        <option value="${currentType.orderTypeId}">---</option>
                                    </#if>
                                    <option value="">${uiLabelMap.OrderAnyOrderType}</option>
                                    <#list orderTypes as orderType>
                                        <option value="${orderType.orderTypeId}">${orderType.get("description", locale)}</option>
                                    </#list>
                                </select>
                            </td>
                            <td class="label"><label for="roleTypeId">${uiLabelMap.PartyRoleType}</label></td>
                            <td>
                                <select name="roleTypeId" id="roleTypeId" multiple="multiple">
                                    <#if currentRole?has_content>
                                        <option value="${currentRole.roleTypeId}">${currentRole.get("description", locale)}</option>
                                    </#if>
                                    <option value="">${uiLabelMap.CommonAnyRoleType}</option>
                                    <#list roleTypes as roleType>
                                        <option value="${roleType.roleTypeId}">${roleType.get("description", locale)}</option>
                                    </#list>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="label"><label for="minDate1">${uiLabelMap.CommonDateFilter} ${uiLabelMap.CommonFrom}</label></td>
                            <td>
                                <@htmlTemplate.renderDateTimeField name="minDate" event="" action="" value="${requestParameters.minDate!}" className="" alert="" title="Format: yyyy-MM-dd HH:mm:ss.SSS" size="30" maxlength="30" id="minDate1" dateType="date" shortDateInput=false timeDropdownParamName="" defaultDateTimeString="" localizedIconTitle="" timeDropdown="" timeHourName="" classString="" hour1="" hour2="" timeMinutesName="" minutes="" isTwelveHour="" ampmName="" amSelected="" pmSelected="" compositeType="" formName=""/>
                            </td>
                            <td class="label"><label for="maxDate1">${uiLabelMap.CommonDateFilter} ${uiLabelMap.CommonThru}</label></td>
                            <td>
                                <@htmlTemplate.renderDateTimeField name="maxDate" event="" action="" value="${requestParameters.maxDate!}" className="" alert="" title="Format: yyyy-MM-dd HH:mm:ss.SSS" size="30" maxlength="30" id="maxDate1" dateType="date" shortDateInput=false timeDropdownParamName="" defaultDateTimeString="" localizedIconTitle="" timeDropdown="" timeHourName="" classString="" hour1="" hour2="" timeMinutesName="" minutes="" isTwelveHour="" ampmName="" amSelected="" pmSelected="" compositeType="" formName=""/>
                            </td>
                        </tr>
                        <tr>
                            <td class="label"><label for="partyId">${uiLabelMap.PartyName}</label></td>
                            <td>
                                <@htmlTemplate.lookupField value="${requestParameters.partyId!}" formName="lookuporder" name="partyId" id="partyId" fieldFormName="LookupPartyName"/>
                            </td>
                            <td class="label"><label for="productId">${uiLabelMap.ProductProductId}</label></td>
                            <td>
                                <@htmlTemplate.lookupField value="${requestParameters.productId!}" formName="lookuporder" name="productId" id="productId" fieldFormName="LookupProduct"/>
                            </td>
                        </tr>
                        <tr>
                            <td class="label"><label for="inventoryItemId">${uiLabelMap.ProductInventoryItemId}</label></td>
                            <td><input id="inventoryItemId" type="text" name="inventoryItemId" value="${requestParameters.inventoryItemId!}"/></td>
                            <td class="label"><label for="paymentStatusId">${uiLabelMap.AccountingPaymentStatus}</label></td>
                            <td>
                                <select id="paymentStatusId" name="paymentStatusId">
                                    <option value="">${uiLabelMap.CommonAll}</option>
                                    <#list paymentStatusList as paymentStatus>
                                        <option value="${paymentStatus.statusId}">${paymentStatus.get("description", locale)}</option>
                                    </#list>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="label"><label for="shipmentMethod">${uiLabelMap.OrderSelectShippingMethod}</label></td>
                            <td>
                                <select id="shipmentMethod" name="shipmentMethod">
                                    <#if currentCarrierShipmentMethod?has_content>
                                        <#assign currentShipmentMethodType = currentCarrierShipmentMethod.getRelatedOne("ShipmentMethodType", false)>
                                        <option value="${currentCarrierShipmentMethod.partyId}@${currentCarrierShipmentMethod.shipmentMethodTypeId}">${currentCarrierShipmentMethod.partyId!} ${currentShipmentMethodType.description!}</option>
                                        <option value="${currentCarrierShipmentMethod.partyId}@${currentCarrierShipmentMethod.shipmentMethodTypeId}">---</option>
                                    </#if>
                                    <option value="">${uiLabelMap.OrderSelectShippingMethod}</option>
                                    <#list carrierShipmentMethods as carrierShipmentMethod>
                                        <#assign shipmentMethodType = carrierShipmentMethod.getRelatedOne("ShipmentMethodType", false)>
                                        <option value="${carrierShipmentMethod.partyId}@${carrierShipmentMethod.shipmentMethodTypeId}">${carrierShipmentMethod.partyId!} ${shipmentMethodType.description!}</option>
                                    </#list>
                                </select>
                            </td>
                            <td class="label"><label for="countryGeoId">${uiLabelMap.OrderShipToCountry}</label></td>
                            <td>
                                <select id="countryGeoId" name="countryGeoId">
                                    <#if requestParameters.countryGeoId?has_content>
                                        <#assign countryGeoId = requestParameters.countryGeoId>
                                        <#assign geo = delegator.findOne("Geo", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("geoId", countryGeoId), true)>
                                        <option value="${countryGeoId}" selected="selected">${geo.geoName!}</option>
                                        <option value="">${uiLabelMap.CommonAny}</option>
                                    <#else>
                                        <option value="" selected="selected">${uiLabelMap.CommonAny}</option>
                                    </#if>
                                    ${screens.render("component://common/widget/CommonScreens.xml#countries")}
                                </select>
                                <select name="includeCountry">
                                    <#if requestParameters.includeCountry?has_content>
                                        <#assign includeCountry = requestParameters.includeCountry>
                                        <option value="${includeCountry}"><#if "Y" == includeCountry>${uiLabelMap.OrderOnlyInclude}<#elseif "N" == includeCountry>${uiLabelMap.OrderDoNotInclude}</#if></option>
                                        <option value="${includeCountry}">---</option>
                                    </#if>
                                    <option value="Y">${uiLabelMap.OrderOnlyInclude}</option>
                                    <option value="N">${uiLabelMap.OrderDoNotInclude}</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="label"><label>${uiLabelMap.CommonStatus}</label></td>
                            <td colspan="3">
                                <#list orderStatuses as orderStatus>
                                    <label style="display: inline-block; margin-right: 15px;">
                                        <input type="checkbox" name="orderStatusId" value="${orderStatus.statusId}" <#if currentStatuses?has_content && currentStatuses.contains(orderStatus.statusId)>checked</#if>/>
                                        ${orderStatus.get("description", locale)}
                                    </label>
                                </#list>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4" align="center">
                                <input type="hidden" name="showAll" value="Y"/>
                                <input type="submit" class="smallSubmit" value="${uiLabelMap.CommonFind}" style="padding: 6px 15px; font-size: 14px; margin-top: 10px;"/>
                            </td>
                        </tr>
                    </table>
                </div>
            </#if>
        </div>
    </form>
    
    <#if requestParameters.hideFields?default("N") != "Y">
        <script type="application/javascript">
            document.lookuporder.orderId.focus();
        </script>
    </#if>

    <br />

    <div id="findOrdersList" class="screenlet">
        <div class="screenlet-title-bar">
            <ul>
                <li class="h3">${uiLabelMap.OrderOrderFound}</li>
                <#if (orderList?has_content && 0 < orderList?size)>
                    <#if (orderListSize > highIndex)>
                        <li><a href="javascript:paginateOrderList('${viewSize}', '${viewIndex+1}', '${requestParameters.hideFields?default("N")}')">${uiLabelMap.CommonNext}</a></li>
                    <#else>
                        <li><span class="disabled">${uiLabelMap.CommonNext}</span></li>
                    </#if>
                    <#if (orderListSize > 0)>
                        <li><span>${lowIndex} - ${highIndex} ${uiLabelMap.CommonOf} ${orderListSize}</span></li>
                    </#if>
                    <#if (viewIndex > 1)>
                        <li><a href="javascript:paginateOrderList('${viewSize}', '${viewIndex-1}', '${requestParameters.hideFields?default("N")}')">${uiLabelMap.CommonPrevious}</a></li>
                    <#else>
                        <li><span class="disabled">${uiLabelMap.CommonPrevious}</span></li>
                    </#if>
                </#if>
            </ul>
            <br class="clear" />
        </div>
        <div class="screenlet-body">
            <form name="paginationForm" method="post" action="<@ofbizUrl>searchorders</@ofbizUrl>">
                <input type="hidden" name="viewSize"/>
                <input type="hidden" name="viewIndex"/>
                <input type="hidden" name="hideFields"/>
                <input type="hidden" name="showAll" value="Y"/>
                <#if paramIdList?? && paramIdList?has_content>
                    <#list paramIdList as paramIds>
                        <#assign paramId = paramIds.split("=")/>
                        <input type="hidden" name="${paramId[0]}" value="${paramId[1]}"/>
                    </#list>
                </#if>
            </form>
            <form class="basic-form" name="massOrderChangeForm" method="post" action="javascript:void(0);">
                <div>&nbsp;</div>
                <div align="right">
                    <input type="hidden" name="screenLocation" value="component://order/widget/ordermgr/OrderPrintScreens.xml#OrderPDF"/>
                    <#if paramList??>
                        <#assign ampersand = "&amp;">
                    <#else>
                        <#assign ampersand = "">
                    </#if>
                    <select name="serviceName" onchange="javascript:setServiceName(this);">
                        <option value="javascript:void(0);">${uiLabelMap.OrderAnyOrderStatus}</option>
                        <option value="<@ofbizUrl>massApproveOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderApproveOrder}</option>
                        <option value="<@ofbizUrl>massHoldOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderHold}</option>
                        <option value="<@ofbizUrl>massProcessOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderProcessOrder}</option>
                        <option value="<@ofbizUrl>massCancelOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderCancelOrder}</option>
                        <option value="<@ofbizUrl>massCancelRemainingPurchaseOrderItems?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderCancelRemainingPOItems}</option>
                        <option value="<@ofbizUrl>massRejectOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderRejectOrder}</option>
                        <option value="<@ofbizUrl>massPickOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderPickOrders}</option>
                        <option value="<@ofbizUrl>massQuickShipOrders?hideFields=${requestParameters.hideFields?default("N")}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.OrderQuickShipEntireOrder}</option>
                        <option value="<@ofbizUrl>massPrintOrders?hideFields=${requestParameters.hideFields?default('N')}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.CommonPrint}</option>
                        <option value="<@ofbizUrl>massCreateFileForOrders?hideFields=${requestParameters.hideFields?default('N')}${ampersand}${paramList}</@ofbizUrl>">${uiLabelMap.ContentCreateFile}</option>
                    </select>
                    <#if printers?has_content>
                        <select name="printerName">
                            <option value="javascript:void(0);">${uiLabelMap.CommonPleaseSelectPrinter}</option>
                            <#list printers as printer>
                                <option value="${printer}">${printer}</option>
                            </#list>
                        </select>
                    </#if>
                    <input id="submitButton" type="button" onclick="javascript:runAction();" value="${uiLabelMap.OrderRunAction}" disabled="disabled" />
                    <br class="clear" />
                </div>

                <table class="basic-table hover-bar" cellspacing="0">
                    <tr class="header-row">
                        <td><input type="checkbox" id="checkAllOrders" name="checkAllOrders" value="1" onchange="javascript:toggleOrderId(this);"/></td>
                        <td>${uiLabelMap.OrderOrderType}</td>
                        <td>${uiLabelMap.OrderOrderId}</td>
                        <td>${uiLabelMap.OrderOrderName}</td>
                        <td>${uiLabelMap.PartyName}</td>
                        <td align="right">${uiLabelMap.OrderSurvey}</td>
                        <td align="right">${uiLabelMap.OrderItemsOrdered}</td>
                        <td align="right">${uiLabelMap.OrderItemsBackOrdered}</td>
                        <td align="right">${uiLabelMap.OrderItemsReturned}</td>
                        <td align="right">${uiLabelMap.OrderRemainingSubTotal}</td>
                        <td align="right">${uiLabelMap.OrderOrderTotal}</td>
                        <td></td>
                        <td>${uiLabelMap.CommonStatus}</td>
                        <td>${uiLabelMap.OrderDate}</td>
                        <td>${uiLabelMap.PartyName}</td>
                        <td></td>
                    </tr>
                    <#if orderList?has_content>
                        <#assign alt_row = false>
                        <#list orderList as orderHeader>
                            <#assign orh = Static["org.apache.ofbiz.order.order.OrderReadHelper"].getHelper(orderHeader)>
                            <#assign statusItem = orderHeader.getRelatedOne("StatusItem", true)>
                            <#assign orderType = orderHeader.getRelatedOne("OrderType", true)>
                            <#if "PURCHASE_ORDER" == orderType.orderTypeId>
                                <#assign displayParty = orh.getSupplierAgent()!>
                            <#else>
                                <#assign displayParty = orh.getPlacingParty()!>
                            </#if>
                            <#assign partyId = displayParty.partyId?default("_NA_")>
                            <tr valign="middle"<#if alt_row> class="alternate-row"</#if>>
                                <td>
                                    <input type="checkbox" name="orderIdList" value="${orderHeader.orderId}" onchange="javascript:toggleOrderIdList();"/>
                                </td>
                                <td>${orderType.get("description",locale)?default(orderType.orderTypeId?default(""))}</td>
                                <td><a href="<@ofbizUrl>orderview?orderId=${orderHeader.orderId}</@ofbizUrl>" class="buttontext">${orderHeader.orderId}</a></td>
                                <td>
                                    <#if orderHeader.orderName?has_content>
                                        <a href="<@ofbizUrl>orderview?orderId=${orderHeader.orderId}</@ofbizUrl>" class="buttontext">${orderHeader.orderName}</a>
                                    </#if>
                                </td>
                                <td>
                                    <div>
                                        <#if displayParty?has_content>
                                            <#assign displayPartyNameResult = dispatcher.runSync("getPartyNameForDate", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("partyId", displayParty.partyId, "compareDate", orderHeader.orderDate, "userLogin", userLogin))/>
                                            ${displayPartyNameResult.fullName?default("[${uiLabelMap.OrderPartyNameNotFound}]")}
                                        <#else>
                                            ${uiLabelMap.CommonNA}
                                        </#if>
                                    </div>
                                </td>
                                <td align="right">${orh.hasSurvey()?string.number}</td>
                                <td align="right">${orh.getTotalOrderItemsQuantity()?string.number}</td>
                                <td align="right">${orh.getOrderBackorderQuantity()?string.number}</td>
                                <td align="right">${orh.getOrderReturnedQuantity()?string.number}</td>
                                <td align="right"><@ofbizCurrency amount=orderHeader.remainingSubTotal isoCode=orh.getCurrency()/></td>
                                <td align="right"><@ofbizCurrency amount=orderHeader.grandTotal isoCode=orh.getCurrency()/></td>
                                <td>&nbsp;</td>
                                <td>${statusItem.get("description",locale)?default(statusItem.statusId?default("N/A"))}</td>
                                <td>${orderHeader.getString("orderDate")}</td>
                                <td>
                                    <#if partyId != "_NA_">
                                        <a href="${customerDetailLink}${partyId}" class="buttontext">${partyId}</a>
                                    <#else>
                                        ${uiLabelMap.CommonNA}
                                    </#if>
                                </td>
                                <td align="right">
                                    <a href="<@ofbizUrl>orderview?orderId=${orderHeader.orderId}</@ofbizUrl>" class="buttontext">${uiLabelMap.CommonView}</a>
                                </td>
                            </tr>
                            <#-- toggle the row color -->
                            <#assign alt_row = !alt_row>
                        </#list>
                    <#else>
                        <tr>
                            <td colspan="16">
                                <h3>${uiLabelMap.OrderNoOrderFound}</h3>
                            </td>
                        </tr>
                    </#if>
                    <#if lookupErrorMessage??>
                        <tr>
                            <td colspan="16">
                                <h3>${lookupErrorMessage}</h3>
                            </td>
                        </tr>
                    </#if>
                </table>
            </form>
        </div>
    </div>
<#else>
    <h3>${uiLabelMap.OrderViewPermissionError}</h3>
</#if>