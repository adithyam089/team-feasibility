<#escape x as x?xml>
<#assign cr = changeRequestTitle!"">



    <!-- ============================= -->
    <!-- HEADER -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444">
        <fo:table-column column-width="5cm"/>
        <fo:table-column column-width="10cm"/>
        <fo:table-column column-width="5cm"/>

        <fo:table-body>
            <fo:table-row>

                <!-- LEFT -->
                <fo:table-cell padding="2pt" display-align="center">
                    <fo:block text-align="left" padding="4pt">
                        <fo:external-graphic 
                            src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                            content-width="0.8in" 
                            content-height="scale-to-fit" 
                            scaling="uniform"/>
                    </fo:block>
                </fo:table-cell>

                <!-- CENTER -->
                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block text-align="center" font-weight="bold" font-size="15pt">
                        CHANGE REQUEST
                    </fo:block>
                </fo:table-cell>

                <!-- RIGHT -->
                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">Doc No:</fo:inline>
                        ${(cr.docNo)!""}
                    </fo:block>
                    <fo:block>
                        <fo:inline font-weight="bold">Rev No:</fo:inline>
                        ${(cr.revNo)!""}
                    </fo:block>
                    <fo:block>
                        <fo:inline font-weight="bold">Rev Date:</fo:inline>
                        ${(cr.revDate)!""}
                    </fo:block>
                </fo:table-cell>

            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- ORIGINATOR / CHANGE REQUEST NO -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444" margin-top="10pt">
        <fo:table-column column-width="10cm"/>
        <fo:table-column column-width="10cm"/>

        <fo:table-body>
            <fo:table-row>

                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">ORIGINATOR: </fo:inline>
                        ${(cr.originator)!""}
                    </fo:block>
                </fo:table-cell>

                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">CHANGE REQUEST NO: </fo:inline>
                        ${(cr.changeRequestId)!""}
                    </fo:block>
                </fo:table-cell>

            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- DEPARTMENT / TYPE -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444" margin-top="10pt">
        <fo:table-column column-width="10cm"/>
        <fo:table-column column-width="10cm"/>

        <fo:table-body>
            <fo:table-row>

                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">DEPARTMENT: </fo:inline>
                        ${(cr.department)!""}
                    </fo:block>
                </fo:table-cell>

                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">TYPE OF CHANGE: </fo:inline>
                        ${(cr.changeType)!""}
                    </fo:block>
                </fo:table-cell>

            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- CHANGE DESCRIPTION -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444" margin-top="10pt">
        <fo:table-body>
            <fo:table-row>
                <fo:table-cell border="0.7pt solid #444" padding="12pt">
                    <fo:block font-weight="bold">CHANGE DESCRIPTION:</fo:block>
                    <fo:block margin-top="6pt">
                        ${(cr.changeDescription)!""}
                    </fo:block>
                </fo:table-cell>
            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- DOCUMENT AMENDMENT -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444" margin-top="10pt">
        <fo:table-body>
            <fo:table-row>
                <fo:table-cell border="0.7pt solid #444" text-align="center" padding="10pt">
                    <fo:block font-weight="bold">
                        RELEVANT DOCUMENTS AMENDMENT DETAILS
                    </fo:block>
                </fo:table-cell>
            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- FROM / TO REV -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444" margin-top="10pt">
        <fo:table-column column-width="10cm"/>
        <fo:table-column column-width="10cm"/>

        <fo:table-body>
            <fo:table-row>

                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">FROM (Rev-no): </fo:inline>
                        ${(cr.fromRevNo)!""}
                    </fo:block>
                </fo:table-cell>

                <fo:table-cell border="0.7pt solid #444" padding="10pt">
                    <fo:block>
                        <fo:inline font-weight="bold">TO (Rev-no): </fo:inline>
                        ${(cr.toRevNo)!""}
                    </fo:block>
                </fo:table-cell>

            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- DATE / SIGNATURE -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="1pt solid black" margin-top="10pt">
        <fo:table-column column-width="10cm"/>
        <fo:table-column column-width="10cm"/>

        <fo:table-body>
            <fo:table-row height="2cm">

                <fo:table-cell border="1pt solid black" padding="6pt">
                    <fo:block>
                        <fo:inline font-weight="bold">Date :</fo:inline>
                        ${(cr.originatorDate)!""}
                    </fo:block>
                </fo:table-cell>

                <fo:table-cell border="1pt solid black" padding="6pt">
                    <fo:block>
                        <fo:inline font-weight="bold">Signature Of Originator :</fo:inline>
                    </fo:block>
                </fo:table-cell>

            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- CHANGE REVIEW DETAILS -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="1pt solid black" margin-top="10pt">
        <fo:table-body>
            <fo:table-row height="3cm">
                <fo:table-cell border="1pt solid black" padding="6pt">
                    <fo:block font-weight="bold">CHANGE REVIEW DETAILS :</fo:block>
                    <fo:block>
                        ${(cr.mrRemarks)!""}
                    </fo:block>
                </fo:table-cell>
            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- APPROVED BY -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="0.7pt solid #444" margin-top="10pt">
        <fo:table-body>
            <fo:table-row>
                <fo:table-cell border="0.7pt solid #444" text-align="right" padding="10pt">
                    <fo:block font-weight="bold">APPROVED BY (MR)</fo:block>
                    <fo:block>
                        ${(cr.approvedByMr)!""}
                    </fo:block>
                </fo:table-cell>
            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- CHANGE INCORPORATED -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="1pt solid black" margin-top="10pt">
        <fo:table-column column-width="14cm"/>
        <fo:table-column column-width="6cm"/>

        <fo:table-body>
            <fo:table-row height="2cm">

                <fo:table-cell border="1pt solid black" padding="6pt">
                    <fo:block font-weight="bold">CHANGE INCORPORATED</fo:block>
                    <fo:block>
    <#if (cr.changeIncorporated?has_content) && (cr.changeIncorporated?upper_case == "YES")>
        <fo:inline border="0.7pt solid black" padding="2pt">X</fo:inline> YES
        <fo:inline padding-left="20pt"/>
        <fo:inline border="0.7pt solid black" padding="2pt">&#160;</fo:inline> NO
    <#else>
        <fo:inline border="0.7pt solid black" padding="2pt">&#160;</fo:inline> YES
        <fo:inline padding-left="20pt"/>
        <fo:inline border="0.7pt solid black" padding="2pt">X</fo:inline> NO
    </#if>                    
                    </fo:block>
                </fo:table-cell>

                <fo:table-cell border="1pt solid black" padding="6pt">
                    <fo:block>
                        <fo:inline font-weight="bold">REV NO :</fo:inline>
                        ${(cr.finalRevNo)!""}
                    </fo:block>
                    <fo:block>
                        <fo:inline font-weight="bold">REV DATE :</fo:inline>
                        ${(cr.finalRevDate)!""}
                    </fo:block>
                </fo:table-cell>

            </fo:table-row>
        </fo:table-body>
    </fo:table>

    <!-- ============================= -->
    <!-- MASTER COPY -->
    <!-- ============================= -->
    <fo:table width="100%" table-layout="fixed" border="1pt solid black" margin-top="10pt">
        <fo:table-body>
            <fo:table-row>
                <fo:table-cell border="1pt solid black" padding="8pt">
                    <fo:block>
                        <fo:inline font-weight="bold">MASTER COPY UPDATED BY :</fo:inline>
                    </fo:block>
                </fo:table-cell>
            </fo:table-row>
        </fo:table-body>
    </fo:table>


</#escape>
