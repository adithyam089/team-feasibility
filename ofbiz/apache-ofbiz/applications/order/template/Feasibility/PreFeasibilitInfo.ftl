
<div class="screenlet">
    <div class="screenlet-title-bar">
        <div class="h3">Formate No&nbsp;${feasibility.formateId}&nbsp;${uiLabelMap.CommonInformation}</div>
    </div>
    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table">
            <#-- feasibility header information -->
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Formate Rev No:
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${feasibility.forRevNo!}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>

            <#-- feasibility Channel information -->
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Doc Number
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${feasibility.docId!}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>

            <#-- feasibility status information -->
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Rev Number
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${feasibility.revNo!}
                </td>
            </tr>
            <#-- party -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Enquiry Ref No
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    
                    <#-- Link to the party in Party Manager -->
                    <#if feasibility.partyId?has_content><a href="<@ofbizUrl controlPath="/partymgr/control">viewprofile?partyId=${feasibility.partyId}</@ofbizUrl>" class="buttontext" target="_blank">(${feasibility.partyId})</a></#if>
                </td>
            </tr>
            <#-- feasibility name -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Part No
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${feasibility.partNo!}
                </td>
            </tr>
            <#-- feasibility description -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Part Name
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${feasibility.partName!}
                </td>
            </tr>
            <#-- feasibility currency -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Customer Name
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                   ${feasibility.partyId!}
                </td>
            </tr>
            <#-- feasibility currency -->
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Drawing Rev No
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(feasibility.drgRevNo!)}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Drawing Rev Date
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(feasibility.drgRevDate?string("dd/MM/yyyy"))}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Doc Date
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(feasibility.docDate?string("dd/MM/yyyy"))!}
                </td>
            </tr>
            <#if custRequestId?has_content>
             <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Request Id:
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                <a href="<@ofbizUrl>ViewRequest?custRequestId=${custRequestId.custRequestId!""}</@ofbizUrl>" class="buttontext">${custRequestId.custRequestId!""}</a>
                    
                </td>
            </tr>
            </#if>
            <#if workorder?has_content>
             <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Work Order Number:
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                <a href="<@ofbizUrl>ViewWorkOrder?workOrderId=${workorder.workOrderId!""}</@ofbizUrl>" class="buttontext">${workorder.workOrderId!""}</a>
                    
                </td>
            </tr>
            </#if>
        </table>
    </div>
</div>
