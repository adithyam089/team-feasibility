
<style>
:root {
    --primary: #1e3a8a; 
    --accent: #3b82f6;
    --bg-light: #f8f9ff;
    --bg-card: #ffffffcc;
    --border: #d8dbee;
    --text-dark: #1f2937;
    --text-soft: #6b7280;
    --radius: 12px;
    --shadow: 0 8px 24px rgba(0,0,0,0.08);
}

/* Container */
.cm-container {
    background: var(--bg-card);
    backdrop-filter: blur(8px);
    padding: 30px;
    border-radius: var(--radius);
    max-width: 1100px;
    margin: 40px auto;
    box-shadow: var(--shadow);
    border: 1px solid #e5e7f8;
}

/* Title */
.cm-title {
    background: var(--primary);
    padding: 14px 18px;
    color: white;
    font-size: 20px;
    font-weight: 600;
    border-radius: var(--radius);
    margin-bottom: 25px;
    box-shadow: 0 2px 12px rgba(0,0,0,0.15);
}

/* Two-column layout */
.two-column {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(340px, 1fr));
    gap: 22px;
}

.col-box {
    padding: 18px;
    border-radius: var(--radius);
    background: var(--bg-light);
    border: 1px solid #e7e8f3;
}

/* Inputs */
.input-field, textarea,input {
    width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid var(--border);
    font-size: 14px;
    transition: 0.2s;
    background: white;
}
input[type="text"]{
    width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid var(--border);
    font-size: 14px;
    transition: 0.2s;
    background: white;

}

.input-field:focus, textarea:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 3px rgba(59,130,246,0.18);
    outline: none;
}

/* Labels */
.field-item label, .footer-grid label {
    font-weight: 600;
    font-size: 14px;
    margin-bottom: 6px;
    color: var(--text-dark);
}

/* Table Wrapper */
.table-wrapper {
    margin-top: 20px;
    border-radius: var(--radius);
    overflow: auto;
    border: 1px solid var(--border);
    background: white;
    box-shadow: var(--shadow);
}

.cm-table {
    border-collapse: collapse;
    width: 100%;
    min-width: 900px;
}

.cm-table th {
    background: var(--primary);
    color: white;
    padding: 12px;
    font-size: 14px;
    letter-spacing: 0.3px;
}

.cm-table td {
    border-bottom: 1px solid #e5e7f0;
    background: #f6f7ff;
    padding: 20px;
}
.cm-table tr:hover td {
    background: #eef2ff;
}

/* Editable Header */
th .header-edit {
    background: transparent;
    color: white;
    border: none;
    border-bottom: 1px solid #ffffff70;
    width: 140px;
    text-align: center;
    padding-bottom: 3px;
}
.header-edit:focus {
    border-bottom: 2px solid white;
    outline: none;
}

/* Buttons */
.btn {
    padding: 10px 18px;
    border-radius: 8px;
    border: none;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.25s;
}

.btn-primary {
    background: var(--primary);
    color: white;
    box-shadow: 0 4px 12px rgba(30, 58, 138, 0.25);
}

.btn-primary:hover {
    transform: translateY(-2px);
    background: #162c6d;
    box-shadow: 0 6px 18px rgba(30, 58, 138, 0.35);
}

/* --- SMALLER HEADER INPUTS --- */
.header-grid {
    display: flex;
    gap: 20px;
    margin-bottom: 20px;
    flex-wrap: wrap;
}

.header-grid div {
    display: flex;
    flex-direction: row;
    align-items: center;
    gap: 10px; /* spacing between label+input */
}

.header-grid input {
    width: 140px; /* smaller input width */
}

/* --- INLINE LABEL + INPUT FOR ALL FIELDS --- */
.field-item {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 12px;
}

.field-item label {
    min-width: 140px;  /* same alignment width */
    margin: 0;
}

/* Footer inline labels */
.footer-grid div {
    display: flex;
    align-items: center;
    gap: 12px;
}

.footer-grid label {
    min-width: 140px;
}

/* Inline note field label */
textarea[name="note"] {
    width: calc(100% - 150px);
}

div > label[for="note"] {
    display: inline-block;
    min-width: 140px;
}

/* Footer grid */
.footer-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 22px;
    margin-top: 20px;
}

/* Loader */
.loading-overlay {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.35);
    backdrop-filter: blur(3px);
    justify-content: center;
    align-items: center;
}

.loading-box {
    background: white;
    padding: 22px 30px;
    border-radius: var(--radius);
    text-align: center;
    box-shadow: var(--shadow);
}

.spinner {
    width: 35px;
    height: 35px;
    border: 4px solid #ddd;
    border-top-color: var(--primary);
    border-radius: 50%;
    margin: auto;
    animation: spin 0.9s linear infinite;
}

@keyframes spin {
    100% { transform: rotate(360deg); }
}

.loading-text {
    margin-top: 12px;
    font-size: 15px;
    color: var(--text-dark);
}
.file-wrap {
    display: flex;
    flex-direction: column;
    gap: 6px;
}

.file-wrap input[type="file"] {
    font-size: 13px;
    padding: 6px;
    border-radius: 6px;
    border: 1px dashed var(--border);
    background: #f9fafb;
    cursor: pointer;
}

.file-wrap input[type="file"]::-webkit-file-upload-button {
    background: var(--accent);
    color: white;
    border: none;
    padding: 6px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
}

.file-wrap input[type="file"]::-webkit-file-upload-button:hover {
    background: #2563eb;
}
</style>

