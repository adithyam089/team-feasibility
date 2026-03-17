<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->

<#escape x as x?xml>
      

      <!-- BASIC DETAILS -->
      <fo:table width="100%"  margin-top="5pt" padding="5pt">

  <fo:table-column column-width="25%"/>
  <fo:table-column column-width="25%"/>
  <fo:table-column column-width="25%"/>
  <fo:table-column column-width="25%"/>

  <fo:table-body>
    <fo:table-row  padding="5pt">
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block font-weight="bold">Enquiry Ref No</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block >${feasibility.enquiryRefNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block font-weight="bold">Customer Name</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${feasibility.partyId!""}</fo:block></fo:table-cell>
    </fo:table-row>

    <fo:table-row padding="5pt">
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block font-weight="bold">Part Number</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${feasibility.partNo!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block font-weight="bold">Drg Rev No / Date</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${feasibility.drgRevNo!""} /${feasibility.description!""} </fo:block></fo:table-cell>
    </fo:table-row>
    <fo:table-row padding="5pt">
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block font-weight="bold">Part Name</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${feasibility.partName!""}</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block font-weight="bold">Date</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${feasibility.drgRevNo!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>

</fo:table>
<fo:table width="100%" border="1pt solid black" margin-top="10pt">

  <fo:table-column column-width="5%"/>   <!-- Sl No -->
  <fo:table-column column-width="30%"/>  <!-- Feasibility -->
  <fo:table-column column-width="8%"/>   <!-- Status -->
  <fo:table-column column-width="7%"/>   <!-- Occ -->
  <fo:table-column column-width="8%"/>   <!-- Cons -->
  <fo:table-column column-width="4%"/>   <!-- RPN -->
  <fo:table-column column-width="6%"/>  <!-- Criteria -->
  <fo:table-column column-width="10%"/>  <!-- Responsibility -->
  <fo:table-column column-width="11%"/>   <!-- Clarification -->
  <fo:table-column column-width="11%"/>   <!-- Remarks -->

<fo:table-header>

  <!-- 🔹 FIRST ROW -->
  <fo:table-row background-color="#d3d3d3">

    <fo:table-cell number-rows-spanned="2" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Sl No.</fo:block>
    </fo:table-cell>

    <fo:table-cell number-rows-spanned="2" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Feasibility Check Point &amp; Evaluation</fo:block>
    </fo:table-cell>

    <fo:table-cell number-rows-spanned="2" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Status (Y/N)</fo:block>
    </fo:table-cell>

    <!-- ✅ GROUP HEADER -->
    <fo:table-cell number-columns-spanned="4" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block text-align="center" font-weight="bold">
        Feasibility Risk Factor
      </fo:block>
    </fo:table-cell>

    <fo:table-cell number-rows-spanned="2" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Responsibility</fo:block>
    </fo:table-cell>

    <fo:table-cell number-rows-spanned="2" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Clarification Req</fo:block>
    </fo:table-cell>

    <fo:table-cell number-rows-spanned="2" padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Remarks</fo:block>
    </fo:table-cell>

  </fo:table-row>

  <!-- 🔹 SECOND ROW -->
  <fo:table-row background-color="#d3d3d3">

    <fo:table-cell padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Occurrence</fo:block>
    </fo:table-cell>

    <fo:table-cell padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Consequence</fo:block>
    </fo:table-cell>

    <fo:table-cell padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>RPN</fo:block>
    </fo:table-cell>

    <fo:table-cell padding="5pt" font-weight="bold" border="1pt solid black">
      <fo:block>Criteria</fo:block>
    </fo:table-cell>

  </fo:table-row>

</fo:table-header>

  <fo:table-body>
    <#list pointsList as point>
      <fo:table-row>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point_index + 1}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.evaluationPoint!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.status!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.occurence!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.consequence!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.rpn!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.criteria!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.responsibility!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.clarification!""}</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>${point.remarks!""}</fo:block></fo:table-cell>
      </fo:table-row>
    </#list>
    <fo:table-row>
        <fo:table-cell padding="5pt" border="1pt solid black" number-columns-spanned="5" font-weight="bold"><fo:block font-size="bold">PRE FEASIBILITY STATUS</fo:block></fo:table-cell>
        <fo:table-cell padding="5pt" border="1pt solid black" number-columns-spanned="5"><fo:block>${totalRpn!""}</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-body>

</fo:table>
<!-- 🔹 RISK CRITERIA HEADER -->
<fo:table width="100%" border="1pt solid black" table-layout="fixed">

  <fo:table-column column-width="100%"/>

  <fo:table-body>
    <fo:table-row background-color="#d3d3d3">
      <fo:table-cell padding="5pt">
        <fo:block font-weight="bold">
          Risk Criteria : (Low - RPN is less than or equal to 4 , Medium - RPN is 5 to 9 , High - RPN is 10-25) Ref: IY/RA/01
        </fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>


<!-- 🔹 RISK TABLE -->
<fo:table width="100%" border="1pt solid black" table-layout="fixed">

  <!-- COLUMN WIDTH -->
  <fo:table-column column-width="20%"/>
  <fo:table-column column-width="30%"/>
  <fo:table-column column-width="50%"/>

  <fo:table-body>

    <fo:table-row>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>&lt; 100</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>Feasible</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black">
        <fo:block>Product Can be Produced as specified with no revisions</fo:block>
      </fo:table-cell>
    </fo:table-row>

    <fo:table-row>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>100 to 200</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>Attention Required</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black">
        <fo:block>Management Approval</fo:block>
      </fo:table-cell>
    </fo:table-row>

    <fo:table-row>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>&gt; 200</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black"><fo:block>Not Feasible</fo:block></fo:table-cell>
      <fo:table-cell padding="5pt" border="1pt solid black">
        <fo:block>Design revision required to produce product within the specified requirements</fo:block>
      </fo:table-cell>
    </fo:table-row>

  </fo:table-body>
</fo:table>


<!-- 🔹 CONCLUSION -->
<fo:table width="100%" border="1pt solid black" table-layout="fixed">

  <fo:table-column column-width="100%"/>

  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="5pt">
        <fo:block font-weight="bold">Conclusion : ${feasibilityFooter.conclusion!""}</fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>


<!-- 🔹 REASON + REGRET LETTER -->
<fo:table width="100%" border="1pt solid black" table-layout="fixed">

  <fo:table-column column-width="70%"/>
  <fo:table-column column-width="30%"/>

  <fo:table-body>

    <fo:table-row>
      <fo:table-cell padding="5pt" border="1pt solid black">
        <fo:block font-weight="bold">Reason if Not Feasible:</fo:block>
        <fo:block>${feasibilityFooter.reason!""}</fo:block>
      </fo:table-cell>

      <fo:table-cell padding="5pt" border="1pt solid black">
        <fo:block font-weight="bold">Regret Letter to Customer sent on:</fo:block>
        <fo:block>${feasibilityFooter.letter!""}</fo:block>
      </fo:table-cell>
    </fo:table-row>

  </fo:table-body>
</fo:table>


<!-- 🔹 TRAINING LINE -->
<fo:table width="100%" border="1pt solid black" table-layout="fixed">

  <fo:table-column column-width="100%"/>

  <fo:table-body>
    <fo:table-row>
      <fo:table-cell padding="5pt">
        <fo:block>
          Training topic's: 
          ${feasibilityFooter.training!""}
        </fo:block>
        <fo:block font-weight="bold">
          ${feasibilityFooter.training!""}
        </fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>
      <!-- MAIN TABLE -->
      <#--  <fo:table width="100%" border="1pt solid black" margin-top="10pt">


        <fo:table-header>
          <fo:table-row background-color="#d3d3d3">
            <fo:table-cell><fo:block>Sl No</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Feasibility Check Point</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Status</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Occ</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Cons</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>RPN</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Criteria</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Responsibility</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Clarification</fo:block></fo:table-cell>
            <fo:table-cell><fo:block>Remarks</fo:block></fo:table-cell>
          </fo:table-row>
        </fo:table-header>

    
        <fo:table-body>
          <#list pointsList as point>
            <fo:table-row>
              <fo:table-cell><fo:block>${point_index + 1}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.evaluationPoint!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.status!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.occurence!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.consequence!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.rpn!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.criteria!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.responsibility!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.clarification!""}</fo:block></fo:table-cell>
              <fo:table-cell><fo:block>${point.remarks!""}</fo:block></fo:table-cell>
            </fo:table-row>
          </#list>
        </fo:table-body>
      </fo:table>

      <fo:block margin-top="10pt"/>  -->

      <#--  <fo:table width="100%" border="1pt solid black">
        <fo:table-row>
          <fo:table-cell>
            <fo:block>Conclusion:</fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block>${feasibilityFooter.conclusion!""}</fo:block>
          </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
          <fo:table-cell>
            <fo:block>Reason if Not Feasible</fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block>${feasibilityFooter.reason!""}</fo:block>
          </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
          <fo:table-cell>
            <fo:block>Regret Letter Date</fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block>${feasibilityFooter.letter!""}</fo:block>
          </fo:table-cell>
        </fo:table-row>

        <fo:table-row>
          <fo:table-cell>
            <fo:block>Training</fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block>${feasibilityFooter.training!""}</fo:block>
          </fo:table-cell>
        </fo:table-row>
      </fo:table>  -->

    
</#escape>