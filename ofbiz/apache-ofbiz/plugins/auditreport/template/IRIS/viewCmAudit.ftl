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
    .accordion-item {
    border: 1px solid #e5e7eb;
    border-radius: 10px;
    margin-bottom: 1rem;
    overflow: hidden;
}

.accordion-header {
    background: #0078d7;
    color: white;
    padding: 1rem 1.5rem;
    font-size: 1.6rem;
    font-weight: 600;
    cursor: pointer;
    user-select: none;
}

.accordion-body {
    display: none;
    padding: 1.5rem;
    background: #f9fafc;
}

.accordion-item.active .accordion-body {
    display: block;
}


  .loading-overlay {
    display: none; /* Hidden by default */
    position: fixed;
    top: 0; left: 0;
    width: 100vw; height: 100vh;
    background: rgba(0, 0, 0, 0.5);
    z-index: 9999;
    justify-content: center;
    align-items: center;
  }

  .loading-box {
    background: white;
    padding: 2rem;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 0 10px #00000088;
  }

  .spinner {
    border: 6px solid #f3f3f3;
    border-top: 6px solid #0c2d7c;
    border-radius: 50%;
    width: 40px;
    height: 40px;
    margin: 0 auto 1rem;
    animation: spin 1s linear infinite;
  }
</style>



<div class="view-container">
  <div class="accordion-item">
    <div class="accordion-header" onclick="toggleAccordion(this)">Configuration Management Audit Sheet</div>

    <form id="cmAuditForm">
    <div class="accordion-body">

        <input type="hidden" name="cmAuditId" value="${cmAuditListTitle.cmAuditId!""}" />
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

<table class="cm-table" id="auditTable">
    <thead>
        <tr id="headerRow">
            <th>Part No</th>
            <th>Description</th>
            <#list cmAuditColumns as col>
                <th>${col}</th>
            </#list>
        </tr>
    </thead>
    <tbody id="tableBody">
    <#list cmAuditListDetail as row>
        <tr >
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

        <a href="<@ofbizUrl>printCombinedCmAuditSheet?printDoc=done&formateId=${cmAuditListTitle.formatNo}</@ofbizUrl>"
           class="btn">Print</a>

        <button id="editBtn3" type="button" class="btn" >Edit</button>
        <button id="saveBtn3" type="button" class="btn" style="display:none;">Save</button>
    </div>
    </form>
</div>
</div>

<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving data...</div>
  </div>
</div>

<script>
debugger;
function toggleAccordion(header) {
    const item = header.parentElement;

    // Close all others
    document.querySelectorAll(".accordion-item").forEach(el => {
        if (el !== item) el.classList.remove("active");
    });

    // Toggle current
    item.classList.toggle("active");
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
document.getElementById("editBtn3").addEventListener("click", function () {
    setEditableMode(true);
    this.style.display = "none";
    document.getElementById("saveBtn3").style.display = "inline-block";
    document.getElementById("addRowBtn").style.display = "inline-block";
    document.getElementById("addColBtn").style.display = "inline-block";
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

function updateFemaNumber(femano, rev) {
    let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
    return cleaned + "_R" + rev;
}
function readFileAsBase64(file) {
    return new Promise((resolve, reject) => {
        const reader = new FileReader();
        reader.onload = function (e) {
            const base64String = e.target.result.split(",")[1];
            resolve({
                name: file.name,
                type: file.type,
                size: file.size,
                base64: base64String
            });
        };
        reader.onerror = () => reject("Failed to read file");
        reader.readAsDataURL(file);
    });
}
function addRow() {
    const tableBody = document.getElementById("tableBody");
    const headerCount = document.querySelectorAll("#auditTable thead th").length;

    const tr = document.createElement("tr");

    for (let i = 0; i < headerCount; i++) {
        const td = document.createElement("td");

        // First two columns: Part No, Description
        if (i === 0 || i === 1 || i === 2) {
            const input = document.createElement("input");
            input.type = "text";
            input.className = "form-control";
            td.appendChild(input);
        } 
        // Dynamic columns
        else {
            const textInput = document.createElement("input");
            textInput.type = "text";
            textInput.className = "form-control mb-1";

            const fileInput = document.createElement("input");
            fileInput.type = "file";
            fileInput.className = "form-control";

            td.appendChild(textInput);
            td.appendChild(fileInput);
        }

        tr.appendChild(td);
    }

    tableBody.appendChild(tr);
}
function addColumn() {
    const columnName = prompt("Enter Column Name");
    if (!columnName) return;

    const table = document.getElementById("auditTable");
    const headerRow = table.querySelector("thead tr");
    const bodyRows = table.querySelectorAll("tbody tr");

    // ----- Add header -----
    const th = document.createElement("th");
    th.textContent = columnName;
    headerRow.appendChild(th);

    // ----- Add cells for existing rows -----
    bodyRows.forEach(row => {
        const td = document.createElement("td");

        const textInput = document.createElement("input");
        textInput.type = "text";
        textInput.className = "form-control mb-1";

        const fileInput = document.createElement("input");
        fileInput.type = "file";
        fileInput.className = "form-control";

        td.appendChild(textInput);
        td.appendChild(fileInput);

        row.appendChild(td);
    });
}
function getColumnHeader() {
    const headers = [];
    const headerCells = document.querySelectorAll("#auditTable thead th");

    headerCells.forEach((th, index) => {
        const text = th.textContent.trim();

        // Skip Sr No column
        if (!text || text.toLowerCase().includes("sr")) return;

        headers.push(text);
    });

    return headers;
}



document.getElementById("saveBtn3").addEventListener("click",  async function () {

    // ---------- HEADER INPUTS ----------
    const cmAuditId   = document.querySelector("input[name='cmAuditId']").value.trim();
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
    const headers = getColumnHeader();
    const rows = document.querySelectorAll("#auditTable tbody tr");

    for (let rowIndex = 0; rowIndex < rows.length; rowIndex++) {
        const row = rows[rowIndex];
        const cells = row.querySelectorAll("td");

        const rowObj = { srNo: rowIndex + 1 };

        for (let colIndex = 0; colIndex < headers.length; colIndex++) {
            console.log(headers)
            const header = headers[colIndex];
            const cell = cells[colIndex]; // skip Sr No
            if (!cell) continue;
            console.log(header)
            const key = header.replace(/\s+/g, "_").toLowerCase();
            var textInput = cell.querySelector("input[type='text']");
            const fileInput = cell.querySelector("input[type='file']");
            console.log(cell)
            if(!textInput){
                console.log(cell)
                textInput=cell.textContent.trim();
            }
            else{
                textInput=textInput.value;
            }
            console.log(textInput)
            let fileData = null;
            if (fileInput && fileInput.files.length > 0) {
                fileData = await readFileAsBase64(fileInput.files[0]);
            }

            rowObj[key] = {
                value: textInput|| "",
                file: fileData
            };
        }

        tableData.push(rowObj);
    }



// ---------- MERGING FORM PAYLOAD ----------
const headerData = {
    cmAuditId,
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

    document.getElementById("loadingOverlay").style.display = "flex";

    // ---------- AJAX CALL ----------
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/updateCmAudit", true);
    xhr.setRequestHeader("Content-Type", "application/json");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            document.getElementById("loadingOverlay").style.display = "none";

            if (xhr.status === 200) {
                alert("CM Audit Sheet saved successfully!");
                console.log("Response:", xhr.responseText);
            } else {
                alert("Failed to save data.");
            }
        }
    };

    xhr.send((JSON.stringify(payload)));
});
</script>
