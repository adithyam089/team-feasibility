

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

<fo:table table-layout="fixed" width="96%" border="1pt solid black"  padding="7pt">
    <fo:table-body>
        <fo:table-row height="30pt">
            <!-- First Column (Company Info) -->
            <fo:table-cell padding="4pt">
                <fo:block text-align="left">
                    <#if logoImageUrl?has_content>
                        <fo:external-graphic src="<@ofbizContentUrl>${logoImageUrl}</@ofbizContentUrl>" 
                            overflow="hidden" height="20px" content-height="scale-to-fit" content-width="2.00in"/>
                    </#if>
                </fo:block>

                <fo:block font-size="9pt">
                    <fo:block font-weight="bold" font-size="10pt">IEIPL</fo:block>
                    <fo:block font-weight="bold">107A, 5th Street,Sector 1 Sidco Industrial Estate,Ambattur</fo:block>
                    <fo:block font-weight="bold">chennai, IN-TN 600028</fo:block>
                  
                            <fo:block>GSTIN: 27AAACT2727Q1ZW</fo:block>
                       
                            <fo:block>${uiLabelMap.CommonTelephoneAbbr}: 
                                044 2625 2073
                            </fo:block>
                        
                            <fo:block>${uiLabelMap.CommonEmail}: : sales-comm@iyappanengg.com</fo:block>
                            <fo:block>${uiLabelMap.CommonWebsite}:  www.iyappanengg.com</fo:block>
                       
                     
        
     
                </fo:block>
            </fo:table-cell>

            <!-- Second Column (Order Details) -->

        </fo:table-row>
    </fo:table-body>
</fo:table>

</#escape>

                      