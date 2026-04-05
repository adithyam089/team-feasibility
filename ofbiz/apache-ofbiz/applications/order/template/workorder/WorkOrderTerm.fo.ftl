<#escape x as x?xml>
 <fo:block font-weight="bold" font-size="8pt" space-after="8pt">
        Terms and Conditions:
    </fo:block>
<fo:block > 
            
                  
                    <#if workorderTerms?has_content >
                            <#list workorderTerms as workorderTerm>
                            <#assign termType = workorderTerm.getRelatedOne("TermType", false)!>
                            <fo:block 
                font-size="8pt"
                start-indent="0.2in"
                text-indent="-0.2in"
                space-after="8pt" line-height="10pt">

                <!-- Number -->
                <fo:inline font-weight="bold">
                    ${workorderTerm_index + 1}.
                </fo:inline>

                <!-- Title -->
                <fo:inline font-weight="bold">
                    ${termType.description!""}
                </fo:inline>

                <!-- Separator -->
                <fo:inline> : </fo:inline>

                <!-- Description -->
                <fo:inline font-size="8pt" line-height="10pt">
                    ${workorderTerm.description!""}
                </fo:inline>

            </fo:block>
                         
                        </#list>
                         </#if>
                <#if workorder.approver?has_content> <fo:block text-align="right" space-before="10pt">  Approved By ${workorder.approver!""}</fo:block></#if>

        </fo:block>     
</#escape>