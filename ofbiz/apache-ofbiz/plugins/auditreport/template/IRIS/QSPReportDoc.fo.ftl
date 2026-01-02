<#escape x as x?xml>

<#-- ========================================= -->
<#-- Macro to display numbered steps and lettered bullets -->
<#macro bulletBlock text>
  <#if text?has_content>
    <fo:list-block provisional-distance-between-starts="20pt"
                   provisional-label-separation="6pt"
                   margin-left="14pt"
                   space-before="4pt"
                   space-after="10pt">

      <#assign rawText = text!"" />
      <#assign stepCounter = 1 />

      <#-- Split main steps by numbers followed by dot -->
      <#list rawText?split("(?<=\\n|^)(\\d+)\\.", "r") as point>
        <#assign cleanPoint = point?trim>
        <#if cleanPoint?length gt 0>

          <fo:list-item space-after="4pt" keep-together.within-page="always">
            <fo:list-item-label end-indent="label-end()">
              <fo:block font-weight="bold">${stepCounter?string}. </fo:block>
            </fo:list-item-label>
            <fo:list-item-body start-indent="body-start()">
              <fo:block line-height="15pt" text-align="justify">

                <#-- Handle lettered sub-steps -->
                <#if cleanPoint?matches(".*[a-z]\\..*")>
                  <fo:list-block provisional-distance-between-starts="0pt"
                                 provisional-label-separation="6pt"
                                 margin-left="12pt"
                                 space-before="2pt" space-after="2pt">

                    <#assign letters = ["a","b","c","d","e","f","g","h","i","j","k"]>
                    <#assign letterCounter = 0>
                    <#list cleanPoint?split("(?<=[a-z])\\.", "r") as sub>
                      <#assign subText = sub?trim>
                      <#if subText?length gt 0>
                        <fo:list-item space-after="2pt">
                          <fo:list-item-label end-indent="label-end()">
                            <fo:block font-weight="bold">
                            
                            </fo:block>
                          </fo:list-item-label>
                          <fo:list-item-body start-indent="body-start()">
                            <#-- Split sub-step into sentences -->
                            <#list subText?replace("^[a-z]\\.", "", "r")?split("(?<=[.!?])\\s+") as sentence>
                              <fo:block line-height="14pt" text-align="justify">
                                ${sentence?trim}
                              </fo:block>
                            </#list>
                          </fo:list-item-body>
                        </fo:list-item>
                        <#assign letterCounter = letterCounter + 1>
                      </#if>
                    </#list>

                  </fo:list-block>
                <#else>
                  <#-- Split main step into sentences -->
                  <#list cleanPoint?split("(?<=[.!?])\\s+") as sentence>
                    <fo:block line-height="15pt" text-align="justify">
                      ${sentence?trim}
                    </fo:block>
                  </#list>
                </#if>

              </fo:block>
            </fo:list-item-body>
          </fo:list-item>

          <#assign stepCounter = stepCounter + 1>
        </#if>
      </#list>

    </fo:list-block>
  </#if>
</#macro>

<#-- ========================================= -->
<#assign department = {
  "1":"PURCHASE","2":"MARKETING","3":"STORES","4":"PRODUCTION","5":"QUALITY",
  "6":"MAINTENANCE","7":"HR","8":"OUTSOURCING (SUBCONTRACT)",
  "9":"MATERIAL PLANNING","10":"New Product Development"
} />

<#list qspDetail as qspDetails>
<#assign qspOutputTitle = qspDetails.qspOutputTitle />
<#assign qspOutputProcedures = qspDetails.qspOutputProcedures />
<#assign qspOutputDocuments = qspDetails.qspOutputDocuments/>
<#assign secNo = 1 />
<#assign dept = qspOutputTitle.department?upper_case />

