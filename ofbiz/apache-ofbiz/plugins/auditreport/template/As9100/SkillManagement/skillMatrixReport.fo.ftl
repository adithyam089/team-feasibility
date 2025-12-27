<#escape x as x?xml>
<fo:table table-layout="fixed" width="100%" >
<fo:table-column column-width="7%"/>
<fo:table-column column-width="7%"/>
<fo:table-column column-width="20%"/>
<fo:table-column column-width="20%"/>
<fo:table-column column-width="20%"/>
<fo:table-column column-width="13%"/>
    <fo:table-body>
        <fo:table-row>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              <#if logoImageUrl?? && logoImageUrl?has_content>
                <fo:external-graphic src="${logoImageUrl}" overflow="hidden" height="40px" content-height="scale-to-fit"/>
              </#if>
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" text-align="center" vertical-align="bottom">
            <fo:block>
              Department
            </fo:block> 
            <fo:block>
              ${header.reviewedOn}
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" number-columns-spanned="3">
            <fo:block>
            </fo:block> 
          </fo:table-cell>
          
          <fo:table-cell border="1pt solid black">
            <fo:block>
              <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row>
                    <fo:table-cell border="1pt solid black">
                      <fo:block>
                        Reviewed On
                      </fo:block> 
                    </fo:table-cell>
                     <fo:table-cell border="1pt solid black">
                      <fo:block>
                        ${header.nextReviewOn}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row> 
                   <fo:table-row>
                    <fo:table-cell border="1pt solid black">
                      <fo:block>
                        Next Reviewed on
                      </fo:block> 
                    </fo:table-cell>
                     <fo:table-cell border="1pt solid black">
                      <fo:block>
                        ${header.nextReviewOn}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row> 
                 </fo:table-body>
              </fo:table>
            </fo:block> 
          </fo:table-cell>
        </fo:table-row> 
        <fo:table-row>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              Assessment Period
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              ${header.everyQuarter!""}
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" number-columns-spanned="3">
            <fo:block>
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row>
                    <fo:table-cell border="1pt solid black">
                      <fo:block>
                        Updated on
                      </fo:block> 
                    </fo:table-cell>
                     <fo:table-cell border="1pt solid black">
                      <fo:block>
                        ${header.updateNo!""}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row> 
                 </fo:table-body>
              </fo:table>
            </fo:block> 
          </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              LEGEND
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              Not Applicable - 0
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              The Employee has a basic knowledge can do the task independently (Basic level) - 1
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              The Employee has the skill for independent task completion and quality that go beyond the basic(Advance level) - 2
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              The Employee has the skill for independent and qualitative task(Expert) - 3
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block>
              The Employee has the skill for independent and qualitative task completion and may initiate optimization approaches,sources of error fix and work out solutions(specialist) - 4
            </fo:block> 
          </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<fo:table table-layout="fixed" width="100%" border="1pt solid black">
<fo:table-column column-width="3cm"/>
<fo:table-column column-width="4cm"/>
<fo:table-column column-width="3cm"/>

<#list topicDetails as topic>
  <#list topic.SubHeader as sub>
    <fo:table-column column-width="2cm"/>
  </#list>
</#list>
<fo:table-header>
  <fo:table-row>
    <fo:table-cell><fo:block font-weight="bold">Staff</fo:block></fo:table-cell>
    <fo:table-cell><fo:block font-weight="bold">Functions</fo:block></fo:table-cell>
    <fo:table-cell><fo:block font-weight="bold">Skill Level</fo:block></fo:table-cell>

    <#list topicDetails as topic>
      <fo:table-cell number-columns-spanned="${topic.SubHeader?size}">
        <fo:block text-align="center" font-weight="bold">
          ${topic.Header.skillName}
        </fo:block>
      </fo:table-cell>
    </#list>
  </fo:table-row>
    <fo:table-row>
        <fo:table-cell><fo:block font-weight="bold"></fo:block></fo:table-cell>
        <fo:table-cell><fo:block font-weight="bold"></fo:block></fo:table-cell>
        <fo:table-cell><fo:block font-weight="bold"></fo:block></fo:table-cell>
        <#list topicDetails as topic>
         <#list topic.SubHeader as sub>
        <fo:table-cell display-align="center" height="120pt">
   <fo:block-container
        reference-orientation="90"
        inline-progression-dimension="140pt"
        block-progression-dimension="40pt"
        display-align="center">
        
        <fo:block
            text-align="center"
            font-size="8pt"
            font-weight="bold"
            line-height="10pt">
            ${sub.subTitleName}
        </fo:block>

    </fo:block-container>
</fo:table-cell>
          </#list>
        </#list>
    </fo:table-row>
</fo:table-header>
<fo:table-body>

<#list skillOutDetails as data>

<!-- SHOULD ROW -->
<fo:table-row>
  <fo:table-cell border="1pt solid black">
    <fo:block>${data.employe.empId}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black"
                 number-rows-spanned="3">
    <fo:block>${data.employe.functionEmp}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black">
    <fo:block>Should</fo:block>
  </fo:table-cell>

  <#list data.skill as i>
    <fo:table-cell border="1pt solid black">
      <fo:block>${i.should}</fo:block>
    </fo:table-cell>
  </#list>
</fo:table-row>

<!-- ACTUAL ROW -->
<fo:table-row>
  <fo:table-cell border="1pt solid black">
    <fo:block>${data.employe.empName}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black">
    <fo:block>Actual</fo:block>
  </fo:table-cell>

  <#list data.skill as i>
    <fo:table-cell border="1pt solid black">
      <fo:block>${i.actual}</fo:block>
    </fo:table-cell>
  </#list>
</fo:table-row>

<!-- TRAINING PLAN ROW -->
<fo:table-row>
  <fo:table-cell border="1pt solid black">
    <fo:block>${data.employe.position}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black">
    <fo:block>Training Plan</fo:block>
  </fo:table-cell>

  <#list data.skill as i>
    <fo:table-cell border="1pt solid black">
      <fo:block>${i.trainingPlan}</fo:block>
    </fo:table-cell>
  </#list>
</fo:table-row>

</#list>
</fo:table-body>
</fo:table>
<fo:block margin-top="12pt">
  Prepared By: ${header.preparedBy}<fo:block/>
  Preview By: ${header.reviewedBy}<fo:block/>
  Approved By: ${header.approvedBy}
</fo:block>
</#escape>