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
    color:black;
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
  <div class="accordion-item">
    <div class="accordion-header" onclick="toggleAccordion(this)">
      Configuration Management Physical Audit CheckList
    </div>

    <div class="accordion-body"> 
    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Formate Number</label><input type="text" id="formateId" value="${physicalauditCheckListHeader.docId}"></div>
          <div class="form-group"><label>Revision</label><input type="text" id="revision" value="${physicalauditCheckListHeader.revision}"></div> 
          <div class="form-group"><label>Date</label><input type="date" id="date" value="${physicalauditCheckListHeader.date}"></div>  
          <input type="hidden" id="genId" value="${physicalauditCheckListHeader.genId}">
        
        </div>
      </section>
      <#if physicalauditCheckListData.versionControl?has_content>
        <section class="card">
        <h2 class="card-title">Version Control</h2>
        <div >
            <div class="section-card">
                <div class="section-title" >
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                         <th>FeedBack</th>
                        <th>Attachments</th>
                    </tr>
                    </thead>
                    <tbody>
                        <#list physicalauditCheckListData.versionControl as data>
                        <tr>
                            <td style="display:none;"><div class="cell-editable" contentEditable="false">${data.genId}</div></td>
                            <td><div class="cell-editable" contentEditable="false">${data.description}</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option value="YES" <#if data.status == "YES">selected</#if>>YES</option>
                                    <option value="NO"  <#if data.status == "NO">selected</#if>>NO</option>
                                    <option value="NA"  <#if data.status == "NA">selected</#if>>NA</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="false">${data.remarks}</div></td>
                            <td><div class="cell-editable" contentEditable="<#if data.feedback?has_content>false<#else>true</#if>"><#if data.feedback?has_content><#list data.feedback as feed>${feed.additionalDetail!""}</#list></#if> </div></td>
                            <td>
                                <#if data.docs?has_content><#list data.docs as feed>
                                <h4>${feed.fileName}</h4>
                                    <button class="btn btn-doc"
                                            onclick="downloadPdf('${feed.fileBase64?js_string}', '${feed.fileName}',event)">
                                            ${feed.fileName}
                                </button></#list></#if> 
                                <#if approvals?has_content>
                                <input class="fileInput" type="file" />
                                <button class="uploadBtn">Upload</button>
                                 </#if>
                            </td>
                        </tr>
                        </#list>
                    </tbody>
                </table>

                <button class="addRowBtn2" type="button" style="display:none;">Add Row</button>
                </div>
            </div>
            </div>
        </section>
      </#if>
      <#if physicalauditCheckListData.baseline?has_content>
        <section class="card">
        <h2 class="card-title">Baseline</h2>
        <div >
            <div class="section-card">
                <div class="section-title" >
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                        <th>FeedBack</th>
                        <th>Attachments</th>
                    </tr>
                    </thead>
                    <tbody>
                        <#list physicalauditCheckListData.baseline as data>
                        <tr>
                            <td style="display:none;"><div class="cell-editable" contentEditable="false">${data.genId}</div></td>
                            <td><div class="cell-editable" contentEditable="false">${data.description}</div></td>
                            <td style="width:1rem">
                               <select>
                                    <option value="YES" <#if data.status == "YES">selected</#if>>YES</option>
                                    <option value="NO"  <#if data.status == "NO">selected</#if>>NO</option>
                                    <option value="NA"  <#if data.status == "NA">selected</#if>>NA</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="false">${data.remarks} </div></td>
                            <td><div class="cell-editable" contentEditable="<#if data.feedback?has_content>false<#else>true</#if>"><#if data.feedback?has_content><#list data.feedback as feed>${feed.additionalDetail!""}</#list></#if> </div></td>
                            <td>
                                <#if data.docs?has_content><#list data.docs as feed>
                                <h4>${feed.fileName}</h4>
                                    <button class="btn btn-doc"
                                            onclick="downloadPdf('${feed.fileBase64?js_string}', '${feed.fileName}',event)">
                                            ${feed.fileName}
                                </button></#list></#if> 
                                <#if approvals?has_content>
                                <input class="fileInput" type="file" />
                                <button class="uploadBtn">Upload</button>
                                 </#if>
                            </td>
                        </tr>
                        </#list>
                    </tbody>
                </table>

                <button class="addRowBtn2" type="button" style="display:none;">Add Row</button>
                </div>
            </div>
            </div>
        </section>
      </#if>
      <#if physicalauditCheckListData.configurationStatusReporting?has_content>
        <section class="card">
        <h2 class="card-title">Configuration Status Reporting</h2>
        <div >
            <div class="section-card">
                <div class="section-title" >
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                         <th>FeedBack</th>
                        <th>Attachments</th>
                    </tr>
                    </thead>
                    <tbody>
                        <#list physicalauditCheckListData.configurationStatusReporting as data>
                        <tr>
                            <td style="display:none;"><div class="cell-editable" contentEditable="false">${data.genId}</div></td>
                            <td><div class="cell-editable" contentEditable="false">${data.description}</div></td>
                            <td style="width:1rem">
                               <select>
                                    <option value="YES" <#if data.status == "YES">selected</#if>>YES</option>
                                    <option value="NO"  <#if data.status == "NO">selected</#if>>NO</option>
                                    <option value="NA"  <#if data.status == "NA">selected</#if>>NA</option>
                                </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="false">${data.remarks} </div></td>
                            <td><div class="cell-editable" contentEditable="<#if data.feedback?has_content>false<#else>true</#if>"><#if data.feedback?has_content><#list data.feedback as feed>${feed.additionalDetail!""}</#list></#if> </div></td>
                            <td>
                                <#if data.docs?has_content><#list data.docs as feed>
                                <h4>${feed.fileName}</h4>
                                    <button class="btn btn-doc"
                                            onclick="downloadPdf('${feed.fileBase64?js_string}', '${feed.fileName}',event)">
                                            ${feed.fileName}
                                </button></#list></#if> 
                                <#if approvals?has_content>
                                <input class="fileInput" type="file" />
                                <button class="uploadBtn">Upload</button>
                                 </#if>
                            </td>
                        </tr>
                        
                        </#list>
                    </tbody>
                </table>

                <button class="addRowBtn2" type="button" style="display:none;">Add Row</button>
                </div>
            </div>
            </div>
        </section>
      </#if>
      <#if physicalauditCheckListData.labelling?has_content>
        <section class="card">
        <h2 class="card-title">Labelling</h2>
        <div >
            <div class="section-card">
                <div class="section-title" >
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                         <th>FeedBack</th>
                        <th>Attachments</th>
                    </tr>
                    </thead>
                    <tbody>
                        <#list physicalauditCheckListData.labelling as data>
                        <tr>
                            <td style="display:none;"><div class="cell-editable" contentEditable="false">${data.genId}</div></td>
                            <td><div class="cell-editable" contentEditable="false">${data.description}</div></td>
                            <td style="width:1rem">
                             <select>
                                <option value="YES" <#if data.status == "YES">selected</#if>>YES</option>
                                <option value="NO"  <#if data.status == "NO">selected</#if>>NO</option>
                                <option value="NA"  <#if data.status == "NA">selected</#if>>NA</option>
                            </select>
                            </td>
                            <td><div class="cell-editable" contentEditable="false">${data.remarks} </div></td>
                            <td><div class="cell-editable" contentEditable="<#if data.feedback?has_content>false<#else>true</#if>"><#if data.feedback?has_content><#list data.feedback as feed>${feed.additionalDetail!""}</#list></#if> </div></td>
                            <td>
                                <#if data.docs?has_content><#list data.docs as feed>
                                <h4>${feed.fileName}</h4>
                                    <button class="btn btn-doc"
                                            onclick="downloadPdf('${feed.fileBase64?js_string}', '${feed.fileName}',event)">
                                            ${feed.fileName}
                                </button></#list></#if> 
                                <#if approvals?has_content>
                                <input class="fileInput" type="file" />
                                <button class="uploadBtn">Upload</button>
                                 </#if>
                            </td>
                        </tr>
                        </#list>
                    </tbody>
                </table>

                <button class="addRowBtn2" type="button" style="display:none;">Add Row</button>
                </div>
            </div>
            </div>
        </section>
      </#if>
      <#if physicalauditCheckListData.release?has_content>
        <section class="card">
        <h2 class="card-title">Release</h2>
        <div >
            <div class="section-card">
                <div class="section-title" >
                </div>
                <div class="section-body">
                <table>
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th>Status (Yes/No/NA)</th>
                        <th>Remarks</th>
                         <th>FeedBack</th>
                        <th>Attachments</th>
                    </tr>
                    </thead>
                    <tbody>
                        <#list physicalauditCheckListData.release as data>
                        <tr>
                             <td style="display:none;"><div class="cell-editable" contentEditable="false">${data.genId}</div></td>
                            <td><div class="cell-editable" contentEditable="false">${data.description}</div></td>
                            <td style="width:1rem">
                                <select>
                                    <option value="YES" <#if data.status == "YES">selected</#if>>Yes</option>
                                    <option value="NO"  <#if data.status == "NO">selected</#if>>NO</option>
                                    <option value="NA"  <#if data.status == "NA">selected</#if>>NA</option>
                                </select>
                            </td>
                            <td>
                                <div class="cell-editable" contentEditable="false">${data.remarks} </div>
                            </td>
                            <td>
                                <div class="cell-editable" contentEditable="<#if data.feedback?has_content>false<#else>true</#if>"><#if data.feedback?has_content><#list data.feedback as feed>${feed.additionalDetail!""}</#list></#if> 
                                </div>
                            </td>
                            <td>
                                <#if data.docs?has_content><#list data.docs as feed>
                                <h4>${feed.fileName}</h4>
                                    <button class="btn btn-doc"
                                            onclick="downloadPdf('${feed.fileBase64?js_string}', '${feed.fileName}',event)">
                                            ${feed.fileName}
                                </button></#list></#if> 
                                <#if approvals?has_content>
                                <input class="fileInput" type="file" />
                                <button class="uploadBtn">Upload</button>
                                 </#if>
                            </td>
                        </tr>
                        </#list>
                    </tbody>
                </table>

                <button class="addRowBtn2" type="button" style="display:none;">Add Row</button>
                </div>
            </div>
            </div>
        </section>
      </#if>
      <div class="form-actions">
        <button id="editBtn2" style="color:white; font-size:1.4rem;">Edit</button>
       <button style="display:none" id="submitbtn">Submit</button>
      </div>
    </main>
    </div>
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
const addButton=document.getElementsByClassName("addRowBtn2");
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
function updateFemaNumber(femano, rev) {
            let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
            return cleaned + "_R" + rev;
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
    console.log(result)
      const payload = JSON.stringify({ PhysicalAuditCheck : result });
                const xhr = new XMLHttpRequest();
                xhr.open("POST", "/AuditReport/control/updatePhysicalAuditCheckList", true);
                xhr.setRequestHeader("Content-Type", "application/json");
                setTimeout
                xhr.onreadystatechange = function () {
                    if (xhr.status === 200) {
                        console.log("Success:", xhr.responseText);
                        alert("Data Stored successfully.");
                    } else {
                        console.error("Error:", xhr.status, xhr.statusText);
                        alert("Failed to submit data.");
                    }
                    }
          
                xhr.send(payload);
});

