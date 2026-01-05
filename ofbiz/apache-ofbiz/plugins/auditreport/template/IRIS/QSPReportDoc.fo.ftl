<#escape x as x?xml>

<#-- ========================================= -->
<#-- Macro to display numbered steps and lettered bullets -->
<#macro bulletBlock text>
  <#if text?has_content>
    <fo:list-block provisional-distance-between-starts="10pt"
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
                                 margin-left="13pt"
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


<#assign secNo = 1 />
<#assign dept = qspOutputTitle.department?upper_case />



<!-- ================= PURPOSE, SCOPE, RESPONSIBILITY ================= -->
<fo:block font-size="13pt" font-weight="bold" space-before="2in" space-after="6pt">
  ${secNo}. Purpose
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="12pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.purpose!""}
</fo:block>

<fo:block font-size="13pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Scope
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="12pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.scope!""}
</fo:block>

<fo:block font-size="13pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Responsibility
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="12pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.responsibility!""}
</fo:block>

<#-- ================= DEFINITIONS (MAINTENANCE ONLY) ================= -->
<#if dept == "MAINTENANCE">
  <fo:block font-size="13pt" font-weight="bold" space-before="10pt" space-after="6pt">
    ${secNo}. Definitions
  </fo:block>
  <#assign secNo = secNo + 1 />
  <@bulletBlock text=qspOutputTitle.definitions!"" />
</#if>

<!-- ================= PROCEDURE ================= -->
<fo:block font-size="13pt" font-weight="bold" space-before="13pt" space-after="6pt">
  ${secNo}. Procedure
</fo:block>
<#assign secNo = secNo + 1 />

<#if qspOutputProcedures?has_content>
  <#list qspOutputProcedures as p>
    <fo:block space-before="10pt" >
      <fo:block font-weight="bold" line-height="16pt" font-size="12pt">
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
    <fo:block font-size="13pt" font-weight="bold" space-before="10pt" space-after="6pt">
      ${secNo}. ${sec[0]}
    </fo:block>
    <#assign secNo = secNo + 1 />
    <@bulletBlock text=sec[1]!"" />
  </#list>
</#if>

<!-- ================= DOCUMENTS / RECORDS ================= -->
<fo:block font-size="13pt" font-weight="bold" space-before="13pt" space-after="6pt">
  ${secNo}. Documents / Records
</fo:block>
<#assign secNo = secNo + 1 />

<fo:table width="100%" table-layout="fixed" border="0.75pt solid black" space-after="14pt" font-size="12pt">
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
<fo:block id="qspEnd"/>

</#escape>
