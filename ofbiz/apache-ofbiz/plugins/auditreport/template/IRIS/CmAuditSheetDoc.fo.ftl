<#escape x as x?xml>
<fo:table  table-layout="fixed" width="100%"  border="1pt solid black" space-after="10pt">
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
                            Configuration Management Audit Sheet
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
<fo:table table-layout="fixed" width="100%" border-collapse="collapse" space-after="10pt">
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="50%"/>
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Project Name : </fo:inline>
                <fo:inline>${cmAuditListTitle.projectName!'' }</fo:inline></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Drawing No : </fo:inline>
                <fo:inline>${cmAuditListTitle.drawingNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Project No : </fo:inline>
                <fo:inline>${cmAuditListTitle.projectNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">QCP No : </fo:inline>
                <fo:inline>${cmAuditListTitle.qcpNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">PO No : </fo:inline>
                <fo:inline>${cmAuditListTitle.poNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Serial No : </fo:inline>
                <fo:inline>${cmAuditListTitle.serialNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">WO No : </fo:inline>
                <fo:inline>${cmAuditListTitle.woNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">QTY : </fo:inline>
                <fo:inline>${cmAuditListTitle.qty!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Assembly Name : </fo:inline>
                <fo:inline>${cmAuditListTitle.assemblyName!'' }</fo:inline></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Assembly No : </fo:inline>
                <fo:inline>${cmAuditListTitle.assemblyNo!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<#if cmAuditListDetail?? && cmAuditListDetail?size gt 0>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" space-after="10pt">

    <!-- ===== COLUMNS ===== -->
    <fo:table-column column-width="1.2in"/>   <!-- Part No -->
    <fo:table-column column-width="2.5in"/>   <!-- Description -->
    <#list cmAuditColumns as col>
        <fo:table-column column-width="${(100 / (cmAuditColumns?size + 2))}%"/>
    </#list>

    <!-- ===== HEADER ===== -->
    <fo:table-header>
        <fo:table-row font-weight="bold">
            <fo:table-cell border="0.5pt solid black" padding="4pt">
                <fo:block>Part No</fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.5pt solid black" padding="4pt">
                <fo:block>Description</fo:block>
            </fo:table-cell>

            <#list cmAuditColumns as col>
                <fo:table-cell border="0.5pt solid black" padding="4pt">
                    <fo:block>${col}</fo:block>
                </fo:table-cell>
            </#list>
        </fo:table-row>
    </fo:table-header>

    <!-- ===== BODY ===== -->
    <fo:table-body>
        <#list cmAuditListDetail as row>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt">
                    <fo:block>${row.partNo!""}</fo:block>
                </fo:table-cell>

                <fo:table-cell border="0.5pt solid black" padding="4pt">
                    <fo:block>${row.partDescription!""}</fo:block>
                </fo:table-cell>

                <#list cmAuditColumns as col>
                    <fo:table-cell border="0.5pt solid black" padding="4pt">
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
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Auditee : </fo:inline>
                <fo:inline>${cmAuditListTitle.auditee!'' }</fo:inline></fo:block>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Project Manager : </fo:inline>
                <fo:inline>${cmAuditListTitle.projectManager!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
            <fo:table-cell padding="4pt">
                <fo:block/>
            </fo:table-cell>
            <fo:table-cell padding="4pt">
                <fo:block/>
            </fo:table-cell>          
            <fo:table-cell padding="4pt">
                <fo:block><fo:inline font-weight="bold">Auditor : </fo:inline>
                <fo:inline>${cmAuditListTitle.auditor!'' }</fo:inline></fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>
</#if>
<!-- End Template component://AuditReport/template/IRIS/CmAuditSheetDoc.fo.ftl -->

</#escape>
