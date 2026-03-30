<#escape x as x?xml>
<fo:block font-weight="bold" space-after="0.1in">Terms and Conditions :</fo:block>
<fo:block > 
            <fo:table font-size="10pt" width="100%">
                    <fo:table-column column-width="20%"/>
                    <fo:table-column column-width="80%"/>
                   
                    <fo:table-body>
                  
                    <#if workorderTerms?has_content >
                            <#list workorderTerms as workorderTerm>
                            <fo:table-row>
                                <fo:table-cell padding="6pt" line-height="22pt">
                                    <fo:block font-weight="bold" text-align="left" font-size="10pt">${workorderTerm.getRelatedOne("TermType", false).get("description",locale)} :</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="6pt" line-height="22pt">
                                    <fo:block font-size="9pt"><#if workorderTerm.termDays?has_content>  Days:  ${workorderTerm.termDays?default("")}</#if>${workorderTerm.description?default("")} </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </#list>
                    <#else>
                         <fo:table-row>
                         <fo:table-cell number-columns-spanned="2" padding="2pt" >
                             <fo:block>Term Not Found</fo:block>
                         </fo:table-cell>
                      </fo:table-row>
                    </#if>
                </fo:table-body>
                </fo:table>
                <#if workorder.approver?has_content> <fo:block >  Approved By ${workorder.approver!""}</fo:block></#if>

        </fo:block>     
</#escape>