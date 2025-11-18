<#escape x as x?xml>
<!-- ========= CHANGE MANAGEMENT REGISTER ========= -->

<fo:block
  font-size="20pt"
  font-weight="bold"
  text-align="center"
  space-after="10pt"
  border-bottom="1pt solid black"
  padding-bottom="6pt">
  CHANGE MANAGEMENT REGISTER
</fo:block>

<!-- Document Meta Info -->
<fo:block font-size="12pt" space-after="4pt">
  <fo:inline font-weight="bold">Doc No:</fo:inline>
  <fo:inline> ${ramsOutputTitle.docId!""}</fo:inline>
</fo:block>

<fo:block font-size="12pt" space-after="4pt">
  <fo:inline font-weight="bold">Rev No:</fo:inline>
  <fo:inline> ${ramsOutputTitle.revision!""}</fo:inline>
</fo:block>

<fo:block font-size="12pt" space-after="10pt">
  <fo:inline font-weight="bold">Rev Date:</fo:inline>
  <fo:inline> ${ramsOutputTitle.date!""}</fo:inline>
</fo:block>

<#if ramsOutputDetails?has_content>

<!-- ========= TABLE SECTION ========= -->
<fo:table
  width="100%"
  border="solid 1pt black"
  border-collapse="collapse"
  font-size="10.5pt"
  table-layout="auto"
  space-after="15pt">

  <!-- Table Header -->
<fo:table-header>
  <!-- First header row with group heading -->
  <fo:table-row>
    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">SI No</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Date</fo:block>
    </fo:table-cell>

    <!-- Group header spanning 4 columns -->
    <fo:table-cell border="0.7pt solid black" padding="5pt" number-columns-spanned="4">
      <fo:block font-weight="bold" text-align="center">Change Type</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Temporary / Permanent</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Requested by</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Approved by</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Customer Communication</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Remark</fo:block>
    </fo:table-cell>
  </fo:table-row>

  <!-- Second header row for individual 4M columns -->
  <fo:table-row>
    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block/>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block/>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Man</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Machine</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Material</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block font-weight="bold" text-align="center">Method</fo:block>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block/>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block/>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block/>
    </fo:table-cell>

    <fo:table-cell border="0.7pt solid black" padding="5pt">
      <fo:block/>
    </fo:table-cell>
  </fo:table-row>
</fo:table-header>

  <!-- Table Body -->
  <fo:table-body>
    <#assign i = 0>
    <#list ramsOutputDetails as group>
      <#assign i = i + 1>
      <fo:table-row>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${i}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${group.changeDate!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block>${group.changeMan!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block>${group.changeMachine!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block>${group.changeMaterial!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block>${group.changeMethod!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block>${group.changeType!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt" linefeed-treatment="preserve"><fo:block>${group.requestBy!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt" linefeed-treatment="preserve"><fo:block>${group.approveBy!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt" linefeed-treatment="preserve"><fo:block>${group.custCommunication!" "}</fo:block></fo:table-cell>
        <fo:table-cell border="0.5pt solid black" padding="4pt" linefeed-treatment="preserve"><fo:block>${group.remark!" "}</fo:block></fo:table-cell>
      </fo:table-row>
    </#list>
  </fo:table-body>
</fo:table>

<!-- ========= SIGNATURE SECTION ========= -->
<fo:table
  width="100%"
  table-layout="fixed"
  font-size="11pt"
  margin-top="15pt"
  border-top="0.5pt solid black"
  padding-top="5pt">
  <fo:table-column column-width="33%"/>
  <fo:table-column column-width="33%"/>
  <fo:table-column column-width="34%"/>

  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="5pt">
        <fo:block font-weight="bold">Prepared By:</fo:block>
        <fo:block>${ramsOutputTitle.prepared!""}</fo:block>
      </fo:table-cell>

      <fo:table-cell padding="5pt">
        <fo:block font-weight="bold" text-align="center">Reviewed By:</fo:block>
        <fo:block text-align="center">${ramsOutputTitle.reviewer!""}</fo:block>
      </fo:table-cell>

      <fo:table-cell padding="5pt">
        <fo:block font-weight="bold" text-align="right">Approved By:</fo:block>
        <fo:block text-align="right">${ramsOutputTitle.approve!""}</fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

</#if>
</#escape>
