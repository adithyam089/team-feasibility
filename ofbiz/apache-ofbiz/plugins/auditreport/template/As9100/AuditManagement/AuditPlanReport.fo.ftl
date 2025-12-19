            <fo:table width="100%" table-layout="fixed" border="1pt solid black">
                <fo:table-column column-width="15%"/>
                <fo:table-column column-width="70%"/>
                <fo:table-column column-width="15%"/>

                <fo:table-body>
                    <fo:table-row height="40pt">
            <!-- Logo -->
            <fo:table-cell padding="6pt" display-align="center">
                <fo:block>
                    <fo:external-graphic 
                        src="<@ofbizContentUrl>/helveticus/images/companyLogo.png</@ofbizContentUrl>" 
                        content-width="1.0in"
                        scaling="uniform"/>
                </fo:block>
            </fo:table-cell>

                <fo:table-cell  display-align="center" border="1pt solid black" font-family="NotoSans">
                        <fo:block text-align="center"
                            font-size="13pt" padding-bottom="4pt" padding-top="6pt"
                            font-weight="bold"  
                            letter-spacing="0.5pt" font-family="Helvetica">
                                INTERNAL AUDIT PLAN
                            </fo:block>
                        </fo:table-cell>

                        <fo:table-cell text-align="center" padding="6pt">
                    <fo:block >
                                Doc No : ${docId!""}
                    </fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </fo:table-body>
            </fo:table>

            <fo:block space-after="10pt"/>

            <!-- ================= MAIN TABLE ================= -->
            <fo:table width="100%" table-layout="fixed" border="1pt solid black" font-size="9pt">

<fo:table-column column-width="3%"/>
<fo:table-column column-width="10%"/>
<#list 1..12 as i>
    <fo:table-column column-width="7.25%"/>
</#list>

                <!-- ================= TABLE HEADER ================= -->
                <fo:table-header>
                    <fo:table-row>
                        <fo:table-cell number-rows-spanned="2" border="1pt solid black">
                            <fo:block text-align="center" font-weight="bold">S.NO</fo:block>
                        </fo:table-cell>
                        <fo:table-cell number-rows-spanned="2" border="1pt solid black">
                            <fo:block text-align="center" font-weight="bold">Department</fo:block>
                        </fo:table-cell>
                        <fo:table-cell number-columns-spanned="12" border="1pt solid black">
                            <fo:block text-align="center" font-weight="bold">
                                YEAR - ${year}
                            </fo:block>
                        </fo:table-cell>
                    </fo:table-row>

                    <fo:table-row >
                        <#list ["JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"] as m>
                            <fo:table-cell border="1pt solid black">
                                <fo:block text-align="center" font-weight="bold">${m}</fo:block>
                            </fo:table-cell>
                        </#list>
                    </fo:table-row>
                </fo:table-header>

                <!-- ================= TABLE BODY ================= -->
                <fo:table-body>
                    <#list departments![] as dept>

                        <!-- ===== PLAN ROW ===== -->
                        <fo:table-row>
                            <fo:table-cell number-rows-spanned="2" border="1pt solid black">
                                <fo:block text-align="center">${dept_index + 1}</fo:block>
                            </fo:table-cell>

                            <fo:table-cell number-rows-spanned="2" border="1pt solid black">
                                <fo:block>${dept.departmentName!}</fo:block>
                            </fo:table-cell>

                            <#list 0..11 as i>
                                <fo:table-cell border="1pt solid black">
                                    <fo:block text-align="center">
                                        <#if dept.planned?? && (dept.planned?size > i)>
                <#if i == 0>
                    <fo:inline font-weight="bold">P </fo:inline>
                </#if>

                <fo:inline>
                    ${(dept.planned[i].plannedDate?date("yyyy-MM-dd")?string("dd-MM-yy"))!""}
                </fo:inline>
                                        </#if>
                                    </fo:block>
                                </fo:table-cell>
                            </#list>
                        </fo:table-row>

                        <!-- ===== ACTUAL ROW ===== -->
                        <fo:table-row>
                            <#list 0..11 as i>
                                <fo:table-cell border="1pt solid black">
                                    <fo:block text-align="center">
                                        <#if dept.actual?? && (dept.actual?size > i)>
                <#if i == 0>
                    <fo:inline font-weight="bold">A </fo:inline>
                </#if>

                <fo:inline>
                    ${(dept.actual[i].actualDate?date("yyyy-MM-dd")?string("dd-MM-yy"))!""}
                </fo:inline>
                                        </#if>
                                    </fo:block>
                                </fo:table-cell>
                            </#list>
                        </fo:table-row>

                    </#list>
                </fo:table-body>
            </fo:table>

            <fo:block space-after="14pt"/>

            <!-- ================= LEGEND ================= -->
            <fo:block>
                PLAN : <fo:inline font-weight="bold">P</fo:inline>
                <fo:leader leader-length="30pt"/>
                ACTUAL : <fo:inline font-weight="bold">A</fo:inline>
            </fo:block>

            <fo:block space-after="20pt"/>

            <!-- ================= SIGNATURE SECTION ================= -->
            <fo:table width="100%" table-layout="fixed">
                <fo:table-column column-width="33%"/>
                <fo:table-column column-width="33%"/>
                <fo:table-column column-width="34%"/>

                <fo:table-body>
                    <fo:table-row>
                        <fo:table-cell>
                            <fo:block>Prepared By</fo:block>
                            <fo:block margin-top="20pt">${preparedBy}</fo:block>
                        </fo:table-cell>

                        <fo:table-cell text-align="center">
                            <fo:block>Reviewed By</fo:block>
                            <fo:block margin-top="20pt">${reviewBy}</fo:block>
                        </fo:table-cell>

                        <fo:table-cell text-align="right">
                            <fo:block>Approved By</fo:block>
                            <fo:block margin-top="20pt">${approveBy}</fo:block>
                        </fo:table-cell>
                    </fo:table-row>
                </fo:table-body>
            </fo:table>