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
</style>
<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Configuration Management Physical Audit CheckList</h1>
    </header>

    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
        <#if auditCheckList?has_content>
          <div class="form-group"><label>Format Number</label><input type="text" id="formateId" value="${auditCheckList.formateId!""}" ></div>
          <div class="form-group"><label>Revision</label><input type="text" value="0" id="revision" value="${auditCheckList.revision!""}"></div> 
          <div class="form-group"><label>Date</label><input type="date" id="date" value="${(auditCheckList.date?string('yyyy-MM-dd'))!""}"></div> 
        <#else>
          <div class="form-group"><label>Format Number</label><input type="text" id="formateId" ></div>
          <div class="form-group"><label>Revision</label><input type="text" value="0" id="revision"></div> 
          <div class="form-group"><label>Date</label><input type="date" id="date"></div>        
        </#if>         
        </div>
      </section>
      <section class="card">
        <h2 class="card-title">Version Control</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                    </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Is the Version Control procedure followed as defined in the plan?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true">No change in Customer documents </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Is the version numbering scheme and incremental scheme defined in the plan implemented?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true">Customer identified </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Are the change requests handled as per the procedure defined in the plan?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> No change</div></td>
                        </tr>
                    </tbody>
                </table>

                <button class="addRowBtn" type="button">Add Row</button>
                </div>
            </div>
            </div>
        </section>
        <section class="card">
        <h2 class="card-title">Baseline</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                    </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Have the CIs comprising each baseline been identified?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Are the baselines established as per SCMP?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Have the CI’s of the phases completed so far been properly labeled and
                             baselined?
(Refer CMP for the CI’s identified to be baselined, verify that naming conventions, engraving,
 labelling and version control is being followed for all the CI’s)</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Is the integrity between the software baselines maintained?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Do base lines contain all the necessary CI’s?
(e.g. baseline to contain Requirement Traceability, Approved Test Procedure, Process Flow Diagram, Potential Failure Mode Effect Analysis, Control Plan, Standard Operating Procedure, Drawings, etc.)
</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                         <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            During baselining and after are check-in / check-outs controlled?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                    </tbody>
                </table>

                <button class="addRowBtn" type="button">Add Row</button>
                </div>
            </div>
            </div>
        </section>
        <section class="card">
        <h2 class="card-title">Configuration Status Reporting</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                    </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Is configuration status made available to the concerned stakeholders (either through tool or by status reports)?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true">Reporting to Top Management </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true"></div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true"></div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                    </tbody>
                </table>

                <button class="addRowBtn" type="button">Add Row</button>
                </div>
            </div>
            </div>
        </section>
        <section class="card">
        <h2 class="card-title">Labelling</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                    </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Evidence of labels on the version-controlled sources</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true">Identifications / Versions / Revisions</div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Is the baseline label applied to all files?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Label is locked</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">All latest changes to the branch merged to the release branch before labeling
</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true">No changes implemented </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Is there any private file present in official view apart from the build generated files</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                    </tbody>
                </table>

                <button class="addRowBtn" type="button">Add Row</button>
                </div>
            </div>
            </div>
        </section>
        <section class="card">
        <h2 class="card-title">Release</h2>
        <div >
            <div class="section-card">
                <div class="section-title" onclick="toggleSection(this)">
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                    </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Does the release document defines the scope of the release?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">
                            Are all known deficiencies been documented?
                            </div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true">No deficiencies in documents </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Is there adequate documentation that identifies the environment to recreate the release?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Has the release been created by using the right versions of the right components from the right repositories?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                        <tr>
                            <td><div class="cell-editable" contentEditable="true">Is the correct version of User Documentation delivered along with the System?</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option>Yes</option>
                                    <option>No</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="true"> </div></td>
                        </tr>
                    </tbody>
                </table>

                <button class="addRowBtn" type="button">Add Row</button>
                </div>
            </div>
            </div>
        </section>
      <div class="form-actions">
       <button id="submitbtn">Submit</button>
      </div>
    </main>
  </div>


