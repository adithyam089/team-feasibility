<!--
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

 <style>
        table { width: 100%;height:100%; border-collapse: collapse; }
        th, td { border: 1px solid black; padding: 5px; text-align: left; }
        .screenlet{
            overflow:hidden !important;
            height:100% !important;
        }
        th { background-color: #f2f2f2; text-align:center; height:3rem; }
        .bolder{
            font-weight:bold;

        }
        .printButton{
            margin-top:2rem;
            height:2rem;
            width:10rem;
            padding:1rem;
            border-radius:16px;
            margin-bottom:2rem;
        }
        .app-container {
            border-radius:10px;
            background-color:white;
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }
        .header{
            text-align:center;
            font-size:2rem;
            font-weight:bold;
            margin-bottom:2rem;
        }
        .tree {
  font-family: 'Poppins', sans-serif;
  font-size: 13px;
  color: #333;
  margin: 20px;
}

.tree ul {
  position: relative;
  padding-left: 25px;
  list-style: none;
  margin: 0;
}

.tree li {
  position: relative;
  padding: 8px 0 0 20px;
}

.tree li::before {
  content: "";
  position: absolute;
  left: 0;
  top: 0;
  width: 15px;
  height: 100%;
  border-left: 2px solid #444;
}

.tree li::after {
  content: "";
  position: absolute;
  left: 0;
  top: 15px;
  width: 15px;
  border-top: 2px solid #444;
}

.tree li:last-child::before {
  height: 15px; /* stop vertical line for last child */
}

.tree button {
  background: #007bff;
  color: #fff;
  border: none;
  border-radius: 8px;
  padding: 3px 10px;
  font-size: 13px;
  cursor: pointer;
  transition: background 0.2s ease;
}
.tree button:hover {
  background: #0056b3;
}

.tree a {
  text-decoration: none;
}
    </style>

<div class="app-container">
    <div class="header">Production Job Card</div>
<div style="margin:1rem;">
<a href="ShowProductionRun?productionRunId=${productionRunData.productionRunId}" ><button >Open Production</button></a>
</div>
    <table id="mytable">
 <table class="mytable">    

<#assign i=1/>
        
        <tr>
            <td class="bolder">Part ID:</td>
            <td colspan="3">${productionRunData.productId} </td>
            <td class="bolder">WO No:</td>
             <#if productionRunData.workOrderId?has_content>
                <td >${productionRunData.workOrderId}</td>
            <#else>
                <td ></td>
            </#if>
            <td class="bolder">Date:</td>
            <#if workOrderDate?has_content>
                <td >${workOrderDate?string("yyyy-MM-dd")}</td>
            <#else>
                <td ></td>
            </#if>
        </tr>
        <tr>
            <td class="bolder">Part Name:</td>
            <td colspan="3">${product.internalName}</td>
            <td class="bolder">Part Description:</td>
            <#if product.description?has_content>
                <td >${product.description}</td>
            <#else>
                <td ></td>
            </#if>
            <td class="bolder">Drawing No:</td>
            <td >${product.productName!""}</td>
        </tr>
        <tr>
            <td class="bolder">Production Run / Batch Quantity to be Produced:</td>
            <td colspan="3">${quantity}</td>
            <td class="bolder">Production Run Description:</td>
            <#if productionRunData.description? has_content>
            <td>${productionRunData.description}</td>
            <#else>
            <td ></td>
            </#if>
            <td class="bolder">Production Run No:</td>
            <td >${productionRunData.productionRunId}</td>
        </tr>
        <tr>
            <td class="bolder">Expected Completion/Delivery Date:</td>
            <td colspan="3">${productionRunData.estimatedCompletionDate}</td>
            <td class="bolder">Product Type:</td>
            <#--  <#if product.productType?has_content>
                <td colspan="3">${product.productType}</td>
            <#else>  -->
                <td colspan="3"></td>
            <#--  </#if>  -->
        </tr>

    </table>
    <h1></h1>
    <table class="mytable">
        <tr>
            <th colspan="5">RAW MATERIAL</th>
        </tr>
        <tr>
            <th>Sl No</th>
            <th>Part No</th>
            <th>Part Name</th>
            <th>Description</th>
            <th>Qty</th>
        </tr>
        <#list productionRunComponents as component>
            <#assign product = delegator.findOne("Product", {"productId": component.productId}, false)>
            <tr>
                <td>${i}</td>
                <td>${component.productId}</td>
                <td>${product.internalName}</td>
                <td>${product.partDescription!""}</td>
                <td>${component.estimatedQuantity}</td>
            </tr>
          <#assign i++/> 
        </#list>
    </table>
    <h1></h1>
    <table class="mytable">
        <tr>
            <th colspan="10">ROUTING TASKS</th>
        </tr>
        <tr>
            <th>Seq No</th>
            <th>OPERATIONS</th>
            <th>MACHINE</th>
            <th>OPERATOR</th>
            <th>QTY</th>
            <th>ACCEPT </th>
            <th>REJECT </th>
            <th>REWORK</th>
            <th>QC INSPECTOR</th>
            <th>QC REMARKS</th>
        </tr>
        <#list productionRunRoutingTasks as taskDetail>
            <tr>
                <td>${taskDetail.priority}
                    <ol>
                        <li><span style="font-weight:bold">Start :</span> ${taskDetail.actualStartDate!""}</li>
                        <li><span  style="font-weight:bold">End :</span> ${taskDetail.actualCompletionDate!""}</li>
                    </ol>
                </td>
                <td>${taskDetail.workEffortName}</td>
                <#if taskDetail.fixedAssetId? has_content>
                    <td>${taskDetail.fixedAssetId}</td>
                <#else>
                    <td ></td>
                </#if>
                
                <#if taskDetail.worker? has_content>
                    <td>${taskDetail.worker}</td>
                <#else>
                    <td ></td>
                </#if>
                <td>${taskDetail.quantityToProduce}</td>
                <td>${taskDetail.quantityProduced!0}</td>
                <td>${taskDetail.quantityRejected!0}</td>
                <td>${taskDetail.rework!0}</td>
                <td><div style="font-weight:bold;text-align:center;">${taskDetail.inspection!""}</div>
                    <ol>
                        <li><span style="font-weight:bold">Start :</span> ${taskDetail.actualQualityStartDate!""}</li>
                        <li><span  style="font-weight:bold">End :</span> ${taskDetail.actualQualityCompletionDate!""}</li>
                    </ol></td>
                <td>${taskDetail.infoUrl!""}</td>
            </tr>
        </#list>
    </table>
    <h1></h1>
    <#--  <table class="mytable">
        <tr>
            <th colspan="9" sty>EXTERNAL SERVICES</th>
        </tr>
        <tr>
            <th>Sl No</th>
            <th>VENDOR</th>
            <th>OPERATION</th>
            <th>MACHINE</th>
            <th>DATE</th>
            <th>TIME (FROM)</th>
            <th>TIME (TO)</th>
            <th>Total Time</th>
            <th>PRICE (PER PIECE)</th>
        </tr>
       <tr>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
        </tr>
        <tr>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
        </tr>
        <tr>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
            <td><input type="text" style="width: 9rem;border:none;"></td>
        </tr>
       
    </table>  -->
    <h1></h1>
    <table class="mytable">
        <tr>
            <th colspan="4" >FINAL DETAILS</th>
        </tr>
        <tr>
            <td colspan="1" class="bolder">Date of Completion:</td>
            <#if completionProduction?has_content>
                <td colspan="1">${completionProduction}</td>
            <#else>
                <td colspan="1" style="visibility: hidden;">23-11</td>
            </#if>
            <td rowspan="6" colspan="1" class="bolder">REMARKS/SPECIAL INSTRUCTIONS:</td>
            <td rowspan="6" colspan="1"><textarea style="height:7rem;border:none;"></textarea></td>
        </tr>
        <tr>
            <td class="bolder">Date of Final Inspection:</td>
            <td></td>
        </tr>
        <tr>
            <td class="bolder">Quantity Produced</td>
            <td>${productionRunData.quantityProduced!}</td>
        </tr>
        <tr>
            <td class="bolder">Quantity Rejected</td>
            <td>${productionRunData.quantityRejected!}</td>
        </tr>
        <tr>
            <td class="bolder">ReWork</td>
            <td>${productionRunData.rework!}</td>
        </tr>
        <tr>
            <td class="bolder"> Inventory No and Date:</td>
            <#list inventoryItems as inventoryItem>
                <td>${inventoryItem.inventoryItemId} - ${invDate}</td>
            </#list>
        </tr>
    </table>
    <table class="mytable">
         <tr>
            <td><input type="text" style="width:25rem;height:3rem;border:none;"></td>
            <td><input type="text" style="width:25rem;height:3rem;border:none;"></td>
            <td><input type="text" style="width:25rem;height:3rem;border:none;""></td>
            <td><input type="text" style="width:25rem;height:3rem;border:none;"></td>
        </tr>
        <tr>
            <th>PREPARED BY</th>
            <th>REVIEWED AND APPROVED BY</th>
            <th>QC MANAGER</th>
            <th>PRODUCTION MANAGER</th>
        </tr>
    </table>
</table>
<div class="printButton">
    <a href="Report.pdf?workEffort=${productionRunData.productionRunId}" ><button >Print Pdf</button></a>
</div>
<#--  <div style="margin-top:5rem;">
   <#macro renderTree node depth=0>
    <div style="margin-left:${depth * 20}px; margin-top:5px;">
        <b>${node.workEffortId}</b> - ${node.description!""}

  
        <a href="productionCard?workEffort=${node.workEffortId}">
            <button style="background:${node.color!'#007bff'}; color:${node.textcolor!'#fff'}; border:none; border-radius:5px; padding:4px 8px; margin-left:10px; cursor:pointer;">
                Open - ${node.workEffortId}
            </button>
        </a>
    </div>

    <#if node.children?? && (node.children?size > 0)>
        <#list node.children as child>
            <@renderTree node=child depth=(depth + 1) />
        </#list>
    </#if>
</#macro>  -->

<#--  <div class="screenlet">
    <div class="screenlet-title-bar">
        <h3>Associate Production</h3>
    </div>
    <div class="screenlet-body">
        <#if productionRunTree??>
            <@renderTree node=productionRunTree />
        <#else>
            <p>No hierarchy found for this production run.</p>
        </#if>
    </div>
</div>
</div>
</div>  -->
<div class="tree">
   <h1 style="margin-top:6rem;">Associate Production</h1>
    <ul>
    <#macro renderTree node>
        <li>
            <b>${node.workEffortId}</b> - ${node.description!""}
            <a href="productionCard?workEffort=${node.workEffortId}">
                <button style="background:${node.color}; color:${node.textcolor}">Open - ${node.workEffortId} Status - ${node.status}</button>
            </a>
            <#if node.children?has_content>
                <ul>
                    <#list node.children as child>
                        <@renderTree node=child />
                    </#list>
                </ul>
            </#if>
        </li>
    </#macro>

    <#list productionTree as rootNode>
        <@renderTree node=rootNode />
    </#list>
    </ul>
</div>


