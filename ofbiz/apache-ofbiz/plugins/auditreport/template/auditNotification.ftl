<#--  <#if docType == "config">
<#elseif docType == "plan">

<#elseif docType == "risk">

<#elseif docType == "change">
<#elseif docType == "schedule">
<#elseif docType == "obs">
<#elseif docType == "config">
</#if>  -->
<h3>Approval Request Notification</h3>

<p>Dear <b>${user!}</b>,</p>
<p>
A document has been submitted in the 
<#if docType == "config">
<b>Configuration Management</b>
<#elseif docType == "plan">
Audit Plan
<#elseif docType == "Risk">
Risk Register
<#elseif docType == "change">
Change Management
<#elseif docType == "schedule">
Audit Schedule
<#elseif docType == "obs">
Audit Observation
<#elseif docType == "NC">
Non - Conformance Report
<#elseif docType == "skill">
Skill Matrix
</#if>
 and requires your approval.
Please review the details below.
</p>

<table border="1" cellpadding="6" cellspacing="0">
    <tr>
        <td><b>Document No:</b></td>
        <td>${docId!}</td>
    </tr>
</table>
<br/>
<p>
Please review and take the necessary action at your earliest convenience.
</p>
<br/>

<p>
Regards,<br/>
<b>Iso Audit Team</b>
</p>