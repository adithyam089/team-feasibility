<#escape x as x?xml>
<fo:block font-weight="bold" space-after="0.1in">Terms and Conditions :</fo:block>
<fo:block > 
            <fo:table font-size="10pt">
                    <fo:table-column column-width="172pt"/>
                    <fo:table-column column-width="377pt"/>
                   
                    <fo:table-body>
                  
                    <#if workorderTerms?has_content >
                            <#list workorderTerms as workorderTerm>
                            <fo:table-row>
                                <fo:table-cell padding="6pt" >
                                    <fo:block font-weight="bold" text-align="center" font-size="10pt">${workorderTerm.getRelatedOne("TermType", false).get("description",locale)} :</fo:block>
                                </fo:table-cell>
                                <fo:table-cell padding="6pt" >
                                    <fo:block ><#if workorderTerm.termDays?has_content>  Days:  ${workorderTerm.termDays?default("")}</#if>${workorderTerm.description?default("")} ${workorderTerm.description?default("")}</fo:block>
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