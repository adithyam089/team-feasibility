<#escape x as x?xml>
<fo:table  table-layout="fixed" width="100%"  border="1pt solid black" >
           <fo:table-column column-width="1.1in"/>
            <fo:table-column column-width="4.5in"/>
            <fo:table-column column-width="2in"/>
   <fo:table-body>
            <fo:table-row height="40pt">
                <fo:table-cell padding="2pt" display-align="center">
                    <fo:block text-align="left" padding="4pt">
                        <fo:external-graphic 
                            src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                            content-width="0.8in" 
                            content-height="scale-to-fit" 
                            scaling="uniform"/>
                    </fo:block>
                </fo:table-cell>
                <fo:table-cell  display-align="center" border="1pt solid black" font-family="NotoSans">
                        <fo:block text-align="center"
                            font-size="13pt" padding-bottom="4pt" padding-top="6pt"
                            font-weight="bold"  
                            letter-spacing="0.5pt" font-family="Helvetica">
                            Internal Audit Schedule
                        </fo:block>
                </fo:table-cell>
                <fo:table-cell border="1pt solid black">
                    <fo:block >
                      <fo:table font-size="10pt" >
                        <fo:table-column column-width="100%"/>
                        <fo:table-body>
                          <fo:table-row >
                            <fo:table-cell padding="3pt" >
                              <fo:block >
                                Record No : ${auditSchedule.docId!""}
                              </fo:block>
                            </fo:table-cell>
                          </fo:table-row>
                        </fo:table-body>
                      </fo:table>
                    </fo:block>
                </fo:table-cell>
            </fo:table-row>
    </fo:table-body>
</fo:table>
<fo:table  table-layout="fixed" width="100%"  border="1pt solid black" >
           <fo:table-column column-width="5in"/>
           <fo:table-column column-width="2.6in"/>
   <fo:table-body>
    <fo:table-row height="25pt">
        <fo:table-cell padding="2pt" display-align="center" border="1pt solid black">
            <fo:block >
                IQA No :  ${auditSchedule.iqaNo!""}
            </fo:block>
        </fo:table-cell>
        <fo:table-cell padding="2pt" display-align="center" border="1pt solid black">
            <fo:block >
                Schedule Date : ${auditSchedule.scheduleDate!""}
            </fo:block>
        </fo:table-cell>
    </fo:table-row>
   </fo:table-body>
</fo:table>
<#if auditScheduleNotes?has_content>

<fo:table width="100%" margin-top="10pt" border="solid 1pt black" border-collapse="collapse" font-size="10.5pt" table-layout="auto" >
  <fo:table-header>
    <fo:table-row>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Process / Department</fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Audit Date </fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Time</fo:block></fo:table-cell>
       <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Auditee Name </fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Auditor Name </fo:block></fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="5pt"><fo:block font-weight="bold" text-align="center">Scope of Audit</fo:block></fo:table-cell>
    </fo:table-row>
  </fo:table-header>
  <fo:table-body>
    <#if auditScheduleNotes?has_content>
        <#list auditScheduleNotes as data>
            <fo:table-row>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.department!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.auditDate!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.time!""}</fo:block></fo:table-cell>
                 <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.auditeeName!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="center">${data.auditorName!""}</fo:block></fo:table-cell>
                <fo:table-cell border="0.5pt solid black" padding="4pt"><fo:block text-align="left" >${data.scopeAudit!""}</fo:block></fo:table-cell>
            </fo:table-row>
        </#list>
    </#if>
  </fo:table-body>
</fo:table>
<fo:table width="100%" border="solid 1pt black" border-collapse="collapse" font-size="10.5pt" table-layout="auto" >
  <fo:table-body>
            <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
            
            <fo:table-row>
                <fo:table-cell  padding="4pt"><fo:block text-align="left" font-weight="bold" number-columns-spanned="2">Acknowledgement:</fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center" font-weight="bold"></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center" font-weight="bold">Management Representative:</fo:block></fo:table-cell>
            </fo:table-row>
            <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
            
             <fo:table-row>
                <fo:table-cell  padding="4pt"><fo:block text-align="left" number-columns-spanned="2">${auditSchedule.additionalPreviewer!""}</fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center">${auditSchedule.addtionalDetail!""}</fo:block></fo:table-cell>
            </fo:table-row>
                     <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
                     <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
                     <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
            
            <fo:table-row >
                <fo:table-cell border-bottom="0.5pt solid black"  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell border-bottom="0.5pt solid black"  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell border-bottom="0.5pt solid black"  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
            <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
             <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
            <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
            <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>

            <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" ></fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"></fo:block></fo:table-cell>
            </fo:table-row>
             <fo:table-row >
                <fo:table-cell  padding="4pt"><fo:block text-align="left" >${auditSchedule.preparedBy!""}</fo:block></fo:table-cell>
                <fo:table-cell  padding="4pt"><fo:block text-align="center" visibility="hidden">${auditSchedule.reviewBy!""}</fo:block></fo:table-cell>
                 <fo:table-cell  padding="4pt"><fo:block text-align="center"> <#if role?has_content>
            <#list role as data>
            <#if data.roleType == "Approved by">
            ${data.userLogin!""}
            </#if >
            </#list>
            </#if>       
        </fo:block></fo:table-cell>
            </fo:table-row>
            <fo:table-row>
                <fo:table-cell border-bottom="0.5pt solid black" padding="4pt"><fo:block text-align="left" >Prepared By</fo:block></fo:table-cell>
                <fo:table-cell border-bottom="0.5pt solid black" padding="4pt"><fo:block visibility="hidden" text-align="center">Reviewed By</fo:block></fo:table-cell>
                 <fo:table-cell border-bottom="0.5pt solid black" padding="4pt"><fo:block text-align="center">Approved By</fo:block></fo:table-cell>
            </fo:table-row>
  </fo:table-body>
</fo:table>
</#if>
</#escape>
