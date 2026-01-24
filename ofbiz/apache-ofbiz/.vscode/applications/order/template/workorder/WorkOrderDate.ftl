
<div class="screenlet">
    <div class="screenlet-title-bar">
        <div class="h3">${uiLabelMap.CommonDate}</div>
    </div>
    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table">
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Work Order Date
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(workorder.workOrderDate?string("dd/MM/yyyy"))!}
                </td>
            </tr>
            <tr><td colspan="3"><hr /></td></tr>
            <tr>
                <td align="right" valign="top" width="15%" class="label">
                    &nbsp;Customer PO Date
                </td>
                <td width="5%">&nbsp;</td>
                <td valign="top" width="80%">
                    ${(workorder.customerPoDate?string("dd/MM/yyyy"))!}
                </td>
            </tr>
           
        </table>
    </div>
</div>
