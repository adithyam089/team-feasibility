<#escape x as x?xml>
<fo:table table-layout="fixed" width="100%" >
<fo:table-column column-width="8%"/>
<fo:table-column column-width="8%"/>
<fo:table-column column-width="23%"/>
<fo:table-column column-width="23%"/>
<fo:table-column column-width="23%"/>
<fo:table-column column-width="15%"/>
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
            <fo:block >
             <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border="1pt solid black">
                      <fo:block padding="6pt">
                        Department
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt">
                     <fo:table-cell >
                      <fo:block padding="10pt">
                        ${header.department!""}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table> 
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
                  <fo:table-row padding="6pt">
                    <fo:table-cell border="1pt solid black">
                      <fo:block padding="6pt">
                        Reviewed On
                      </fo:block> 
                    </fo:table-cell>
                     <fo:table-cell border="1pt solid black">
                      <fo:block padding="6pt">
                        ${header.nextReviewOn}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row> 
                   <fo:table-row padding="6pt">
                    <fo:table-cell border-right="1pt solid black">
                      <fo:block padding="6pt">
                        Next Reviewed on
                      </fo:block> 
                    </fo:table-cell>
                     <fo:table-cell >
                      <fo:block padding="6pt">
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
            <fo:block padding="6pt">
              Assessment Period
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black">
            <fo:block padding="6pt">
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
                      <fo:block padding="6pt">
                        Updated on
                      </fo:block> 
                    </fo:table-cell>
                     <fo:table-cell border="1pt solid black">
                      <fo:block padding="6pt">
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
          <fo:table-cell border="1pt solid black" padding="6pt">
            <fo:block padding="2pt">
              LEGEND
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" padding="6pt">
            <fo:block>
              Not Applicable - 0
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" padding="6pt">
            <fo:block>
              The Employee has a basic knowledge can do the task independently (Basic level) - 1
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" padding="6pt">
            <fo:block>
              The Employee has the skill for independent task completion and quality that go beyond the basic(Advance level) - 2
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" padding="6pt">
            <fo:block>
              The Employee has the skill for independent and qualitative task(Expert) - 3
            </fo:block> 
          </fo:table-cell>
          <fo:table-cell border="1pt solid black" padding="6pt">
            <fo:block>
              The Employee has the skill for independent and qualitative task completion and may initiate optimization approaches,sources of error fix and work out solutions(specialist) - 4
            </fo:block> 
          </fo:table-cell>
        </fo:table-row>
    </fo:table-body>
</fo:table>

<fo:table table-layout="fixed" width="100%" border="1pt solid black">
<fo:table-column column-width="5cm"/>
<fo:table-column column-width="3cm"/>
<fo:table-column column-width="3cm"/>

<#list topicDetails as topic>
  <#list topic.SubHeader as sub>
    <fo:table-column column-width="2cm"/>
  </#list>
</#list>
<fo:table-body>
  <fo:table-row>
    <fo:table-cell border="1pt solid black" >
      <fo:block>
        <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border-bottom="1pt solid black">
                      <fo:block padding="6pt">
                        First Half of the year
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt">
                     <fo:table-cell >
                      <fo:block padding="10pt">
                        Second Half of the year
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table> 
      </fo:block>
    </fo:table-cell>
    <fo:table-cell  border="1pt solid black" >
      <fo:block>
        <fo:table table-layout="fixed"  >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border-bottom="1pt solid black">
                      <fo:block padding="6pt">
                        H1
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="7pt" >
                     <fo:table-cell >
                      <fo:block padding="10pt" >
                        H2
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table> 
      </fo:block>
    </fo:table-cell>
    <fo:table-cell border="1pt solid black" >
      <fo:block>
        <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border="1pt solid black" >
                      <fo:block padding="13pt">
                        
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="1pt solid black" >
                     <fo:table-cell >
                      <fo:block padding="13pt">
                       
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table> 
      </fo:block>
    </fo:table-cell>
    <#assign n = 1>
    <#list topicDetails as topic>
      <fo:table-cell number-columns-spanned="${topic.SubHeader?size}" border="1pt solid black">
        <fo:block text-align="center" font-weight="bold">
          <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border-bottom="1pt solid black">
                      <fo:block padding="6pt">
                        ${topic.letter}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt">
                     <fo:table-cell >
                      <fo:block padding="10pt">
                        ${topic.Header.skillName}
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table> 
          
        </fo:block>
      </fo:table-cell>
      <#assign n = n + 1>
    </#list>
  </fo:table-row>
  </fo:table-body>
