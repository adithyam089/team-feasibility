<#escape x as x?xml>
<!-- ================= HEADER ================= -->

<fo:table width="100%" table-layout="fixed" border="0.7pt solid black">
    <fo:table-column column-width="20%"/>
    <fo:table-column column-width="60%"/>
    <fo:table-column column-width="20%"/>

    <fo:table-body>
        <fo:table-row height="2.2cm">

            <!-- LOGO -->
            <fo:table-cell display-align="center" padding="6pt">
                <fo:block text-align="center">
                    <fo:external-graphic 
                        src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>"
                        content-width="2.5cm"
                        scaling="uniform"/>
                </fo:block>
            </fo:table-cell>

            <!-- TITLE -->
            <fo:table-cell display-align="center" border-left="0.7pt solid black">
                <fo:block text-align="center"
                          font-size="14pt"
                          font-weight="bold"
                          letter-spacing="0.5pt">
                    INTERNAL AUDIT NC SUMMARY
                </fo:block>
            </fo:table-cell>

            <!-- REC NO -->
            <fo:table-cell display-align="center" border-left="0.7pt solid black">
                <fo:block text-align="center" font-size="10pt">
                    REC NO
                </fo:block>
                <fo:block text-align="center" font-size="11pt" font-weight="bold">
                    ${parameters.iqaSumRecNo!""}
                </fo:block>
            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>
</fo:table>

<fo:block space-after="10pt"/>

<!-- ================= HEADER INFO ================= -->

<fo:table width="100%" table-layout="fixed" border="0.7pt solid black">
    <fo:table-column column-width="33.3%"/>
    <fo:table-column column-width="33.3%"/>
    <fo:table-column column-width="33.3%"/>

    <fo:table-body>
        <fo:table-row>
            <fo:table-cell padding="6pt">
                <fo:block font-size="10pt">
                    <fo:inline font-weight="bold">IQA NO :</fo:inline>
                    ${parameters.iqaNo!""}
                </fo:block>
            </fo:table-cell>

            <fo:table-cell padding="6pt" border-left="0.7pt solid black">
                <fo:block font-size="10pt">
                    <fo:inline font-weight="bold">DATE OF AUDIT :</fo:inline>
                    ${parameters.auditDate!""}
                </fo:block>
            </fo:table-cell>

            <fo:table-cell padding="6pt" border-left="0.7pt solid black">
                <fo:block font-size="10pt">
                    <fo:inline font-weight="bold">TOTAL NC :</fo:inline>
                    ${totalNC!0}
                </fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<fo:block space-after="12pt"/>

<!-- ================= MAIN TABLE ================= -->

<fo:table width="100%" table-layout="fixed" font-size="8.5pt" border="0.7pt solid black">

    <fo:table-column column-width="4%"/>
    <fo:table-column column-width="9%"/>
    <fo:table-column column-width="9%"/>
    <fo:table-column column-width="9%"/>
    <fo:table-column column-width="9%"/>
    <fo:table-column column-width="8%"/>
    <fo:table-column column-width="9%"/>
    <fo:table-column column-width="12%"/>
    <fo:table-column column-width="9%"/>
    <fo:table-column column-width="13%"/>
    <fo:table-column column-width="9%"/>

    <fo:table-header>
        <fo:table-row font-weight="bold">
            <#list [
                "S.No","NC Rec No","Date","Process","Dept","Clause",
                "NC Description","Root Cause","Corrective Action",
                "Responsibility / Date","Status"
            ] as head>
            <fo:table-cell border="0.7pt solid black" padding="4pt">
                <fo:block text-align="center">${head}</fo:block>
            </fo:table-cell>
            </#list>
        </fo:table-row>
    </fo:table-header>

    <fo:table-body>
        <#list summaryList as row>
        <fo:table-row>
            <fo:table-cell border="0.7pt solid black" padding="4pt"><fo:block>${row.slNo}</fo:block></fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt"><fo:block>${row.recNo!""}</fo:block></fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt"><fo:block>${row.recDate!""}</fo:block></fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt"><fo:block>${row.process!""}</fo:block></fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt"><fo:block>${row.department!""}</fo:block></fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt"><fo:block>${row.clause!""}</fo:block></fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt" wrap-option="wrap">
                <fo:block>${row.ncDesc!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt">
                <fo:block>${row.rootCause!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt">
                <fo:block>${row.correctiveAction!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt">
                <fo:block>${row.who!""}</fo:block>
                <fo:block font-size="8pt">${row.targetDate!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.7pt solid black" padding="4pt">
                <fo:block>${row.status!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>
        </#list>
    </fo:table-body>

</fo:table>

<!-- ================= SIGNATURE ================= -->
<fo:table width="100%" table-layout="fixed" border="0.7pt solid black">
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="50%"/>
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell padding="8pt" >
                <fo:block space-before="6pt"></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="8pt" >
                <fo:block font-weight="bold"></fo:block>
                
            </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell padding="8pt" >
                <fo:block space-before="6pt"></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="8pt" >
                <fo:block font-weight="bold"></fo:block>
                
            </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell padding="8pt" >
                <fo:block space-before="6pt"></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="8pt" >
                <fo:block font-weight="bold"></fo:block>
                
            </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell padding="8pt" >
                <fo:block space-before="6pt"></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="8pt" >
                <fo:block font-weight="bold"></fo:block>
                <fo:block space-before="6pt" text-align="right">MR SIGNATURE</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<!-- ================= FOOTER ================= -->

<fo:table width="100%" table-layout="fixed" border="0.7pt solid black">
    <fo:table-column column-width="33.3%"/>
    <fo:table-column column-width="33.3%"/>
    <fo:table-column column-width="33.3%"/>

    <fo:table-body>
        <fo:table-row>
            <fo:table-cell padding="8pt" border-right="0.7pt solid black">
                <fo:block font-weight="bold">Prepared By</fo:block>
                <fo:block space-before="6pt">${parameters.preparedBy!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="8pt" border-right="0.7pt solid black" text-align="center">
                <fo:block font-weight="bold">Reviewed By</fo:block>
                <fo:block space-before="6pt">${parameters.reviewedBy!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="8pt" text-align="right">
                <fo:block font-weight="bold">Approved By</fo:block>
                <fo:block space-before="6pt">${parameters.approvedBy!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>


</#escape>
