<#escape x as x?xml>
<fo:block font-family="Arial" font-size="10pt" line-height="14pt">

<!-- ================= HEADER TABLE WITH LOGO ================= -->
<fo:table table-layout="fixed" width="100%" border="1pt solid black">
    <fo:table-column column-width="1.1in"/>
            <fo:table-column column-width="4.5in"/>
            <fo:table-column column-width="2in"/>

    <fo:table-body>
        <fo:table-row height="45pt">
            <!-- Logo -->
            <fo:table-cell padding="6pt" display-align="center">
                <fo:block>
                    <fo:external-graphic 
                        src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                        content-width="1.0in"
                        scaling="uniform"/>
                </fo:block>
            </fo:table-cell>

            <!-- Title -->
            <fo:table-cell border="1pt solid black" display-align="center">
                <fo:block text-align="center" 
                          font-size="15pt" 
                          font-weight="bold"
                          padding-top="6pt"
                          padding-bottom="6pt">
                    INTERNAL AUDIT OBSERVATION REPORT
                </fo:block>
            </fo:table-cell>

            <!-- REC NO -->
            <fo:table-cell border="1pt solid black" display-align="center">
                <fo:block text-align="center" font-size="11pt" padding="6pt">
                    REC NO : ${auditHeader.docId!""}
                </fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>


<!-- Spacing -->
<fo:block space-after="10pt"/>


<!-- =============== AUDIT INFORMATION SECTION =============== -->
<fo:table table-layout="fixed" width="100%" border="1pt solid black">
    <fo:table-column column-width="45%"/>
    <fo:table-column column-width="55%"/>

    <fo:table-body>

        <!-- AUDIT NO / PROCESS -->
        <fo:table-row height="20pt">
            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">Audit No/Date</fo:inline> : ${auditHeader.auditNo!""} / ${(auditHeader.docDate?string("dd-MM-yyyy"))!""}
                </fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">Process / Department </fo:inline>: ${auditHeader.process!""} / ${auditHeader.department!""}
                </fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- AUDITOR / AUDITEE -->
        <fo:table-row height="20pt">
            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-size="11pt"><fo:inline font-weight="bold">Auditor Name </fo:inline> : ${auditHeader.auditorName!""}</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-size="11pt"><fo:inline font-weight="bold">Auditee Name</fo:inline> : ${auditHeader.auditeeName!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

    </fo:table-body>
</fo:table>

<fo:block space-after="12pt"/>



<!-- ================= OBSERVATION TABLE ================= -->
<fo:table table-layout="fixed" width="100%" border="1pt solid black">
    <fo:table-column column-width="7%"/>
    <fo:table-column column-width="20%"/>
    <fo:table-column column-width="53%"/>
    <fo:table-column column-width="20%"/>

    <fo:table-body>

        <!-- Headers -->
        <fo:table-row height="22pt">
            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">SL. NO.</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">Clause Ref.</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">Observations</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">Category</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Dynamic Rows -->
        <#if auditRows?has_content>
            <#list auditRows as row>
                <fo:table-row height="28pt">
                    <fo:table-cell border="1pt solid black" padding="6pt">
                        <fo:block text-align="center">${row_index + 1}</fo:block>
                    </fo:table-cell>

                    <fo:table-cell border="1pt solid black" padding="6pt">
                        <fo:block>${row.clause!""}</fo:block>
                    </fo:table-cell>

                    <fo:table-cell border="1pt solid black" padding="6pt">
                        <fo:block>${row.observation!""}</fo:block>
                    </fo:table-cell>

                    <fo:table-cell border="1pt solid black" padding="6pt" text-align="center">
                        <fo:block>${row.category!""}</fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </#list>
        </#if>

    </fo:table-body>
</fo:table>


<!-- ================= NOTE ================= -->
<fo:block space-before="10pt" text-align="center" font-size="10pt" >
    Note: Conformance &#45; O+, Opportunity for Improvement &#45; OI, Non-conformance &#45; NC
</fo:block>

<fo:block space-after="14pt"/>


<!-- =============== SIGNATURE TABLE =============== -->
<fo:table table-layout="fixed" width="100%" border="1pt solid black">
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="50%"/>

    <fo:table-body>

        <fo:table-row height="30pt">
            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block>Auditee Sign</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block>Auditor Sign</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<fo:table table-layout="fixed" width="100%" border="1pt solid black">
    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="34%"/>

    <fo:table-body>

        <fo:table-row height="28pt">
            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block><fo:inline font-weight="bold">Prepared By: </fo:inline> ${auditHeader.preparedBy!""}</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block><fo:inline font-weight="bold">Reviewed By: </fo:inline> ${auditHeader.reviewBy!""}</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block><fo:inline font-weight="bold">Approved By:  </fo:inline>${auditHeader.approveBy!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

    </fo:table-body>
</fo:table>

</fo:block>
</#escape>
