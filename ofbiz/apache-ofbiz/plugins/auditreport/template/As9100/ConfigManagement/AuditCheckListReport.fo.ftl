<#escape x as x?xml>
<fo:table  table-layout="fixed" width="100%"  border="1pt solid black" >
           <fo:table-column column-width="1.1in"/>
            <fo:table-column column-width="4.5in"/>
            <fo:table-column column-width="2in"/>
   <fo:table-body>
            <fo:table-row height="40pt">
                <fo:table-cell padding="2pt" display-align="center">
                    <fo:block text-align="left" padding="4pt">
                        <fo:external-graphic 
                            src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                            content-width="0.8in" 
                            content-height="scale-to-fit" 
                            scaling="uniform"/>
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell  display-align="center" border="1pt solid black" font-family="NotoSans">
                        <fo:block text-align="center"
                            font-size="13pt" padding-bottom="4pt" padding-top="6pt"
                            font-weight="bold"  
                            letter-spacing="0.5pt" font-family="Helvetica">
                            Configuration Management Audit CheckList
                        </fo:block>
                </fo:table-cell>
                <fo:table-cell border="1pt solid black">
                    <fo:block >
                      <fo:table font-size="10pt" >
                        <fo:table-column column-width="100%"/>
                        <fo:table-body>
                          <fo:table-row >
                            <fo:table-cell padding="3pt" >
                              <fo:block padding="9pt">
                                Formate No : ${auditCheckList.docId!""}
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                          <fo:table-row >
                            <fo:table-cell padding="7pt">
                              <fo:block padding="3pt">
                                Revision : ${auditCheckList.revision!""}
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                        </fo:table-body>
                      </fo:table>
                    </fo:block>
                   
                </fo:table-cell>
            </fo:table-row>
    </fo:table-body>
</fo:table>

<#if auditCheckList?has_content>

<fo:table width="100%" margin-top="10pt" border="solid 1pt black" border-collapse="collapse" font-size="10.5pt" table-layout="auto" space-after="15pt">
  <fo:table-body>
    <fo:table-row>
        <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="4"><fo:block text-align="left"><fo:inline font-weight="bold">Document Number</fo:inline> : ${auditCheckList.docId!""}</fo:block></fo:table-cell>
    </fo:table-row>
    <fo:table-row>
        <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="4"><fo:block text-align="left"><fo:inline font-weight="bold">Document Version Information</fo:inline> : ${auditCheckList.docVersion!""}</fo:block></fo:table-cell>
    </fo:table-row>
    <fo:table-row>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" font-weight="bold">Project Name</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${auditCheckList.projectName!""}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" font-weight="bold">Project No &amp; Part No</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${auditCheckList.projectNo!""} &amp; ${auditCheckList.projectNo!""}</fo:block></fo:table-cell>
    </fo:table-row>
    <fo:table-row>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" font-weight="bold">Project Manager</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${auditCheckList.projectManager!""}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" font-weight="bold">Auditees</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${auditCheckList.auditees!""}</fo:block></fo:table-cell>
    </fo:table-row>
    <fo:table-row>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" font-weight="bold">Audited By</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${auditCheckList.audited!""}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" font-weight="bold">Audit Date</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${auditCheckList.date!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>
</#if>
<fo:block break-after="page"/>
</#escape>
