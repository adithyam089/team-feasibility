<#escape x as x?xml>

<#assign cr = contractReview!{} />

<#-- ============================================================
     HELPER MACRO
     ============================================================ -->
<#macro showAcc val>
<#if val?has_content && val == "ACCEPTABLE">Acceptable<#elseif val?has_content && val == "NOT_ACCEPTABLE">Not Acceptable<#else> </#if>
</#macro>

<#-- ============================================================
     FORM TITLE BLOCK
     ============================================================ -->
<fo:table table-layout="fixed" width="100%" space-after="4pt"
          border="1pt solid black">
    <fo:table-column column-width="25%"/>
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="25%"/>
    <fo:table-body>
        <fo:table-row>
                <fo:table-cell padding="2pt" display-align="center">
                    <fo:block text-align="left" padding="4pt">
                        <fo:external-graphic 
                            src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                            content-width="0.8in" 
                            content-height="scale-to-fit" 
                            scaling="uniform"/>
                    </fo:block>
                </fo:table-cell>        
            <fo:table-cell border="1pt solid black" padding="6pt" display-align="center">
                <fo:block font-size="16pt" font-weight="bold" text-align="center">
                    CONTRACT REVIEW
                </fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="6pt" display-align="center">
                <fo:block font-size="11pt" font-weight="bold" text-align="center">
                    cr.contractReviewId!""
                </fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<#-- ============================================================
     REFERENCE NUMBERS
     ============================================================ -->
