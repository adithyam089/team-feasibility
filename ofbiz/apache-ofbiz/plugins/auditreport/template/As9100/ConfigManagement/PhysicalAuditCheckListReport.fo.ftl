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
                            Configuration Management Physical Audit CheckList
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
                                Formate No : ${physicalauditCheckListHeader.docId!""}
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                          <fo:table-row >
                            <fo:table-cell padding="3pt">
                              <fo:block >
                                Revision : ${physicalauditCheckListHeader.revision!""}
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                          <fo:table-row >
                            <fo:table-cell padding="3pt">
                              <fo:block >
                                Date : ${physicalauditCheckListHeader.date!""}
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

<#if physicalauditCheckListData?has_content>

<fo:table width="100%" margin-top="10pt" border="solid 1pt black" border-collapse="collapse" font-size="10.5pt" table-layout="auto" space-after="15pt">
  <fo:table-header>
    <fo:table-row>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Description</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Status </fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Remarks</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-header>
  <fo:table-body>
    <#if physicalauditCheckListData.versionControl?has_content>
        <fo:table-row>
            <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="3"><fo:block text-align="left"><fo:inline font-weight="bold">Version Control</fo:inline> </fo:block></fo:table-cell>
        </fo:table-row>
        <#list physicalauditCheckListData.versionControl as data>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.description}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.status}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.remarks}</fo:block></fo:table-cell>
            </fo:table-row>
        </#list>
    </#if>
    <#if physicalauditCheckListData.baseline?has_content>
        <fo:table-row>
            <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="3"><fo:block text-align="left"><fo:inline font-weight="bold">Baseline</fo:inline></fo:block></fo:table-cell>
        </fo:table-row>
        <#list physicalauditCheckListData.baseline as data>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.description}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.status}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.remarks}</fo:block></fo:table-cell>
            </fo:table-row>
        </#list>
    </#if>
    <#if physicalauditCheckListData.configurationStatusReporting?has_content>
        <fo:table-row>
            <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="3"><fo:block text-align="left"><fo:inline font-weight="bold">Configuration Status Reporting</fo:inline></fo:block></fo:table-cell>
        </fo:table-row>
        <#list physicalauditCheckListData.configurationStatusReporting as data>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.description}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.status}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.remarks}</fo:block></fo:table-cell>
            </fo:table-row>
        </#list>
    </#if>
    <#if physicalauditCheckListData.labelling?has_content>
        <fo:table-row>
            <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="3"><fo:block text-align="left"><fo:inline font-weight="bold">Labelling</fo:inline> </fo:block></fo:table-cell>
        </fo:table-row>
        <#list physicalauditCheckListData.labelling as data>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.description}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.status}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.remarks}</fo:block></fo:table-cell>
            </fo:table-row>
        </#list>
    </#if>
    <#if physicalauditCheckListData.release?has_content>
        <fo:table-row>
            <fo:table-cell border="0.5pt solid black" padding="4pt" number-columns-spanned="3"><fo:block text-align="left"><fo:inline font-weight="bold">Releasel</fo:inline> </fo:block></fo:table-cell>
        </fo:table-row>
        <#list physicalauditCheckListData.release as data>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.description}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.status}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.remarks}</fo:block></fo:table-cell>
            </fo:table-row>
        </#list>
    </#if>
  </fo:table-body>
</fo:table>
</#if>
<fo:block break-after="page"/>
</#escape>
