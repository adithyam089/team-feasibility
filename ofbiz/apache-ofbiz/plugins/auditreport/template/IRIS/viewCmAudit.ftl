<#-- ========= CSS FOR MODERN VIEW PAGE ========= -->
<style>
:root {
    --base-blue: #1e3a8a;
    --soft-blue: #eef2ff;
    --mid-blue: #3b82f6;
    --border-color: #d4d7e2;
    --text-dark: #1f2937;
    --white: #ffffff;
    --bg-light: #f7f8fc;
}

.view-container {
    background: var(--white);
    padding: 28px;
    border-radius: 14px;
    max-width: 1250px;
    margin: auto;
    box-shadow: 0 4px 24px rgba(0,0,0,0.06);
    font-family: "Inter", sans-serif;
}

.view-title {
    background: var(--base-blue);
    color: var(--white);
    padding: 16px;
    font-size: 20px;
    border-radius: 10px;
    margin-bottom: 25px;
    font-weight: 600;
    letter-spacing: 0.4px;
}

/* Grid Layout */
.view-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 40px;
}

.view-grid-proj {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(500px, 1fr));
    gap: 50px;
}

.v-label {
    font-weight: 600;
    color: var(--text-dark);
    margin-bottom: 4px;
    font-size: 14px;
}

.v-value input {
    width: 80%;
    padding: 10px 12px;
    border: 1px solid var(--border-color);
    border-radius: 6px;
    background: var(--bg-light);
    font-size: 14px;
}

/* Table */
.cm-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.cm-table th {
    background: var(--base-blue);
    color: white;
    padding: 12px;
    border: 1px solid var(--border-color);
}

.cm-table td {
    padding: 10px;
    border: 1px solid var(--border-color);
    background: #fafbff;
}

.cm-table input {
    width: 100%;
    padding: 8px 10px;
    border: 1px solid var(--border-color);
    border-radius: 6px;
    font-size: 14px;
}

/* Note box */
.note-box textarea {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid var(--border-color);
    background: var(--bg-light);
    resize: vertical;
}

/* Buttons */
.btn {
    padding: 12px 20px;
    background: var(--mid-blue);
    color: white !important;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    font-weight: 500;
    margin-right: 8px;
}

.btn:hover {
    background: #1d4ed8;
}

/* Readonly styling */
input[readonly], textarea[readonly] {
    background: #eef2f7 !important;
    cursor: default;
}
</style>



<div class="view-container">

    <div class="view-title">Configuration Management Audit Sheet</div>

    <form id="cmAuditForm">

        <div class="view-grid">
            <div>
                <span class="v-label">Format No:</span>
                <div class="v-value"><input name="formatNo" readonly value="${cmAuditListTitle.formatNo!''}"></div>
            </div>

            <div>
                <span class="v-label">Revision:</span>
                <div class="v-value"><input name="revision" readonly value="${cmAuditListTitle.revision!''}"></div>
            </div>

            <div>
                <span class="v-label">Date:</span>
                <div class="v-value"><input name="saveDate" readonly value="<#if cmAuditListTitle.date??>${cmAuditListTitle.date?string('yyyy-MM-dd')}<#else>-</#if>"></div>
            </div>
        </div>

        <br/>

        <div class="view-grid-proj">
            <div>
                <span class="v-label">Project Name:</span>
                <div class="v-value"><input name="projectName" readonly value="${cmAuditListTitle.projectName!''}"></div>
            </div>

            <div>
                <span class="v-label">Project No:</span>
                <div class="v-value"><input name="projectNo" readonly value="${cmAuditListTitle.projectNo!''}"></div>
            </div>

            <div>
                <span class="v-label">PO No:</span>
                <div class="v-value"><input name="poNo" readonly value="${cmAuditListTitle.poNo!''}"></div>
            </div>

            <div>
                <span class="v-label">WO No:</span>
                <div class="v-value"><input name="woNo" readonly value="${cmAuditListTitle.woNo!''}"></div>
            </div>

            <div>
                <span class="v-label">Assembly Name:</span>
                <div class="v-value"><input name="assemblyName" readonly value="${cmAuditListTitle.assemblyName!''}"></div>
            </div>

            <div>
                <span class="v-label">Drawing No:</span>
                <div class="v-value"><input name="drawingNo" readonly value="${cmAuditListTitle.drawingNo!''}"></div>
            </div>

            <div>
                <span class="v-label">QCP No:</span>
                <div class="v-value"><input name="qcpNo" readonly value="${cmAuditListTitle.qcpNo!''}"></div>
            </div>

            <div>
                <span class="v-label">Serial No:</span>
                <div class="v-value"><input name="serialNo" readonly value="${cmAuditListTitle.serialNo!''}"></div>
            </div>

            <div>
                <span class="v-label">QTY:</span>
                <div class="v-value"><input name="qty" readonly value="${cmAuditListTitle.qty!''}"></div>
            </div>

            <div>
                <span class="v-label">Assembly No:</span>
                <div class="v-value"><input name="assemblyNo" readonly value="${cmAuditListTitle.assemblyNo!''}"></div>
            </div>
        </div>

