<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->
<#escape x as x?xml>
<fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format"
    <#-- inheritance -->
    <#if defaultFontFamily?has_content>font-family="${defaultFontFamily}"</#if>>
  <fo:layout-master-set>
    <fo:simple-page-master master-name="simple-portrait"
        page-width="${pageLayoutWidth?default("8.5in")}" page-height="11in"
        margin-top="0.3in" margin-bottom="0.3in"
        margin-left="0.4in" margin-right="0.3in">
      <fo:region-body margin-left="<#if isQspDoc?? && isQspDoc == "Y">0.2in</#if>" margin-top="<#if isQspDoc?? && isQspDoc == "Y">1.2in<#else>1in</#if>" margin-bottom="0.5in"/>
      <fo:region-before extent="1in"/>
      <fo:region-after extent="0.5in"/>
    </fo:simple-page-master>
    <fo:simple-page-master master-name="simple-landscape"
        page-width="${pageLayoutWidth?default("27in")}" page-height="${pageLayoutHeight?default("11.5in")}"
        margin-top="0.3in" margin-bottom="0.3in"
        margin-left="0.4in" margin-right="0.6in">
      <fo:region-body margin-top="1in" margin-bottom="0.5in"/>
      <fo:region-before extent="1in"/>
      <fo:region-after extent="0.5in"/>
    </fo:simple-page-master>
  </fo:layout-master-set>

  <fo:page-sequence master-reference="${pageLayoutName?default("simple-portrait")}" font-size="8pt">
    <#-- Header -->
    <#-- The elements it it are positioned using a table composed by one row
         composed by two cells (each 50% of the total table that is 100% of the page):
         in the left side cell we put the logo
         in the right side cell we put the title, username and date
    -->
    <fo:static-content flow-name="xsl-region-before" font-size="${headerFontSize?default("8pt")}">
    
  <#if isQspDoc?? && isQspDoc == "Y">

    <!--  QSP CUSTOM HEADER -->
    <fo:block>
  <fo:table width="100%" table-layout="fixed" border="1pt solid black" >
    <fo:table-column column-width="18%"/>
    <fo:table-column column-width="52%"/>
    <fo:table-column column-width="30%"/>

    <fo:table-body>
      <fo:table-row >

        <!-- LOGO -->
        <fo:table-cell padding="6pt" display-align="center" border-right="1pt solid black">
          <fo:block text-align="center">
            <#if logoImageUrl??>
              <fo:external-graphic src="${logoImageUrl}"
                                   height="48px"
                                   content-height="scale-to-fit"/>
            </#if>
          </fo:block>
        </fo:table-cell>

        <!-- TITLE -->
        <fo:table-cell padding="6pt" display-align="center" border-right="1pt solid black">
          <fo:block text-align="center"
                    font-size="13pt"
                    font-weight="bold"
                    letter-spacing="0.5pt">
            QUALITY SYSTEM PROCEDURE
          </fo:block>
          <fo:block text-align="center"
                    font-size="13pt"
                    space-before="2pt">
            ${qspOutputTitle.department!""}
          </fo:block>
        </fo:table-cell>

        <!-- DOCUMENT DETAILS -->
        <fo:table-cell >
<fo:table width="100%" table-layout="fixed" >

  <fo:table-column column-width="45%"/>
  <fo:table-column column-width="55%"/>

  <fo:table-body>

    <!-- Doc No -->
    <fo:table-row>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt" font-weight="bold">Doc No</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt">: ${qspOutputTitle.docId!""}</fo:block>
      </fo:table-cell>
    </fo:table-row>

    <!-- Issue No / Date -->
    <fo:table-row>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt" font-weight="bold">Issue No / Date</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt">
          : ${qspOutputTitle.issueNo!""} / ${qspOutputTitle.issueDate!""}
        </fo:block>
      </fo:table-cell>
    </fo:table-row>

    <!-- Rev No / Date -->
    <fo:table-row>
      <fo:table-cell border="1pt solid black" padding="4pt">
        <fo:block font-size="8.5pt" font-weight="bold">Rev No / Date</fo:block>
      </fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="4pt">
        <fo:block font-size="8.5pt">
          : ${qspOutputTitle.revision!""} / ${qspOutputTitle.saveDate!""}
        </fo:block>
      </fo:table-cell>
    </fo:table-row>

  </fo:table-body>
