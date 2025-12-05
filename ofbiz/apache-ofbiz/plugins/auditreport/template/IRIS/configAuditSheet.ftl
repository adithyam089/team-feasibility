<#-- ========= CSS FOR MODERN LOOK ========= -->
<style>
:root {
    --base-blue: #1e3a8a; /* Deep calm blue */
    --soft-blue: #eef2ff; /* Very light lavender-blue */
    --mid-blue: #3b82f6;  /* Primary accent */
    --border-color: #d4d7e2;
    --text-dark: #1f2937;
    --text-light: #4b5563;
    --white: #ffffff;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: var(--soft-blue);
    margin: 0;
    padding: 20px;
}

.cm-container {
    background: var(--white);
    padding: 25px;
    border-radius: 12px;
    max-width: 1200px;
    margin: auto;
    box-shadow: 0 4px 20px rgba(0,0,0,0.05);
}

.cm-title {
    background: var(--base-blue);
    color: var(--white);
    padding: 14px;
    font-size: 18px;
    border-radius: 8px;
    margin-bottom: 25px;
}

.two-column {
    display: flex;
    gap: 25px;
    flex-wrap: wrap;
}

.col-box {
    flex: 1;
    min-width: 320px;
    background: var(--white);
    padding: 20px;
    border-radius: 10px;
    border: 1px solid var(--border-color);
}

.field-item {
    margin-bottom: 15px;
}
.field-item label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: var(--text-dark);
    font-size: 14px;
}
.input-field {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid var(--border-color);
    font-size: 14px;
    color: var(--text-dark);
}
.input-field:focus {
    border-color: var(--mid-blue);
    outline: none;
    box-shadow: 0 0 0 3px rgba(59,130,246,0.2);
}

.table-wrapper {
    margin-top: 20px;
    overflow: auto;
    border: 1px solid var(--border-color);
    border-radius: 8px;
    background: white;
}
.cm-table {
    border-collapse: collapse;
    width: max-content;
    min-width: 100%;
}
.cm-table th {
    background: var(--mid-blue);
    color: var(--white);
    padding: 10px;
    font-size: 14px;
    border: 1px solid var(--border-color);
    white-space: nowrap;
}
.cm-table td {
    padding: 10px;
    border: 1px solid var(--border-color);
    background: #fafbff;
}
.header-edit {
    width: 140px;
    background: transparent;
    border: none;
    color: white;
    border-bottom: 1px solid rgba(255,255,255,0.6);
    text-align: center;
}
.header-edit:focus {
    outline: none;
    border-bottom: 2px solid #fff;
}

.btn {
    padding: 10px 16px;
    border-radius: 6px;
    cursor: pointer;
    border: none;
    font-size: 14px;
    margin-top: 15px;
}
.btn-primary { background: var(--base-blue); color: white; }
.btn-success { background: #22c55e; color: white; }
.btn-warning { background: #f59e0b; color: white; }

textarea {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid var(--border-color);
}

.footer-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 20px;
    margin-top: 25px;
}
.footer-grid label {
    font-weight: 600;
    margin-bottom: 6px;
    color: var(--text-dark);
}
</style>

<div class="cm-container">
    <form action="<@ofbizUrl>submitAuditSheet</@ofbizUrl>" method="post">

        <div class="cm-title">Configuration Management Audit Sheet</div>

        <div class="two-column">
            <div class="col-box">
                <div class="field-item"><label>Project Name</label><input type="text" name="projectName" class="input-field"/></div>
                <div class="field-item"><label>Project No</label><input type="text" name="projectNo" class="input-field"/></div>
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
                        <td><input name="partNo[]" class="input-field"/></td>
                        <td><input name="description[]" class="input-field"/></td>
                        <td><input name="drawingNoRow[]" class="input-field"/></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <button type="button" class="btn btn-success" onclick="addRow()">Add Row</button>
        <button type="button" class="btn btn-warning" onclick="addColumn()">Add Column</button>

        <br><br>

        <div>
            <label><strong>Note</strong></label>
            <textarea name="note" rows="3"></textarea>
        </div>

        <div class="footer-grid">
            <div><label>CFT Members</label><input type="text" name="cftMember" class="input-field"/></div>
            <div><label>Auditee</label><input type="text" name="auditee" class="input-field"/></div>
            <div><label>Project Manager</label><input type="text" name="projectManager" class="input-field"/></div>
            <div><label>Auditor</label><input type="text" name="auditor" class="input-field"/></div>
        </div>

        <br>
        <button type="submit" class="btn btn-primary">Save</button>
    </form>
</div>

<#-- ===== JAVASCRIPT FOR DYNAMIC TABLE ===== -->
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

    // ➤ If column index > 3 → make editable header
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
</script>