<table class="cm-table">
    <thead>
        <tr>
            <th>Part No</th>
            <th>Description</th>
            <#list cmAuditColumns as col>
                <th>${col}</th>
            </#list>
        </tr>
    </thead>
    <tbody>
    <#list cmAuditListDetail as row>
        <tr>
            <td>${row.partNo!""}</td>
            <td>${row.partDescription!""}</td>

            <#list cmAuditColumns as col>
                <td>
                    <#assign cell = row.fieldMap[col]!{}>

                    <!-- Field Value -->
                    <div class="cell-value">
                        ${cell.value!""}
                    </div>

                    <!-- Documents under same column -->
                    <#if cell.documents?has_content>
                        <div class="cell-docs">
                            <#list cell.documents as doc>
                                <button class="btn btn-doc"
                                    onclick="downloadPdf('${doc.fileBase64?js_string}', '${doc.fileName}',event)">
                                    ${doc.fileName}
                                </button>
                            </#list>
                        </div>
                    </#if>
                </td>
            </#list>
        </tr>
    </#list>
    </tbody>
</table>


        <br>

        <button type="button" id="addRowBtn" class="btn btn-primary" onclick="addRow()" style="display:none;">Add Row</button>
        <button type="button" id="addColBtn" class="btn btn-primary" onclick="addColumn()" style="display:none;">Add Column</button>

        <div class="note-box">
            <label class="v-label">Note:</label>
            <textarea name="note" readonly rows="3">${cmAuditListTitle.note!""}</textarea>
        </div>

        <br>

        <div class="view-grid">
            <div>
                <span class="v-label">CFT Members</span>
                <div class="v-value"><input name="cftMember" readonly value="${cmAuditListTitle.cftMember!''}"></div>
            </div>

            <div>
                <span class="v-label">Auditee</span>
                <div class="v-value"><input name="auditee" readonly value="${cmAuditListTitle.auditee!''}"></div>
            </div>

            <div>
                <span class="v-label">Project Manager</span>
                <div class="v-value"><input name="projectManager" readonly value="${cmAuditListTitle.projectManager!''}"></div>
            </div>

            <div>
                <span class="v-label">Auditor</span>
                <div class="v-value"><input name="auditor" readonly value="${cmAuditListTitle.auditor!''}"></div>
            </div>
        </div>

        <br>

        <a href="<@ofbizUrl>printCmAuditSheet?printDocument=done&formatNo=${cmAuditListTitle.formatNo}</@ofbizUrl>"
           class="btn">Print</a>

        <button id="editBtn" type="button" class="btn" style="display:none">Edit</button>
        <button id="saveBtn" type="button" class="btn" style="display:none;">Save</button>

    </form>
</div>



<script>

    function addRow() {
        let table = document.getElementById("auditTable");
        let tbody = document.getElementById("tableBody");
        let rowCount = tbody.rows.length + 1;
        let colCount = table.rows[0].cells.length;

        let row = tbody.insertRow();

        for (let i = 0; i < colCount; i++) {
            let cell = row.insertCell(i);

            if (i === 0) {
                cell.innerHTML = rowCount;
            } else {
                cell.innerHTML = '<input name="col' + i + '[]" class="input-field"/>';
            }
        }
    }

function addColumn() {
    let table = document.getElementById("auditTable");
    let headerRow = document.getElementById("headerRow");
    let tbody = document.getElementById("tableBody");

    let newColIndex = headerRow.cells.length;

    //  If column index > 3 → make editable header
    let th = document.createElement("th");

    if (newColIndex > 3) {
        th.innerHTML = '<input type="text" value="Column ' + newColIndex + '" class="header-edit">';
    } else {
        th.innerHTML = 'Column ' + newColIndex; // fallback
    }

    headerRow.appendChild(th);

    // Add cells to all rows
    for (let i = 0; i < tbody.rows.length; i++) {
        let row = tbody.rows[i];
        let td = document.createElement("td");
        td.innerHTML = '<input name="col' + newColIndex + '[]" class="input-field"/>';
        row.appendChild(td);
    }
}


/* Enable/Disable Edit Mode */
function setEditableMode(enable) {
    const inputs = document.querySelectorAll("input, textarea");

    inputs.forEach(el => {
        if (enable) {
            el.removeAttribute("readonly");
            el.removeAttribute("disabled");
            el.style.background = "white";
        } else {
            el.setAttribute("readonly", true);
            el.setAttribute("disabled", true);
            el.style.background = "#eef2f7";
        }
    });

  // Enable table cells
  document.querySelectorAll("table th").forEach(th => {
    th.setAttribute("contenteditable", "true");
  });

  document.querySelectorAll("table td").forEach(td => {
    td.setAttribute("contenteditable", "true");
    td.style.background = "#eef2ff";
  });  

}

