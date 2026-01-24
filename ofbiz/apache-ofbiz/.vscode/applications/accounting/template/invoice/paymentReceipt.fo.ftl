
<#escape x as x?xml>
    <fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt" text-decoration="underline">RECEIPT ADVICE</fo:block>
    <fo:table table-layout="fixed" width="100%" font-size="9pt">
        <fo:table-column column-width="100%"/>
            <fo:table-body>
                <fo:table-row border="0.5pt solid black"  >
                    <fo:table-cell >
                            <fo:block >
                        <fo:table  font-size="9pt">
                            <fo:table-column column-width="50%"/>
                            <fo:table-column column-width="50%"/>
                                <fo:table-body>
                                <fo:table-row >
                                    <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                        <fo:block  line-height="10pt" font-weight="bold">PARTY:</fo:block>
                                        <fo:block  line-height="10pt">${paymentdetail.partyIdFrom!""}</fo:block>
                                    </fo:table-cell>
                                    <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                        <fo:block  line-height="10pt" font-weight="bold">AMOUNT RECEIVED :</fo:block>
                                        <fo:block  line-height="10pt">${paymentdetail.amount!""}</fo:block>
                                    </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                    <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                        <fo:block  line-height="10pt" font-weight="bold">MODE OF PAYMENT:</fo:block>
                                        <fo:block  line-height="10pt">${paymentdetail.paymentMethodTypeId!""}</fo:block>
                                    </fo:table-cell>
                                    <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                        <fo:block  line-height="10pt" font-weight="bold">INSTRUMENT NO: </fo:block>
                                        <fo:block  line-height="10pt"></fo:block>
                                    </fo:table-cell>
                                    </fo:table-row>
                                    <fo:table-row >
                                    <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                        <fo:block  line-height="10pt" font-weight="bold">INSTRUMENT DATE :</fo:block>
                                        <fo:block  line-height="10pt"></fo:block>
                                    </fo:table-cell>
                                    <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                        <fo:block  line-height="10pt" font-weight="bold">REMARKS :</fo:block>
                                        <fo:block  line-height="10pt">${paymentdetail.orderNumber}</fo:block>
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
                <fo:table-row border="0.5pt solid black"  >
                    <fo:table-cell >
                            <fo:block >
                            <fo:table  font-size="9pt">
                                <fo:table-column column-width="50%"/>
                                <fo:table-column column-width="50%"/>
                                    <fo:table-body>
                                    <fo:table-row >
                                        <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                            <fo:block  line-height="10pt" font-weight="bold">RECEIPT ADVICE NO :</fo:block>
                                            <fo:block  line-height="10pt">${paymentdetail.paymentId!""}</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                            <fo:block  line-height="10pt" font-weight="bold">RECEIPT ADVICE DATE :</fo:block>
                                            <fo:block  line-height="10pt">${paymentdetail.createdStamp!""}</fo:block>
                                        </fo:table-cell>
                                        </fo:table-row>
                                    </fo:table-body>
                                </fo:table>
                            </fo:block>
                    </fo:table-cell>
                </fo:table-row>
        </fo:table-body>
    </fo:table>
    <fo:block text-align="center" font-weight="bold" font-size="12pt" space-after="2pt" >Invoice Details</fo:block>
     <fo:table table-layout="fixed" width="100%" font-size="9pt" >
        <fo:table-column column-width="100%"/>
            <fo:table-body>
                <fo:table-row border="0.5pt solid black"  >
                    <fo:table-cell >
                            <fo:block >
                            <fo:table  font-size="9pt">
                                <fo:table-column column-width="10%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="20%"/>
                                <fo:table-column column-width="10%"/>
                                <fo:table-header height="14px">
                                    <fo:table-row border="0.5pt solid black" >
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                                        <fo:block font-weight="bold">S.No</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                                        <fo:block font-weight="bold">Invoice No</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold" text-align="center">
                                        <fo:block font-weight="bold" text-align="right">Invoice Date</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                                        <fo:block font-weight="bold" text-align="right">Invoice Amount</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                                        <fo:block font-weight="bold" text-align="right">Settled Amount</fo:block>
                                        </fo:table-cell>
                                        <fo:table-cell padding="5pt" border="0.5pt solid black" font-weight="bold">
                                        <fo:block font-weight="bold" text-align="right">Outstanding Amount</fo:block>
                                        </fo:table-cell>
                                    </fo:table-row>
                                </fo:table-header>
                                    <fo:table-body>
                                        <#if paymentandinvoice?has_content>
                                        <#list paymentandinvoice as paymentInvoicedetail>
                                            <fo:table-row >
                                                <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail_index + 1}</fo:block>   
                                                </fo:table-cell>
                                                <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                                <fo:block  line-height="10pt">${paymentInvoicedetail.invoiceId!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail.invoiceDate!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail.paymentId!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                                    <fo:block  line-height="10pt">${paymentInvoicedetail.paymentId!""}</fo:block>
                                                </fo:table-cell>
                                                <fo:table-cell  padding="2pt" text-align="left"  border="0.5pt solid black">
                                                <fo:block  line-height="10pt">${paymentInvoicedetail.paymentId!""}</fo:block>
                                                </fo:table-cell>
                                            </fo:table-row>
                                        </#list>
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
</#escape>