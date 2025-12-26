
<style>


.container {
    background: #fff;
    max-width: 1200px;
    margin: 2rem auto;
    padding: 2rem 2.5rem;
    border-radius: 16px;
    border: 1px solid #e5e7eb;
    box-shadow: 0 4px 30px rgba(0,0,0,0.05);
}



.header {
    background-color: #0c2d7c;
    padding: 1.8rem 2rem;
    border-radius: 14px;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 2rem;
}

.header h1 {
    font-size: 2.2rem;
    font-weight: 700;
    margin: 0;
}

.header-info {
    display: flex;
    flex-direction: column;
    gap: 0.8rem;
}

.header-info label {
    font-size: 1.45rem;
    color: #d8e2ff;
}

.header-info input[type="text"],
.header-info input[type="date"] {
    border: none;
    padding: 8px 12px;
    border-radius: 8px;
    //width: 9rem;
    font-size: 1.3rem;
    background: #f3f4f6;
    outline: none;
}

.header-info {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

/* single row, full width */
.header-row {
    display: flex;
    align-items: center;
    gap: 10px;
}

/* inline pairs */
.header-inline {
    display: flex;
    align-items: center;
    gap: 2rem;
}

.header-inline div {
    display: flex;
    flex-direction: row;
    align-items: center;
    gap: 8px;
}

/* inputs look clean + glass style */
.header-info input {
    background: rgba(255,255,255,0.55);
    backdrop-filter: blur(8px);
    border: 1px solid rgba(255,255,255,0.6);
    padding: 8px 12px;
    border-radius: 10px;
    font-size: 1rem;
   // min-width: 140px;
}

.header-info .small-input {
width: 20px; /* good for 1–3 digit numbers */
text-align: center;
}

.qsp-header {
    padding: 20px;
}


.header-left {
    display: flex;
    align-items: center;
    justify-content: flex-start;
    gap: 12px;
    margin-top: 5px;
}

.header-left label {
    color: white;
    font-weight: 600;
    min-width: 120px;
}

.header-left input {
    width: 220px;
    padding: 6px 10px;
    border-radius: 6px;
    border: none;
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    color: white;
    font-weight: 500;
    outline: none;
}


/* -------------------------------------
   SECTION CARDS
-------------------------------------- */

.section-card {
    background: #ffffff;
    padding: 18px 22px;
    margin-bottom: 1.5rem;
    border-radius: 14px;
    border: 1px solid #e3e6ee;
    box-shadow: 0 2px 12px rgba(0,0,0,0.06);
    transition: 0.3s ease;
}

.section-card:hover {
    box-shadow: 0 4px 18px rgba(0,0,0,0.08);
}

.section-title {
    font-size: 18px;
    font-weight: 600;
    color: #0c2d7c;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}

.section-body {
    display: none;
    margin-top: 10px;
}

.section-card.active .section-body {
    display: block;
}

.sub-block label {
    font-size: 14px;
    font-weight: 600;
    color: #0c2d7c;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}

/* -------------------------------------
   TEXTAREAS
-------------------------------------- */

textarea {
    width: 100%;
    padding: 14px;
    background: #f9fafb;
    border: 1px solid #d1d5db;
    border-radius: 10px;
    resize: vertical;
    font-size: 14px;
    transition: 0.3s;
}

textarea:focus {
    outline: none;
    background: #fff;
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.2);
}

/* -------------------------------------
   TABLES
-------------------------------------- */

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 1rem;
    font-size: 1.4rem;
}

th {
    background: #0c2d7c;
    color: white;
    padding: 1rem;
    text-align: center;
    font-weight: 600;
}

td {
    border: 1px solid #e5e7eb;
    padding: 0.75rem;
    background: #ffffff;
}

tbody tr:nth-child(even) {
    background-color: #f9fafc;
}

td .cell-editable {
    background: #fff;
    padding: 8px;
    border-radius: 8px;
    min-height: 28px;
    cursor: pointer;
}

td .cell-editable:hover {
    background: #eef2ff;
}

td .cell-editable:focus {
    background: #e0e7ff;
    outline: none;
}

/* -------------------------------------
   BUTTONS
-------------------------------------- */

button, .submit-btn {
    background: #2563eb;
    padding: 12px 20px;
    color: white;
    border-radius: 10px;
    border: none;
    font-size: 1.4rem;
    cursor: pointer;
    transition: 0.3s ease;
}

button:hover, .submit-btn:hover {
    background: #1e40af;
}

#addRowBtn {
    margin-top: 1rem;
}

