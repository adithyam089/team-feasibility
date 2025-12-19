<#assign months=["Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec","Jan","Feb","Mar"] />


<!-- ================= MAIN TABLE ================= -->
<fo:table width="100%" table-layout="fixed" border="0.5pt solid black">


<!-- Columns -->
<fo:table-column column-width="0.7cm"/>
<fo:table-column column-width="4.5cm"/>
<fo:table-column column-width="2cm"/>
<fo:table-column column-width="1.5cm"/>
<fo:table-column column-width="1.5cm"/>
<#list months as m>
<fo:table-column column-width="1.3cm"/>
</#list>

<!-- ================= TABLE HEADER ================= -->
<fo:table-header>
<fo:table-row background-color="#E6E6E6">
<#list ["#","Parameter","Frequency","UOM","Target"] as h>
<fo:table-cell border="0.5pt solid black">
<fo:block font-weight="bold" text-align="center">${h}</fo:block>
</fo:table-cell>
</#list>
<#list months as m>
<fo:table-cell border="0.5pt solid black">
<fo:block font-weight="bold" text-align="center">${m}</fo:block>
</fo:table-cell>
</#list>
</fo:table-row>
</fo:table-header>


<!-- ================= TABLE BODY ================= -->
<fo:table-body>


<#macro processRow title>
<fo:table-row>
<fo:table-cell number-columns-spanned="17" border="0.5pt solid black" background-color="#F2F2F2">
<fo:block font-weight="bold" text-align="center">Process : ${title}</fo:block>
</fo:table-cell>
</fo:table-row>
</#macro>


<#macro dataRow no name freq uom target code>
<fo:table-row>
<fo:table-cell border="0.5pt solid black"><fo:block text-align="center">${no}</fo:block></fo:table-cell>
<fo:table-cell border="0.5pt solid black"><fo:block>${name}</fo:block></fo:table-cell>
<fo:table-cell border="0.5pt solid black"><fo:block text-align="center">${freq}</fo:block></fo:table-cell>
<fo:table-cell border="0.5pt solid black"><fo:block text-align="center">${uom}</fo:block></fo:table-cell>
<fo:table-cell border="0.5pt solid black">
<fo:block text-align="center" font-weight="bold">${target}</fo:block>
</fo:table-cell>
<#list months as m>
<fo:table-cell border="0.5pt solid black">
<fo:block text-align="center">${(mopMap[code][m])!""}</fo:block>
</fo:table-cell>
</#list>
</fo:table-row>
</#macro>


<@processRow "HR &amp; Training" />
<@dataRow 1 "Absenteeism" "Monthly" "%" 2 "absenteeism" />
<@dataRow 2 "Accident" "Monthly" "Nos" 0 "accident" />
<@dataRow 3 "Training Plan vs Actual" "Monthly" "%" 100 "training" />


<@processRow "MR" />
<@dataRow 4 "No Of NC's" "Once in 6 Months" "Nos" 0 "ncs" />
<@dataRow 5 "MRM Plan vs Actual" "Once in 6 Months" "%" 100 "mrm" />
<@processRow "Supplier Selection &amp; Purchasing" />
<@dataRow 6 "Supplier Performance" "Monthly" "%" 100 "sp" />
<@dataRow 7 "Supplier Audit Plan vs Actual" "Yearly" "%" 100 "sap" />
<@dataRow 8 "Inventory Turnover" "Monthly" "%" 100 "inventryTurover" />
<@dataRow 9 "Excess Freight" "Monthly" "Rs" "0.1%" "excessFreight" />


<@processRow "Production" />
<@dataRow 10 "Production Plan vs Actual" "Monthly" "%" 90 "productionPlanVsActual" />
<@dataRow 11 "Process Validation Plan vs Actual" "Yearly" "%" 100 "processValidation" />
<@dataRow 12 "Capacity Utilisation" "Monthly" "%" 70 "capacity" />
<@dataRow 13 "OEE Calculation" "Monthly" "%" 70 "oeeCalc" />


<@processRow "Maintenance" />
<@dataRow 14 "Preventive Maintenance Plan vs Actual" "Quarterly &amp; Yearly" "Nos" 0 "preventive" />
<@dataRow 15 "Breakdown Hrs" "Monthly" "Hrs" 4 "breakdownHrs" />


<@processRow "Quality" />
<@dataRow 16 "In-House Rejection" "Monthly" "%" 2 "inhouseRejection" />
<@dataRow 17 "In-House Rework" "Monthly" "%" 1 "inhouseRework" />
<@dataRow 18 "Calibration Plan vs Actual" "Yearly" "%" 100 "calibration" />
<@dataRow 19 "Customer Complaints" "Monthly" "Nos" 0 "customerComplaints" />


<@processRow "Marketing" />
<@dataRow 20 "Customer Satisfaction Survey" "Once in Year" "%" 85 "custSatisfaction" />
<@dataRow 21 "Enquiry vs Order Conversion" "Yearly" "Nos" 10 "enquiry" />
<@dataRow 22 "Schedule vs Delivery" "Monthly" "%" 100 "scheduleVsDelivery" />
<@dataRow 23 "Sales Turnover" "Monthly" "Cr" 1.0 "salesTurnover" />


<@processRow "Stores" />
<@dataRow 24 "Physical Stock vs Book Stock Variation" "Monthly" "%" 1 "stock" />


<@processRow "New Product Development" />
<@dataRow 25 "NPD Plan vs Actual" "Once in 3 Months" "%" 90 "npd" />


<@processRow "Continual Improvements" />
<@dataRow 26 "No. of Continual Improvements" "Once in 6 Months" "Nos" 2 "noOfContinual" />


</fo:table-body>
</fo:table>


<fo:block id="end"/>


<!-- ================= SIGNATURE ================= -->
<fo:block margin-top="1cm">
<fo:table width="100%">
<fo:table-body>
<fo:table-row>
<fo:table-cell><fo:block>Checked By</fo:block></fo:table-cell>
<fo:table-cell><fo:block>Reviewed By</fo:block></fo:table-cell>
<fo:table-cell><fo:block>Approved By</fo:block></fo:table-cell>
</fo:table-row>
</fo:table-body>
</fo:table>
</fo:block>