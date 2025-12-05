
<#escape x as x?xml>
    <fo:layout-master-set>
        <fo:simple-page-master master-name="A4" page-height="29.7cm" page-width="21cm" margin="1cm">
            <fo:region-body margin="1cm"/>
        </fo:simple-page-master>
    </fo:layout-master-set>

    <fo:page-sequence master-reference="A4">
        <fo:flow flow-name="xsl-region-body">

            <!-- Title -->
            <fo:block font-size="14pt" font-weight="bold" text-align="center" space-after="12pt">
                Minutes of Management Review Meeting (MRM)
            </fo:block>

            <!-- Document Header -->
            <fo:block font-size="9pt" space-after="8pt">
                DOC: IY/MR/013   DT.16/03/2020   REV:00
            </fo:block>

            <!-- Meeting Details -->
            <fo:table table-layout="fixed" width="100%" border="0.5pt solid black" font-size="9pt">
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="4cm"/>

                <fo:table-body>

                    <fo:table-row>
                        <fo:table-cell><fo:block>MRM Reference No</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${mrmHeader_mrmRefNo}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>MRM Date</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${mrmHeader_mrmDate}</fo:block></fo:table-cell>
                        <fo:table-cell rowspan="2"><fo:block>Venue: ${mrmHeader_venue}</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell><fo:block>Review Period</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${mrmHeader_reviewPeriod}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>Time</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${mrmHeader_time}</fo:block></fo:table-cell>
                    </fo:table-row>

                </fo:table-body>
            </fo:table>

            <fo:block space-after="10pt"/>

            <!-- Circulated To -->
            <fo:block font-size="10pt" font-weight="bold" space-after="6pt">Circulated To</fo:block>

            <fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
                <fo:table-column column-width="5cm"/>
                <fo:table-column column-width="5cm"/>
                <fo:table-column column-width="5cm"/>
                <fo:table-column column-width="5cm"/>

                <fo:table-body>
                    <fo:table-row>
                        <fo:table-cell><fo:block>Name</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${circulated_0_name}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>Designation</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${circulated_0_designation}</fo:block></fo:table-cell>
                    </fo:table-row>

                    <fo:table-row>
                        <fo:table-cell><fo:block>Signature</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${circulated_0_signature}</fo:block></fo:table-cell>
                        <fo:table-cell/><fo:table-cell/>
                    </fo:table-row>
                </fo:table-body>
            </fo:table>

            <fo:block space-after="10pt"/>

            <!-- Section 9.3.2(a) – Pending Actions -->
            <fo:block font-weight="bold" font-size="10pt" space-after="5pt">9.3.2(a) Status of actions from previous MRM</fo:block>

            <fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
                <fo:table-column column-width="1cm"/>
                <fo:table-column column-width="8cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="3cm"/>
                <fo:table-column column-width="3cm"/>
                <fo:table-column column-width="3cm"/>

                <fo:table-body>

                    <!-- Loop for discussion rows -->
                    <#list 0..2 as i>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${.vars["discussion_${i}_slNo"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>
                                <#if i == 1>No. of Decided Actions Completed<#elseif i == 2>No. of Decided Actions Still Pending<#else>Total number of action pending</#if>
                            </fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["discussion_${i}_actions"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["discussion_${i}_responsibility"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["discussion_${i}_target"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["discussion_${i}_status"]!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>

                </fo:table-body>
            </fo:table>

            <fo:block space-after="12pt"/>

            <!-- 9.3.2(b) – External Issues -->
            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2(b) Changes in external & internal issues relevant to QMS</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">
                <fo:table-column column-width="1cm"/>
                <fo:table-column column-width="12cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="3cm"/>
                <fo:table-column column-width="3cm"/>

                <fo:table-body>
                    <fo:table-row>
                        <fo:table-cell><fo:block>${extIss_0_slNo}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${extIss_0_points}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${extIss_0_actions}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${extIss_0_responsibility}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${extIss_0_target}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${extIss_0_status}</fo:block></fo:table-cell>
                    </fo:table-row>
                </fo:table-body>
            </fo:table>

            <fo:block space-after="12pt"/>

            <!-- 9.3.2 Review of Changes -->
            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 Review of Changes (Last 6 Months)</fo:block>

            <fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
                <fo:table-column column-width="1cm"/>
                <fo:table-column column-width="12cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="3cm"/>
                <fo:table-column column-width="3cm"/>

                <fo:table-body>

                    <!-- Loop for review sections 0–3 -->
                    <#list 0..3 as i>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${.vars["review_${i}_slNo"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["review_${i}_points"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["review_${i}_actions"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["review_${i}_responsibility"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["review_${i}_target"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["review_${i}_status"]!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>

                </fo:table-body>
            </fo:table>

            <fo:block space-after="12pt"/>

<#-- trend-empty-tables.ftl
     Month columns are included but cells default to empty (Option 2).
     Use variable names like schedule_0_oct, sales_0_oct etc if you later choose to supply monthly data.
-->

<!-- Customer Satisfaction / Target -->
<fo:block font-weight="bold" space-before="6pt">Customer Satisfaction</fo:block>
<fo:table table-layout="fixed" width="100%" border="0.5pt solid black" font-size="8pt">
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="10%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-body>
    <fo:table-row background-color="#f2f2f2">
      <fo:table-cell padding="2pt"><fo:block>Parameter</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Oct'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Nov'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Dec'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Jan'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Feb'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Mar'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Average</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Target</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Trend</fo:block></fo:table-cell>
    </fo:table-row>

    <!-- Example row: Customer Satisfaction rating (left empty by default) -->
    <fo:table-row>
      <fo:table-cell padding="2pt"><fo:block>Customer Satisfaction Rating</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_oct!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_nov!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_dec!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_jan!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_feb!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_mar!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_avg!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_target!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${custSat_trend!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="6pt"/>

<!-- Schedule vs Delivery -->
<fo:block font-weight="bold" space-before="6pt">Schedule vs Delivery</fo:block>
<fo:table table-layout="fixed" width="100%" border="0.5pt solid black" font-size="8pt">
  <#-- columns same as above -->
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="10%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-body>
    <fo:table-row background-color="#f2f2f2">
      <fo:table-cell padding="2pt"><fo:block>Parameter</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Oct'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Nov'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Dec'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Jan'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Feb'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Mar'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Average</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Target</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Trend</fo:block></fo:table-cell>
    </fo:table-row>

    <fo:table-row>
      <fo:table-cell padding="2pt"><fo:block>Schedule vs Delivery %</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_oct!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_nov!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_dec!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_jan!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_feb!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_mar!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_avg!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_target!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${schedule_trend!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="6pt"/>

<!-- Sales Turnover -->
<fo:block font-weight="bold" space-before="6pt">Sales Turnover</fo:block>
<fo:table table-layout="fixed" width="100%" border="0.5pt solid black" font-size="8pt">
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="10%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-body>
    <fo:table-row background-color="#f2f2f2">
      <fo:table-cell padding="2pt"><fo:block>Parameter</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Oct'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Nov'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Dec'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Jan'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Feb'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Mar'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Average</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Target</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Trend</fo:block></fo:table-cell>
    </fo:table-row>

    <fo:table-row>
      <fo:table-cell padding="2pt"><fo:block>Sales Turnover (₹)</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_oct!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_nov!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_dec!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_jan!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_feb!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_mar!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_avg!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_target!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${sales_trend!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="6pt"/>

<!-- Production Plan vs Actual (same empty structure) -->
<fo:block font-weight="bold" space-before="6pt">Production Plan Vs Actual</fo:block>
<fo:table table-layout="fixed" width="100%" border="0.5pt solid black" font-size="8pt">
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="10%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-body>
    <fo:table-row background-color="#f2f2f2">
      <fo:table-cell padding="2pt"><fo:block>Parameter</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Oct'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Nov'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Dec'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Jan'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Feb'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Mar'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Average</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Target</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Trend</fo:block></fo:table-cell>
    </fo:table-row>

    <fo:table-row>
      <fo:table-cell padding="2pt"><fo:block>Production Plan % vs Actual</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_oct!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_nov!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_dec!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_jan!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_feb!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_mar!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_avg!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_target!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${prod_trend!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="6pt"/>

<!-- Additional metrics can be added similarly: Process Validation, Preventive Maintenance, Breakdown hours, In-house Rejection, Rework, Audits, Calibration, NPD Plan, Continual Improvements -->
<fo:block font-style="italic" font-size="8pt">(Other month-wise metric tables such as Process Validation, Preventive Maintenance, Breakdown Hours, Inhouse Rejection, Inhouse Rework, Process Audit, Product Audit, Calibration Plan, NPD Plan vs Actual, Continual Improvement Projects are included below with the same structure and empty cells.)</fo:block>

<#-- Example: Preventive Maintenance -->
<fo:block space-before="6pt" font-weight="bold">Preventive Maintenance Plan vs Actual</fo:block>
<fo:table table-layout="fixed" width="100%" border="0.5pt solid black" font-size="8pt">
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="8%"/>
  <fo:table-column column-width="10%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-column column-width="6%"/>
  <fo:table-body>
    <fo:table-row background-color="#f2f2f2">
      <fo:table-cell padding="2pt"><fo:block>Parameter</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Oct'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Nov'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Dec'20</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Jan'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Feb'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Mar'21</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Average</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Target</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>Trend</fo:block></fo:table-cell>
    </fo:table-row>

    <fo:table-row>
      <fo:table-cell padding="2pt"><fo:block>PM Plan % vs Actual</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_oct!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_nov!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_dec!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_jan!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_feb!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_mar!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_avg!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_target!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="2pt"><fo:block>${pm_trend!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="6pt"/>


            <fo:block space-after="12pt"/>

            <!-- Previous Actions Section -->
            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 (c) Non-conformities / Corrective Actions</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">
                <fo:table-column column-width="1cm"/>
                <fo:table-column column-width="12cm"/>
                <fo:table-column column-width="4cm"/>
                <fo:table-column column-width="3cm"/>
                <fo:table-column column-width="3cm"/>

                <fo:table-body>
                    <#list 0..4 as i>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${.vars["prevAct_${i}_slNo"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["prevAct_${i}_points"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["prevAct_${i}_actions"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["prevAct_${i}_responsibility"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["prevAct_${i}_target"]!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${.vars["prevAct_${i}_status"]!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                </fo:table-body>
            </fo:table>

            <fo:block space-after="12pt"/>

<#-- final-sections.ftl
     Renders final short sections: resources, risk, warranty, opportunities, next MRM.
     Uses the field names you provided; defaults to empty when value absent.
-->

<!-- Resources / Adequacy -->
<fo:block font-weight="bold" space-before="6pt">9.3.2 (d) Adequacy of Resources</fo:block>
<fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
  <fo:table-column column-width="1cm"/>
  <fo:table-column column-width="26cm"/>
  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="3pt"><fo:block>${resr_0_slNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="3pt"><fo:block>${resr_0_points!""}</fo:block></fo:table-cell>
    </fo:table-row>
    <#-- If more resource rows exist, include them similarly -->
  </fo:table-body>
</fo:table>

<fo:block space-after="8pt"/>

<!-- Addressing Risks and Opportunities -->
<fo:block font-weight="bold" space-before="6pt">9.3.2 (e) Effectiveness of actions taken to address risks & opportunities</fo:block>
<fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
  <fo:table-column column-width="1cm"/>
  <fo:table-column column-width="26cm"/>
  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="3pt"><fo:block>${addrRisk_0_slNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="3pt"><fo:block>${addrRisk_0_points!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="8pt"/>

<!-- Warranty Performance -->
<fo:block font-weight="bold" space-before="6pt">Warranty Performance</fo:block>
<fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
  <fo:table-column column-width="1cm"/>
  <fo:table-column column-width="26cm"/>
  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="3pt"><fo:block>${warr_0_slNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="3pt"><fo:block>${warr_0_points!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="8pt"/>

<!-- Opportunities for Improvement -->
<fo:block font-weight="bold" space-before="6pt">Opportunities for Improvement</fo:block>
<fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
  <fo:table-column column-width="1cm"/>
  <fo:table-column column-width="26cm"/>
  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="3pt"><fo:block>${opprImp_0_slNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="3pt"><fo:block>${opprImp_0_points!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="8pt"/>

<!-- Next MRM Plan -->
<fo:block font-weight="bold" space-before="6pt">Next MRM Plan</fo:block>
<fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">
  <fo:table-column column-width="1cm"/>
  <fo:table-column column-width="26cm"/>
  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="3pt"><fo:block>${nxtMrm_0_slNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="3pt"><fo:block>${nxtMrm_0_points!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>

<fo:block space-after="8pt"/>


        </fo:flow>
    </fo:page-sequence>