</fo:table>
<fo:table table-layout="fixed" width="100%" border="1pt solid black">
<fo:table-column column-width="1cm"/>
<fo:table-column column-width="4cm"/>
<fo:table-column column-width="3cm"/>
<fo:table-column column-width="3cm"/>

<#list topicDetails as topic>
  <#list topic.SubHeader as sub>
    <fo:table-column column-width="2cm"/>
  </#list>
</#list>
<fo:table-header >
    <fo:table-row>
        <fo:table-cell border="1pt solid black" >
         <fo:block-container
        reference-orientation="90"
        inline-progression-dimension="140pt"
        block-progression-dimension="40pt"
        display-align="center">
        
        <fo:block
            text-align="center"
            font-size="10pt"
            font-weight="bold"
            line-height="10pt">
            Training
        </fo:block>

    </fo:block-container></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">
          <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border="1pt solid black" >
                      <fo:block padding="14pt">
                        Training Identified
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="1pt solid black" >
                     <fo:table-cell >
                      <fo:block padding="14pt">
                       Training Planned
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="1pt solid black" >
                     <fo:table-cell >
                      <fo:block padding="14pt">
                        Training Completed
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="1pt solid black" >
                     <fo:table-cell >
                      <fo:block padding="14pt">
                       Training Not Required
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table>
          </fo:block>
        </fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">
            <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell border="1pt solid black" background-color="red" >
                      <fo:block padding="20%">
                        
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="1pt solid black" background-color="yellow">
                     <fo:table-cell >
                      <fo:block padding="20%">
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="1pt solid black" background-color="green">
                     <fo:table-cell >
                      <fo:block padding="20%">
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt" border="0pt solid black" >
                     <fo:table-cell >
                      <fo:block padding="20%">
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
              </fo:table> 
        </fo:block>
        </fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">
            <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  <fo:table-row padding="6pt">
                    <fo:table-cell  >
                      <fo:block padding="18pt">
                        
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt"  >
                     <fo:table-cell >
                      <fo:block padding="18pt">
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt"  >
                     <fo:table-cell padding="6pt">
                      <fo:block padding="13pt">
                        Skill Set
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  <fo:table-row padding="6pt"  >
                     <fo:table-cell >
                      <fo:block padding="18pt">
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                </fo:table-body>
            </fo:table> 
          </fo:block>
        </fo:table-cell>
        <#list topicDetails as topic>
         <#list topic.SubHeader as sub>
          <fo:table-cell display-align="center" height="125pt"  border="1pt solid black">
            <fo:block-container
                  reference-orientation="90"
                  inline-progression-dimension="140pt"
                  block-progression-dimension="40pt"
                  display-align="center">
                  <fo:block
                      text-align="center"
                      font-size="10pt"
                      font-weight="bold"
                      line-height="10pt">
                      ${sub.subTitleName}
                  </fo:block>
              </fo:block-container>
            </fo:table-cell>
          </#list>
        </#list>
    </fo:table-row>
    <fo:table-row>
        <fo:table-cell border="1pt solid black" text-align="center" padding="5pt">
          <fo:block
              
              font-size="10pt"
              font-weight="bold"
              line-height="10pt">
              S.No
          </fo:block>
        </fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">
          <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  
                  <fo:table-row padding="6pt"  >
                     <fo:table-cell text-align="center" padding="5pt">
                      <fo:block>
                       Staff Name
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  
                </fo:table-body>
              </fo:table> 
        
        </fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">
            <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                  
                  <fo:table-row padding="6pt" >
                     <fo:table-cell text-align="center" padding="5pt">
                      <fo:block >
                          Function
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  
                </fo:table-body>
              </fo:table> 
        </fo:block></fo:table-cell>
        <fo:table-cell border="1pt solid black"><fo:block font-weight="bold">
        <fo:table table-layout="fixed" width="100%" >
                 <fo:table-body>
                 
                  <fo:table-row padding="6pt"  >
                     <fo:table-cell text-align="center" padding="5pt">
                      <fo:block  >
                          Skill Level
                      </fo:block> 
                    </fo:table-cell>
                  </fo:table-row>
                  
                </fo:table-body>
              </fo:table> 
        
        </fo:block></fo:table-cell>
        <#assign m=1>
        <#list topicDetails as topic>
         <#list topic.SubHeader as sub>
        <fo:table-cell display-align="center" border="1pt solid black">
  
        <fo:block font-weight="bold" text-align="center">
            ${m}
        </fo:block>
        <#assign m=m+1>
