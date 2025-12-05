<#escape x as x?xml>
<#assign cr = changeRequestTitle!"">

<fo:block border="1pt solid black" padding="8pt">

  <!-- HEADER -->
  <fo:table width="100%" table-layout="fixed" border="1pt solid black">
    <fo:table-column column-width="5cm"/>
    <fo:table-column column-width="11cm"/>
    <fo:table-column column-width="5cm"/>

    <fo:table-body>
      <fo:table-row height="2cm">
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block text-align="center" font-weight="bold">IEIPL</fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black">
          <fo:block text-align="center" font-size="16pt" font-weight="bold" margin-top="12pt">
            CHANGE REQUEST
          </fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black" padding="6pt" font-size="10pt">
          <fo:block><fo:inline font-weight="bold">Doc No:</fo:inline> ${cr.docNo!}</fo:block>
          <fo:block><fo:inline font-weight="bold">Rev No:</fo:inline> ${cr.revNo!}</fo:block>
          <fo:block><fo:inline font-weight="bold">Rev Date:</fo:inline> ${cr.revDate!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- ORIGINATOR / CHANGE REQUEST NO -->
  <fo:table width="100%" table-layout="fixed" border="1pt solid black">
    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="10cm"/>

    <fo:table-body>
      <fo:table-row>
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">ORIGINATOR :</fo:inline> ${cr.originator!}</fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">CHANGE REQUEST NO :</fo:inline> ${cr.changeRequestId!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- DEPARTMENT / TYPE -->
  <fo:table width="100%" table-layout="fixed" border="1pt solid black">
    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="10cm"/>

    <fo:table-body>
      <fo:table-row>
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">DEPARTMENT :</fo:inline> ${cr.department!}</fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">TYPE OF CHANGE :</fo:inline> ${cr.changeType!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- CHANGE DESCRIPTION -->
  <fo:table width="100%" border="1pt solid black">
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell border="1pt solid black" padding="6pt" height="4cm">
          <fo:block font-weight="bold">CHANGE DISCRIPTION :</fo:block>
          <fo:block margin-top="6pt">${cr.changeDescription!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- RELEVANT DOCUMENTS -->
  <fo:table width="100%" border="1pt solid black">
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell border="1pt solid black" text-align="center" font-weight="bold">
          <fo:block>RELEVANT DOCUMENTS AMENDMENT DETAILS</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- FROM / TO -->
  <fo:table width="100%" table-layout="fixed" border="1pt solid black">
    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="10cm"/>

    <fo:table-body>
      <fo:table-row height="2cm">
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">FROM (Rev-no) :</fo:inline> ${cr.fromRevNo!}</fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">TO (Rev-no) :</fo:inline> ${cr.toRevNo!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- DATE / SIGNATURE -->
  <fo:table width="100%" table-layout="fixed" border="1pt solid black">
    <fo:table-column column-width="10cm"/>
    <fo:table-column column-width="10cm"/>

    <fo:table-body>
      <fo:table-row height="2cm">
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">Date :</fo:inline> ${cr.originatorDate!}</fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">Signature Of Originator :</fo:inline></fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- REVIEW DETAILS -->
  <fo:table width="100%" border="1pt solid black">
    <fo:table-body>
      <fo:table-row height="3cm">
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block font-weight="bold">CHANGE REVIEW DETAILS :</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- APPROVED BY -->
  <fo:table width="100%" border="1pt solid black">
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell border="1pt solid black" text-align="right" padding="6pt">
          <fo:block font-weight="bold">APPROVED BY (MR)</fo:block>
          <fo:block>${cr.approvedByMr!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- CHANGE INCORPORATED -->
  <fo:table width="100%" table-layout="fixed" border="1pt solid black">
    <fo:table-column column-width="14cm"/>
    <fo:table-column column-width="6cm"/>

    <fo:table-body>
      <fo:table-row height="2cm">
        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block font-weight="bold">CHANGE INCORPORATED</fo:block>
          <fo:block>YES ☐   NO ☐</fo:block>
        </fo:table-cell>

        <fo:table-cell border="1pt solid black" padding="6pt">
          <fo:block><fo:inline font-weight="bold">REV NO :</fo:inline> ${cr.finalRevNo!}</fo:block>
          <fo:block><fo:inline font-weight="bold">REV DATE :</fo:inline> ${cr.finalRevDate!}</fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

  <!-- MASTER COPY -->
  <fo:table width="100%" border="1pt solid black">
    <fo:table-body>
      <fo:table-row>
        <fo:table-cell border="1pt solid black" padding="8pt">
          <fo:block><fo:inline font-weight="bold">MASTER COPY UPDATED BY :</fo:inline>  </fo:block>
        </fo:table-cell>
      </fo:table-row>
    </fo:table-body>
  </fo:table>

</fo:block>
</#escape>
