
<#escape x as x?xml>

            <!-- Title -->
            <fo:block font-size="14pt" font-weight="bold" text-align="center" space-after="12pt">
                Minutes of Management Review Meeting (MRM)
            </fo:block>

            <!-- Document Header -->
      <fo:table table-layout="fixed" width="100%" border="1">
                 <fo:table-body>     
        <fo:table-row font-weight="bold">
          <fo:table-cell><fo:block>MRM Ref No</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>MRM Date</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Review Period</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Time</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Venue</fo:block></fo:table-cell>
        </fo:table-row>
        <fo:table-row>
          <fo:table-cell><fo:block>${mrmHeader.mrmRefNo!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${mrmHeader.mrmDate?string("dd-MM-yyyy")!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${mrmHeader.reviewPeriod!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${mrmHeader.time!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${mrmHeader.venue!}</fo:block></fo:table-cell>
        </fo:table-row>
                        </fo:table-body>
      </fo:table>

      <fo:block space-after="8pt"/>

      <!-- CIRCULATED TO -->
      <fo:block font-weight="bold">Circulated To</fo:block>
      <fo:table table-layout="fixed" width="100%" border="1">
                <fo:table-body>      
        <fo:table-row font-weight="bold">
          <fo:table-cell><fo:block>Name</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Designation</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Signature</fo:block></fo:table-cell>
        </fo:table-row>

        <#list circulatedList![] as c>
        <fo:table-row>
          <fo:table-cell><fo:block>${c.name!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${c.designation!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${c.signature!}</fo:block></fo:table-cell>
        </fo:table-row>
        </#list>
                </fo:table-body>        
      </fo:table>

      <fo:block space-after="8pt"/>

      <!-- STATUS OF PREVIOUS ACTIONS -->
      <fo:block font-weight="bold">Status of Actions from Previous MRM</fo:block>
      <fo:table table-layout="fixed" width="100%" border="1">
                <fo:table-body>
        <fo:table-row font-weight="bold">
          <fo:table-cell><fo:block>Sl</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Points / Issues</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Pending</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Action</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Responsibility</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Target</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Status</fo:block></fo:table-cell>
        </fo:table-row>

        <#list discussionList![] as d>
        <fo:table-row>
          <fo:table-cell><fo:block>${d.slNo!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${d.points!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${d.totalPendingNo!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${d.actions!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${d.responsibility!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${d.target!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${d.status!}</fo:block></fo:table-cell>
        </fo:table-row>
        </#list>
                </fo:table-body>
      </fo:table>

            <fo:block space-after="12pt"/>

            <!-- 9.3.2(b) – External Issues -->
            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2(b) Changes in external &amp; internal issues relevant to QMS</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if externalIssuesList?? && externalIssuesList?size gt 0>
          <#list externalIssuesList as e>                
                    <fo:table-row>
                        <fo:table-cell><fo:block>${e.slNo}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${e.points}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${e.actions}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${e.responsibility}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${e.target}</fo:block></fo:table-cell>
                        <fo:table-cell><fo:block>${e.status}</fo:block></fo:table-cell>
                    </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>

            <fo:block space-after="12pt"/>

            <!-- 9.3.2 Review of Changes -->
            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 Review of Changes (Last 6 Months)</fo:block>

            <fo:table width="100%" table-layout="fixed" border="0.5pt solid black" font-size="9pt">

                <fo:table-body>

        <#if reviewList?? && reviewList?size gt 0>
          <#list reviewList as r>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${r.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>

                </fo:table-body>
            </fo:table>

            <fo:block space-after="12pt"/>

<fo:block space-after="6pt"/>

      <!-- KPI TABLES -->
      <#assign months = ["Oct","Nov","Dec","Jan","Feb","Mar"] />

      <#assign paramMap = {} />
      <#list kpiList![] as k>
        <#assign paramMap = paramMap + { k.parameterName : true } />
      </#list>

      <#list paramMap?keys as param>
      <fo:block font-weight="bold">${param}</fo:block>

      <fo:table table-layout="fixed" width="100%" border="1">
                 <fo:table-body>
        <fo:table-row font-weight="bold">
          <#list months as m>
            <fo:table-cell><fo:block>${m}</fo:block></fo:table-cell>
          </#list>
          <fo:table-cell><fo:block>Target</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Trend</fo:block></fo:table-cell>
        </fo:table-row>

        <fo:table-row>
          <#list 1..6 as mon>
            <fo:table-cell>
              <fo:block>
                <#list kpiList as k>
                  <#if k.parameterName==param && k.monthNo?number==mon>
                    ${k.value!}
                  </#if>
                </#list>
              </fo:block>
            </fo:table-cell>
          </#list>

          <fo:table-cell>
            <fo:block>
              <#list kpiList as k>
                <#if k.parameterName==param>${k.target!}</#if>
              </#list>
            </fo:block>
          </fo:table-cell>

          <fo:table-cell>
            <fo:block>
              <#list kpiList as k>
                <#if k.parameterName==param>${k.trend!}</#if>
              </#list>
            </fo:block>
          </fo:table-cell>

        </fo:table-row>
                </fo:table-body>
      </fo:table>
      </#list>




            <fo:block space-after="12pt"/>

            <!-- Previous Actions Section -->
            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 (c) Non-conformities / Corrective Actions</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if preventiveList?? && preventiveList?size gt 0>
          <#list preventiveList as p>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${p.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${p.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${p.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${p.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${p.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${p.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>

      <fo:block space-after="8pt"/>

      <!-- NON CONFORMANCES -->
      <fo:block font-weight="bold">Non Conformances</fo:block>
      <fo:table width="100%" border="1">
                <fo:table-body>
        <fo:table-row font-weight="bold">
          <fo:table-cell><fo:block>NC No</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Details</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Corrective Action</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>Status</fo:block></fo:table-cell>
        </fo:table-row>

        <#list ncList![] as n>
        <fo:table-row>
          <fo:table-cell><fo:block>${n.ncNo!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${n.details!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${n.corrective!}</fo:block></fo:table-cell>
          <fo:table-cell><fo:block>${n.status!}</fo:block></fo:table-cell>
        </fo:table-row>
        </#list>
                </fo:table-body>
      </fo:table>

            <fo:block space-after="12pt"/>

            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 (d) The adequacy of resources</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if resourcesList?? && resourcesList?size gt 0>
          <#list resourcesList as r>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${r.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>

      <fo:block space-after="8pt"/>

            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 (e) The effectiveness of actions taken to address risks and opportunities</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if riskList?? && riskList?size gt 0>
          <#list riskList as r>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${r.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${r.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>

      <fo:block space-after="8pt"/>

            <fo:block font-weight="bold" font-size="10pt" space-after="6pt"> Review of Warrenty performance status</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if warrantyList?? && warrantyList?size gt 0>
          <#list warrantyList as w>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${w.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${w.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${w.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${w.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${w.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${w.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>

      <fo:block space-after="8pt"/>

            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">9.3.2 (f) opportunities for Improvement</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if improvementList?? && improvementList?size gt 0>
          <#list improvementList as i>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${i.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${i.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${i.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${i.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${i.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${i.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>


            <fo:block font-weight="bold" font-size="10pt" space-after="6pt">Next MRM Plan</fo:block>

            <fo:table width="100%" border="0.5pt solid black" table-layout="fixed" font-size="9pt">

                <fo:table-body>
        <#if nextPlanList?? && nextPlanList?size gt 0>
          <#list nextPlanList as n>
                        <fo:table-row>
                            <fo:table-cell><fo:block>${n.slNo!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${n.points!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${n.actions!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${n.responsibility!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${n.target!""}</fo:block></fo:table-cell>
                            <fo:table-cell><fo:block>${n.status!""}</fo:block></fo:table-cell>
                        </fo:table-row>
                    </#list>
                    </#if>
                </fo:table-body>
            </fo:table>

      <fo:block space-after="8pt"/>


</#escape>