<div class="cm-container">

        <div class="cm-title">Configuration Management Audit Sheet</div>

        <div class="header-grid">
        <#if auditCheckList?has_content>
            <div><label>Format No:</label><input type="text" name="formatNo" class="input-field" value="${auditCheckList.formateId!""}"/></div>
            <div><label>Rev No:</label><input type="text" name="revision" class="input-field" value="${auditCheckList.revision!""}"/></div>
            <div><label>Date:</label><input type="date" name="saveDate" class="input-field" value="${(auditCheckList.date?string('yyyy-MM-dd'))!""}"/></div>
        <#else>
            <div><label>Format No:</label><input type="text" name="formatNo" class="input-field"/></div>
            <div><label>Rev No:</label><input type="text" name="revision" class="input-field"/></div>
            <div><label>Date:</label><input type="date" name="saveDate" class="input-field"/></div>
        </#if>
        </div>

        <div class="two-column">
            <div class="col-box">
                <div class="field-item"><label>Project Name</label><input type="text" name="projectName" value="${auditCheckList.projectName!" "}" class="input-field"/></div>
                <div class="field-item"><label>Project No</label><input type="text" name="projectNo" value="${auditCheckList.projectNo!" "}" class="input-field"/></div>
                <div class="field-item"><label>PO No</label><input type="text" name="poNo" class="input-field"/></div>
                <div class="field-item"><label>WO No</label><input type="text" name="woNo" class="input-field"/></div>
                <div class="field-item"><label>Assembly Name</label><input type="text" name="assemblyName" class="input-field"/></div>
            </div>

            <div class="col-box">
                <div class="field-item"><label>Drawing No</label><input type="text" name="drawingNo" class="input-field"/></div>
                <div class="field-item"><label>QCP No</label><input type="text" name="qcpNo" class="input-field"/></div>
                <div class="field-item"><label>Serial No</label><input type="text" name="serialNo" class="input-field"/></div>
                <div class="field-item"><label>QTY</label><input type="text" name="qty" class="input-field"/></div>
                <div class="field-item"><label>Assembly No</label><input type="text" name="assemblyNo" class="input-field"/></div>
            </div>
        </div>

        <div class="table-wrapper">
            <table class="cm-table" id="auditTable">
                <thead>
                    <tr id="headerRow">
                        <th>Sr No</th>
                        <th>Part No</th>
                        <th>Description</th>
                        <th><input class="header-edit" value="Drawing No" /></th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <tr>
                        <td>1</td>
                        <td><input name="partNo[]" type="text" class="input-field"/></td>
                        <td><input name="description[]" type="text" class="input-field"/></td>
                        <td><input name="drawingNoRow[]" type="text" class="input-field"/></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <button type="button" class="btn btn-primary" onclick="addRow()">Add Row</button>
        <button type="button" class="btn btn-primary" onclick="addColumn()">Add Column</button>

        <br><br>

        <div>
            <label><strong>Note</strong></label>
            <textarea name="note" rows="3"></textarea>
        </div>

        <div class="footer-grid">
            <div><label>CFT Members</label><input type="text" name="cftMember" class="input-field"/></div>
            <div><label>Auditee</label><input type="text" name="auditee" value="${auditCheckList.auditees!" "}" class="input-field"/></div>
            <div><label>Project Manager</label><input type="text" name="projectManager" value="${auditCheckList.projectManager!" "}" class="input-field"/></div>
            <div><label>Auditor</label><input type="text" name="auditor" class="input-field"/></div>
        </div>

        <br>
        <button id="saveBtn" type="submit" class="btn btn-primary">Save</button>

</div>

<#--  loading  -->
<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving data...</div>
  </div>
</div>

<script>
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
document.getElementById("saveBtn").addEventListener("click",  async function () {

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
    const headers = getColumnHeaders();
    const rows = document.querySelectorAll("#auditTable tbody tr");

    for (let rowIndex = 0; rowIndex < rows.length; rowIndex++) {
        const row = rows[rowIndex];
        const cells = row.querySelectorAll("td");

        const rowObj = { srNo: rowIndex + 1 };

        for (let colIndex = 0; colIndex < headers.length; colIndex++) {
            const header = headers[colIndex];
            const cell = cells[colIndex + 1]; // skip Sr No
            if (!cell) continue;

            const key = header.replace(/\s+/g, "_").toLowerCase();
            const textInput = cell.querySelector("input[type='text']");
            const fileInput = cell.querySelector("input[type='file']");

            let fileData = null;
            if (fileInput && fileInput.files.length > 0) {
                fileData = await readFileAsBase64(fileInput.files[0]);
            }

            rowObj[key] = {
                value: textInput?.value || "",
                file: fileData
            };
        }

        tableData.push(rowObj);
    }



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

    document.getElementById("loadingOverlay").style.display = "flex";

    // ---------- AJAX CALL ----------
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/saveCmAudit", true);
    xhr.setRequestHeader("Content-Type", "application/json");

    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            document.getElementById("loadingOverlay").style.display = "none";

            if (xhr.status === 200) {
                alert("CM Audit Sheet saved successfully!");
                window.location.href = "/AuditReport/control/ViewCmAuditCombined?printDoc=print&formateId=" + encodeURIComponent(formatNo); 
                console.log("Response:", xhr.responseText);
            } else {
                alert("Failed to save data.");
            }
        }
    };

    xhr.send((JSON.stringify(payload)));
});
</script>


