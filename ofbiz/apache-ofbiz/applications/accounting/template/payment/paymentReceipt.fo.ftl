
<#escape x as x?xml>
    <fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt" text-decoration="underline">RECEIPT ADVICE</fo:block>
    <fo:table table-layout="fixed" width="100%" font-size="9pt">
        <fo:table-column column-width="100%"/>
            <fo:table-body>
                <fo:table-row >
                    <fo:table-cell >
                            <fo:block >
                        <fo:table  font-size="9pt">
                            <fo:table-column column-width="25%"/>
                            <fo:table-column column-width="50%"/>
                                <fo:table-body>
                                    <fo:table-row >
                                        <fo:table-cell  padding="4pt" text-align="left"  >
                                            <fo:block  line-height="10pt" font-weight="bold">PARTY</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="4pt" text-align="left" >
                                            <fo:block  line-height="10pt">: ${payment.partyIdFrom!""}</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell  padding="4pt" text-align="left"  >
                                            <fo:block  line-height="10pt" font-weight="bold">AMOUNT RECEIVED </fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt">: ${payment.amount!""}</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt" font-weight="bold">MODE OF PAYMENT</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt">: ${payment.paymentMethodTypeId!""}</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt" font-weight="bold">INSTRUMENT NO </fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt">:</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt" font-weight="bold">INSTRUMENT DATE</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt">:</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt" font-weight="bold">REMARKS </fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="4pt" text-align="left">
                                            <fo:block  line-height="10pt">:</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                </fo:table-body>
                            </fo:table>
                        </fo:block>
                </fo:table-cell>
            </fo:table-row>
        </fo:table-body>
    </fo:table>
    <fo:table table-layout="fixed" width="100%" font-size="9pt" text-align="right">
        <fo:table-column column-width="100%"/>
            <fo:table-body>
                <fo:table-row>
                    <fo:table-cell >
                            <fo:block >
                            <fo:table  font-size="9pt">
                                <fo:table-column column-width="80%"/>
                                <fo:table-column column-width="20%"/>
                                    <fo:table-body>
                                    <fo:table-row >
                                        <fo:table-cell  padding="2pt" text-align="right">
                                            <fo:block  line-height="10pt" font-weight="bold">RECEIPT ADVICE NO :</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="2pt" text-align="left">
                                            <fo:block  line-height="10pt">${payment.paymentId!""}</fo:block>
                                        </fo:table-cell>
                                        </fo:table-row>
                                        <fo:table-row >
                                            <fo:table-cell  padding="2pt" text-align="right">
                                                <fo:block  line-height="10pt" font-weight="bold">RECEIPT ADVICE DATE :</fo:block>
                                            </fo:table-cell>
                                            <fo:table-cell  padding="2pt" text-align="left">
                                                <fo:block  line-height="10pt">${payment.createdStamp?string("dd/MM/yyyy")!""}</fo:block>
                                            </fo:table-cell>
                                        </fo:table-row>
                                    </fo:table-body>
                                </fo:table>
                            </fo:block>
                    </fo:table-cell>
                </fo:table-row>
        </fo:table-body>
    </fo:table>
    <fo:block text-align="center" font-weight="bold" font-size="12pt" space-before="20pt" space-after="2pt" >Invoice Details</fo:block>
     <fo:table table-layout="fixed" width="100%" font-size="9pt" >
        <fo:table-column column-width="100%"/>
            <fo:table-body>
                <fo:table-row border="0.5pt solid black"  >
                    <fo:table-cell >
                            <fo:block >
                            <fo:table  font-size="9pt">
                                <fo:table-column column-width="5%"/>
                                <fo:table-column column-width="15%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-header height="14px">
                                    <fo:table-row border="0.5pt solid black" >
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                                        <fo:block font-weight="bold">S.No</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                                        <fo:block font-weight="bold">Invoice No</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                                        <fo:block font-weight="bold" >Invoice Date</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                                        <fo:block font-weight="bold" >Invoice Amount</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                                        <fo:block font-weight="bold" >Settled Amount</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                                        <fo:block font-weight="bold" >Outstanding Amount</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                </fo:table-header>
                                    <fo:table-body>
                                        <#if invoices?has_content>
                                        <#list invoices as paymentInvoicedetail>
                                            <fo:table-row >
                                                <fo:table-cell  padding="4pt" text-align="left"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail_index + 1}</fo:block>   
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="center"  border="0.5pt solid black">
                                                <fo:block  line-height="10pt">${paymentInvoicedetail.invoiceId!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="center"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail.data?string("dd/MM/yyyy")!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="right"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail.invoiceTotal!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="right"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail.settledAmount!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="center"  border="0.5pt solid black">
                                                <fo:block  line-height="10pt">${(paymentInvoicedetail.invoiceTotal!0) - (paymentInvoicedetail.settledAmount!0)}</fo:block>
                                                </fo:table-cell>
                                            </fo:table-row>
                                        </#list>
                                         <fo:table-row >
                                                <fo:table-cell  padding="4pt" text-align="left"  >
                                                    <fo:block  line-height="10pt"></fo:block>   
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="center" >
                                                <fo:block  line-height="10pt"></fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="center"  >
                                                    <fo:block  line-height="10pt">Total</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="right"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${invoiceTotalAmount!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="right"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentTotal!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="4pt" text-align="center"  border="0.5pt solid black">
                                                <fo:block  line-height="10pt"></fo:block>
                                                </fo:table-cell>
                                            </fo:table-row>
                                        <#else>
                                        <fo:table-row >
                                        </fo:table-row>
                                        </#if>
                                        
                                    </fo:table-body>
                                </fo:table>
                            </fo:block>
                    </fo:table-cell>
                </fo:table-row>
        </fo:table-body>
    </fo:table>
    <fo:block text-align="center" font-weight="bold" font-size="12pt" space-before="20pt" space-after="2pt" >Deductions</fo:block>
    <#if paymentAttributes?has_content>
    <fo:table  font-size="9pt">
        <fo:table-column column-width="5%"/>
        <fo:table-column column-width="20%"/>
        <fo:table-column column-width="25%"/>
        <fo:table-column column-width="50%"/>
        <fo:table-header height="14px">
            <fo:table-row border="0.5pt solid black" >
                <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                    <fo:block font-weight="bold">S.No</fo:block>
                </fo:table-cell>
                <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                    <fo:block font-weight="bold">Deduction Type</fo:block>
                </fo:table-cell>
                <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                     <fo:block font-weight="bold" >Amount</fo:block>
                </fo:table-cell> 
                <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                     <fo:block font-weight="bold" >Remarks</fo:block>
                </fo:table-cell>                     
            </fo:table-row>
        </fo:table-header>
        <fo:table-body>
        <#list paymentAttributes as data>
        <#assign termType = data.getRelatedOne("DeductionType", false)!>
            <fo:table-row >
                <fo:table-cell  padding="4pt" text-align="left" border="0.5pt solid black" >
                    <fo:block  line-height="10pt" font-weight="bold">${data_index + 1}</fo:block>
                </fo:table-cell>
                <fo:table-cell  padding="4pt" text-align="left" border="0.5pt solid black">
                    <fo:block  line-height="10pt"> ${termType.get("description", locale)!} </fo:block>
                </fo:table-cell>
                <fo:table-cell  padding="4pt" text-align="left" border="0.5pt solid black">
                    <fo:block  line-height="10pt">${data.amount!""}</fo:block>
                </fo:table-cell>
                 <fo:table-cell  padding="4pt" text-align="left" border="0.5pt solid black">
                    <fo:block  line-height="10pt">${data.description!""}</fo:block>
                </fo:table-cell>
            </fo:table-row>  
        </#list>                          
        </fo:table-body>
    </fo:table>
    </#if>
</#escape>