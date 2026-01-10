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

.edit-table-wrapper {
    max-height: 400px;          /* vertical scroll */
    overflow-y: auto;
    overflow-x: auto;           /* horizontal scroll */
    border: 1px solid #d0d7e2;
    border-radius: 8px;
}

/* Optional: keep header sticky */
.edit-table-wrapper thead th {
    position: sticky;
    top: 0;
    z-index: 2;
}

</style>

<#function safeDate list index field>
    <#if list?? && list?size gt index && list[index][field]??>
        <#return list[index][field]?string("yyyy-MM-dd")>
    </#if>
    <#return "">
</#function>

<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Internal Audit Plan</h1>
    </header>

    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Record No:</label><input type="text" value=${docId} id="formateId" ></div>        
        </div>
      </section>
      <section class="card">
    <h2 class="card-title">Department Monthly Plan </h2>
    <div id="viewTable">
    <table border="1" cellspacing="0" cellpadding="5">
    <thead>
        <tr>
            <th rowspan="2">S.NO</th>
            <th rowspan="2">Department</th>
            <th colspan="12">YEAR - ${year}</th>
        </tr>
        <tr>
            <#list ["JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"] as m>
                <th>${m}</th>
            </#list>
        </tr>
    </thead>
<tbody>
<#list departments![] as dept>

    <!-- ================= PLAN ROW ================= -->
    <tr>
        <td rowspan="2">${dept_index + 1}</td>
        <td rowspan="2" class="dept">${dept.departmentName!}</td>

        <#list 0..11 as i>
            <td>
                <#if dept.planned?? && (dept.planned?size > i)>
                    ${dept.planned[i].plannedDate!""}
                </#if>
            </td>
        </#list>
    </tr>

    <!-- ================= ACTUAL ROW ================= -->
    <tr>
        <#list 0..11 as i>
            <td>
                <#if dept.actual?? && (dept.actual?size > i)>
                    ${dept.actual[i].actualDate!""}
                </#if>
            </td>
        </#list>
    </tr>

</#list>
</tbody>

    </table>
</div>

<div id="editTable" style="display:none;">
<div class="edit-table-wrapper">
    <table border="1" cellspacing="0" cellpadding="5">
    <thead>
        <tr>
            <th rowspan="2">S.NO</th>
            <th rowspan="2">Department</th>
            <th colspan="12">YEAR - ${year}</th>
        </tr>
        <tr>
            <#list ["JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"] as m>
                <th>${m}</th>
            </#list>
        </tr>
    </thead>
<tbody>
<#list departments![] as dept>
        <tr>
            <td rowspan="2">${dept_index + 1}</td>
            <td rowspan="2">${dept.departmentName!}</td>

            <#list 0..11 as i>
                <td>
                   <input type="date"
                   class="table-input"
                   name="planned_${dept_index}_${i}"
                   <#if dept.planned[i]?has_content>value="${dept.planned[i].plannedDate!" "}"</#if>>
                </td>
            </#list>
        </tr>

        <tr>
            <#list 0..11 as i>
                <td>
                    <input type="date"
                   class="table-input"
                   name="actual_${dept_index}_${i}"
                   <#if dept.actual[i]?has_content>value="${dept.actual[i].actualDate!" "}"</#if>>
                </td>
            </#list>
        </tr>
    </#list>
    </tbody>
    </table>
    </div>
</div>
    </section>
</section>
    <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Prepared By:</label><input type="text" value=${preparedBy} id="prepare" ></div>
          <div class="form-group"><label>Review By:</label><input type="text" value=${reviewBy}  id="review"></div> 
          <div class="form-group"><label>Approve By</label><input type="text" value=${approveBy} id="approve"></div>          
        </div>
      </section>

        <button id="printBtn"><a style="color:white; font-size:1.2rem;"  href="AuditPlanReport?docId=${docId}">Print Document</a></button>
        <button id="EditBtn"><a style="color:white; font-size:1.2rem;" >Edit</a></button>
        <button id="saveBtn" style="display:none"><a style="color:white; font-size:1.2rem;" >Save</a></button>
    </main>
  </div>


<script>
document.addEventListener("DOMContentLoaded", () => {
    let editMode = false;
    const editBtn = document.getElementById("EditBtn");
    const viewTable = document.getElementById("viewTable");
    const editTable = document.getElementById("editTable");
    const printBtn = document.getElementById("printBtn");
    const saveBtn =document.getElementById("saveBtn");
    editBtn.addEventListener("click", () => {
        editMode = !editMode;
        printBtn.style.display="none";
        editBtn.style.display = "none";
        saveBtn.style.display = "block";
        if (editMode) {
            viewTable.style.display = "none";
            editTable.style.display = "block";
            
        } else {
            collectData();
            editTable.style.display = "none";
            viewTable.style.display = "block";
            editBtn.textContent = "Edit";
        }
    });

    function collectData() {
        const data = [];

        document.querySelectorAll(".table-input").forEach(input => {
            data.push({
                name: input.name,
                value: input.value
            });
        });

        console.log("Edited Data:", data);

        // 👉 Call OFBiz service / AJAX here
    }
    saveBtn.addEventListener("click", () => {

        const result = {
            document: {},
            departments: []
        };

        result.document = {
            docId: document.getElementById("formateId")?.value || "",
            prepare: document.getElementById("prepare")?.value || "",
            review: document.getElementById("review")?.value || "",
            approve: document.getElementById("approve")?.value || ""
        };

        const editTable = document.getElementById("editTable");
        if (!editTable) {
            console.error("editTable not found");
            return;
        }

        const tbody = editTable.querySelector("tbody");
        if (!tbody) {
            console.error("tbody not found");
            return;
        }

        const rows = tbody.querySelectorAll("tr");
        if (rows.length === 0) {
            console.warn("No department rows found");
            return;
        }

        // Each department = 2 rows
        for (let i = 0; i < rows.length; i += 2) {

            const planRow = rows[i];
            const actualRow = rows[i + 1];

            if (!planRow || !actualRow) continue;

            const department = planRow.cells[1]?.innerText.trim() || "";

            const months = [];

        for (let m = 0; m < 12; m++) {

            const plannedCellIndex = m + 2; // skip S.NO + Department
            const actualCellIndex  = m;     // actual row starts from JAN

            const plannedInput = planRow.cells[plannedCellIndex]?.querySelector("input");
            const actualInput  = actualRow.cells[actualCellIndex]?.querySelector("input");

            months.push({
                monthIndex: m,
                planned: plannedInput?.value || "",
                actual: actualInput?.value || ""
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
        printBtn.style.display="none";
        saveBtn.style.display = "none";
    });
});
</script>
