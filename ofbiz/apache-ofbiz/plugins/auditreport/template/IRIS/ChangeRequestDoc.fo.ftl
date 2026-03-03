<#escape x as x?xml>
<#assign cr = changeRequestTitle!"">



 <!-- ============================= -->
<!-- PROFESSIONAL HEADER -->
<!-- ============================= -->

<fo:table width="100%" table-layout="fixed" border="0.8pt solid #000">

    <!-- Balanced Columns -->
    <fo:table-column column-width="4.2cm"/>
    <fo:table-column column-width="10.6cm"/>
    <fo:table-column column-width="4.2cm"/>

    <fo:table-body>
        <fo:table-row height="2.8cm">

            <!-- ================= LEFT : LOGO ================= -->
            <fo:table-cell 
                padding-left="8pt"
                padding-right="6pt"
                display-align="center"
                border-right="0.8pt solid #000">

                <fo:block text-align="left">
                    <fo:external-graphic
                        src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>"
                        content-width="2.8cm"
                        scaling="uniform"/>
                </fo:block>
            </fo:table-cell>


            <!-- ================= CENTER : TITLE ================= -->
            <fo:table-cell 
                display-align="center"
                border-right="0.8pt solid #000"
                padding-top="6pt"
                padding-bottom="6pt">

                <fo:block 
                    text-align="center"
                    font-size="18pt"
                    font-weight="bold"
                    letter-spacing="1pt"
                    space-after="4pt">
                    CHANGE REQUEST
                </fo:block>


            </fo:table-cell>


            <!-- ================= RIGHT : DOCUMENT INFO ================= -->
            <fo:table-cell 
                padding-left="10pt"
                padding-right="8pt"
                display-align="center">

                <fo:block font-size="10pt" space-after="6pt">
                    <fo:inline font-weight="bold">Record No</fo:inline>
                    <fo:inline>: ${(cr.changeRequestId)!""}</fo:inline>
                </fo:block>

                <fo:block font-size="10pt" space-after="6pt">
                    <fo:inline font-weight="bold">Rev No</fo:inline>
                    <fo:inline>: ${(cr.revNo)!""}</fo:inline>
                </fo:block>

                <fo:block font-size="9.2pt">
                    <fo:inline font-weight="bold">Rev Date</fo:inline>
                    <fo:inline>: ${(cr.revDate)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- ORIGINATOR / CHANGE REQUEST NO -->
<!-- ============================= -->

<fo:table width="100%" 
          table-layout="fixed" 
          border="0.8pt solid #000"
          margin-top="12pt">

    <!-- Balanced columns -->
    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="9cm"/>

    <fo:table-body>
        <fo:table-row height="1.4cm">

            <!-- LEFT : ORIGINATOR -->
            <fo:table-cell 
                padding-left="10pt"
                padding-right="10pt"
                display-align="center"
                border-right="0.8pt solid #000">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">ORIGINATOR</fo:inline>
                    <fo:inline>: ${(cr.originator)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : CHANGE REQUEST NO -->
            <fo:table-cell 
                padding-left="10pt"
                padding-right="10pt"
                display-align="center">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold"></fo:inline>
                    <fo:inline></fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- DEPARTMENT / TYPE OF CHANGE -->
<!-- ============================= -->

<fo:table width="100%" 
          table-layout="fixed" 
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="9cm"/>

    <fo:table-body>
        <fo:table-row height="1.4cm">

            <!-- LEFT : DEPARTMENT -->
            <fo:table-cell
                padding-left="10pt"
                padding-right="10pt"
                display-align="center"
                border-right="0.8pt solid #000">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">DEPARTMENT</fo:inline>
                    <fo:inline>: ${(cr.department)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : TYPE OF CHANGE -->
            <fo:table-cell
                padding-left="10pt"
                padding-right="10pt"
                display-align="center">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">TYPE OF CHANGE</fo:inline>
                    <fo:inline>: ${(cr.changeType)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<fo:table width="100%" 
          table-layout="fixed" 
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="9cm"/>

    <fo:table-body>
        <fo:table-row height="1.4cm">

            <!-- LEFT : DEPARTMENT -->
            <fo:table-cell
                padding-left="10pt"
                padding-right="10pt"
                display-align="center"
                border-right="0.8pt solid #000">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">DOC STATUS</fo:inline>
                    <fo:inline>: ${(cr.docStatus)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : TYPE OF CHANGE -->
            <fo:table-cell
                padding-left="10pt"
                padding-right="10pt"
                display-align="center">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">DCA NO</fo:inline>
                    <fo:inline>: ${(cr.changeType)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>
    <fo:table-body>
        <fo:table-row height="1.4cm">

            <!-- LEFT : DEPARTMENT -->
            <fo:table-cell
                padding-left="10pt"
                padding-right="10pt"
                display-align="center"
                border-right="0.8pt solid #000">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">DOC NO</fo:inline>
                    <fo:inline>: ${(cr.docStatus)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : TYPE OF CHANGE -->
            <fo:table-cell
                padding-left="10pt"
                padding-right="10pt"
                display-align="center">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">DOC NAME</fo:inline>
                    <fo:inline>: ${(cr.changeType)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>
</fo:table>
<!-- ============================= -->
<!-- CHANGE DESCRIPTION -->
<!-- ============================= -->

<fo:table width="100%" 
          table-layout="fixed" 
          border="0.8pt solid #000"
          >
 <fo:table-column column-width="19cm"/>
    <fo:table-body>
        <fo:table-row>

            <fo:table-cell 
                padding-top="10pt"
                padding-bottom="12pt"
                padding-left="12pt"
                padding-right="12pt">

                <!-- Section Title -->
                <fo:block 
                    font-size="11pt"
                    font-weight="bold"
                    space-after="8pt">
                    CHANGE DESCRIPTION
                </fo:block>

                <!-- Content -->
                <fo:block 
                    font-size="11pt"
                    line-height="15pt"
                    text-align="justify">
                    ${(cr.changeDescription)!""}
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- RELEVANT DOCUMENTS AMENDMENT DETAILS -->
<!-- ============================= -->

<fo:table width="100%" 
          table-layout="fixed"
          border="0.8pt solid #000"
          margin-top="14pt">
 <fo:table-column column-width="19cm"/>
    <fo:table-body>
        <fo:table-row height="0.9cm">

            <fo:table-cell 
                display-align="center"
                padding-top="6pt"
                padding-bottom="6pt">

                <fo:block 
                    text-align="center"
                    font-size="12pt"
                    font-weight="bold"
                    letter-spacing="0.5pt">
                    RELEVANT DOCUMENTS AMENDMENT DETAILS
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- FROM / TO REVISION -->
<!-- ============================= -->

<fo:table width="100%"
          table-layout="fixed"
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="9cm"/>

    <fo:table-body>
        <fo:table-row height="1.2cm">

            <!-- LEFT : FROM REV -->
            <fo:table-cell
                padding-left="12pt"
                padding-right="12pt"
                display-align="center"
                border-right="0.8pt solid #000">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">FROM (Rev No)</fo:inline>
                    <fo:inline>: ${(cr.fromRevNo)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : TO REV -->
            <fo:table-cell
                padding-left="12pt"
                padding-right="12pt"
                display-align="center">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">TO (Rev No)</fo:inline>
                    <fo:inline>: ${(cr.toRevNo)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- DATE / SIGNATURE -->
<!-- ============================= -->

<fo:table width="100%"
          table-layout="fixed"
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="9cm"/>

    <fo:table-body>
        <fo:table-row height="1.8cm">

            <!-- LEFT : DATE -->
            <fo:table-cell
                padding-left="12pt"
                padding-right="12pt"
                padding-top="12pt"
                display-align="before"
                border-right="0.8pt solid #000">

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">Date</fo:inline>
                    <fo:inline>: ${(cr.originatorDate)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : SIGNATURE -->
            <fo:table-cell
                padding-left="12pt"
                padding-right="12pt"
                padding-top="12pt"
                display-align="before">

                <!-- Label -->
                <fo:block font-size="11pt" font-weight="bold" space-after="20pt">
                    Signature of Originator
                </fo:block>

                <!-- Signature line -->
                <fo:block border-bottom="0.8pt solid #000"
                          width="70%"
                          margin-top="10pt"/>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- CHANGE REVIEW DETAILS -->
<!-- ============================= -->

<fo:table width="100%"
          table-layout="fixed"
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="19cm"/>
    <fo:table-body>
        <fo:table-row>

            <fo:table-cell
                padding-top="10pt"
                padding-bottom="12pt"
                padding-left="12pt"
                padding-right="12pt">

                <!-- Section Title -->
                <fo:block
                    font-size="11pt"
                    font-weight="bold"
                    space-after="8pt">
                    CHANGE REVIEW DETAILS
                </fo:block>

                <!-- Review Content -->
                <fo:block
                    font-size="11pt"
                    line-height="15pt"
                    text-align="justify">
                    ${(cr.mrRemarks)!""}
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- APPROVED BY (MR) -->
<!-- ============================= -->

<fo:table width="100%"
          table-layout="fixed"
          border="0.8pt solid #000"
          >
  <fo:table-column column-width="19cm"/>
    <fo:table-body>
        <fo:table-row height="1.5cm">

            <fo:table-cell
                padding-top="12pt"
                padding-bottom="12pt"
                padding-right="16pt"
                padding-left="12pt"
                display-align="before">

                <!-- Title -->
                <fo:block
                    font-size="11pt"
                    font-weight="bold"
                    text-align="right"
                    space-after="18pt">
                    APPROVED BY (MR)
                </fo:block>

                <!-- Name -->
                <fo:block
                    font-size="11pt"
                    text-align="right">
                    ${(cr.approvedByMr)!""}
                </fo:block>

                <!-- Optional signature line -->
                <fo:block
                    border-bottom="0.8pt solid #000"
                    width="40%"
                    margin-top="12pt"
                    margin-left="60%"/>
                    
            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
<!-- ============================= -->
<!-- CHANGE INCORPORATED -->
<!-- ============================= -->

<fo:table width="100%"
          table-layout="fixed"
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="13cm"/>
    <fo:table-column column-width="6cm"/>

    <fo:table-body>
        <fo:table-row height="1.7cm">

            <!-- LEFT : INCORPORATION STATUS -->
            <fo:table-cell
                padding-top="12pt"
                padding-bottom="12pt"
                padding-left="12pt"
                padding-right="12pt"
                border-right="0.8pt solid #000"
                display-align="before">

                <!-- Title -->
                <fo:block font-size="11pt"
                          font-weight="bold"
                          space-after="12pt">
                    CHANGE INCORPORATED
                </fo:block>

                <!-- YES / NO Options -->
                <fo:block font-size="11pt">

                    <#if (cr.changeIncorporated?has_content) && (cr.changeIncorporated?upper_case == "YES")>

                        <fo:inline border="0.8pt solid #000"
                                   padding="3pt"
                                   width="12pt"
                                   text-align="center">X</fo:inline>
                        <fo:inline padding-left="6pt">YES</fo:inline>

                        <fo:inline padding-left="30pt"/>

                        <fo:inline border="0.8pt solid #000"
                                   padding="3pt"
                                   width="12pt">&#160;</fo:inline>
                        <fo:inline padding-left="6pt">NO</fo:inline>

                    <#else>

                        <fo:inline border="0.8pt solid #000"
                                   padding="3pt"
                                   width="12pt">&#160;</fo:inline>
                        <fo:inline padding-left="6pt">YES</fo:inline>

                        <fo:inline padding-left="30pt"/>

                        <fo:inline border="0.8pt solid #000"
                                   padding="3pt"
                                   width="12pt"
                                   text-align="center">X</fo:inline>
                        <fo:inline padding-left="6pt">NO</fo:inline>

                    </#if>

                </fo:block>

            </fo:table-cell>


            <!-- RIGHT : FINAL REVISION DETAILS -->
            <fo:table-cell
                padding-top="12pt"
                padding-bottom="12pt"
                padding-left="12pt"
                padding-right="12pt"
                display-align="before">

                <fo:block font-size="11pt" space-after="10pt">
                    <fo:inline font-weight="bold">REV NO</fo:inline>
                    <fo:inline>: ${(cr.finalRevNo)!""}</fo:inline>
                </fo:block>

                <fo:block font-size="11pt">
                    <fo:inline font-weight="bold">REV DATE</fo:inline>
                    <fo:inline>: ${(cr.finalRevDate)!""}</fo:inline>
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
  <!-- ============================= -->
<!-- MASTER COPY UPDATED BY -->
<!-- ============================= -->

<fo:table width="100%"
          table-layout="fixed"
          border="0.8pt solid #000"
          >

    <fo:table-column column-width="19cm"/>

    <fo:table-body>
        <fo:table-row height="1.1cm">

            <fo:table-cell
                padding-top="12pt"
                padding-bottom="12pt"
                padding-left="12pt"
                padding-right="12pt"
                display-align="before">

                <!-- Title -->
                <fo:block font-size="11pt"
                          font-weight="bold"
                          space-after="18pt">
                    MASTER COPY UPDATED BY :
                </fo:block>

            </fo:table-cell>

        </fo:table-row>
    </fo:table-body>

</fo:table>
</#escape>
