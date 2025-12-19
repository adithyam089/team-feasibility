<style>


    .app-container {
    max-width: 1200px;
    margin: auto;
    padding: 20px;
    }

    .app-header {
    text-align: center;
    background-color: #0078d7;
    color: #fff !important;
    padding: 20px 10px;
    border-radius: 8px 8px 0 0;
    }

    .form-wrapper {
    background: #fff;
    padding: 30px;
    border-radius: 0 0 8px 8px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    .card {
    margin-bottom: 25px;
    padding: 20px;
    background: #f7f9fc;
    border-radius: 6px;
    box-shadow: 0 0 3px rgba(0, 0, 0, 0.08);
    }

    .card-title {
    margin-bottom: 15px;
    font-size: 18px;
    border-bottom: 1px solid #ccc;
    padding-bottom: 5px;
    }

    .grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 16px;
    }

    .form-group {
    display: flex;
    flex-direction: column;
    }

    .full {
    grid-column: span 2;
    }

    .form-group input, select, textarea {
    padding: 1rem;
    font-size: 14px;
    border: 1px solid #aaa;
    border-radius: 4px;
    background-color: #fff;
    }

    textarea {
    resize: vertical;
    }

    .form-actions {
    text-align: right;
    margin-top: 20px;
    }

    .btn {
    padding: 10px 20px;
    font-size: 14px;
    border: none;
    border-radius: 5px;
    margin-left: 10px;
    cursor: pointer;
    }

    .btn-primary {
    background-color: #0078d7;
    color: #fff;
    }

    .btn-secondary {
    background-color: #ccc;
    color: #000;
    }
    .form-group select{
        font-size:12px;
    }
    .dataDv{
      width
    }
    label {
        font-weight:bold;
        margin-bottom:1rem;
        font-size:1.4rem;
    }
    
