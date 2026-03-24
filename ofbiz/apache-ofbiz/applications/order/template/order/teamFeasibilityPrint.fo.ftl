<#ftl encoding="UTF-8" output_format="XML">

<#assign header = header!{}>
<#assign dataList = dataList![]>
<#assign trainingList = trainingList![]>
<#assign cftList = cftList![]>
<#assign revisionList = revisionList![]>

<!-- ================= TITLE ================= -->

<fo:block font-size="12pt"
          font-weight="bold"
          text-align="center"
          space-after="10pt">
TEAM FEASIBILITY
</fo:block>

<!-- ================= HEADER TABLE ================= -->

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" font-size="10pt">

<fo:table-column column-width="25%"/>
<fo:table-column column-width="25%"/>
<fo:table-column column-width="25%"/>
<fo:table-column column-width="25%"/>

<fo:table-body>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Document No</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${header.documentNo!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Date</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${header.date!""}</fo:block>
</fo:table-cell>

</fo:table-row>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Customer</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${header.customer!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Part No</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${header.partNo!""}</fo:block>
</fo:table-cell>

</fo:table-row>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Part Name</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${header.partName!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Revision</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${header.revNo!""}</fo:block>
</fo:table-cell>

</fo:table-row>

</fo:table-body>

</fo:table>
<!-- ================= QUESTIONS ================= -->

<fo:block font-weight="bold"
          font-size="12pt"
          space-before="12pt"
          space-after="5pt">
Feasibility Questions
</fo:block>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" font-size="10pt">

<fo:table-column column-width="10%"/>
<fo:table-column column-width="60%"/>
<fo:table-column column-width="30%"/>

<!-- ================= TABLE HEADER ================= -->

<fo:table-header>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">S.No</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Question</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Answer</fo:block>
</fo:table-cell>

</fo:table-row>

</fo:table-header>

<!-- ================= TABLE BODY ================= -->

<fo:table-body>

<#if dataList?has_content>

<#assign prevQuestionNo = "" >
<#assign subIndex = 0 >
<#assign letters = ["a","b","c","d","e","f","g","h","i","j","k","l","m"] >

<#list dataList as d>

<fo:table-row>

<!-- S.No COLUMN -->

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>

<#if prevQuestionNo == d.questionNo?string>

<#assign subIndex = subIndex + 1>
(${letters[subIndex-1]})

<#else>

<#assign subIndex = 0>
${d.questionNo}

</#if>

</fo:block>
</fo:table-cell>

<!-- QUESTION COLUMN -->

<fo:table-cell border="1pt solid black" padding="6pt">

<fo:block font-weight="bold">
${d.consideration!""}
</fo:block>

<#if d.subConsideration?has_content>
<fo:block margin-left="10pt" font-size="9pt">
- ${d.subConsideration}
</fo:block>
</#if>

</fo:table-cell>

<!-- ANSWER COLUMN -->


<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>

<#-- HIDE main answer for 6,9,10 -->
<#if (d.questionNo?string == "6" || d.questionNo?string == "9" || d.questionNo?string == "10")
    && !(prevQuestionNo == d.questionNo?string)>

    <!-- EMPTY -->

<#-- SHOW sub answer -->
<#elseif d.subConsideration?has_content>
    ${d.subAnswer!""}

<#-- NORMAL QUESTIONS -->
<#else>
    ${d.answer!""}

</#if>

</fo:block>
</fo:table-cell>

</fo:table-row>

<#assign prevQuestionNo = d.questionNo?string>

</#list>

<#else>

<fo:table-row>

<fo:table-cell border="1pt solid black"
               number-columns-spanned="3"
               padding="6pt">

<fo:block text-align="center">
No Data Available
</fo:block>

</fo:table-cell>

</fo:table-row>

</#if>

</fo:table-body>

</fo:table>
<!-- ================= TRAINING ================= -->

<fo:block font-weight="bold"
          font-size="12pt"
          space-before="12pt"
          space-after="5pt">
Training Details
</fo:block>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" font-size="10pt">

<fo:table-column column-width="10%"/>
<fo:table-column column-width="30%"/>
<fo:table-column column-width="20%"/>
<fo:table-column column-width="20%"/>
<fo:table-column column-width="20%"/>

<!-- ===== TABLE HEADER ===== -->

<fo:table-header>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">S.No</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Purpose</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Training Date</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Trainee</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Completion Date</fo:block>
</fo:table-cell>

</fo:table-row>

</fo:table-header>

<!-- ===== TABLE BODY ===== -->

<fo:table-body>

<#if trainingList?has_content>

<#list trainingList as t>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${t_index+1}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${t.trainingPurpose!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${t.trainingDate!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${t.trainee!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${t.completionDate!""}</fo:block>
</fo:table-cell>

</fo:table-row>

</#list>

<#else>

<fo:table-row>

<fo:table-cell border="1pt solid black"
               number-columns-spanned="5"
               padding="6pt">

<fo:block text-align="center">
No Training Data
</fo:block>

</fo:table-cell>

</fo:table-row>

</#if>

</fo:table-body>

</fo:table>
<!-- ================= CFT ================= -->

<fo:block font-weight="bold"
          font-size="12pt"
          space-before="12pt"
          space-after="5pt">
CFT Members
</fo:block>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" font-size="10pt">

    <!-- ✅ FIXED COLUMNS -->
    <fo:table-column column-width="20%"/>
    <fo:table-column column-width="80%"/>

    <!-- ===== TABLE HEADER ===== -->
    <fo:table-header>

        <fo:table-row>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold">S.No</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold">CFT Sign Off</fo:block>
            </fo:table-cell>

        </fo:table-row>

    </fo:table-header>

    <!-- ===== TABLE BODY ===== -->
    <fo:table-body>

        <#if cftList?has_content>

            <#list cftList as c>

                <fo:table-row>

                    <fo:table-cell border="1pt solid black" padding="6pt">
                        <fo:block>${c_index+1}</fo:block>
                    </fo:table-cell>

                    <fo:table-cell border="1pt solid black" padding="6pt">
                        <fo:block>${c.signOff!""}</fo:block>
                    </fo:table-cell>

                </fo:table-row>

            </#list>

        <#else>

            <!-- ✅ FIXED SPAN -->
            <fo:table-row>

                <fo:table-cell border="1pt solid black"
                               number-columns-spanned="2"
                               padding="6pt">

                    <fo:block text-align="center">
                        No CFT Members
                    </fo:block>

                </fo:table-cell>

            </fo:table-row>

        </#if>

    </fo:table-body>

</fo:table>

<!-- ================= APPROVAL ================= -->

<fo:block font-weight="bold"
          font-size="12pt"
          space-before="12pt"
          space-after="5pt">
Approval
</fo:block>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" font-size="10pt">

    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="33%"/>
    <fo:table-column column-width="34%"/>

    <fo:table-body>

        <!-- ===== HEADER ===== -->

        <fo:table-row>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">Prepared By</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">Reviewed By</fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="6pt">
                <fo:block font-weight="bold" text-align="center">Approved By</fo:block>
            </fo:table-cell>

        </fo:table-row>

        <!-- ===== VALUES ===== -->

        <fo:table-row>

            <fo:table-cell border="1pt solid black" padding="10pt">
                <fo:block text-align="center">
                    ${header.preparedBy!""}
                </fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="10pt">
                <fo:block text-align="center">
                    ${header.reviewedBy!""}
                </fo:block>
            </fo:table-cell>

            <fo:table-cell border="1pt solid black" padding="10pt">
                <fo:block text-align="center">
                    ${header.approvedBy!""}
                </fo:block>
            </fo:table-cell>

        </fo:table-row>

    </fo:table-body>

</fo:table>
<!-- ================= REVISION ================= -->

<fo:block font-weight="bold"
          font-size="12pt"
          space-before="12pt"
          space-after="5pt">
Revision History
</fo:block>

<fo:table table-layout="fixed" width="100%" border-collapse="collapse" font-size="10pt">

<fo:table-column column-width="20%"/>
<fo:table-column column-width="30%"/>
<fo:table-column column-width="50%"/>

<!-- ===== TABLE HEADER ===== -->

<fo:table-header>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Rev No</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Date</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block font-weight="bold">Reason</fo:block>
</fo:table-cell>

</fo:table-row>

</fo:table-header>

<!-- ===== TABLE BODY ===== -->

<fo:table-body>

<#if revisionList?has_content>

<#list revisionList as r>

<fo:table-row>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${r.revNo!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${r.revDate!""}</fo:block>
</fo:table-cell>

<fo:table-cell border="1pt solid black" padding="6pt">
<fo:block>${r.reason!""}</fo:block>
</fo:table-cell>

</fo:table-row>

</#list>

<#else>

<fo:table-row>

<fo:table-cell border="1pt solid black"
               number-columns-spanned="3"
               padding="6pt">

<fo:block text-align="center">
No Revision Data
</fo:block>

</fo:table-cell>

</fo:table-row>

</#if>

</fo:table-body>

</fo:table>