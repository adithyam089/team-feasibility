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
 <fo:block font-size="20pt" height="50pt" font-weight="bold" text-align="center" space-after="10pt" background-color="#0c2d7c" color="white" padding="5pt">
      Risk Assessment Register
      </fo:block>

      <fo:block space-after="5pt" font-size="14pt">
        <fo:inline font-weight="bold" font-size="14pt">Ref No: </fo:inline>${ramsOutputTitle.docId!""}
      </fo:block>
      <fo:block space-after="5pt" font-size="14pt">
        <fo:inline font-weight="bold" font-size="14pt">Rev No: </fo:inline>${ramsOutputTitle.revision!""}
      </fo:block>
      <fo:block space-after="10pt" font-size="14pt">
        <fo:inline font-weight="bold" font-size="14pt">Date:</fo:inline> ${ramsOutputTitle.date!""}
      </fo:block>
<#if ramsOutputDetails?has_content>
 
  <fo:table space-after="10pt" table-layout="fixed" text-align="center" display-align="center" width="100%" border="solid 0.5pt black" font-size="14pt">
    
    
   <fo:table-header>
    <fo:table-row>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Si No.</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Int. Parties</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Risk Identified</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Consequences</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Opportunities</fo:block></fo:table-cell>

      <!-- Entry Level Risk Analysis -->
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">O1</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">C1</fo:block></fo:table-cell>

      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">RPN1</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Controls Available / Mitigation Program</fo:block></fo:table-cell>

      <!-- Residual Risk Analysis -->
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">O2</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">C2</fo:block></fo:table-cell>

      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">RPN2</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Risk A/</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Action Plan for Mitigation</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Responsibility</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">Target Date</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-header>

  <fo:table-body>
    <#list ramsOutputDetails as row>
      <fo:table-row>
        <fo:table-cell border="1pt solid black"><fo:block>${row.serialNo!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.interestedParties!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.riskIdentified!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.consequences!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.opportunities!""}</fo:block></fo:table-cell>

        <fo:table-cell border="1pt solid black"><fo:block>${row.O1!""}</fo:block></fo:table-cell> <!-- O1 -->
        <fo:table-cell border="1pt solid black"><fo:block>${row.C1!""}</fo:block></fo:table-cell> <!-- C1 -->

        <fo:table-cell border="1pt solid black"><fo:block>${row.rpn1!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.controlsMitigation!""}</fo:block></fo:table-cell>

        <fo:table-cell border="1pt solid black"><fo:block>${row.O2!""}</fo:block></fo:table-cell> <!-- O2 -->
        <fo:table-cell border="1pt solid black"><fo:block>${row.C2!""}</fo:block></fo:table-cell> <!-- C2 -->

        <fo:table-cell border="1pt solid black"><fo:block>${row.rpn2!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.riskAcceptability!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.actionPlan!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.responsibility!""}</fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block>${row.targetDate!""}</fo:block></fo:table-cell>
      </fo:table-row>
    </#list>
  </fo:table-body>
</fo:table>
    <fo:table table-layout="fixed" width="100%" font-size="15pt" margin-top="30pt" >
      <fo:table-column column-width="25%"/>
      <fo:table-column column-width="25%"/>
      <fo:table-column column-width="25%"/>
      <fo:table-column column-width="25%"/>
      <fo:table-body>
        <fo:table-row>
          <fo:table-cell>
            <fo:block text-align="left">Prepared By: ${ramsOutputTitle.prepared!""}</fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block text-align="center">Incharge - Dept.: ${ramsOutputTitle.incharge!""} </fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block text-align="right">Approved By: ${ramsOutputTitle.approve!""}</fo:block>
          </fo:table-cell>
          <fo:table-cell>
            <fo:block text-align="right">HOD: ${ramsOutputTitle.hod!""}</fo:block>
          </fo:table-cell>          
        </fo:table-row>
      </fo:table-body>
  </fo:table>
</#if>

</#escape>