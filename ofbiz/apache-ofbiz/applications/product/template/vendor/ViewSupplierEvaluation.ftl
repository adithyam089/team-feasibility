<#assign header = supplierEvaluation!>
<#assign data = supplierEvaluationData!>

<#assign orgTypes = (data.organizationType!'')?split(",")>
<#assign certs = (data.certificationAchieved!'')?split(",")>
<#assign riskVal = (data.riskInvolved!"NO")>

<style>
* { box-sizing:border-box; }
body { margin:0; background:#f4f6f9; font-family:'Segoe UI',Arial,sans-serif;}
.form-container { background:#fff; max-width:1150px; margin:30px auto; padding:35px; border-radius:14px; box-shadow:0 10px 35px rgba(0,0,0,0.08);}
.section-title { background:#d3e4fd; padding:12px 18px; border-left:5px solid #174483; font-weight:600; margin-top:30px; margin-bottom:15px;}
table { width:100%; border-collapse:collapse; margin-bottom:25px; table-layout:fixed;}
th,td { padding:10px; border:1px solid #d9dbdc; }
th { background:#174483; color:#fff; text-align:left;}
input,textarea,select { width:100%; padding:8px; border:1px solid #ccd6e0; border-radius:6px; }
textarea { min-height:70px; resize:vertical; }
.checkbox-group,.radio-group { display:flex; gap:15px; flex-wrap:wrap; }
.readonly input,
.readonly textarea { background:#f8f9fb; opacity:1; }
.form-header { background:#173384; padding:25px; color:#fff; border-radius:12px; margin-bottom:25px; display:flex; justify-content:space-between; flex-wrap:wrap; gap:20px;}
</style>

<div class="form-container">
<form id="supplierEvalForm">

<input type="hidden" name="docNo" value="${header.docNo!}">

<!-- ================= HEADER ================= -->
<div class="form-header">
    <div><b>SUPPLIER EVALUATION & ASSESSMENT FORM</b></div>
   <div>Doc No:<input type="text" name="docNoView" value="${header.docNo!}" readonly></div>
    <div>Revision No:<input type="text" name="revisionNo" value="${header.revisionNo!}"></div>
    <div>Revision Date:<input type="date" name="revisionDate" value="${header.revisionDate?string('yyyy-MM-dd')!}"></div>
    
</div>

<!-- ================= COMPANY DETAILS ================= -->
<div class="section-title">Company Details</div>
<table>
<tr>
<th>Company Name & Address</th>
<th>Contact Person</th>
<th>Designation</th>
<th>Mobile</th>
</tr>
<tr>
<td rowspan="3"><textarea name="companyNameAddress">${header.companyNameAddress!}</textarea></td>
<td><input type="text" name="contactPerson1" value="${header.contactPerson1!}"></td>
<td><input type="text" name="designation1" value="${header.designation1!}"></td>
<td><input type="text" name="mobile1" value="${header.mobile1!}"></td>
</tr>
<tr>
<td><input type="text" name="contactPerson2" value="${header.contactPerson2!}"></td>
<td><input type="text" name="designation2" value="${header.designation2!}"></td>
<td><input type="text" name="mobile2" value="${header.mobile2!}"></td>
</tr>
<tr>
<td><input type="text" name="contactPerson3" value="${header.contactPerson3!}"></td>
<td><input type="text" name="designation3" value="${header.designation3!}"></td>
<td><input type="text" name="mobile3" value="${header.mobile3!}"></td>
</tr>
<tr>
<td><b>Nearest Landmark</b></td>
<td colspan="3"><input type="text" name="nearestLandmark" value="${header.nearestLandmark!}"></td>
</tr>
</table>

<!-- ================= GENERAL INFO ================= -->
<div class="section-title">General Information</div>
<table>
<tr><th>#</th><th>Question</th><th>Evaluation</th></tr>

<tr>
<td>1</td>
<td>Type of Organization</td>
<td>
<div class="checkbox-group">
<label><input type="checkbox" name="organizationType" value="PUBLIC_LTD" <#if orgTypes?seq_contains("PUBLIC_LTD")>checked</#if>> Public Ltd</label>
<label><input type="checkbox" name="organizationType" value="LIMITED" <#if orgTypes?seq_contains("LIMITED")>checked</#if>> Limited</label>
<label><input type="checkbox" name="organizationType" value="PVT_LTD" <#if orgTypes?seq_contains("PVT_LTD")>checked</#if>> Pvt Ltd</label>
<label><input type="checkbox" name="organizationType" value="PARTNERSHIP" <#if orgTypes?seq_contains("PARTNERSHIP")>checked</#if>> Partnership</label>
<label><input type="checkbox" name="organizationType" value="PROPRIETOR" <#if orgTypes?seq_contains("PROPRIETOR")>checked</#if>> Proprietor</label>
</div>
</td>
</tr>

<tr><td>2</td><td>Size of Organization</td>
<td><input type="text" name="organizationSize" value="${data.organizationSize!}"></td></tr>

<tr><td>3</td><td>No of Shifts per Day</td>
<td><input type="number" name="shiftsPerDay" value="${data.shiftsPerDay!}"></td></tr>

<tr><td>4</td><td>Supply & Quality Performance</td>
<td><textarea name="supplyPerformance">${data.supplyPerformance!}</textarea></td></tr>

<tr><td>5</td><td>Supplying Defence / Aerospace?</td>
<td><input type="text" name="defenceSupply" value="${data.defenceSupply!}"></td></tr>

<tr><td>6</td><td>Material in Godown</td>
<td><textarea name="godownMaterial">${data.godownMaterial!}</textarea></td></tr>

<tr><td>7</td><td>Typical Materials</td>
<td><textarea name="typicalMaterial">${data.typicalMaterial!}</textarea></td></tr>

<#assign data = data!{}>

<#-- Safe values -->
<#assign riskVal = (data.riskInvolved!'NO')?trim?upper_case>
<#assign rf = (data.riskFinancial!'')?trim?upper_case>
<#assign rc = (data.riskCapacity!'')?trim?upper_case>
<#assign rq = (data.riskQuality!'')?trim?upper_case>
<#assign rd = (data.riskDelivery!'')?trim?upper_case>

<tr>
    <td>8</td>
    <td>Risk Involved</td>
    <td>

        <!-- Radio Buttons -->
        <div class="radio-group">
            <label>
                <input type="radio"
                       name="riskInvolved"
                       value="NO"
                       onclick="toggleRiskOptions(false)"
                       <#if riskVal == "NO">checked</#if> />
                No
            </label>

            <label>
                <input type="radio"
                       name="riskInvolved"
                       value="YES"
                       onclick="toggleRiskOptions(true)"
                       <#if riskVal == "YES">checked</#if> />
                Yes
            </label>
        </div>

        <!-- Risk Options -->
        <div id="riskOptions"
             style="display:<#if riskVal == 'YES'>block<#else>none</#if>;">
            <div class="checkbox-group">
                <label>
                    <input type="checkbox"
                           name="riskFinancial"
                           value="Y"
                           <#if rf == "Y" || rf == "YES" || rf == "FINANCIAL">checked</#if> />
                    Financial
                </label>

                <label>
                    <input type="checkbox"
                           name="riskCapacity"
                           value="Y"
                           <#if rc == "Y" || rc == "YES" || rc == "CAPACITY">checked</#if> />
                    Capacity
                </label>

                <label>
                    <input type="checkbox"
                           name="riskQuality"
                           value="Y"
                           <#if rq == "Y" || rq == "YES" || rq == "QUALITY">checked</#if> />
                    Quality
                </label>

                <label>
                    <input type="checkbox"
                           name="riskDelivery"
                           value="Y"
                           <#if rd == "Y" || rd == "YES" || rd == "DELIVERY">checked</#if> />
                    Delivery
                </label>
            </div>
        </div>

    </td>
</tr>

</table>

<!-- ================= QUALITY ================= -->
<div class="section-title">Quality & Quality Systems</div>
<table>
<tr><th>#</th><th>Description</th><th>Observation</th></tr>

<tr>
<td>1</td>
<td>Certifications Achieved</td>
<td>
<div class="checkbox-group">
<label><input type="checkbox" name="iso9001" value="YES" <#if certs?seq_contains("ISO9001")>checked</#if>> ISO9001</label>
<label><input type="checkbox" name="as9120" value="YES" <#if certs?seq_contains("AS9120")>checked</#if>> AS9120</label>
<label><input type="checkbox" name="iso14001" value="YES" <#if certs?seq_contains("ISO14001")>checked</#if>> ISO14001</label>
</div>
</td>
</tr>

<tr><td>2</td><td>Quality Policy Available</td>
<td><textarea name="qualityPolicy">${data.qualityPolicy!}</textarea></td></tr>
<tr><td>3</td><td>Mill TC Available</td>
<td><textarea name="millTc">${data.millTc!}</textarea></td></tr>
<tr><td>4</td><td>NABL Certificate Provided</td>
<td><textarea name="nablCertificate">${data.nablCertificate!}</textarea></td></tr>
<tr><td>5</td><td>Complaint Analysis</td>
<td><textarea name="complaintAnalysis">${data.complaintAnalysis!}</textarea></td></tr>
<tr><td>6</td><td>Storage Cleanliness</td>
<td><textarea name="storageClean">${data.storageClean!}</textarea></td></tr>
<tr><td>7</td><td>FIFO Followed</td>
<td><textarea name="fifoFollowed">${data.fifoFollowed!}</textarea></td></tr>
<tr><td>8</td><td>Calibration System</td>
<td><textarea name="calibrationSystem">${data.calibrationSystem!}</textarea></td></tr>
</table>

<#-- Ensure data is always a map -->
<#assign data = data!{}>

<!-- ================= EVALUATION RESULT ================= -->
<div class="section-title">Evaluation Result</div>

<table>
<tr>
    <th style="width:30%;">Criteria</th>
    <th>Selection</th>
</tr>

<!-- ================= SCORE RATING ================= -->
<tr>
    <td>Score Rating</td>
    <td>
        <select name="scoreRating">
            <option value="">-- Select --</option>
            <option value="3" <#if (data.scoreRating!"") == "3">selected</#if>>
                3 - System Fulfilled
            </option>
            <option value="2" <#if (data.scoreRating!"") == "2">selected</#if>>
                2 - Satisfied
            </option>
            <option value="1" <#if (data.scoreRating!"") == "1">selected</#if>>
                1 - System Exist
            </option>
            <option value="0" <#if (data.scoreRating!"") == "0">selected</#if>>
                0 - Not Available
            </option>
        </select>
    </td>
</tr>

<!-- ================= SELECTION CRITERIA ================= -->
<tr>
    <td>Selection Criteria</td>
    <td>
        <select name="selectionCriteria">
            <option value="">-- Select --</option>
            <option value="ABOVE_80" <#if (data.selectionCriteria!"") == "ABOVE_80">selected</#if>>
                Above 80% - Selected
            </option>
            <option value="61_79" <#if (data.selectionCriteria!"") == "61_79">selected</#if>>
                61 to 79% - Re-audit after corrective action
            </option>
            <option value="LESS_60" <#if (data.selectionCriteria!"") == "LESS_60">selected</#if>>
                Less than 60% - Rejected
            </option>
        </select>
    </td>
</tr>

<!-- ================= SUPPLIER RISK CRITERIA ================= -->
<tr>
    <td>Supplier Risk Criteria</td>
    <td>
        <select name="supplierRiskCriteria">
            <option value="">-- Select --</option>
            <option value="LOW" <#if (data.supplierRiskCriteria!"") == "LOW">selected</#if>>
                Low (Score 100% to 80%)
            </option>
            <option value="MODERATE" <#if (data.supplierRiskCriteria!"") == "MODERATE">selected</#if>>
                Moderate (Score 61 to 79%)
            </option>
            <option value="HIGH" <#if (data.supplierRiskCriteria!"") == "HIGH">selected</#if>>
                High (Score Less than 60%)
            </option>
        </select>
    </td>
</tr>

<!-- ================= PROBABILITY ================= -->
<tr>
    <td>Probability</td>
    <td>
        <select name="probability">
            <option value="">-- Select --</option>
            <option value="LOW" <#if (data.probability!"") == "LOW">selected</#if>>
                Low
            </option>
            <option value="MEDIUM" <#if (data.probability!"") == "MEDIUM">selected</#if>>
                Medium
            </option>
            <option value="HIGH" <#if (data.probability!"") == "HIGH">selected</#if>>
                High
            </option>
        </select>
    </td>
</tr>
<!-- ================= OUTCOME ================= -->
<tr>
    <td>Outcome</td>
    <td>
        <select name="outcome">
            <option value="">-- Select --</option>
            <option value="ACCEPTED" <#if (data.outcome!"") == "ACCEPTED">selected</#if>>
                Accepted
            </option>
            <option value="REAUDIT" <#if (data.outcome!"") == "REAUDIT">selected</#if>>
                Re-audit
            </option>
            <option value="REJECTED" <#if (data.outcome!"") == "REJECTED">selected</#if>>
                Rejected
            </option>
        </select>
    </td>
</tr>

</table>

<!-- ================= TRIAL ORDER DETAILS ================= -->
<div class="section-title">Trial Order Details</div>

<table class="basic-table" width="100%" cellspacing="0" cellpadding="5">
    <thead>
        <tr>
            <th>#</th>
            <th>Date</th>
            <th>D.C No</th>
            <th>Received Qty</th>
            <th>Accepted Qty</th>
            <th>Rejected Qty</th>
            <th>Remarks</th>
        </tr>
    </thead>

    <tbody id="trialBody">
        <#if trialOrderList?has_content>
            <#list trialOrderList as row>
                <tr>
                    <td>
                        ${row_index + 1}
                        <input type="hidden"
                               name="trialOrderDetailId"
                               value="${row.trialOrderDetailId!''}">
                    </td>

                    <td>
                        <input type="date"
                               name="trialOrderDate"
                               value="${(row.trialOrderDate?string('yyyy-MM-dd'))!''}">
                    </td>

                    <td>
                        <input type="text"
                               name="trialDcNo"
                               value="${row.trialDcNo!''}">
                    </td>

                    <td>
                        <input type="number"
                               name="trialRecQty"
                               value="${row.trialRecQty!0}"
                               step="0.01"
                               min="0">
                    </td>

                    <td>
                        <input type="number"
                               name="trialAccQty"
                               value="${row.trialAccQty!0}"
                               step="0.01"
                               min="0">
                    </td>

                    <td>
                        <input type="number"
                               name="trialRejQty"
                               value="${row.trialRejQty!0}"
                               step="0.01"
                               min="0">
                    </td>

                    <td>
                        <input type="text"
                               name="trialRemarks"
                               value="${row.trialRemarks!''}">
                    </td>
                </tr>
            </#list>
        <#else>
            <tr>
                <td colspan="7" style="text-align:center; font-weight:bold;">
                    No Trial Orders Available
                </td>
            </tr>
        </#if>
    </tbody>
</table>
<button type="button" onclick="addTrialRow()">+ Add Row</button>

<!-- ================= SIGNATURE ================= -->
<div style="display:flex;justify-content:space-between;">
<div>Assessed By:<input type="text" name="assessedBy" value="${data.assessedBy!}"></div>
<div>Head Purchase:<input type="text" name="headPurchase" value="${data.headPurchase!}"></div>
</div>

<div style="margin-top:30px; text-align:right;">
<button type="button" onclick="printSupplierFormA3()" class="btn btn-primary">
    Print Document
</button>

<button type="submit" class="btn btn-success">Update</button>
</div>
</form>
</div><script>
function toggleRiskOptions(show) {
    var riskDiv = document.getElementById("riskOptions");
    if (show) {
        riskDiv.style.display = "block";
    } else {
        riskDiv.style.display = "none";
        var checkboxes = riskDiv.querySelectorAll("input[type=checkbox]");
        checkboxes.forEach(function(cb) {
            cb.checked = false;
        });
    }
}

document.getElementById("supplierEvalForm").addEventListener("submit", function(e) {
    e.preventDefault();

    const form = e.target;
    const formData = new FormData(form);

    console.log("FormData to be sent:");
    for (let pair of formData.entries()) {
        console.log(pair[0] + " = " + pair[1]);
    }

    fetch('<@ofbizUrl>updateSupplierEvaluation</@ofbizUrl>', {
        method: 'POST',
        body: formData
    })
    .then(res => res.ok ? res.text() : Promise.reject('Network Error'))
    .then(data => {
        alert('Supplier Evaluation Updated Successfully!');
        console.log(data);
    })
    .catch(err => {
        alert('Error saving data!');
        console.error(err);
    });
});


/* ================= ADD ROW ================= */

function addTrialRow() {

    var tableBody = document.getElementById("trialBody");

    // Remove "No Trial Orders" row if present
    if (tableBody.rows.length === 1 &&
        tableBody.rows[0].cells.length === 1) {
        tableBody.innerHTML = "";
    }

    var rowCount = tableBody.rows.length + 1;
    var row = tableBody.insertRow();

    row.innerHTML =
        '<td>' + rowCount +
        '<input type="hidden" name="trialOrderDetailId" value=""></td>' +

        '<td><input type="date" name="trialOrderDate"></td>' +

        '<td><input type="text" name="trialDcNo"></td>' +

        '<td><input type="number" name="trialRecQty" step="0.01" min="0" value="0"></td>' +

        '<td><input type="number" name="trialAccQty" step="0.01" min="0" value="0"></td>' +

        '<td><input type="number" name="trialRejQty" step="0.01" min="0" value="0"></td>' +

        '<td>' +
        '<input type="text" name="trialRemarks">' +
        ' <button type="button" onclick="removeTrialRow(this)">Remove</button>' +
        '</td>';
}


/* ================= REMOVE ROW ================= */

function removeTrialRow(btn) {

    var row = btn.closest("tr");
    row.remove();

    var tableBody = document.getElementById("trialBody");

    // Re-number rows
    for (var i = 0; i < tableBody.rows.length; i++) {
        tableBody.rows[i].cells[0].childNodes[0].nodeValue = (i + 1);
    }

    // If empty show message
    if (tableBody.rows.length === 0) {
        tableBody.innerHTML =
            '<tr><td colspan="7" style="text-align:center;font-weight:bold;">No Trial Orders Available</td></tr>';
    }
}

function printSupplierFormA3() {

    const form = document.getElementById("supplierEvalForm");
    if (!form) return;

    const clone = form.cloneNode(true);

    // Remove buttons
    clone.querySelectorAll("button").forEach(btn => btn.remove());

    /* ================= HANDLE CHECKBOX GROUPS CLEANLY ================= */

    clone.querySelectorAll(".checkbox-group").forEach(group => {

        const checked = group.querySelectorAll("input[type='checkbox']:checked");

        let values = [];

        checked.forEach(cb => {
            values.push(cb.parentNode.textContent.trim());
        });

        group.innerHTML = values.join(", ");
    });

    /* ================= HANDLE RADIO GROUPS ================= */

    clone.querySelectorAll(".radio-group").forEach(group => {

        const selected = group.querySelector("input[type='radio']:checked");

        if (selected) {
            group.innerHTML = selected.parentNode.textContent.trim();
        } else {
            group.innerHTML = "";
        }
    });

    /* ================= HANDLE SELECT ================= */

    clone.querySelectorAll("select").forEach(sel => {
        const text = sel.options[sel.selectedIndex]
            ? sel.options[sel.selectedIndex].text
            : "";

        const span = document.createElement("span");
        span.textContent = text;

        sel.parentNode.replaceChild(span, sel);
    });

    /* ================= HANDLE INPUT & TEXTAREA ================= */

    clone.querySelectorAll("input, textarea").forEach(el => {

        if (el.type === "hidden") return;

        const span = document.createElement("span");
        span.textContent = el.value;

        el.parentNode.replaceChild(span, el);
    });

    /* ================= OPEN PRINT WINDOW ================= */

    const printWindow = window.open("", "", "width=1600,height=900");

    printWindow.document.write(
        "<html>" +
        "<head>" +
        "<title>Supplier Evaluation</title>" +

        "<style>" +

        "@page { size: A3 landscape; margin: 12mm; }" +

        "body { font-family: Arial; font-size: 13px; line-height: 1.3; }" +

        ".form-header { background:#173384; color:#fff; padding:15px; margin-bottom:15px; }" +

        ".section-title { background:#d3e4fd; padding:6px; font-weight:bold; margin-top:18px; margin-bottom:6px; }" +

        "table { width:100%; border-collapse:collapse; margin-bottom:15px; table-layout:fixed; }" +

        "th, td { border:1px solid #000; padding:6px; vertical-align:top; }" +

        "th { background:#174483; color:#fff; }" +

        "tr { page-break-inside: avoid; }" +

        "</style>" +

        "</head>" +
        "<body>" +

        clone.innerHTML +

        "</body>" +
        "</html>"
    );

    printWindow.document.close();
    printWindow.focus();

    setTimeout(function () {
        printWindow.print();
        printWindow.close();
    }, 600);
}
</script>
