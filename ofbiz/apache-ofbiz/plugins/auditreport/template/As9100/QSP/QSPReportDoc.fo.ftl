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

      <#assign stepCounter = 1 />

      <#-- Split main steps by numbers at start of line -->
      <#list text?split("(?m)^\\d+\\.") as mainStep>
        <#assign cleanMainStep = mainStep?trim>
        <#if cleanMainStep?length gt 0>
          <fo:list-item space-after="4pt" keep-together.within-page="always">
            <fo:list-item-label end-indent="label-end()">
              <fo:block font-weight="bold">${stepCounter?string}. </fo:block>
            </fo:list-item-label>
            <fo:list-item-body start-indent="body-start()">
              <fo:block line-height="15pt" text-align="justify">

                <#-- Split lettered sub-steps a), b), c) -->
                <#list cleanMainStep?split("(?m)(?<=\\n)[a-z]\\)") as subStep>
                  <#assign subText = subStep?trim>
                  <#if subText?length gt 0>
                    <#if subText?matches("^[a-z]\\).*")>
                      <fo:list-block provisional-distance-between-starts="8pt"
                                     provisional-label-separation="6pt"
                                     margin-left="12pt"
                                     space-before="2pt"
                                     space-after="2pt">
                        <fo:list-item space-after="2pt">
                          <fo:list-item-label end-indent="label-end()">
                            <fo:block font-weight="bold">${subText?substring(0,1)})</fo:block>
                          </fo:list-item-label>
                          <fo:list-item-body start-indent="body-start()">
                            <fo:block line-height="14pt" text-align="justify">
                              ${subText?substring(2)?trim}
                            </fo:block>
                          </fo:list-item-body>
                        </fo:list-item>
                      </fo:list-block>
                    <#else>
                      <fo:block line-height="15pt" text-align="justify">
                        ${subText}
                      </fo:block>
                    </#if>
                  </#if>
                </#list>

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
    <fo:block space-before="10pt">
      <fo:block font-weight="bold" line-height="16pt" font-size="12pt">
        ${p.stepNo}. ${p.stepTitle}
      </fo:block>
      <#if p.stepDescription?? && p.stepDescription?trim?length gt 0>
        <#assign cleanText = p.stepDescription?replace("&#10;", " ", "r")?replace("\\r\\n|\\r|\\n", " ", "r")?trim>
        <#assign steps = cleanText?split("(?=(\\d+\\.|[a-zA-Z]\\)))", "r")>

        <#list steps as item>
          <fo:block start-indent="${item?matches('^[a-zA-Z]\\).*')?string('20pt','10pt')}" font-size="10pt">
            ${item?trim}
          </fo:block>
        </#list>
      <#else>
        <fo:block>
          No procedure description available.
        </fo:block>
      </#if>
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

<#assign secNo = secNo + 1 />
<#if qspOutputDocuments?has_content>
<fo:block font-size="13pt" font-weight="bold" space-before="13pt" space-after="6pt">
  ${secNo}. Documents / Records
</fo:block>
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
      <#list qspOutputDocuments as d>
        <fo:table-row>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.slNo!""}</fo:block></fo:table-cell>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.document!""}</fo:block></fo:table-cell>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.identification!""}</fo:block></fo:table-cell>
          <fo:table-cell padding="5pt" border="0.75pt solid black"><fo:block>${d.traceability!""}</fo:block></fo:table-cell>
        </fo:table-row>
      </#list>
    
  </fo:table-body>
</fo:table>
</#if>
<fo:block id="qspEnd"/>

</#escape>