<fo:table table-layout="fixed" width="100%" space-after="8pt"
          border="1pt solid black">
    <fo:table-column column-width="33.33%"/>
    <fo:table-column column-width="33.33%"/>
    <fo:table-column column-width="33.34%"/>
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="5pt">
                <fo:block font-size="8pt" font-weight="bold">CUSTOMER PO NO.</fo:block>
                <fo:block font-size="10pt" space-before="2pt">${cr.customerPoNo!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="5pt">
                <fo:block font-size="8pt" font-weight="bold">OUR WORK ORDER NO.</fo:block>
                <fo:block font-size="10pt" space-before="2pt">${cr.workOrderNo!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="5pt">
                <fo:block font-size="8pt" font-weight="bold">REFERENCE OF OUR QUOTATION NO.</fo:block>
                <fo:block font-size="10pt" space-before="2pt">${cr.quotationRefNo!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<#-- ============================================================
     PAGE 1 — REVIEW TABLE (Rows 1–9c)
     ============================================================ -->
<fo:table table-layout="fixed" width="100%" space-after="4pt"
          border="1pt solid black" font-size="10pt">
    <fo:table-column column-width="8%"/>
    <fo:table-column column-width="44%"/>
    <fo:table-column column-width="24%"/>
    <fo:table-column column-width="24%"/>

    <fo:table-header>
        <fo:table-row font-weight="bold">
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block>SL.NO</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block>DETAILS OF REVIEW</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block>ACCEPTABLE / NOT ACCEPTABLE</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block>DEVIATION</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-header>

    <fo:table-body>

        <!-- Row 1 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>1</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Description of Item(s)</fo:block>
                <fo:block font-size="8pt">FBT</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row1Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row1Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 2 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>2</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Drawings</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row2Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row2Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 3 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>3</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Rate</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row3Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row3Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 4 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>4</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Payment Terms</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row4Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row4Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 5 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>5</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Delivery Period</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row5Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row5Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 6 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>6</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Validity of Quotation</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row6Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row6Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 7 — Sales Tax -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>7</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block font-weight="bold">Sales Tax:</fo:block>
                <fo:block>GST @ ${cr.gstRate!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row7Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row7Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 8 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>8</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>NTPC Contract GMS Required or Not</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row8Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row8Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 9 — Despatch Details header -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>9</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" number-columns-spanned="3">
                <fo:block font-weight="bold">Despatch Details:</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 9a -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>9a</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block font-weight="bold">a. Mode of Despatch</fo:block>
                <fo:block font-size="8pt">(By Road / RPP Courier)</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row9aAcceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row9aDeviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 9b -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>9b</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block font-weight="bold">b. Delivery Destination</fo:block>
                <fo:block font-size="8pt">(Go-down / Door Delivery)</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row9bAcceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row9bDeviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 9c -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>9c</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block font-weight="bold">c. Freight</fo:block>
                <fo:block font-size="8pt">(To-pay / Paid / Prepaid and Claim Basis / None)</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row9cAcceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row9cDeviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

    </fo:table-body>
</fo:table>


<fo:block break-after="page"/>
<#-- ============================================================
     PAGE 2 — REVIEW TABLE (Rows 10–23)
     ============================================================ -->

<#-- Repeat reference header on page 2 -->
<fo:table table-layout="fixed" width="100%" space-after="4pt"
          border="1pt solid black">
    <fo:table-column column-width="33.33%"/>
    <fo:table-column column-width="33.33%"/>
    <fo:table-column column-width="33.34%"/>
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="5pt">
                <fo:block font-size="8pt" font-weight="bold">CUSTOMER PO NO.</fo:block>
                <fo:block font-size="10pt" space-before="2pt">${cr.customerPoNo!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="5pt">
                <fo:block font-size="8pt" font-weight="bold">OUR WORK ORDER NO.</fo:block>
                <fo:block font-size="10pt" space-before="2pt">${cr.workOrderNo!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="5pt">
                <fo:block font-size="8pt" font-weight="bold">REFERENCE OF OUR QUOTATION NO.</fo:block>
                <fo:block font-size="10pt" space-before="2pt">${cr.quotationRefNo!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<fo:table table-layout="fixed" width="100%" space-after="4pt"
          border="1pt solid black" font-size="10pt">
    <fo:table-column column-width="8%"/>
    <fo:table-column column-width="44%"/>
    <fo:table-column column-width="24%"/>
    <fo:table-column column-width="24%"/>

    <fo:table-header>
        <fo:table-row font-weight="bold">
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block>SL.NO.</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block>DETAILS OF REVIEW</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block>ACCEPTABLE / NOT ACCEPTABLE</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block>DEVIATION</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-header>

    <fo:table-body>

        <!-- Row 10 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>10</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>EMD Paid or Not</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row10Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row10Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 11 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>11</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Inspection Authority</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row11Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row11Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 12 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>12</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>S.D. / PBG</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row12Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row12Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 13 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>13</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Bank Guarantee for Advance Payment</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row13Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row13Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 14 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>14</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Material TC to be given or Not</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row14Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row14Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 15 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>15</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Sample to be made or Bulk can be made</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row15Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row15Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 16 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>16</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Transit Insurance (IYAPPAN / PARTY)</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row16Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row16Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 17 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>17</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Transport Carriers</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row17Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row17Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 18 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>18</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Technical Clarifications</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row18Acceptable!"ACCEPTABLE"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row18Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 19 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>19</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Commercial Clarifications</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row19Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row19Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 20 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>20</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Process Scrap Allowance</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row20Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row20Deviation!"-"}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 21 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>21</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Order Acknowledgement No.</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row21Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row21Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 22 -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>22</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Deviation Accepted By</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block><@showAcc cr.row22Acceptable!""/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row22Deviation!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>

        <!-- Row 23 — Remarks (taller cell) -->
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center" display-align="center">
                <fo:block>23</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>Remarks</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="center">
                <fo:block>${cr.row23Acceptable!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" display-align="before">
                <fo:block>${cr.row23Remarks!""}</fo:block>
                <fo:block>&#160;</fo:block>
                <fo:block>&#160;</fo:block>
            </fo:table-cell>
        </fo:table-row>

    </fo:table-body>
</fo:table>


<#-- ============================================================
     SIGNATURE FOOTER
     ============================================================ -->
<fo:table table-layout="fixed" width="100%" font-size="10pt"
          border="1pt solid black">
    <fo:table-column column-width="33.33%"/>
    <fo:table-column column-width="33.33%"/>
    <fo:table-column column-width="33.34%"/>
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block font-weight="bold">PREPARED BY</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block font-weight="bold">REVIEWED BY</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt" text-align="center">
                <fo:block font-weight="bold">APPROVED BY</fo:block>
            </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="16pt" text-align="center">
                <fo:block>${cr.preparedBy!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="16pt" text-align="center">
                <fo:block>${cr.reviewedBy!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="16pt" text-align="center">
                <fo:block>${cr.approvedBy!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

</#escape>
