<#escape x as x?xml>

<#macro bulletBlock text>
  <#if text?has_content>

    <fo:list-block provisional-distance-between-starts="20pt"
                   provisional-label-separation="6pt"
                   margin-left="14pt"
                   space-before="4pt"
                   space-after="10pt">

      <#assign rawText = text!"" />

      <#-- Split at 1. 2. 10. etc (works for CLOB single paragraph) -->
      <#list rawText?split("(?=\\d+\\.)", "r") as point>

        <#-- Remove leading number like 1. or 10. -->
        <#assign cleanPoint =
            point?replace("^\\d+\\.\\s*", "", "r")?trim />

        <#if cleanPoint?length gt 0>
          <fo:list-item space-after="4pt"
                        keep-together.within-page="always">

            <fo:list-item-label end-indent="label-end()">
              <fo:block line-height="15pt"></fo:block>
            </fo:list-item-label>

            <fo:list-item-body start-indent="body-start()">
              <fo:block line-height="15pt" text-align="justify" font-size="10pt">
                ${cleanPoint}
              </fo:block>
            </fo:list-item-body>

          </fo:list-item>
        </#if>

      </#list>

    </fo:list-block>

  </#if>
</#macro>


<#assign department = {
  "1":"PURCHASE","2":"MARKETING","3":"STORES","4":"PRODUCTION","5":"QUALITY",
  "6":"MAINTENANCE","7":"HR","8":"OUTSOURCING (SUBCONTRACT)",
  "9":"MATERIAL PLANNING","10":"New Product Development"
} />

<#assign secNo = 1 />
<#assign dept = qspOutputTitle.department?upper_case />

<!-- ================= PURPOSE ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Purpose
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="10pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.purpose!""}
</fo:block>

<!-- ================= SCOPE ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Scope
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="10pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.scope!""}
</fo:block>

<!-- ================= RESPONSIBILITY ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="10pt" space-after="6pt">
  ${secNo}. Responsibility
</fo:block>
<#assign secNo = secNo + 1 />
<fo:block font-size="10pt" line-height="16pt" space-after="10pt">
  ${qspOutputTitle.responsibility!""}
</fo:block>

<!-- ================= DEFINITIONS (MAINTENANCE ONLY) ================= -->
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

<fo:list-block provisional-distance-between-starts="22pt"
               provisional-label-separation="6pt"
               margin-left="14pt"
               space-before="6pt">

  <#assign rawDesc = (p.stepDescription)!"" />

  <#list rawDesc?split("(?=\\d+\\.)", "r") as point>

    <#assign cleanPoint =
        point?replace("^\\d+\\.\\s*", "", "r")?trim />

    <#if cleanPoint?length gt 0>
      <fo:list-item space-after="6pt">

        <fo:list-item-label end-indent="label-end()">
          <fo:block font-weight="bold"></fo:block>
        </fo:list-item-label>

        <fo:list-item-body start-indent="body-start()">
          <fo:block font-size="10pt" line-height="15pt" text-align="justify">
            ${cleanPoint}
          </fo:block>
        </fo:list-item-body>

      </fo:list-item>
    </#if>

  </#list>

</fo:list-block>


  </fo:block>

</#list>


</#if>


<!-- ================= MAINTENANCE EXTRA SECTIONS ================= -->
<#if dept == "MAINTENANCE">

  <#list [
    ["Breakdown Maintenance", qspOutputTitle.breakdown],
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

<#if dept == "PRODUCTION">
<!-- ================= REVISION HISTORY ================= -->
<fo:block font-size="12pt" font-weight="bold" space-before="12pt" space-after="6pt">
  Revision History
</fo:block>

<fo:table width="100%" table-layout="fixed"
          border="0.75pt solid black"
          space-after="14pt"
          font-size="10pt">

  <fo:table-column column-width="6%"/>
  <fo:table-column column-width="12%"/>
  <fo:table-column column-width="14%"/>
  <fo:table-column column-width="38%"/>
  <fo:table-column column-width="15%"/>
  <fo:table-column column-width="15%"/>

  <!-- ===== TABLE HEADER ===== -->
  <fo:table-header>
    <fo:table-row>
      <fo:table-cell padding="5pt" border="0.75pt solid black">
        <fo:block font-weight="bold">Sl.No</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="5pt" border="0.75pt solid black">
        <fo:block font-weight="bold">Revision No</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="5pt" border="0.75pt solid black">
        <fo:block font-weight="bold">Revision Date</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="5pt" border="0.75pt solid black">
        <fo:block font-weight="bold">Revision Details</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="5pt" border="0.75pt solid black">
        <fo:block font-weight="bold">Prepared By</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="5pt" border="0.75pt solid black">
        <fo:block font-weight="bold">Approved By</fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-header>

  <!-- ===== TABLE BODY ===== -->
  <fo:table-body>

    <#if revisionHistoryList?has_content>
      <#list revisionHistoryList as r>
        <fo:table-row keep-together.within-page="always">

          <fo:table-cell padding="5pt" border="0.75pt solid black">
            <fo:block>${r.slNo!""}</fo:block>
          </fo:table-cell>

          <fo:table-cell padding="5pt" border="0.75pt solid black">
            <fo:block>${r.revisionNo!""}</fo:block>
          </fo:table-cell>

          <fo:table-cell padding="5pt" border="0.75pt solid black">
            <fo:block>${r.revisionDate!""}</fo:block>
          </fo:table-cell>

          <fo:table-cell padding="5pt" border="0.75pt solid black">
            <fo:block text-align="justify">
              ${r.revisionDetails!""}
            </fo:block>
          </fo:table-cell>

          <fo:table-cell padding="5pt" border="0.75pt solid black">
            <fo:block>${r.preparedBy!""}</fo:block>
          </fo:table-cell>

          <fo:table-cell padding="5pt" border="0.75pt solid black">
            <fo:block>${r.approvedBy!""}</fo:block>
          </fo:table-cell>

        </fo:table-row>
      </#list>

    </#if>

  </fo:table-body>

</fo:table>
</#if>

<fo:block id="qspEnd"/>

</#escape>
