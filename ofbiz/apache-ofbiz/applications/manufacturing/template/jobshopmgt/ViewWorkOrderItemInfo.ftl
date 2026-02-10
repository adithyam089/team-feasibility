
<div class="screenlet">
    <div class="screenlet-title-bar">
        <div class="boxlink">
            <#if "Y" == maySelectItems?default("N")>
                <a href="javascript:document.addCommonToCartForm.add_all.value='true';document.addCommonToCartForm.submit()" class="buttontext">${uiLabelMap.OrderAddAllToCart}</a>
            </#if>
        </div>
        <div class="h3">Work Order Items</div>
    </div>
    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table">
            <tr valign="bottom" class="header-row">
                <td width="15%">${uiLabelMap.ProductItem}</td>
                <td width="20%">${uiLabelMap.ProductProduct}</td>
                <td width="10%" align="center">${uiLabelMap.ProductQuantity}</td>
                <td width="10%" align="center">Estimated Delivery Date</td>
                <td width="10%" align="center">BOM</td>
            </tr>
            
            <#assign alt_row = false/>
            <#list workorderItems as workorderItem>
            <#if workorderItem.productId?has_content>
                <tr <#if alt_row>class="alternate-row" </#if>>
                    <td >
                        <div>
                        
                           ${workorderItem.workorderItemSeqId!}
                      
                        </div>
                    </td>
                    <td valign="top">
                        <div>
                            <#if workorderItem.productId??>
                              <#assign product = workorderItem.getRelatedOne("Product", false)/>
                              ${(product.internalName)!}&nbsp;
                            </#if>
                            <#if showQuoteManagementLinks??>
                                <a href="<@ofbizUrl controlPath="/catalog/control">EditProduct?productId=${workorderItem.productId!}</@ofbizUrl>" class="buttontext">
                                 
                                    ${workorderItem.productId}
                                  
                                </a>
                            <#else>
                                <a href="<@ofbizUrl>product?product_id=${workorderItem.productId!}</@ofbizUrl>" class="buttontext">${workorderItem.productId!}</a>
                            </#if>
                        </div>
                    </td>
                    <td align="center" valign="top">${workorderItem.quantity!}</td>
                    <td align="center" valign="top">${(workorderItem.estimatedDeliveryDate?string("dd/MM/yyyy"))!}</td>
                    <#if bom?has_content>
                    <#list bom as data>
                        <#if data.productId == workorderItem.productId>
                            <td><a href="<@ofbizUrl>/runBomSimulation?lookupFlag=Y&amp;productId=${workorderItem.productId}&amp;quantity=${workorderItem.quantity}&amp;bomType=MANUF_COMPONENT&amp;type=0&amp;facilityId=${data.facilityId}&amp;workOrderNumber=${workorderItem.workOrderId}</@ofbizUrl>" class="buttontext">${data.bomId}</a></td>
                        </#if>
                    </#list>
                    <#else>
                        <td><a href="<@ofbizUrl>/runBomSimulation?lookupFlag=Y&amp;productId=${workorderItem.productId}&amp;quantity=${workorderItem.quantity}&amp;bomType=MANUF_COMPONENT&amp;type=0&amp;workOrderNumber=${workorderItem.workOrderId}</@ofbizUrl>" class="buttontext">Create Bom</a></td>
                    </#if>
                </tr>
            </#if>
            </#list>
        </table>
    </div>
</div>


<div class="screenlet">
    <div class="screenlet-title-bar">
        
        <div class="h3">Work Order Requirement</div>
    </div>
    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table">
            <tr valign="bottom" class="header-row">
                <td width="15%">Requirement Id</td>
                  <td width="15%">Bom</td>
                  <td width="15%">Requirement Date</td>
                  <td width="15%">Created By</td>
            </tr>
            <#assign alt_row = false/>
            <#list requirement as workorderItem>
                <tr <#if alt_row>class="alternate-row" </#if>>
                    <td >
                        <div>
                        
                            <a href="<@ofbizUrl>EditRequirement?requirementId=${workorderItem.requirementId}</@ofbizUrl>" class="buttontext">${workorderItem.requirementId!}</a>
                      
                        </div>
                    </td>
                    <td align="center" valign="top" class="buttontext">${workorderItem.useCase!}</td>
                    <td align="center" valign="top">${workorderItem.requiredByDate!}</td>
                    <td align="center" valign="top">${workorderItem.createdByUserLogin!}</td>
                </tr>
            </#list>
        </table>
    </div>
</div>

<div class="screenlet">
    <div class="screenlet-title-bar">
        
        <div class="h3">List Of Production</div>
    </div>
    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table">
            <tr valign="bottom" class="header-row">
                <td width="15%">Production Id</td>
                  <td width="15%">Production Name</td>
                  <td width="15%">Created Date</td>
            </tr>
            <#assign alt_row = false/>
            <#list productions as production>
            <#assign partyName = (delegator.findOne("WorkEffort", {"workEffortId" : production.productionRunId}, true))!>
                <tr <#if alt_row>class="alternate-row" </#if>>
                    <td >
                        <div>
                        
                            <a href="<@ofbizUrl>ShowProductionRun?productionRunId=${production.productionRunId}</@ofbizUrl>" class="buttontext">${production.productionRunId!}</a>
                      
                        </div>
                    </td>
                    <td align="center" valign="top" class="buttontext">${partyName.workEffortName!}</td>
                    <td align="center" valign="top">${production.createdStamp?string("dd-MM-yyyy")!" "}</td>
                </tr>
            </#list>
        </table>
    </div>
</div>