document.querySelectorAll("select").forEach(sel => {
    sel.disabled = true;
});

document.getElementById("editBtn2").addEventListener("click", function () {
    //document.getElementById("printBtn").style.display="none";
    // Enable editable text fields
    document.querySelectorAll(".cell-editable").forEach(el => {
        el.contentEditable = "true";
        el.style.background = "#fff";
        el.style.border = "1px solid #ccc";
    });

    // Enable all selects
    document.querySelectorAll("select").forEach(sel => {
        sel.disabled = false;
    });

    // Show Add Row buttons
    document.querySelectorAll(".addRowBtn2").forEach(btn => {
        btn.style.display = "inline-block";
    });

    // Show Submit button
    document.getElementById("submitbtn").style.display = "inline-block";

    // Hide Edit button
    this.style.display = "none";
});


function sendUploadData(form){
    const payload = JSON.stringify({ documentDetails: form });
        // AJAX POST
        console.log(form)
        const xhr = new XMLHttpRequest();
        xhr.open("POST", "/AuditReport/control/defaultLoad", true); 
        xhr.setRequestHeader("Content-Type", "application/json");
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    console.log("Success:", xhr.responseText);
                    alert("NC Report submitted successfully.");
                   
                } else {
                    console.error("Error:", xhr.status, xhr.statusText);
                    alert("Failed to submit NC report.");
                }
            }
        };
        xhr.send(payload);
}

