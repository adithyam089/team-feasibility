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
    <h2 class="card-title">Department Monthly Plan </h2>
    <button type="button" id="addDeptVerticalBtn" class="btn btn-primary">+ Add Department</button>

    <div id="deptVerticalContainer">
        <!-- Department blocks will be added here dynamically -->
    </div>
    </section>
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
document.getElementById("addDeptVerticalBtn").addEventListener("click", function(){
    const container = document.getElementById("deptVerticalContainer");

    const deptBlock = document.createElement("div");
    deptBlock.className = "section-card";
    deptBlock.style.marginBottom = "1rem";

    // Department Header
    const deptHeader = document.createElement("div");
    deptHeader.className = "section-title";
    deptHeader.innerText = "Department Details";
    deptBlock.appendChild(deptHeader);

    const bodyDiv = document.createElement("div");
    bodyDiv.className = "section-body";
    bodyDiv.style.display = "block";

    // Department Name
    const deptNameDiv = document.createElement("div");
    deptNameDiv.className = "form-group ";
    const deptLabel = document.createElement("label");
    deptLabel.innerText = "Department Name";
    const deptInput = document.createElement("input");
    deptInput.type = "text";
    deptInput.placeholder = "Department Name";
    deptNameDiv.appendChild(deptLabel);
    deptNameDiv.appendChild(deptInput);
    bodyDiv.appendChild(deptNameDiv);

    // Months Planned/Actual
    const months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
    months.forEach(month => {
        const monthDiv = document.createElement("div");
        monthDiv.className = "grid";

        // Planned
        const plannedDiv = document.createElement("div");
        plannedDiv.className = "form-group";
        const plannedLabel = document.createElement("label");
        plannedLabel.innerText = month + " Planned";
        const plannedInput = document.createElement("input");
        plannedInput.type = "date";
        plannedInput.placeholder = "Planned";
        plannedDiv.appendChild(plannedLabel);
        plannedDiv.appendChild(plannedInput);

        // Actual
        const actualDiv = document.createElement("div");
        actualDiv.className = "form-group";
        const actualLabel = document.createElement("label");
        actualLabel.innerText = month + " Actual";
        const actualInput = document.createElement("input");
        actualInput.type = "date";
        actualInput.placeholder = "Actual";
        actualDiv.appendChild(actualLabel);
        actualDiv.appendChild(actualInput);

        monthDiv.appendChild(plannedDiv);
        monthDiv.appendChild(actualDiv);

        bodyDiv.appendChild(monthDiv);
    });

    // Remove Department Button
    const removeBtnDiv = document.createElement("div");
    removeBtnDiv.className = "form-group full";
    const removeBtn = document.createElement("button");
    removeBtn.type = "button";
    removeBtn.className = "btn btn-secondary";
    removeBtn.innerText = "Remove Department";
    removeBtn.onclick = () => deptBlock.remove();
    removeBtnDiv.appendChild(removeBtn);
    bodyDiv.appendChild(removeBtnDiv);

    deptBlock.appendChild(bodyDiv);
    container.appendChild(deptBlock);
});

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

    // Get all department blocks
    const deptBlocks = document.querySelectorAll("#deptVerticalContainer .section-card");

    deptBlocks.forEach(deptBlock => {
        const deptName = deptBlock.querySelector("input[type='text']").value;

        const months = deptBlock.querySelectorAll(".grid"); // each month row
        const monthData = [];

        months.forEach(monthDiv => {
            const inputs = monthDiv.querySelectorAll("input");
            if(inputs.length === 2){
                const planned = inputs[0].value;
                const actual = inputs[1].value;
                const labelPlanned = monthDiv.querySelector("label:first-child").innerText.replace(" Planned", "");
                monthData.push({
                    month: labelPlanned,
                    planned: planned,
                    actual: actual
                });
            }
        });

        // Push each department data
        result.departments.push({
            department: deptName,
            months: monthData
        });
    });

    console.log("Collected Data:", result);

    // Optional: Send to server
    /*
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/createAuditSchedule", true);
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
    xhr.send(JSON.stringify(result));
    */

})
</script>