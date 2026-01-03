function addColumn() {
    const table = document.getElementById("auditTable");
    const headerRow = document.getElementById("headerRow");
    const tbody = document.getElementById("tableBody");

    const newColIndex = headerRow.cells.length;

    // Header
    const th = document.createElement("th");
    th.innerHTML = '<input type="text" value="Column ' + newColIndex + '" class="header-edit">';
    headerRow.appendChild(th);

    // Rows
    for (let i = 0; i < tbody.rows.length; i++) {
    const td = document.createElement("td");

    td.innerHTML = `
        <div class="file-wrap">
            <input type="text"
                   name="col${newColIndex}Text[]"
                   style="width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid var(--border);
    font-size: 14px;
    transition: 0.2s;
    background: white;"
                   placeholder="Value">

            <input type="file"
                   name="col${newColIndex}File[]">
        </div>
    `;

    tbody.rows[i].appendChild(td);
}
}

function addRow() {
    const table = document.getElementById("auditTable");
    const tbody = document.getElementById("tableBody");

    const rowCount = tbody.rows.length + 1;
    const colCount = table.rows[0].cells.length;

    const row = tbody.insertRow();

    for (let i = 0; i < colCount; i++) {
        const cell = row.insertCell(i);

        
        // Fixed columns (Part No, Description, Drawing No)
        if (i <= 3) {
            cell.innerHTML = `
                <input type="text"
                       name="col${i}_text"
                       class="input-field">
            `;
        }
        // Dynamic columns (Text + File)
        else {
            cell.innerHTML = `
                <div class="file-wrap">
                    <input type="text"
                           name="col${i}_text"
                           class="input-field"
                           placeholder="Value">

                    <input type="file"
                           name="col${i}_file">
                </div>
            `;
        }
    }
}

function getColumnHeaders() {
    const headers = [];
    const ths = document.querySelectorAll("#headerRow th");

    ths.forEach((th, index) => {
        if (index === 0) return; // skip Sr No

        const input = th.querySelector("input");
        headers.push(input ? input.value.trim() : th.innerText.trim());
    });

    return headers;
}
function getColumnHeader() {
    const headers = [];
    const ths = document.querySelectorAll("#headerRow th");

    ths.forEach((th, index) => { // skip Sr No

        const input = th.querySelector("input");
        headers.push(input ? input.value.trim() : th.innerText.trim());
    });

    return headers;
}
const tableData = [];
const headers = getColumnHeaders();
const rows = document.querySelectorAll("#auditTable tbody tr");

rows.forEach((row, rowIndex) => {
    const cells = row.querySelectorAll("td");
    const rowObj = {
        srNo: rowIndex + 1
    };

    headers.forEach((header, colIndex) => {
        const cell = cells[colIndex + 1]; // +1 skips Sr No
        if (!cell) return;

        const textInput = cell.querySelector("input[type='text']");
        const fileInput = cell.querySelector("input[type='file']");

        // Normalize key name
        const key = header
            .replace(/\s+/g, "_")
            .toLowerCase();

        rowObj[key] = {
            value: textInput?.value || "",
            file: fileInput?.files?.[0] || null
        };
    });

    tableData.push(rowObj);
});