/* EDIT BUTTON */
document.getElementById("editBtn").addEventListener("click", function () {
    setEditableMode(true);
    this.style.display = "none";
    document.getElementById("saveBtn").style.display = "inline-block";
    document.getElementById("addRowBtn").style.display = "inline-block";
    document.getElementById("addColBtn").style.display = "inline-block";
});

function updateFemaNumber(femano, rev) {
    let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
    return cleaned + "_R" + rev;
}

document.getElementById("saveBtn").addEventListener("click", function () {

    // ---------- HEADER INPUTS ----------
    const formatNo   = document.querySelector("input[name='formatNo']").value.trim();
    const revision     = document.querySelector("input[name='revision']").value.trim();
    const saveDate          = document.querySelector("input[name='saveDate']").value.trim();
    const projectName   = document.querySelector("input[name='projectName']").value.trim();
    const projectNo     = document.querySelector("input[name='projectNo']").value.trim();
    const poNo          = document.querySelector("input[name='poNo']").value.trim();
    const woNo          = document.querySelector("input[name='woNo']").value.trim();
    const assemblyName  = document.querySelector("input[name='assemblyName']").value.trim();

    const drawingNo     = document.querySelector("input[name='drawingNo']").value.trim();
    const qcpNo         = document.querySelector("input[name='qcpNo']").value.trim();
    const serialNo      = document.querySelector("input[name='serialNo']").value.trim();
    const qty           = document.querySelector("input[name='qty']").value.trim();
    const assemblyNo    = document.querySelector("input[name='assemblyNo']").value.trim();

    const note          = document.querySelector("textarea[name='note']").value.trim();

    // Footer fields
    const cftMember     = document.querySelector("input[name='cftMember']").value.trim();
    const auditee       = document.querySelector("input[name='auditee']").value.trim();
    const projectManager= document.querySelector("input[name='projectManager']").value.trim();
    const auditor       = document.querySelector("input[name='auditor']").value.trim();

    formatNoNew=updateFemaNumber(formatNo, revision);
    // ---------- TABLE DATA ----------
    const tableData = [];
    const rows = document.querySelectorAll("#auditTable tbody tr");

    rows.forEach((row, index) => {
        const cells = row.querySelectorAll("td");

        const rowObj = {
            srNo: index + 1,
            partNo: cells[1]?.querySelector("input")?.value || "",
            description: cells[2]?.querySelector("input")?.value || "",
            drawingNo: cells[3]?.querySelector("input")?.value || ""
        };

        tableData.push(rowObj);
    });
// ---------- MERGING FORM PAYLOAD ----------
const headerData = {
    formatNoNew,
    revision,
    saveDate,
    projectName,
    projectNo,
    poNo,
    woNo,
    assemblyName,
    drawingNo,
    qcpNo,
    serialNo,
    qty,
    assemblyNo,
    note,
    cftMember,
    auditee,
    projectManager,
    auditor,
    type: "CM_AUDIT"
};

// FINAL PAYLOAD MATCHING BACKEND
const payload = {
    cmAuditData: {
        cmAuditHeader: headerData,
        cmAuditRows:   tableData

    }
};

console.log("Audit Data",payload);

    // ---------- VALIDATION ----------
   if (formatNoNew == formatNo) {
        alert("The Revision number needs to be changed");
        return;
    }
    if(formatNo.length == 0){
        alert("The Revision number needs to be changed");
        return;
    }

    //document.getElementById("loadingOverlay").style.display = "flex";

    // ---------- AJAX CALL ----------
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/saveCmAudit", true);
    xhr.setRequestHeader("Content-Type", "application/json");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            //document.getElementById("loadingOverlay").style.display = "none";

            if (xhr.status === 200) {
    
                document.getElementById("saveBtn").style.display = "none";
                document.getElementById("editBtn").style.display = "inline-block";
                document.getElementById("addRowBtn").style.display = "none";
                document.getElementById("addColBtn").style.display = "none";

                alert("CM Audit Sheet saved successfully!");
                console.log("Response:", xhr.responseText);
            } else {
                alert("Failed to save data.");
            }
        }
    };

    xhr.send((JSON.stringify(payload)));
});



function downloadPdf(base64Data, fileName,event) {
    if (event) event.preventDefault();
    if (!base64Data || base64Data === "null") {
        alert("PDF not available!");
        return;
    }
    const byteCharacters = atob(base64Data);
    const byteNumbers = new Array(byteCharacters.length);
    for (let i = 0; i < byteCharacters.length; i++) {
        byteNumbers[i] = byteCharacters.charCodeAt(i);
    }
    const byteArray = new Uint8Array(byteNumbers);
    const blob = new Blob([byteArray], { type: "application/pdf" });
    const link = document.createElement("a");
    link.href = URL.createObjectURL(blob);
    link.download = fileName;
    link.click();
    URL.revokeObjectURL(link.href);
}
</script>
