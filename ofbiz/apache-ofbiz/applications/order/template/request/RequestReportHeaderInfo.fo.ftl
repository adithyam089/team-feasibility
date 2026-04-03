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
 <fo:block  font-weight="bold"  font-size="17pt" space-before="0.2in" text-align="center">REQUEST </fo:block>
        <#if category.description?has_content>
        <fo:block font-weight="bold"    font-size="12pt" space-before="0.1in" space-after="0.2in" text-align="center">${category.description!""}</fo:block>
        </#if>
<fo:list-block provisional-distance-between-starts="35mm" font-size="9pt" space-after="0.1in">
    <fo:list-item >
        <fo:list-item-label>
            <fo:block font-weight="bold"  padding="6.3pt" border-bottom="0pt">Request Number</fo:block>
        </fo:list-item-label>
        <fo:list-item-body start-indent="body-start()">
            <#--  <fo:block font-weight="bold" border="1pt solid black" padding="6.3pt">${(quoteType.get("description",locale))?default(quote.quoteTypeId!)}</fo:block>  -->
            <fo:block   padding="6.3pt" border-bottom="0pt">${custom.custRequestId}</fo:block>

        </fo:list-item-body>
    </fo:list-item>
    <fo:list-item>
        <fo:list-item-label>
            <fo:block  padding="6.3pt" font-weight="bold" border-bottom="0pt">Request Date</fo:block>
        </fo:list-item-label>
        <fo:list-item-body start-indent="body-start()">
            <fo:block  <#if custom.createdDate?has_content>padding="6.3pt" border-bottom="0pt"<#else>padding="6.3pt" padding-bottom="16.3pt" border-bottom="0pt"</#if>>${(custom.createdDate?string("dd/MM/yyyy"))!}</fo:block>
        </fo:list-item-body>
    </fo:list-item>
    
       <#if custom.custRequestCategoryId?has_content>
    <fo:list-item>
        <fo:list-item-label>
            <fo:block  padding="6.3pt" font-weight="bold" border-bottom="0pt">Reference No </fo:block>
        </fo:list-item-label>
        <fo:list-item-body start-indent="body-start()">
            <fo:block  <#if custom.referenceId?has_content>padding="6.3pt" border-bottom="0pt"<#else>padding="6.3pt" padding-bottom="16.3pt" border-bottom="0pt"</#if>>${(custom.referenceId)!}</fo:block>
        </fo:list-item-body>
    </fo:list-item>
    <fo:list-item>
        <fo:list-item-label>
            <fo:block font-weight="bold"  padding="6.3pt">Reference Date</fo:block>
        </fo:list-item-label>
        <fo:list-item-body start-indent="body-start()">
            <#--  <fo:block font-weight="bold" border="1pt solid black" padding="6.3pt">${(statusItem.get("description", locale))?default(quote.statusId!)}</fo:block>  -->
            <fo:block  <#if custom.referenceDate?has_content>padding="6.3pt" border-bottom="0pt"<#else>padding="6.3pt" padding-bottom="16.3pt" border-bottom="0pt"</#if>>${(custom.referenceDate)!}</fo:block>
        </fo:list-item-body>
    </fo:list-item>
    </#if>
</fo:list-block>
</#escape>