<!-- ================= HEADER TABLE ================= -->
<fo:table  table-layout="fixed" width="100%"  border="1pt solid grey">
  <fo:table-column column-width="1in"/>
  <fo:table-column column-width="4in"/>
  <fo:table-column column-width="2.7in"/>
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
            font-weight="bold"  border-bottom="1pt solid black"
            letter-spacing="0.5pt" font-family="Helvetica">
            QUALITY SYSTEM PROCEDURE
        </fo:block>
        <fo:block text-align="center" font-weight="bold"
          font-size="13pt" padding-top="6pt" padding-bottom="6pt"
          space-before="2pt" font-family="Helvetica">
              ${qspOutputTitle.department!""}   
        </fo:block>
      </fo:table-cell>
      <fo:table-cell >
        <fo:block >
          <fo:table font-size="10pt" >
            <fo:table-column column-width="60%"/>
            <fo:table-column column-width="40%"/>
            <fo:table-body>
              <fo:table-row border="1pt solid black">
                <fo:table-cell padding="4pt" border-right="1pt solid black">
                  <fo:block>Doc No</fo:block>
                </fo:table-cell>
                <fo:table-cell padding="4pt" border-right="1pt solid black">
                  <fo:block>${qspOutputTitle.docId!""}</fo:block>
                </fo:table-cell>
              </fo:table-row>
              <fo:table-row border="1pt solid black">
                <fo:table-cell padding="4pt" border-right="1pt solid black">
                  <fo:block>Issue No / Date</fo:block>
                </fo:table-cell>
                <fo:table-cell padding="4pt" border-right="1pt solid black">
                  <fo:block>${qspOutputTitle.issueNo!""} / ${qspOutputTitle.issueDate!""}</fo:block>
                </fo:table-cell>
              </fo:table-row>
              <fo:table-row border="1pt solid black">
                <fo:table-cell padding="4pt" border-right="1pt solid black">
                  <fo:block>Rev No / Date</fo:block>
                </fo:table-cell>
                <fo:table-cell padding="4pt" border-right="1pt solid black">
                  <fo:block>${qspOutputTitle.revision!""} / ${qspOutputTitle.saveDate!""}</fo:block>
                </fo:table-cell>
              </fo:table-row>
            </fo:table-body>
          </fo:table>
        </fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<!-- ================= PURPOSE, SCOPE, RESPONSIBILITY ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Purpose
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="10pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.purpose!""}
</fo:block>

<fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Scope
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="10pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.scope!""}
</fo:block>

<fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Responsibility
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="10pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.responsibility!""}
</fo:block>

<#-- ================= DEFINITIONS (MAINTENANCE ONLY) ================= -->
<#if dept == "MAINTENANCE">
  <fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
    ${secNo}. Definitions
  </fo:block>
  <#assign secNo = secNo + 1 />
  <@bulletBlock text=qspOutputTitle.definitions!"" />
</#if>

<!-- ================= PROCEDURE ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="12pt" space-after="6pt">
  ${secNo}. Procedure
</fo:block>
<#assign secNo = secNo + 1 />

<#if qspOutputProcedures?has_content>
  <#list qspOutputProcedures as p>
    <fo:block space-before="10pt" keep-together.within-page="always">
      <fo:block font-weight="bold" line-height="16pt" font-size="10pt">
        ${p.stepNo}. ${p.stepTitle}
      </fo:block>
      <@bulletBlock text=p.stepDescription!"" />
    </fo:block>
  </#list>
</#if>

<!-- ================= MAINTENANCE EXTRA SECTIONS ================= -->
<#if dept == "MAINTENANCE">
  <#list [
    ["Breakdown Maintenance", qspOutputTitle.breakdownMaintenance],
    ["Pokeyoke Management", qspOutputTitle.pokeyoke],
    ["Predictive Maintenance", qspOutputTitle.predictive],
    ["Maintenance Objectives", qspOutputTitle.objectives]
  ] as sec>
    <fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
      ${secNo}. ${sec[0]}
    </fo:block>
    <#assign secNo = secNo + 1 />
    <@bulletBlock text=sec[1]!"" />
  </#list>
</#if>

<!-- ================= DOCUMENTS / RECORDS ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="12pt" space-after="6pt">
  ${secNo}. Documents / Records
</fo:block>
<#assign secNo = secNo + 1 />

<fo:table width="100%" table-layout="fixed" border="0.75pt solid black" space-after="14pt" font-size="10pt">
  <fo:table-column column-width="10%"/>
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="30%"/>
  <fo:table-header>
    <fo:table-row>
      <fo:table-cell padding="6pt" border="0.75pt solid black"><fo:block font-weight="bold">Sl No</fo:block></fo:table-cell>
      <fo:table-cell padding="6pt" border="0.75pt solid black"><fo:block font-weight="bold">Document</fo:block></fo:table-cell>
      <fo:table-cell padding="6pt" border="0.75pt solid black"><fo:block font-weight="bold">Identification</fo:block></fo:table-cell>
      <fo:table-cell padding="6pt" border="0.75pt solid black"><fo:block font-weight="bold">Traceability</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-header>
  <fo:table-body>
    <#if qspOutputDocuments?has_content>
      <#list qspOutputDocuments as d>
        <fo:table-row>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.slNo!""}</fo:block></fo:table-cell>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.document!""}</fo:block></fo:table-cell>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.identification!""}</fo:block></fo:table-cell>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.traceability!""}</fo:block></fo:table-cell>
        </fo:table-row>
      </#list>
    <#else>
      <fo:table-row>
        <fo:table-cell number-columns-spanned="4" padding="6pt">
          <fo:block text-align="center">No Documents Found</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </#if>
  </fo:table-body>
</fo:table>
<fo:block break-after="page"/>
</#list>

<fo:block id="qspEnd"/>

</#escape>
