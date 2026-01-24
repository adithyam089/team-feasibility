
<div class="screenlet">
    <div class="screenlet-title-bar">
        <div class="h3">Work Order&nbsp;${workorder.workOrderId}&nbsp;${uiLabelMap.CommonInformation}</div>
    </div>
    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table">
            <#-- quote header information -->
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;${uiLabelMap.CommonType}
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(workorderType.get("description",locale))?default(workorder.workOrderTypeId!)}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>

            <#-- quote status information -->
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;${uiLabelMap.CommonStatus}
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    <#if workorder.statusId == "WO_CREATED">Created -- Need To Approval<#else>Approved<#if workorder.approver?has_content> -- By ${workorder.approver}</#if></#if> 
                </td>
            </tr>
            <#-- party -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;${uiLabelMap.PartyParty}
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    <#-- Party name, as a convenience. -->
                    <#if toParty?has_content>
                        <#if toParty.groupName?has_content>
                            ${toParty.groupName}
                        <#elseif toParty.firstName?has_content && toParty.lastName?has_content>
                            ${toParty.firstName} ${toParty.lastName}
                        </#if>
                    </#if>
                    <#-- Link to the party in Party Manager -->
                    <#if workorder.partyId?has_content><a href="<@ofbizUrl controlPath="/partymgr/control">viewprofile?partyId=${workorder.partyId}</@ofbizUrl>" class="buttontext" target="_blank">(${workorder.partyId})</a></#if>
                </td>
            </tr>
            <#-- quote name -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp; Work Order Name
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${workorder.workOrderName!}
                </td>
            </tr>
            <#-- quote description -->
            <tr><td colspan="3"><hr /></td></tr>
             <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Project
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(workorder.project!)}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Customer PO Number
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${workorder.customerPo!""}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;${uiLabelMap.CommonDescription}
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${workorder.description!}
                </td>
            </tr>
            <#-- quote currency -->
             <tr><td colspan="3"><hr /></td></tr>
             <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Quotation NO
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    <a href="<@ofbizUrl controlPath="/ordermgr/control">ViewQuote?quoteId=${workorder.quoteId!""}</@ofbizUrl>" class="buttontext">${workorder.quoteId!""}</a>
                </td>
            </tr>

        </table>
    </div>
</div>