/* -------------------------------------
   FOOTER FIELDS
-------------------------------------- */

.footer {
    margin-top: 2rem;
    padding: 1.8rem;
    background: #f3f4f6;
    border-radius: 14px;
    border: 1px solid #e5e7eb;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 1.5rem;
}

.footer label {
    font-size: 1.35rem;
    font-weight: 600;
}

.footer input {
    padding: 10px;
    border: 1px solid #cbd5e1;
    border-radius: 10px;
    background: #fff;
    resize: none;
}

/* -------------------------------------
   MODAL EDITOR
-------------------------------------- */

#editorModal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.45);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 9000;
}

#editorModal.show {
    display: flex;
}

#editorBox {
    background: #ffffff;
    width: 60%;
    max-width: 600px;
    padding: 20px;
    border-radius: 14px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.25);
    animation: scaleIn 0.25s ease;
}

@keyframes scaleIn {
    from { transform: scale(0.85); opacity: 0; }
    to { transform: scale(1); opacity: 1; }
}

/* -------------------------------------
   LOADING OVERLAY
-------------------------------------- */

.loading-overlay {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.45);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 9999;
}

.loading-box {
    background: white;
    padding: 2rem;
    border-radius: 12px;
    text-align: center;
}

.spinner {
    border: 4px solid #e5e7eb;
    border-top: 4px solid #0c2d7c;
    border-radius: 50%;
    width: 40px;
    height: 40px;
    margin: auto;
    animation: spin 1s linear infinite;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}

</style>
<div class="container">

  <header class="header">
    <div class="qsp-header">
      <h1 style="color:white;">Turtle Diagram</h1>
    </div>
      <div class="header-info">
        <div class="header-row">
          <label>Doc No:</label>
          <input type="text" id="docId" >
        </div>
        <div class="header-inline">
          <div>
            <label>Date:</label>
           
            <input type="date" id="issueDate" >
          </div>
        </div>
        <div class="header-inline">
          <div>
            <label>Rev No</label>
            <input type="text"  id="saveDate" >
          </div>
        </div>
      </div>
  </header>

  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
     Supplier
    </div>
    <div class="section-body">
      <textarea name="purpose" id="supplier" ></textarea>
    </div>
  </div>

  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
       Input
    </div>
    <div class="section-body">
      <textarea name="scope" id="inputData" ></textarea>
    </div>
  </div>

  <!-- ================= RESPONSIBILITY ================= -->
  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
       Resources
    </div>
    <div class="section-body">
      <textarea name="responsibility" id="resources" ></textarea>
    </div>
  </div>

    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
           Risks
        </div>
        <div class="section-body">
            <textarea name="objectives" id="risk" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
             Content/Work Instruction
        </div>
        <div class="section-body">
            <textarea name="objectives" id="content" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            Personnel
        </div>
        <div class="section-body">
            <textarea name="objectives" id="personnel" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            Oppurtunities
        </div>
        <div class="section-body">
            <textarea name="objectives" id="opportunities" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
             Personnel
        </div>
        <div class="section-body">
            <textarea name="objectives" id="personnel" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            Process
        </div>
        <div class="section-body">
            <textarea name="objectives" id="process" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
             Outputs
        </div>
        
        <div class="section-body">
            <textarea name="objectives" id="outputData" ></textarea>
        </div>
    </div>
    <div class="section-card">
        <div class="section-title" onclick="toggleSection(this)">
            Customer
        </div>
        <div class="section-body">
            <textarea name="objectives" id="customer" ></textarea>
        </div>
    </div>

  <!-- ================= DOCUMENTS / RECORDS ================= -->
  <div class="section-card">
    <div class="section-title" onclick="toggleSection(this)">
      KPI's
    </div>

    <div class="section-body">
      <table id="editorTable">
        <thead>
          <tr>
            <th>KPI / Objective</th>
            <th>Target</th>
            <th>Achieved</th>
            <th>Period</th>
          </tr>
        </thead>
        <tbody></tbody>
      </table>

      <button id="addRowBtn" type="button">Add Row</button>
    </div>
  </div>

  <!-- ================= FOOTER ================= -->
  
  
    <footer class="footer">
      <div>
        <label>Prepared By</label>
        <input type="text" id="preparer" >
      </div>

      <div>
        <label>Reviewed By</label>
        <input type="text" id="reviewer" >
      </div>

      <div>
        <label>Approved By</label>
        <input type="text" id="approver" >
      </div>
    </footer>
  <button id="SaveBtn" style="color:white; font-size:1.4rem;">Save</button>
