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

<#if "Y" == requestParameters.lookupFlag?default("N")>
    <#if selectedFeatures?has_content>
<div class="screenlet">
  <div class="screenlet-title-bar">
    <ul>
      <li class="h3">${uiLabelMap.ManufacturingSelectedFeatures}</li>
    </ul>
    <br class="clear"/>
  </div>
  <div class="screenlet-body">
      <#list selectedFeatures as selectedFeature>
         <p>${selectedFeature.productFeatureTypeId} = ${selectedFeature.description!} [${selectedFeature.productFeatureId}]</p>
       </#list>
<#else>
<div class="screenlet">
  <div class="screenlet-title-bar">
    <ul>
      <li class="h3">${uiLabelMap.ManufacturingBomSimulation}</li>
    </ul>
    <br class="clear"/>
  </div>
  <div class="screenlet-body">
</#if>
      <table class="basic-table" cellspacing="0">
        <tr class="header-row">
          <td width="10%">${uiLabelMap.ManufacturingProductLevel}</td>
          <td width="20%">${uiLabelMap.ProductProductId}</td>
          <td width="10%">${uiLabelMap.ManufacturingProductVirtual}</td>
          <td width="40%">${uiLabelMap.ProductProductName}</td>
          <td width="10%" align="right">${uiLabelMap.CommonQuantity}</td>
          <td width="10%" align="right">&nbsp;</td>
        </tr>
        <#if tree?has_content>
          <#assign alt_row = false>
          <#list tree as node>
            <tr valign="middle"<#if alt_row> class="alternate-row"</#if>>
              <td>
              <table cellspacing="1">
              <tr>
              <td>${node.depth}</td>
              <#list 0..(node.depth) as level>
              <td bgcolor="red">&nbsp;&nbsp;</td>
              </#list>
              </tr>
              </table>
              </td>
              <td>
              <table cellspacing="1">
              <tr>
              <#list 0..(node.depth) as level>
              <td>&nbsp;&nbsp;</td>
              </#list>
              <td>
                ${node.product.productId}
              </td>
              </tr>
              </table>
              </td>
              <td>
                <#if "Y" == node.product.isVirtual?default("N")>
                    ${node.product.isVirtual}
                </#if>
                ${(node.ruleApplied.ruleId)!}
              </td>
              <td>${node.product.internalName?default("&nbsp;")}</td>
              <td align="right">${node.quantity}</td>
              <td align="right"><a href="<@ofbizUrl>EditProductBom?productId=${(node.product.productId)!}&amp;productAssocTypeId=${(node.bomTypeId)!}</@ofbizUrl>" class="buttontext">${uiLabelMap.CommonEdit}</a></td>
            </tr>
            <#-- toggle the row color -->
            <#assign alt_row = !alt_row>
          </#list>
        <#else>
            <tr>
              <td colspan="6">${uiLabelMap.CommonNoElementFound}.</td>
            </tr>
        </#if>
      </table>
      <br />
      <form method="post"
      action="<@ofbizUrl>createStockRequestBulk?lookupFlag=Y&productId=${productId}&quantity=${quantity}&bomType=${bomType}&type=${type}</@ofbizUrl>"
      id="stockRequestForm">
<table class="basic-table" cellspacing="0">
  <tr class="header-row">
    <td width="10%">${uiLabelMap.ProductProductId}</td>
    <td width="10%">Part Name</td>
    <td width="25%">${uiLabelMap.ProductProductName}</td>
    <td width="8%" align="right">${uiLabelMap.CommonQuantity}</td>
    <td width="10%" align="right">Available Stock</td>
    <td width="10%" align="right">Required Stock</td>
    <td width="6%" align="right">${uiLabelMap.ProductWeight}</td>
    <td width="6%" align="right">${uiLabelMap.FormFieldTitle_cost}</td>
    <td width="10%" align="right">${uiLabelMap.CommonTotalCost}</td>
    <td width="15%" align="center">Requirement (If Stock = 0)</td>
  </tr>

  <#if productsData?has_content>
    <#assign alt_row = false>
    <#list productsData as productData>
      <#assign node = productData.node>

      <tr valign="middle"<#if alt_row> class="alternate-row"</#if>>
        <td>
          <a href="<@ofbizUrl controlPath="/catalog/control">EditProduct?productId=${node.product.productId}</@ofbizUrl>" 
             class="buttontext">${node.product.productId}</a>
        </td>

        <td>${node.product.internalName?default("&nbsp;")}</td>
        <td>${node.product.productName?default("&nbsp;")}</td>
        <td align="right">${node.quantity}</td>

        <!-- Available Stock -->
        <td align="right"
          <#if productData.qoh?has_content>
            style="color:<#if (node.quantity < productData.qoh)>green<#else>red</#if>;
                   font-weight:bold;font-size:1.4rem;"
          </#if>>
          <#if productData.qoh?has_content && (productData.qoh > 0)>
            ${productData.qoh!}
          <#else>
            0
          </#if>
        </td>

        <td align="right">${(node.quantity?default(0)) - (productData.qoh?default(0))}</td>
        <td align="right">${node.product.productWeight!}</td>

        <#if productData.unitCost?? && (productData.unitCost > 0)>
          <td align="right">${productData.unitCost!}</td>
        <#else>
          <td align="right">
            <a href="<@ofbizUrl controlPath="/catalog/control">EditProductCosts?productId=${node.product.productId}</@ofbizUrl>" 
               class="buttontext">NA</a>
          </td>
        </#if>

        <td align="right">${productData.totalCost!}</td>

        <!-- Request Column -->
        <td align="center">
        <#if productData.qoh?has_content>
          <#-- Show checkbox + qty only when stock is zero -->
          <#if (node.quantity > productData.qoh)>
            <input type="checkbox"
                   id="cb_${node.product.productId}"
                   name="productIds"
                   value="${node.product.productId}"
                   onclick="toggleQty('${node.product.productId}')" />

            <input type="text"
                   name="requiredQty_${node.product.productId}"
                   id="qty_${node.product.productId}"
                   size="4"
                   placeholder="Qty"
                   style="display:none;margin-left:5px;" />
          </#if>
          </#if>
        </td>
      </tr>

      <#assign alt_row = !alt_row>
    </#list>
  <#else>
    <tr>
      <td colspan="9">${uiLabelMap.CommonNoElementFound}.</td>
    </tr>
  </#if>
</table>

<br/>

<div align="right">
  <input type="submit" class="submitButton" value="Send Stock Request"/>
  <input type="hidden" name="bomId" value="${bomId!""}"/>
</div>
<input type="hidden" name="requestData" id="requestData"/>
</form>
  </div>
</div>
</#if>


<script>
function toggleQty(productId) {
  var cb = document.getElementById("cb_" + productId);
  var qty = document.getElementById("qty_" + productId);

  if (cb.checked) {
    qty.style.display = "";
  } else {
    qty.style.display = "none";
    qty.value = "";
  }
}
document.getElementById("stockRequestForm").onsubmit = function () {

  var checkboxes = document.getElementsByName("productIds");
  var dataList = [];

  for (var i = 0; i < checkboxes.length; i++) {
    if (checkboxes[i].checked) {

      var productId = checkboxes[i].value;
      var qtyInput = document.getElementById("qty_" + productId);
      var qty = qtyInput.value;

      if (!qty || qty <= 0) {
        alert("Please enter quantity for product " + productId);
        return false;
      }

      dataList.push(productId + ":" + qty);
    }
  }

  if (dataList.length === 0) {
    alert("Please select at least one product");
    return false;
  }


  document.getElementById("requestData").value = dataList.join(",");
  
  return true; 
};
</script>


