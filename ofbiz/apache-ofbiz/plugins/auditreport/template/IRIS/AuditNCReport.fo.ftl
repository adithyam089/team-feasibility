        <fo:block text-align="center" font-size="14pt" font-weight="bold" space-after="10pt">
            INTERNAL AUDIT NC REPORT
        </fo:block>

        <fo:table table-layout="fixed" width="100%" border="1pt solid black">
            <fo:table-column column-width="60%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>

            <fo:table-body>
                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block>Process / Department : ${process!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>REC NO</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${recNo!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block>Non Conformity observed in (Clause No): ${clause!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>Date</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${recDate!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>

                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block></fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>*Shift</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${shift!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </fo:table-body>
        </fo:table>


        <!-- AUDITOR / AUDITEE -->
        <fo:block space-before="10pt" font-weight="bold">Auditor :</fo:block>
        <fo:block>${auditor!}</fo:block>

        <fo:block space-before="8pt" font-weight="bold">Dept. Representative (Auditee) :</fo:block>
        <fo:block>${auditee!}</fo:block>

        <fo:block space-before="8pt" font-weight="bold">Criticality of NC : 
            <fo:inline>${criticality!}</fo:inline>
        </fo:block>

        <fo:block space-before="8pt" font-weight="bold">Section & Requirement :</fo:block>
        <fo:block border="1pt solid black" padding="6pt" min-height="3cm">
            ${sectionRequirement!}
        </fo:block>

        <fo:block space-before="8pt" font-weight="bold">Audit findings – Non-Conformance :</fo:block>
        <fo:block border="1pt solid black" padding="6pt" min-height="3cm">
            ${auditFinding!}
        </fo:block>


        <!-- IMMEDIATE DISPOSITION -->
        <fo:block space-before="12pt" font-weight="bold">Immediate disposition of Non-Conformity</fo:block>

        <fo:table table-layout="fixed" width="100%" border="1pt solid black">
            <fo:table-column column-width="40%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>

            <fo:table-body>
                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block>${immediateAction!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${immediateWho!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${immediateTargetDate!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${immediateCompletionDate!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </fo:table-body>
        </fo:table>


        <!-- ROOT CAUSE – 5 WHY -->
        <fo:block space-before="12pt" font-weight="bold">ROOT CAUSE – 5 WHY</fo:block>

<#list whyAnalysis as why>
    <fo:block space-before="6pt">
        <fo:inline font-weight="bold">${why.whyLevel} WHY - </fo:inline>
        <fo:inline>${why.whyText}</fo:inline>
    </fo:block>
</#list>


        <!-- CORRECTIVE ACTION -->
        <fo:block space-before="12pt" font-weight="bold">CORRECTIVE ACTION REPORT</fo:block>

        <fo:table table-layout="fixed" width="100%" border="1pt solid black">
            <fo:table-column column-width="40%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>
            <fo:table-column column-width="20%"/>

            <fo:table-body>

                <!-- Corrective -->
                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block>${correctiveAction!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${correctiveWho!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${correctiveTargetDate!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${correctiveCompletionDate!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>

                <!-- Preventive -->
                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block>${preventiveAction!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${preventiveWho!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${preventiveTargetDate!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${preventiveCompletionDate!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>

                <!-- Horizontal -->
                <fo:table-row>
                    <fo:table-cell padding="4pt">
                        <fo:block>${horizontal!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${horizontalWho!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${horizontalTargetDate!}</fo:block>
                    </fo:table-cell>
                    <fo:table-cell padding="4pt">
                        <fo:block>${horizontalCompletionDate!}</fo:block>
                    </fo:table-cell>
                </fo:table-row>

            </fo:table-body>
        </fo:table>


        <!-- VERIFICATION -->
        <fo:block space-before="12pt" font-weight="bold">Verification of implementation & effectiveness :</fo:block>
        <fo:block border="1pt solid black" padding="6pt" min-height="2cm">
            ${verification!}
        </fo:block>