document.querySelectorAll(".uploadBtn").forEach(btn => {

    btn.addEventListener("click", async function () {

        const row = this.closest("tr");
        const formateId= document.getElementById("formateId").value;

        const fileInput = row.querySelector(".fileInput");
        const file = fileInput.files[0];

        if (!file) {
            alert("Please select a file");
            return;
        }

        // ----- get genId -----
        const genIdEl = row.querySelector("td:nth-child(1) div");
        if (!genIdEl) {
            console.error("genId not found");
            return;
        }
        const genId = genIdEl.innerText.trim();

        // ----- get remarks -----
        const remarksElement = row.querySelector("td:nth-child(5) div");
        if (!remarksElement) {
            console.error("remarks element not found");
            return;
        }

        const remarks = remarksElement.innerText.trim();
        console.log("remarks"+remarks)
        let remarkValue = null;
        if (remarksElement.isContentEditable) {
            remarkValue = remarks;
        }

        let rowObj = {};

        try {
            const base64Data = await readFileAsBase64(file);

            rowObj = {
                docId:formateId,
                value: file.name,
                feedback: remarkValue,
                file: base64Data,
                doctype: remarks,
                genId: genId
            };

        } catch (error) {
            console.error("File reading error:", error);
        }

        console.log("it is working");
        console.log(rowObj);
        sendUploadData(rowObj)
    });
});
</script>