</fo:table-cell>
          </#list>
        </#list>
    </fo:table-row>
</fo:table-header>
<fo:table-body>

<#list skillOutDetails as data>
<#assign n=1>
<!-- SHOULD ROW -->
<fo:table-row>
<fo:table-cell border="1pt solid black" border-bottom="0pt">
    <fo:block></fo:block>
  </fo:table-cell>
  
  <fo:table-cell  text-align="center" padding="5pt">
    <fo:block>${data.employe.empId}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black" text-align="center"
                 number-rows-spanned="3" padding="5pt">
    <fo:block>${data.employe.functionEmp}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black" padding="5pt">
    <fo:block>Should</fo:block>
  </fo:table-cell>

  <#list data.skill as i>
    <fo:table-cell border="1pt solid black" text-align="center" padding="5pt">
      <fo:block>${i.should}</fo:block>
    </fo:table-cell>
  </#list>
</fo:table-row>

<!-- ACTUAL ROW -->
<fo:table-row>
<fo:table-cell text-align="center" padding="5pt">
    <fo:block>${n}</fo:block>
  </fo:table-cell>
  <#assign n=n+1>
  <fo:table-cell border="1pt solid black" border-right="0pt" text-align="center" padding="5pt">
    <fo:block>${data.employe.empName}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black" padding="5pt">
    <fo:block>Actual</fo:block>
  </fo:table-cell>

  <#list data.skill as i>
    <fo:table-cell border="1pt solid black" text-align="center" padding="5pt">
      <fo:block>${i.actual}</fo:block>
    </fo:table-cell>
  </#list>
</fo:table-row>

<!-- TRAINING PLAN ROW -->
<fo:table-row>
<fo:table-cell >
    <fo:block></fo:block>
  </fo:table-cell>
  <fo:table-cell border-left="1pt solid black" text-align="center" padding="5pt">
    <fo:block>${data.employe.position}</fo:block>
  </fo:table-cell>

  <fo:table-cell border="1pt solid black" padding="5pt">
    <fo:block>Training Plan</fo:block>
  </fo:table-cell>

  <#list data.skill as i>
    <fo:table-cell border="1pt solid black" text-align="center">
              <#if "0" == i.trainingPlan>
                <fo:block padding="5pt">0</fo:block>
              <#elseif '1' == i.trainingPlan>
                <fo:block background-color="red" color="white" padding="5pt">H1</fo:block>
              <#elseif '2' == i.trainingPlan>
                <fo:block background-color="yellow" color="black" padding="5pt">H1</fo:block>
              <#elseif '3' == i.trainingPlan>
                <fo:block background-color="green" color="white" padding="5pt">H1</fo:block>
              <#elseif '4' == i.trainingPlan>
                <fo:block background-color="red" color="white" padding="5pt">H2</fo:block>
              <#elseif '5' == i.trainingPlan>
                <fo:block background-color="yellow" color="black" padding="5pt">H2</fo:block>
              <#elseif '6' == i.trainingPlan>
                <fo:block background-color="green" color="white" padding="5pt">H2</fo:block>
                <#else>
                <fo:block padding="5pt">0</fo:block>
              </#if>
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