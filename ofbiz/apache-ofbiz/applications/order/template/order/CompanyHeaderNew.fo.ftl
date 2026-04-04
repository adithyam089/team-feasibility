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

<fo:table  table-layout="fixed" width="100%"  <#if invoicehas?has_content> border="0pt" <#else>border="0pt<#if delivery?has_content><#elseif payment?has_content>
            <#else>1pt solid grey</#if>" </#if>>
           <#if invoicehas?has_content>
           <fo:table-column column-width="0.7in"/>
            <fo:table-column column-width="2in"/>
            <fo:table-column column-width="5in"/>
           <#else>
            <fo:table-column column-width="0.7in"/>
            <fo:table-column column-width="6in"/>
            <fo:table-column column-width="<#if delivery?has_content>1in
            <#else>1in</#if>"/>
           </#if>
   <fo:table-body>
        <#if invoicehas?has_content>
            <fo:table-row height="60pt">
                <!-- Left Column (Company Logo) -->
            <fo:table-cell padding="4pt" display-align="center">
                <fo:block text-align="left">
                    <fo:external-graphic 
                        src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                        content-width="1in" 
                        content-height="scale-to-fit" 
                        scaling="uniform"/>
                </fo:block>
            </fo:table-cell >
            <fo:table-cell padding="4pt" display-align="center"  >
                    <fo:block text-align="right" visibility="hidden">
                        hi
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell padding="4pt"  font-family="NotoSans">
                    <fo:block text-align="right" font-weight="bold" font-family="Helvetica" line-height="14pt"  font-size="10pt" >
                        IYAPPAN ENGINEERING INDUSTRIES PRIVATE LIMITED
                    </fo:block>
                    <fo:block text-align="right" font-size="9pt" line-height="12pt" >
                        DEV. PLOT NO. 107/A, SIDCO INDUSTRIAL ESTATE, AMBATTUR
                    </fo:block>
                    <fo:block text-align="right" font-size="9pt" line-height="12pt">
                        CHENNAI, Tamil Nadu, 600 098
                    </fo:block>
                    <fo:block text-align="right" font-size="9pt" line-height="12pt" >
                        GSTIN : 33AAACI0926J1ZV. Phone : +91-44-26252073 / 26252173.
                    </fo:block>
                    <fo:block text-align="right" font-size="9pt" line-height="12pt">
                        Email : sales-comm@iyappanengg.com 
                    </fo:block>
            </fo:table-cell>
        </fo:table-row>
        <#else>
            <fo:table-row height="60pt">
                
                <!-- Left Column (Company Logo) -->
                <fo:table-cell padding="4pt" display-align="center">
                    <fo:block text-align="left">
                        <fo:external-graphic 
                            src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                            content-width="<#if delivery?has_content>0.8in
                <#else>0.6in</#if>" 
                            content-height="scale-to-fit" 
                            scaling="uniform"/>
                    </fo:block>
                </fo:table-cell>
                <#if delivery?has_content>
                    <fo:table-cell padding="4pt" display-align="center">
                        <fo:block text-align="center" font-weight="bold"  font-size="12pt" >
                            
                        </fo:block>
                    </fo:table-cell>
                <#elseif payment?has_content>
                    <fo:table-cell padding="4pt" display-align="center">
                        <fo:block text-align="center" font-weight="bold"  font-size="12pt" >
                            IYAPPAN ENGINEERING INDUSTRIES PRIVATE LIMITED
                        </fo:block>
                    </fo:table-cell>
                <#else>
                    <fo:table-cell padding="4pt" display-align="center" font-family="NotoSans">
                        <fo:block text-align="center" font-weight="bold" font-family="Helvetica" line-height="13pt"  font-size="13pt" >
                            IYAPPAN ENGINEERING INDUSTRIES PRIVATE LIMITED
                        </fo:block>
                        <fo:block text-align="center" font-size="9pt" line-height="13pt" >
                            DEV. PLOT NO. 107/A, SIDCO INDUSTRIAL ESTATE, AMBATTUR, CHENNAI, Tamil Nadu - 600 098
                        </fo:block>
                        <fo:block text-align="center" font-size="9pt" line-height="13pt" >
                            GSTIN : 33AAACI0926J1ZV. Phone : +91-44-26252073 / 26252173.
                        </fo:block>
                        <fo:block text-align="center" font-size="9pt" line-height="13pt">
                            Email : sales-comm@iyappanengg.com 
                        </fo:block>
                        <fo:block text-align="center" font-size="9pt" line-height="13pt">
                            Url : www.iyappanengg.com 
                        </fo:block>
                </fo:table-cell>
                </#if>
                
                
                <!-- Right Column (ISO Certification Logo) -->
                <fo:table-cell padding="4pt" display-align="center"  >
                    <fo:block text-align="right">
                        <fo:external-graphic 
                            src="<@ofbizContentUrl>/helveticus/images/isoCertification.png</@ofbizContentUrl>" 
                            content-width="<#if delivery?has_content>1in
                <#else>0.9in</#if>" 
                            content-height="scale-to-fit" 
                            scaling="uniform"/>
                    </fo:block>
                </fo:table-cell>
                
            </fo:table-row>
        </#if>
    </fo:table-body>
</fo:table>

</#escape>