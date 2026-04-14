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
        <fo:table table-layout="fixed" width="80%"   space-after="0.1in">
            <fo:table-column column-width="3.75in"/>
            <fo:table-column column-width="3.83in"/>
            <fo:table-body>
                <fo:table-row>
                    <fo:table-cell >
                        <fo:block-container>
                            <fo:block font-weight="bold" font-size="8.3pt" space-after="0.1in">Bill to Address:</fo:block>
                            <#if workorder.partyId??>
                                <#assign quotePartyNameResult = dispatcher.runSync("getPartyNameForDate", Static["org.apache.ofbiz.base.util.UtilMisc"].toMap("partyId", workorder.partyId, "compareDate", workorder.issueDate, "userLogin", userLogin))/>
                                <fo:block font-size="8pt">${quotePartyNameResult.fullName?default("[${uiLabelMap.OrderPartyNameNotFound}]")}</fo:block>
                                <fo:block font-size="8pt">
                            <#if toPostalAddress??>
                                ${setContextField("postalAddress", toPostalAddress)}
                                ${screens.render("component://party/widget/partymgr/PartyScreens.xml#postalAddressPdfFormatter")}
                            </#if>
                                 
                            
                        </fo:block>
                            <#else>
                                <fo:block>[${uiLabelMap.OrderPartyNameNotFound}]</fo:block>
                            </#if>
                        </fo:block-container>
                    </fo:table-cell>
                    <fo:table-cell >
                        <fo:block-container>
                            <fo:block font-weight="bold" font-size="8.3pt" space-after="0.1in">Consignee:</fo:block>
                            <#if toConsignee??>
                                  <fo:block  >${toConsignee.toName}</fo:block>
                                <fo:block font-size="8pt">      
                             <#if toConsignee??>
                               
                                ${setContextField("postalAddress", toConsignee)}
                                ${screens.render("component://party/widget/partymgr/PartyScreens.xml#postalAddressPdfFormatter")}
                             <#else>
                                <fo:block font-size="8pt">Need to Config in Party</fo:block> 
                            </#if>
                            </fo:block>
                            <#else>
                                <fo:block font-size="8pt">[${uiLabelMap.OrderPartyNameNotFound}]</fo:block>
                            </#if>
                        </fo:block-container>
                    </fo:table-cell>
                    
                </fo:table-row>
                
            </fo:table-body>
        </fo:table>
</#escape>
