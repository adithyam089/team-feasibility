<#escape x as x?xml>
 <fo:block font-family="Arial Black" text-decoration="underline" font-size="17pt" space-before="0.2in" text-align="center">WORK ORDER</fo:block>
        <fo:block font-weight="bold" text-decoration="underline" font-size="12pt" space-before="0.1in" space-after="0.2in" text-align="center"><#if workorder.workOrderTypeId == "NEW_PROD">NEW PRODUCT DEVELOPMENT<#else>${(workOrderType.get("description",locale))?default(workorder.workOrderTypeId!)}</#if></fo:block>
<fo:table table-layout="fixed" width="100%" font-size="8pt" border-collapse="collapse" space-after="0.2in">
    <fo:table-column column-width="50%"/>
    <fo:table-column column-width="50%"/>
 
    <fo:table-body>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block font-weight="bold">Work Order No:</fo:block>
                <fo:block>${workorder.workOrderId!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block font-weight="bold">Customer Name:</fo:block>
                <fo:block>${toParty.firstName!""} ${toParty.lastName!""}</fo:block>
            </fo:table-cell>
           
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block font-weight="bold">Work Order Date:</fo:block>
                <fo:block>${(workorder.workOrderDate?string("dd/MM/yyyy"))!}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block font-weight="bold">Purchase Order No</fo:block>
                <fo:block>${workorder.customerPo!""}</fo:block>
            </fo:table-cell>
        </fo:table-row>
        <fo:table-row>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block font-weight="bold">Project:</fo:block>
                <fo:block>${workorder.project!""}</fo:block>
            </fo:table-cell>
            <fo:table-cell border="1pt solid black" padding="4pt">
                <fo:block font-weight="bold">Purchase Date:</fo:block>
                <fo:block>${(workorder.customerPoDate?string("dd/MM/yyyy"))!}</fo:block>
            </fo:table-cell>
           
        </fo:table-row>
    </fo:table-body>
</fo:table>


</#escape>