<script>
function toggleAccordion(header) {
    const item = header.parentElement;

    // Close all others
    document.querySelectorAll(".accordion-item").forEach(el => {
        if (el !== item) el.classList.remove("active");
    });

    // Toggle current
    item.classList.toggle("active");
}
const addButton=document.getElementsByClassName("addRowBtn");
for (let j = 0; j < addButton.length; j++) {
    addButton[j].addEventListener("click", function () {

        const table = this.closest(".section-body").querySelector("table");
        const tbody = table.querySelector("tbody");

        const newRow = document.createElement("tr");

        for (let i = 0; i < 1; i++) {
            const td = document.createElement("td");
            const div = document.createElement("div");
            div.className = "cell-editable";
            div.contentEditable = "true";
            div.style.padding = "0.7rem";
            td.appendChild(div);
            newRow.appendChild(td);
        }
        for (let i = 0; i < 1; i++) {
            const td = document.createElement("td");
            const select = document.createElement("select");
            select.style.padding = "0.7rem";
            const option1 = document.createElement("option");
            option1.value = "";
            option1.textContent = "";
            const option2 = document.createElement("option");
            option2.value = "YES";
            option2.textContent = "YES";
            const option3 = document.createElement("option");
            option3.value = "NO";
            option3.textContent = "NO";
            select.appendChild(option1);
            select.appendChild(option2);
            select.appendChild(option3);
            td.appendChild(select);
            newRow.appendChild(td);
        }
        for (let i = 0; i < 1; i++) {
            const td = document.createElement("td");
            const div = document.createElement("div");
            div.className = "cell-editable";
            div.contentEditable = "true";
            div.style.padding = "0.7rem";
            td.appendChild(div);
            newRow.appendChild(td);
        }

        tbody.appendChild(newRow);
    });
}
document.getElementById("submitbtn").addEventListener('click',(event) =>{
    event.preventDefault();
    const result = {
        document:{},
        versionControl: [],
        baseline: [],
        configurationStatusReporting: [],
        labelling: [],
        release: []
    };
    const formateId= document.getElementById("formateId").value;
    const revision= document.getElementById("revision").value;
    const date= document.getElementById("date").value;
    const sections = document.querySelectorAll("section.card");
    result.document={
                formateId: formateId,
                revision: revision,
                date: date
            };
    sections.forEach(section => {
        const title = section.querySelector(".card-title").innerText.trim();
        const rows = section.querySelectorAll("tbody tr");

        let targetArray = null;

        if (title === "Version Control") targetArray = result.versionControl;
        else if (title === "Baseline") targetArray = result.baseline;
        else if (title === "Configuration Status Reporting") targetArray = result.configurationStatusReporting;
        else if (title === "Labelling") targetArray = result.labelling;
        else if (title === "Release") targetArray = result.release;

        if (!targetArray) return;

        rows.forEach(row => {
            const description = row.querySelector("td:nth-child(1) div").innerText.trim();
            const status = row.querySelector("td:nth-child(2) select").value.trim();
            const remarks = row.querySelector("td:nth-child(3) div").innerText.trim();
            if (description === "" || remarks === ""||  status === "") {
                return;
            }
            targetArray.push({
                description: description,
                status: status,
                remarks: remarks
            });
        });
    });
     const payload = JSON.stringify({ PhysicalAuditCheck : result });
                const xhr = new XMLHttpRequest();
                xhr.open("POST", "/AuditReport/control/createPhysicalAuditCheckList", true);
                xhr.setRequestHeader("Content-Type", "application/json");
                setTimeout
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        console.log("Success:", xhr.responseText);
                        alert("Data Stored successfully.");
                        window.location.href = "/AuditReport/control/CreateCmAuditSheet?createNext=print&formateId=" + encodeURIComponent(formateId);
                        //window.location.href = "/AuditReport/control/ViewPhysicalAuditCheckList?docId=" + encodeURIComponent(formateId);

                    } else {
                        console.error("Error:", xhr.status, xhr.statusText);
                        alert("Failed to submit data.");
                    }
                    }
                    }
          
                xhr.send(payload);
})
</script>