</fo:table>


          <fo:block font-size="8pt"
                    font-weight="bold"
                    space-before="4pt"
                    text-align="center">
            Page <fo:page-number/> of
            <fo:page-number-citation ref-id="theEnd"/>
          </fo:block>

        </fo:table-cell>

      </fo:table-row>
    </fo:table-body>
  </fo:table>
    </fo:block>
  <#elseif preFeasibility?has_content>
     <fo:block>
  <fo:table width="100%" table-layout="fixed" border="1pt solid black" >
    <fo:table-column column-width="18%"/>
    <fo:table-column column-width="52%"/>
    <fo:table-column column-width="30%"/>

    <fo:table-body>
      <fo:table-row >

        <!-- LOGO -->
        <fo:table-cell padding="6pt" display-align="center" border-right="1pt solid black">
          <fo:block text-align="center">
            <#if logoImageUrl??>
              <fo:external-graphic src="${logoImageUrl}"
                                   height="48px"
                                   content-height="scale-to-fit"/>
            </#if>
          </fo:block>
        </fo:table-cell>

        <!-- TITLE -->
        <fo:table-cell padding="6pt" display-align="center" border-right="1pt solid black">
          <fo:block text-align="center"
                    font-size="13pt"
                    font-weight="bold"
                    letter-spacing="0.5pt">
            Pre Feasibility Report
          </fo:block>
         
        </fo:table-cell>

        <!-- DOCUMENT DETAILS -->
        <fo:table-cell >
<fo:table width="100%" table-layout="fixed" >

  <fo:table-column column-width="45%"/>
  <fo:table-column column-width="55%"/>

  <fo:table-body>

    <!-- Doc No -->
    <fo:table-row>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt" font-weight="bold">Formate No</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt">IY / NPD / D / R / 03 </fo:block>
      </fo:table-cell>
    </fo:table-row>

    <!-- Issue No / Date -->
    <fo:table-row>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt" font-weight="bold">Rev No / Date</fo:block>
      </fo:table-cell>
      <fo:table-cell padding="4pt" border="1pt solid black">
        <fo:block font-size="8.5pt">
           06 / 16.09.2024
        </fo:block>
      </fo:table-cell>
    </fo:table-row>

    <!-- Rev No / Date -->
    <fo:table-row>
      <fo:table-cell border="1pt solid black" padding="4pt">
        <fo:block font-size="8.5pt" font-weight="bold">Doc No</fo:block>
      </fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="4pt">
        <fo:block font-size="8.5pt">
          ${feasibility.docId!""}
        </fo:block>
      </fo:table-cell>
    </fo:table-row>
    <fo:table-row>
      <fo:table-cell border="1pt solid black" padding="4pt">
        <fo:block font-size="8.5pt" font-weight="bold">Doc Type</fo:block>
      </fo:table-cell>
      <fo:table-cell border="1pt solid black" padding="4pt">
        <fo:block font-size="8.5pt">
          ${feasibility.revNo!""}
        </fo:block>
      </fo:table-cell>
    </fo:table-row>
  </fo:table-body>
