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
      <h1 style="color:white">Internal Audit Schedule</h1>
    </header>

    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Record No:</label><input type="text" id="formateId" ></div>
          <div class="form-group"><label>IQA No:</label><input type="text"  id="iqa"></div> 
          <div class="form-group"><label>Schedule Date</label><input type="date" id="date"></div>          
        </div>
      </section>
      <section class="card">
        <h2 class="card-title">Add Audit Information</h2>
        <div class="grid">
            <div class="form-group full"><label>Process/Department</label><input type="text" name="docId"></div>
            <div class="form-group full"><label>Audit Date</label><input type="date" name="docVersion"></div>
            <div class="form-group full" ><label>Time </label><input type="time" name="projectName"></div>
            <div class="form-group full"><label>Auditee Name</label><input type="text" name="projectManager"></div>
            <div class="form-group full"><label>Auditor Name</label><input type="text" name="audited"></div>
            <div class="form-group full"><label>Scope Of Audit</label><textarea rows="2" name="rootCauses"></textarea></div>
            <button id="addBtn" >Add</button>
        </div>
      </section>
      <section class="card">
        <h2 class="card-title">Added Audit Information</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Process/Department</th>
                        <th>Audit Date</th>
                        <th>Time</th>
                        <th>Auditee Name</th>
                        <th>Auditor Name</th>
                        <th>Scope Of Audit</th>
                    </tr>
                    </thead>
                    <tbody>
                        
                    </tbody>
                </table>
                </div>
            </div>
            </div>
        </section>
    <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
        <div class="form-group full"><label>Acknowledgement</label><textarea rows="2" id="acknowledge"></textarea></div>
         <div class="form-group full"><label>Management Representative</label><input type="text" id="management" ></div>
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


document.getElementById("submitbtn").addEventListener('click',(event) =>{
    event.preventDefault();
    const result = {
        document:{},
        versionControl: [],
    };
    const formateId= document.getElementById("formateId").value;
    const revision= document.getElementById("iqa").value;
    const date= document.getElementById("date").value;
    const prepare= document.getElementById("prepare").value;
    const review= document.getElementById("review").value;
    const approve= document.getElementById("approve").value;
    const management= document.getElementById("management").value;
    const acknowledge= document.getElementById("acknowledge").value;
    const sections = document.querySelectorAll("section.card");
    result.document={
                docId: formateId,
                iqa: revision,
                date: date,
                prepare:prepare,
                review:review,
                approve:approve,
                management:management,
                acknowledge:acknowledge,
            };
    sections.forEach(section => {
        const title = section.querySelector(".card-title").innerText.trim();
        const rows = section.querySelectorAll("tbody tr");

        let targetArray = null;

        targetArray = result.versionControl;
        if (!targetArray) return;

        rows.forEach(row => {
            const process = row.querySelector("td:nth-child(1) div").innerText.trim();
            const auditDate = row.querySelector("td:nth-child(2) div").innerText.trim();
            const auditTime = row.querySelector("td:nth-child(3) div").innerText.trim();
            const AuditName = row.querySelector("td:nth-child(4) div").innerText.trim();
            const AuditeeName = row.querySelector("td:nth-child(5) div").innerText.trim();
            const scope = row.querySelector("td:nth-child(6) div").innerText.trim();
            if (process === "" || auditDate === ""||  auditTime === "") {
                return;
            }
            targetArray.push({
                process: process,
                auditDate: auditDate,
                auditTime: auditTime,
                auditName: AuditName,
                auditeeName: AuditeeName,
                scope: scope
            });
        });
    });
    console.log(result)
    const payload = JSON.stringify({ auditScheduleList : result });
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/createAuditSchedule", true);
    xhr.setRequestHeader("Content-Type", "application/json");
    setTimeout
    xhr.onreadystatechange = function () {
        if (xhr.status === 200) {
            console.log("Success:", xhr.responseText);

            alert("Data Stored successfully.");
            window.location.href = "/AuditReport/control/ViewAuditSchedule?docId=" + encodeURIComponent(formateId);
        } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
        }
    }
    xhr.send(payload);
})
</script>