<button id="turtleBtn" style="display:none;"><a style="color:white; font-size:1.2rem;" id="turtleNewBtn">Convert Turtle Diagram</a></button>

</div>


<#--  loading  -->
<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Saving data...</div>
  </div>
</div>

<!-- Popup Editor -->
<div id="editorModal">
  <div id="editorBox">
    <textarea id="editorTextarea"></textarea>
    <div class="editor-buttons">
      <button onclick="closeEditor(true)">Save</button>
    </div>
  </div>
</div>
<script>

  let currentCell = null;

    function toggleSection(el) {
        
        el.parentElement.classList.toggle("active");
    }

  function openEditor(cell) {
  currentCell = cell;
  document.getElementById('editorTextarea').value = cell.innerText.trim();
  const modal = document.getElementById('editorModal');
  modal.classList.add('show');
  setTimeout(() => {
    document.getElementById('editorTextarea').focus();
  }, 150);
}

function closeEditor(save) {
  const modal = document.getElementById('editorModal');
  const text = document.getElementById('editorTextarea').value;
    console.log("it working")
  if (save && currentCell) {
    // Split by full stop or double space
    var items = text.split(/\.|\s{2,}/);
     var items = text.split(/\.|\s{2,}/);
    var formattedText = "<ul>";

    for (var i = 0; i < items.length; i++) {
      var item = items[i].trim();
      if (item.length > 0) {
        formattedText += "<li>" + item + "</li>";
      }
    }
    formattedText += "</ul>";

    currentCell.innerHTML  = formattedText;
  }

  modal.classList.remove('show');
  setTimeout(() => {
    modal.style.display = 'none';
  }, 300); // match transition time
}

// Apply to each cell
document.querySelectorAll('.cell-editable').forEach(cell => {
  cell.addEventListener('click', function () {
    const modal = document.getElementById('editorModal');
    modal.style.display = 'flex';
    openEditor(this);
  });
});

// Close on outside click
document.getElementById('editorModal').addEventListener('click', function (e) {
  const editorBox = document.getElementById('editorBox');
  if (!editorBox.contains(e.target)) {
    closeEditor(true);
  }
});
let rowNo=9;
document.getElementById("addRowBtn").addEventListener("click", function () {
  const tbody = document.querySelector("table tbody");
  const newRow = document.createElement("tr");
   // 4 editable divs
  for (let i = 0; i < 4; i++) {
    const td = document.createElement("td");
    const div = document.createElement("div");
    div.className = "cell-editable";
    div.contentEditable = "true";
    div.style.padding = "0.7rem";
    div.addEventListener("click", () => openEditor(div));
    td.appendChild(div);
    newRow.appendChild(td);
  } 
  tbody.appendChild(newRow);
});

</script>