</fo:table>
        </fo:table-cell>

      </fo:table-row>
    </fo:table-body>
  </fo:table>
    </fo:block>
  <#else>
      <fo:table table-layout="fixed">
        <fo:table-column column-number="1" column-width="proportional-column-width(50)"/>
        <fo:table-column column-number="2" column-width="proportional-column-width(50)"/>
        <fo:table-body>
          <fo:table-row>
            <fo:table-cell>
              <fo:block>
                <#if logoImageUrl??>
                  <fo:external-graphic src="${logoImageUrl}" overflow="hidden" height="60px"
                      content-height="scale-to-fit"/>
                </#if>
              </fo:block>
            </fo:table-cell>
          <!--  <fo:table-cell >
              <#-- The title of the report -->
              <#if ender?has_content>
              <fo:block text-align="end">
                <fo:block font-weight="bold" text-decoration="underline" space-after="0.03in">
                  <#if titleProperty??>${uiLabelMap.get(titleProperty)}<#else>${title!}</#if>
                </fo:block>
                <#-- Username and date -->
                <fo:list-block provisional-distance-between-starts="1in">
                  <fo:list-item>
                    <fo:list-item-label>
                      <fo:block font-weight="bold"></fo:block>
                    </fo:list-item-label>
                    <fo:list-item-body start-indent="body-start()">
                      <fo:block><#if currentOrganization??>${uiLabelMap.CommonCompany}: ${currentOrganization.groupName}</#if></fo:block>
                    </fo:list-item-body>
                  </fo:list-item>
                  <fo:list-item>
                    <fo:list-item-label>
                      <fo:block font-weight="bold"></fo:block>
                    </fo:list-item-label>
                    <fo:list-item-body start-indent="body-start()">
                      <fo:block><#if userLogin??>${uiLabelMap.CommonUsername} : ${userLogin.userLoginId!}</#if></fo:block>
                    </fo:list-item-body>
                  </fo:list-item>
                  <fo:list-item>
                    <fo:list-item-label>
                      <fo:block font-weight="bold"></fo:block>
                    </fo:list-item-label>
                    <fo:list-item-body start-indent="body-start()">
                      <fo:block>${uiLabelMap.CommonDate} : ${nowTimestamp!}</fo:block>
                    </fo:list-item-body>
                  </fo:list-item>
                </fo:list-block>
              </fo:block>
              <#else>
                <fo:block font-weight="bold" text-decoration="underline" space-after="0.03in">
                  <#if titleProperty??>${uiLabelMap.get(titleProperty)}<#else>${title!}</#if>
                </fo:block>
                <#-- Username and date -->
                <fo:list-block provisional-distance-between-starts="1in">
                  <fo:list-item>
                    <fo:list-item-label>
                      <fo:block font-weight="bold">${uiLabelMap.CommonCompany} :</fo:block>
                    </fo:list-item-label>
                    <fo:list-item-body start-indent="body-start()">
                      <fo:block><#if currentOrganization??> ${currentOrganization.partyId} - ${currentOrganization.groupName}</#if></fo:block>
                    </fo:list-item-body>
                  </fo:list-item>
                  <fo:list-item>
                    <fo:list-item-label>
                      <fo:block font-weight="bold">${uiLabelMap.CommonUsername}</fo:block>
                    </fo:list-item-label>
                    <fo:list-item-body start-indent="body-start()">
                      <fo:block><#if userLogin??>${userLogin.userLoginId!}</#if></fo:block>
                    </fo:list-item-body>
                  </fo:list-item>
                  <fo:list-item>
                    <fo:list-item-label>
                      <fo:block font-weight="bold">${uiLabelMap.CommonDate}</fo:block>
                    </fo:list-item-label>
                    <fo:list-item-body start-indent="body-start()">
                      <fo:block>${nowTimestamp!}</fo:block>
                    </fo:list-item-body>
                  </fo:list-item>
                </fo:list-block>
              </#if>
            </fo:table-cell> -->
          </fo:table-row>
        </fo:table-body>
      </fo:table>
      </#if>
    </fo:static-content>

    <#-- Footer -->
    <fo:static-content flow-name="xsl-region-after" font-size="${footerFontSize?default("8pt")}">

    
  <#if isQspDoc?? && isQspDoc == "Y">

    <!-- QSP CUSTOM FOOTER -->
      <fo:table width="100%" table-layout="fixed" border="0.75pt solid black">
        <fo:table-column column-width="20%"/>
        <fo:table-column column-width="60%"/>
        <fo:table-column column-width="20%"/>

        <fo:table-body>
          <fo:table-row >
            <fo:table-cell>
            <fo:table width="100%" table-layout="fixed" border="1pt solid black">
              <fo:table-body>
                <fo:table-row >
                <fo:table-cell border="1pt solid black" padding="2pt">
                    <fo:block font-weight="bold">Prepared By</fo:block>
                </fo:table-cell>
                </fo:table-row>
                <fo:table-row >
                <fo:table-cell border="1pt solid black">
                <#if qspOutputTitle.preparedBy?has_content>
                  <fo:block padding="8pt">${qspOutputTitle.preparedBy!" "}</fo:block>
                <#else>
                  <fo:block padding="8pt" visibility="hidden">demo</fo:block>
                </#if>
                </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
              </fo:table>
            </fo:table-cell>

            <fo:table-cell padding="6pt">
              <fo:block font-weight="bold" text-align="center">IYAPPAN ENGINEERING INDUSTRIES PVT LTD</fo:block>
            </fo:table-cell>

            <fo:table-cell>
            <fo:table width="100%" table-layout="fixed" border="0.75pt solid black">
              <fo:table-body>
                <fo:table-row >
                  <fo:table-cell border="1pt solid black" padding="2pt">
                    <fo:block font-weight="bold">Approved By</fo:block>
                  </fo:table-cell>
                </fo:table-row>
                <fo:table-row >
                  <fo:table-cell border="1pt solid black">
                    <#if qspOutputTitle.approvedBy?has_content>
                  <fo:block padding="8pt">${qspOutputTitle.approvedBy!" "}</fo:block>
                <#else>
                  <fo:block visibility="hidden" padding="8pt">demo</fo:block>
                </#if>
                  </fo:table-cell>
                </fo:table-row>
              </fo:table-body>
              </fo:table>
            </fo:table-cell>
          </fo:table-row>
        </fo:table-body>
      </fo:table>
  <#else>
      <fo:block text-align="center" border-top="thin solid black" padding="3pt">${uiLabelMap.CommonPage}
        <fo:page-number/> ${uiLabelMap.CommonOf}
        <fo:page-number-citation ref-id="theEnd"/>
      </fo:block>
    </#if>  
    </fo:static-content>

    <#-- Body -->
    <fo:flow flow-name="xsl-region-body" font-size="${bodyFontSize?default("8pt")}">
      ${sections.render("body")}
      <fo:block id="theEnd"/>
    </fo:flow>
  </fo:page-sequence>
</fo:root>
</#escape>