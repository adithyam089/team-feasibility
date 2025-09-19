<div class="screenlet">
    <div class="screenlet-title-bar">
        <div class="boxlink">
            <#if "Y" == maySelectItems?default("N")>
                <a href="javascript:document.addCommonToCartForm.add_all.value='true';document.addCommonToCartForm.submit()" class="buttontext">${uiLabelMap.OrderAddAllToCart}</a>
            </#if>
        </div>
    </div>

    <div class="screenlet-body">
        <table cellspacing="0" class="basic-table" style="border-collapse:collapse; width:100%;">
            <colgroup>
                <col style="width:10%">
                <col style="width:10%">
                <col style="width:45%">
                <col style="width:15%">
                <col style="width:20%">
            </colgroup>

            <tr valign="bottom" class="header-row">
                <td align="center" style="border:1px solid black">Item No</td>
                <td align="center" style="border:1px solid black">Item Name</td>
                <td align="center" style="border:1px solid black">Item Description</td>
                <td align="center" style="border:1px solid black">${uiLabelMap.ProductQuantity}</td>
                <td align="center" style="border:1px solid black">Remarks</td>
            </tr>

                    
                    <#if itemData?has_content>
                        <#list itemData as quoteItem>
                            <#if quoteItem.productId??>
                                <#assign product = quoteItem.getRelatedOne("Product", false)>  
                            <tr>
                                <td padding="6pt" border="1pt solid black">
                                    <fo:block>${quoteItem.custRequestItemSeqId}</fo:block>
                                </td>
                                 <td padding="6pt" border="1pt solid black">
                                    <fo:block>${quoteItem.custRequestItemSeqId}</fo:block>
                                </td>                               
                                <td padding="6pt"  border="1pt solid black" >
                                    ${(product.internalName)!} [${quoteItem.productId!}] Drawing No: ${(product.productName)!} Description: ${(product.partDescription)!}
                                
                                </td>
                                <td padding="6pt" border="1pt solid black">
                                    ${quoteItem.quantity!}
                                </td>
                                <td padding="6pt" border="1pt solid black">
                                    <fo:block>${quoteItem.custRequestItemSeqId}</fo:block>
                                </td>                        
                            <tr>
                            </#if>
                        </#list>
                    <#else>
                      <tr>
                         <td number-columns-spanned="3" border='1pt solid black' padding="2pt" >
                            No Item Found
                         <td>
                      </tr>
                    </#if>
        </table>
    </div>
</div>