.section-card {
    background: #ffffff;
    padding: 18px 22px;
    margin-bottom: 1.5rem;
    border-radius: 14px;
    overflow:scroll;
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
    color: #0078d7;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}


.section-card.active .section-body {
    display: block;
    
}

.sub-block label {
    font-size: 14px;
    font-weight: 600;
    color: #0078d7;
    padding: 10px 0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 1rem;
    font-size: 1.4rem;
    border-radius:1rem;
}

th {
    background: #0078d7;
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
 .month-grid {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 15px;
        margin-top: 20px;
    }
    .month-card {
        padding: 15px;
        border: 1px solid #ccc;
        border-radius: 8px;
        background: #f9f9f9;
    }
    .month-card h4 {
        margin: 0 0 10px;
    }
    .month-row {
        display: flex;
        justify-content: space-between;
        margin-bottom: 8px;
    }
    table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    font-size: 14px;
}

/* Table Head */
thead tr:first-child th {
    background-color: #0078d7;
    color: white;
    font-size: 16px;
    padding: 10px;
    text-align: center;
}

thead tr:nth-child(2) th {
    background-color: #3399ff;
    color: white;
    font-weight: 600;
    font-size: 14px;
    padding: 8px;
}

/* Table Body Rows */
tbody tr:nth-child(even) {
    background-color: #f2f2f2;
}

tbody tr:nth-child(odd) {
    background-color: #ffffff;
}

/* Cells */
td {
    border: 1px solid #ddd;
    padding: 8px;
    text-align: center;
}

/* Rowspan department cell */
td[rowspan] {
    font-weight: bold;
    background-color: #e6f0ff;
}

/* Plan/Actual headers inside the first column if needed */
td.plan, td.actual {
    font-weight: bold;
    color: #0078d7;
}

/* Hover effect */
tbody tr:hover {
    background-color: #dce6f7;
}


</style>
<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Internal Audit Plan</h1>
    </header>

    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Record No:</label><input type="text" id="formateId" ></div>        
        </div>
      </section>
      <section class="card">
            <h2 class="card-title">Add Audit Plan</h2>
            <div class="grid">
                <div class="form-group full">
                    <label>Department</label>
                    <input type="text" id="department">
                </div>
            </div>
           
            <div class="month-grid">
                <!-- Generate for all 12 months -->
                <div class="month-card"><h4>January</h4>
                    <div class="month-row">Plan: <input type="date" id="Jan_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Jan_actual"></div>
                </div>

                <div class="month-card"><h4>February</h4>
                    <div class="month-row">Plan: <input type="date" id="Feb_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Feb_actual"></div>
                </div>

                <div class="month-card"><h4>March</h4>
                    <div class="month-row">Plan: <input type="date" id="Mar_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Mar_actual"></div>
                </div>

                <div class="month-card"><h4>April</h4>
                    <div class="month-row">Plan: <input type="date" id="Apr_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Apr_actual"></div>
                </div>

                <div class="month-card"><h4>May</h4>
                    <div class="month-row">Plan: <input type="date" id="May_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="May_actual"></div>
                </div>

                <div class="month-card"><h4>June</h4>
                    <div class="month-row">Plan: <input type="date" id="Jun_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Jun_actual"></div>
                </div>

                <div class="month-card"><h4>July</h4>
                    <div class="month-row">Plan: <input type="date" id="Jul_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Jul_actual"></div>
                </div>

                <div class="month-card"><h4>August</h4>
                    <div class="month-row">Plan: <input type="date" id="Aug_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Aug_actual"></div>
                </div>

                <div class="month-card"><h4>September</h4>
                    <div class="month-row">Plan: <input type="date" id="Sep_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Sep_actual"></div>
                </div>

                <div class="month-card"><h4>October</h4>
                    <div class="month-row">Plan: <input type="date" id="Oct_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Oct_actual"></div>
                </div>

                <div class="month-card"><h4>November</h4>
                    <div class="month-row">Plan: <input type="date" id="Nov_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Nov_actual"></div>
                </div>

                <div class="month-card"><h4>December</h4>
                    <div class="month-row">Plan: <input type="date" id="Dec_plan"></div>
                    <div class="month-row">Actual: <input type="date" id="Dec_actual"></div>
                </div>
            </div>
            <button id="addBtn">Add</button>
        </section>
    <section class="card" id="deptVerticalContainer">
        <h2 class="card-title">Added Audit Plan</h2>
        <div >
            <div class="section-card" >
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                    <table id="auditTable" border="1" style="border-collapse: collapse; width:100%; text-align:center;">
                        <thead>
                            <tr>
                                <th rowspan="2">Department</th>
                                <th colspan="13">YEAR - 2025</th>
                            </tr>
                            <tr>
                               <th></th> <th>JAN</th><th>FEB</th><th>MAR</th><th>APR</th><th>MAY</th><th>JUN</th>
                                <th>JUL</th><th>AUG</th><th>SEP</th><th>OCT</th><th>NOV</th><th>DEC</th>
                            </tr>
                        </thead>
                        <tbody id="tableBody">
                        
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </section>
    <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Prepared By:</label><input type="text" id="prepare" ></div>
          <div class="form-group"><label>Review By:</label><input type="text"  id="review"></div> 
          <div class="form-group"><label>Approve By</label><input type="text" id="approve"></div>          
        </div>
    </section>
      <div class="form-actions">
       <button id="submitbtn">Submit</button>
      </div>
    </main>
  </div>


<script>

document.getElementById("submitbtn").addEventListener('click', (event) => {
    event.preventDefault();

    const result = {
        document: {},
        departments: []  // array to store all department monthly data
    };

    // Document level fields
    const formateId = document.getElementById("formateId").value;
    const prepare = document.getElementById("prepare").value;
    const review = document.getElementById("review").value;
    const approve = document.getElementById("approve").value;

    result.document = {
        docId: formateId,
        prepare: prepare,
        review: review,
        approve: approve
    };

    const table = document.getElementById("auditTable");
const tbody = table.querySelector("tbody");
const targetArray = [];

const monthNames = ["JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"];

const rows = tbody.querySelectorAll("tr");

for (let i = 0; i < rows.length; i += 2) {

    const planRow = rows[i];
    const actualRow = rows[i + 1];

    const department = planRow.cells[0].innerText.trim();

       const months = [];

        for (let m = 2; m < planRow.cells.length; m++) {

            const plannedInput = planRow.cells[m].querySelector("input");
            const actualInput  = actualRow.cells[m - 1].querySelector("input");

            months.push({
                planned: plannedInput ? plannedInput.value : "",
                actual: actualInput ? actualInput.value : ""
            });
        }

        result.departments.push({
            department,
            months
        });
    }

    console.log("Collected Data:", result);
    const payload = JSON.stringify({ auditPayload : result });
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/createAuditPlan", true);
    xhr.setRequestHeader("Content-Type", "application/json");
    xhr.onreadystatechange = function () {
        if(xhr.readyState === 4){
            if(xhr.status === 200){
                alert("Data stored successfully!");
            } else {
                alert("Failed to store data.");
            }
        }
    }
    xhr.send(payload);
})

</script>