<#escape x as x?xml>
<fo:table  table-layout="fixed" width="100%"  border="1pt solid black" >
           <fo:table-column column-width="15%"/>
            <fo:table-column column-width="60%"/>
            <fo:table-column column-width="25%"/>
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
                            Configuration Management Audit
                        </fo:block>
                </fo:table-cell>
                <fo:table-cell border="1pt solid black">
                    <fo:block >
                      <fo:table font-size="10pt" >
                        <fo:table-column column-width="100%"/>
                        <fo:table-body>
                          <fo:table-row >
                            <fo:table-cell padding="3pt" >
                              <fo:block >
                                Format No : ${cmAuditListTitle.formatNo!"" }
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                          <fo:table-row >
                            <fo:table-cell padding="3pt">
                              <fo:block >
                                Revision : ${cmAuditListTitle.revision!"" }
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                          <fo:table-row >
                            <fo:table-cell padding="3pt">
                              <fo:block >
                                Date : <#if cmAuditListTitle.date??>${cmAuditListTitle.date?string('yyyy-MM-dd')}<#else>-</#if>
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
<#if cmAuditListTitle??>
<fo:table table-layout="fixed" width="100%" border-collapse="collapse" border="1pt solid black" >
    <fo:table-column column-width="25%"/>
    <fo:table-column column-width="25%"/>
    <fo:table-column column-width="25%"/>
    <fo:table-column column-width="25%"/>
    <fo:table-body>
        <fo:table-row >
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block>Project Name : </fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" number-columns-spanned="3" text-align="center" border="1pt solid black">
                <fo:block font-weight="bold">${cmAuditListTitle.projectName!'' }</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block>Project No :</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block font-weight="bold">${cmAuditListTitle.projectNo!'' }</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block>Part No:</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block font-weight="bold">${cmAuditListTitle.projectNo!'' }</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block>PO No :</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block font-weight="bold">${cmAuditListTitle.poNo!'' }</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block>WO No :</fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt" border="1pt solid black">
                <fo:block font-weight="bold">${cmAuditListTitle.woNo!'' }</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<#if cmAuditListDetail?? && cmAuditListDetail?size gt 0>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" space-after="10pt">

    <!-- ===== COLUMNS ===== -->
    <fo:table-column column-width="0.4in"/> 
    <fo:table-column column-width="1.367in"/>   <!-- Part No -->
    <fo:table-column column-width="2.1in"/>   <!-- Description -->
    <#list cmAuditColumns as col>
        <fo:table-column column-width="${(100 / (cmAuditColumns?size + 2))}%"/>
    </#list>

    <!-- ===== HEADER ===== -->
    <fo:table-header>
        <fo:table-row font-weight="bold">
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block>S.No</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block>Part No</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block>Description</fo:block>
            </fo:table-cell>

            <#list cmAuditColumns as col>
                <fo:table-cell border="1pt solid black" padding="4pt">
                    <fo:block>${col}</fo:block>
                </fo:table-cell>
            </#list>
        </fo:table-row>
    </fo:table-header>

    <!-- ===== BODY ===== -->
    <fo:table-body>
    <#assign n=1>
        <#list cmAuditListDetail as row>
            <fo:table-row>
                <fo:table-cell border="1pt solid black" padding="4pt">
                    <fo:block>${n}</fo:block>
                    <#assign n=n+1>
                </fo:table-cell>
                <fo:table-cell border="1pt solid black" padding="4pt">
                    <fo:block>${row.partNo!""}</fo:block>
                </fo:table-cell>

                <fo:table-cell border="1pt solid black" padding="4pt">
                    <fo:block>${row.partDescription!""}</fo:block>
                </fo:table-cell>

                <#list cmAuditColumns as col>
                    <fo:table-cell border="1pt solid black" padding="4pt">
                        <fo:block>
                            ${row.fieldMap[col].value!""}
                        </fo:block>
                    </fo:table-cell>
                </#list>
            </fo:table-row>
        </#list>
    </fo:table-body>

</fo:table>
</#if>


<!-- ===== NOTE BOX ===== -->
<fo:block font-weight="bold" space-after="4pt">Note:</fo:block>
<fo:block  padding="6pt" space-after="10pt">
    ${cmAuditListTitle.note!'' }
</fo:block>

<!-- ===== SIGNATURE AREA ===== -->
<fo:table width="100%" table-layout="fixed" border-collapse="collapse" space-after="10pt">
    <fo:table-column column-width="33.3%"/>
    <fo:table-column column-width="33.3%"/>
    <fo:table-column column-width="33.3%"/>
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">CFT Members : </fo:inline>
                <fo:inline>${cmAuditListTitle.cftMember!'' }</fo:inline></fo:block>
            </fo:table-cell>
           
        </fo:table-row>
    </fo:table-body>
</fo:table>
</#if>
<!-- End Template component://AuditReport/template/IRIS/CmAuditSheetDoc.fo.ftl -->

</#escape>
