 
<#escape x as x?xml>

            <fo:table width="100%" table-layout="fixed" border="1pt solid black" space-after="10pt">
                <fo:table-column column-width="1.2in"/>
                <fo:table-column column-width="4.2in"/>
                <fo:table-column column-width="2.3in"/>

                <fo:table-body>
                    <fo:table-row height="42pt">

                        <!-- LOGO -->
                        <fo:table-cell padding="4pt" display-align="center" border="1pt solid black">
                            <fo:block text-align="left">
                                <fo:external-graphic 
                                    src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>"
                                    content-width="1in"
                                    scaling="uniform"/>
                            </fo:block>
                        </fo:table-cell>

                        <!-- TITLE -->
                        <fo:table-cell display-align="center" border="1pt solid black">
                            <fo:block text-align="center" font-size="14pt" font-weight="bold" letter-spacing="0.5pt">
                                INTERNAL AUDIT NC REPORT
                            </fo:block>
                        </fo:table-cell>

                        <!-- REC NO / DATE / SHIFT -->
                        <fo:table-cell border="1pt solid black"  text-align="center" >
                            <fo:table width="100%" table-layout="fixed" border="1pt solid black" space-after="10pt">
                                <fo:table-column column-width="50%"/>
                                <fo:table-column column-width="50%"/>
                                <fo:table-body>
                                    <fo:table-row >
                                        <fo:table-cell display-align="center" border="1pt solid black">
                                            <fo:block padding="4pt" >Rec No :</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell display-align="center" border="1pt solid black">
                                            <fo:block padding="4pt" >${ncReportHeader.recNo!""}</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell display-align="center" border="1pt solid black">
                                            <fo:block padding="4pt" >Date :</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell display-align="center" border="1pt solid black">
                                            <fo:block padding="4pt" ><#if ncReportHeader.recDate??>${ncReportHeader.recDate?string('yyyy-MM-dd')}<#else>-</#if></fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell display-align="center" border="1pt solid black">
                                            <fo:block padding="4pt" >Shift:</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell display-align="center" border="1pt solid black">
                                            <fo:block padding="4pt" >${ncReportHeader.shift!""}</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    </fo:table-body>
                                </fo:table>
                            
                        </fo:table-cell>

                    </fo:table-row>
                </fo:table-body>
            </fo:table>


            <fo:table width="100%" table-layout="fixed"  border="1pt solid black">
                <fo:table-column column-width="50%"/>
                <fo:table-column column-width="50%"/>

                <fo:table-body>

                    <fo:table-row>
                        <fo:table-cell padding="6pt" border-right="1pt solid black">
                            <fo:block >
                                <fo:inline font-weight="bold">Process / Department: </fo:inline>
                                <fo:inline>${ncReportHeader.process!""} / ${ncReportHeader.department!""}</fo:inline>
                            </fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="6pt">
                            <fo:block>
                                <fo:inline font-weight="bold">Clause No: </fo:inline>
                                <fo:inline>${ncReportHeader.clause!""}</fo:inline>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    
                    
                </fo:table-body>
            </fo:table>

            <!-- SIGNATURES -->
            <fo:table width="100%" table-layout="fixed" border="1pt solid black">
                <fo:table-column column-width="50%"/>
                <fo:table-column column-width="50%"/>

                <fo:table-body>
                <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black">
                            <fo:block>
                                <fo:inline font-weight="bold">Auditor: </fo:inline>
                                <fo:inline>${ncReportHeader.auditor!""}</fo:inline>
                            </fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="6pt" border="1pt solid black">
                            <fo:block>
                                <fo:inline font-weight="bold">Dept. Representative (Auditee): </fo:inline>
                                <fo:inline>${ncReportHeader.auditee!""}</fo:inline>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="6pt" >
                        <fo:block></fo:block>
                        </fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black">
                            <fo:block>
                                <fo:inline font-weight="bold">Criticality of NC: </fo:inline>
                                <fo:inline>${ncReportHeader.criticality!""}</fo:inline>
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                    <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black">
                            <fo:block font-weight="bold">Signature:</fo:block>
                            <fo:block min-height="24pt"></fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="6pt" border="1pt solid black">
                            <fo:block font-weight="bold">Signature:</fo:block>
                            <fo:block min-height="24pt"></fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </fo:table-body>
            </fo:table>

            <!-- ========================================================= -->
            <!--                  SECTION AND REQUIREMENT                  -->
            <!-- ========================================================= -->
            <fo:table width="100%" border="1pt solid black" table-layout="fixed" >
            <fo:table-body>
                    
                       <fo:table-row> <fo:table-cell padding="4pt" border="1pt solid black"> <fo:block font-weight="bold" padding="4pt"  >Section &amp; Requirement:</fo:block></fo:table-cell></fo:table-row>
                        <fo:table-row><fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.section!""}</fo:block></fo:table-cell></fo:table-row>
                        <fo:table-row><fo:table-cell padding="4pt" border="1pt solid black"><fo:block font-weight="bold" space-before="10pt">Audit findings &#45; Non-Conformance:</fo:block></fo:table-cell></fo:table-row>
                        <fo:table-row><fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.auditFinding!""}</fo:block></fo:table-cell></fo:table-row>
                   
                </fo:table-body>
            </fo:table>
            <!-- ========================================================= -->
            <!--              IMMEDIATE DISPOSITION OF NC                  -->
            <!-- ========================================================= -->

            <fo:table width="100%" border="1pt solid black" table-layout="fixed" >
                <fo:table-column column-width="40%"/>
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="20%"/>

                <fo:table-header>
                    <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Immediate Disposition of NC</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Who</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Target Date</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Completion Date</fo:block></fo:table-cell>
                    </fo:table-row>
                </fo:table-header>

                <fo:table-body>
                    <fo:table-row>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.immediateAction!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.immediateWho!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.immediateTargetDate!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.immediateCompletionDate!""}</fo:block></fo:table-cell>
                    </fo:table-row>
                </fo:table-body>

            </fo:table>

            <!-- ========================================================= -->
            <!--                       ROOT CAUSE – 5 WHY                  -->
            <!-- ========================================================= -->
            <#if whyAnalysis?? && whyAnalysis?size gt 0>
            <fo:table width="100%" border="1pt solid black" table-layout="fixed" >
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="80%"/>
                <fo:table-header>
                    <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black" text-align="center" number-columns-spanned="2"><fo:block font-weight="bold">ROOT CAUSE &#45; 5 WHY</fo:block></fo:table-cell>
                        
                    </fo:table-row>
                </fo:table-header>

                <fo:table-body>
                    <#list whyAnalysis as why>
                        <fo:table-row>
                            <fo:table-cell padding="4pt" border="1pt solid black" font-weight="bold"><fo:block>${why.whyLevel} WHY</fo:block></fo:table-cell>
                            <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${why.whyText!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                </fo:table-body>

            </fo:table>
            </#if>

            <!-- ========================================================= -->
            <!--                    CORRECTIVE ACTION                      -->
            <!-- ========================================================= -->

            <fo:block font-weight="bold" text-align="center" space-before="12pt">CORRECTIVE ACTION REPORT</fo:block>

            <fo:table width="100%" border="1pt solid black" table-layout="fixed">
                <fo:table-column column-width="40%"/>
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="20%"/>

               <fo:table-body>
                    <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Corrective Action</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Who</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Target Date</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Completion Date</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.correctiveAction!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.correctiveWho!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.correctiveTargetDate!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.correctiveCompletionDate!""}</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Preventive Action</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Who</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Target Date</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Completion Date</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.preventiveAction!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.preventiveWho!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.preventiveTargetDate!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.preventiveCompletionDate!""}</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Horizontal Deployment</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Who</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Target Date</fo:block></fo:table-cell>
                        <fo:table-cell padding="6pt" border="1pt solid black"><fo:block font-weight="bold">Completion Date</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.horizontal!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.horizontalWho!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.horizontalTargetDate!""}</fo:block></fo:table-cell>
                        <fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.horizontalCompletionDate!""}</fo:block></fo:table-cell>
                    </fo:table-row>
                </fo:table-body>
            </fo:table>

            <fo:block break-before="page"/>

            <!-- ========================================================= -->
            <!--                    VERIFICATION OF IMPLEMENTATION         -->
            <!-- ========================================================= -->
            <fo:table width="100%" border="1pt solid black" table-layout="fixed" >
            <fo:table-body>
                       <fo:table-row> <fo:table-cell padding="4pt" border="1pt solid black"> <fo:block font-weight="bold" padding="4pt"  >Verification of implementation &amp; effectiveness:</fo:block></fo:table-cell></fo:table-row>
                        <fo:table-row><fo:table-cell padding="4pt" border="1pt solid black"><fo:block>${ncReportHeader.verification!""}</fo:block></fo:table-cell></fo:table-row>
                         </fo:table-body>
            </fo:table>
            <fo:table width="100%" border="1pt solid black" table-layout="fixed" >
                <fo:table-column column-width="50%"/>
                <fo:table-column column-width="50%"/>

                <fo:table-body>
                        <fo:table-row >
                            <fo:table-cell padding="10pt"  font-weight="bold"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        </fo:table-row>
                        <fo:table-row >
                            <fo:table-cell padding="10pt"  font-weight="bold"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        </fo:table-row>
                        <fo:table-row >
                            <fo:table-cell padding="10pt"  font-weight="bold"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell padding="10pt" ><fo:block text-align="right">Auditor Signature</fo:block></fo:table-cell>
                        </fo:table-row>
                        
                </fo:table-body>

            </fo:table>
            <fo:table width="100%" border="1pt solid black" table-layout="fixed" >
                <fo:table-column column-width="50%"/>
                <fo:table-column column-width="50%"/>

                <fo:table-body>
                        <fo:table-row >
                            <fo:table-cell padding="10pt"  font-weight="bold" text-align="left"><fo:block>Reviewed And Closed:</fo:block></fo:table-cell>
                            <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        </fo:table-row>
                        <fo:table-row >
                            <fo:table-cell padding="10pt"  font-weight="bold"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell padding="10pt" ><fo:block></fo:block></fo:table-cell>
                        </fo:table-row>
                        <fo:table-row >
                            <fo:table-cell padding="10pt"  font-weight="bold"><fo:block></fo:block></fo:table-cell>
                            <fo:table-cell padding="10pt" ><fo:block text-align="right">Management Representative</fo:block></fo:table-cell>
                        </fo:table-row>
                        
                </fo:table-body>

            </fo:table>
           

            <!-- ========================================================= -->
            <!--              CRITERIA FOR CLASSIFICATION NC               -->
            <!-- ========================================================= -->

            <fo:table width="100%" border="1pt solid black" table-layout="fixed">
                <fo:table-column column-width="20%"/>
                <fo:table-column column-width="80%"/>

                <fo:table-body>
                    <fo:table-row>
                     <fo:table-cell padding="4pt" border="1pt solid black" number-columns-spanned="2">
                            <fo:block font-weight="bold" text-align="center">Criteria for Classification of Major &amp; Minor NC</fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                    <fo:table-row>
                        <fo:table-cell padding="4pt" border="1pt solid black">
                            <fo:block font-weight="bold">MAJOR &#45; NC</fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="4pt" border="1pt solid black">
                            <fo:block>1. Non-fulfillment of one or multiple requirements in a department of the management system standard.</fo:block>
                            <fo:block>2. A situation giving considerable doubt on the capability of the system to achieve desired results.</fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell padding="4pt" border="1pt solid black">
                            <fo:block font-weight="bold">MINOR &#45; NC</fo:block>
                        </fo:table-cell>

                        <fo:table-cell padding="4pt" border="1pt solid black">
                            <fo:block>1. Non-fulfillment of a single requirement in a department of the management system standard.</fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                </fo:table-body>
            </fo:table>
</#escape>        

