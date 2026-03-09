<#--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->

<style>
 .container {
      border: 1px solid #000;
      padding: 20px;
      max-width: 120rem;
      margin: auto;
      background: white;
    }
    .header {
      display: grid;
      grid-template-columns: 1fr 420px;
      align-items: center;
      gap: 20px;
      border-bottom: 2px solid #1a3fa3;
      padding-bottom: 16px;
    }
     .card {
    margin-bottom: 25px;
    padding: 20px;
    background: #f7f9fc;
    border-radius: 6px;
    box-shadow: 0 0 3px rgba(0, 0, 0, 0.08);
    }
    .header h1 {
      background: linear-gradient(135deg, #0c2d7c, #1a3fa3);
      color: white;
      padding: 16px 24px;
      font-size: 28px;
      border-radius: 8px;
      margin: 0;
    }

    .header-info {
      background: #f7f9fc;
      padding: 16px;
      border-radius: 8px;
      border: 1px solid #e0e6f0;
      font-size: 14px;
    }

    .header-info div {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 10px;
    }

    table {
      width: 100%;
      border-collapse: separate;
      border-spacing: 0;
      background: white;
    }

    th {
      background: #0c2d7c;
      color: white;
      font-size: 14px;
      text-align: center;
      padding: 10px;
      border: 1px solid #1a3fa3;
    }

    td {
      border: 1px solid #e0e6f0;
      padding: 8px;
      text-align: center;
      font-size: 14px;
    }

    tbody tr:hover {
      background: #f4f7ff;
    }

    .footer {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
    }
    input,
    select {
      border: none;
      border-bottom: 2px solid #1a3fa3;
      padding: 6px 8px;
      font-size: 14px;
      background: transparent;
      outline: none;
    }

    input:focus,
    select:focus {
      border-bottom-color: #0c2d7c;
    }
    button {
      margin-top: 3rem;
      padding: 0.6rem 1.2rem;
      font-size: 1rem;
    }

    .cell-editable {
      padding: 0.7rem;
      min-height: 30px;
      cursor: pointer;
    }

    /* Popup Editor */
    #editorModal {
  display: none;
  position: fixed;
  top: 0; left: 0;
  width: 100vw;
  height: 100vh;
  background-color: rgba(0,0,0,0.4);
  justify-content: center;
  align-items: center;
  z-index: 999;
  opacity: 0;
  transition: opacity 0.3s ease-in-out;
}

#editorModal.show {
  display: flex;
  opacity: 1;
}

#editorBox {
  background: white;
  padding: 20px;
  width: 60%;
  max-width: 600px;
  border-radius: 10px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.3);
  transform: scale(0.9);
  animation: popupZoom 0.3s ease forwards;
}

@keyframes popupZoom {
  from {
    transform: scale(0.9);
    opacity: 0;
  }
  to {
    transform: scale(1);
    opacity: 1;
  }
}


    #editorTextarea {
      height: 200px;
      font-size: 16px;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
      resize: vertical;
    }

    .editor-buttons {
      display: flex;
      justify-content: flex-end;
    }

    .editor-buttons button {
      padding: 8px 16px;
      background-color: #0c2d7c;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }
    button{
      padding: 8px 16px;
      background-color: #0c2d7c;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }

     .scroll-wrapper {
    overflow-x: auto;
    overflow-y: hidden;
    width: 100%;
    margin-top: 1rem;
    border-radius: 6px;
  }

  /* Smooth scroll & modern scrollbar */
  .scroll-wrapper::-webkit-scrollbar {
    height: 10px;
  }

  .scroll-wrapper::-webkit-scrollbar-track {
    background: #f1f1f1;
  }

  .scroll-wrapper::-webkit-scrollbar-thumb {
    background: #1a3fa3;
    border-radius: 5px;
  }

  .scroll-wrapper::-webkit-scrollbar-thumb:hover {
    background: #1a3fa3;
  }
  .loading-overlay {
    display: none; /* Hidden by default */
    position: fixed;
    top: 0; left: 0;
    width: 100vw; height: 100vh;
    background: rgba(0, 0, 0, 0.5);
    z-index: 9999;
    justify-content: center;
    align-items: center;
  }

  .loading-box {
    background: white;
    padding: 2rem;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 0 10px #00000088;
  }

  .spinner {
    border: 6px solid #f3f3f3;
    border-top: 6px solid #0c2d7c;
    border-radius: 50%;
    width: 40px;
    height: 40px;
    margin: 0 auto 1rem;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
  }

  .loading-text {
    font-size: 1.2rem;
    color: #0c2d7c;
  }
.rotate {
  
height: 19rem;
 
  width:100%;
  text-align: center;
  font-size: 12px;
  padding: 6px 4px;
}
td input{
    width:3rem;
}
.header-info select {
      width:18rem;
      border: 0px;
      margin-left: 1rem;
      padding: 1rem;
      border-bottom: 1px dashed black;
    }

    /* ===== Legend Styles ===== */
.legend-box {
  border: 1px solid #ccc;
  padding: 10px 14px;
  border-radius: 6px;
  background: #fff;
  min-width: 60%;
}

.legend-box h4 {
  margin: 0 0 8px;
  font-size: 14px;
  font-weight: bold;
  color: #0c2d7c;
}

.legend-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
}

.legend-table td {
  padding: 6px 8px;
  text-align:left;
}

/* Skill Levels */
.lvl {
  width: 34px;
  text-align: center;
  font-weight: bold;
  color: #fff;
  border-radius: 4px;
}
.lvl-0 { background:#b71c1c; }
.lvl-1 { background:#e53935; }
.lvl-2 { background:#fbc02d; color:#000; }
.lvl-3 { background:#43a047; }
.lvl-4 { background:#1b5e20; }
/* ===== Dropdown Style ===== */
.skill-value{
    width:65px;
    height:30px;
    font-size:13px;
    font-weight:bold;
    text-align:center;

    background:#e0e0e0;
    color:black;

    border:none;
    border-bottom:2px solid #1976d2;   /* Always blue bottom border */
        border-radius:8px;          /* Curved border */
    


    outline:none;
    cursor:pointer;
}

/* ===== Cell Color Classes ===== */
.cell-lvl-0{ background:#b71c1c !important; }
.cell-lvl-1{ background:#e53935 !important; }
.cell-lvl-2{ background:#fbc02d !important; }
.cell-lvl-3{ background:#2e7d32 !important; }
.cell-lvl-4{ background:#1b5e20 !important; }

/* When cell has color */
td[class*="cell-lvl-"] .skill-value{
    background:transparent;
    color:white;
    border-bottom:2px solid #1976d2;
}

/* Yellow background text */
.cell-lvl-2 .skill-value{
    color:black;
}

/* Smooth transition */
td{
    transition:background 0.2s ease-in-out;
}
/* Training Status */
.status {
  width: 40px;
  text-align: center;
  font-weight: bold;
  border-radius: 4px;
  color: #fff;
}
.trained { background:#2e7d32; }
.planned { background:#f9a825; color:#000; }
.na { background:#757575; }

.edit-select {
    width: 100%;
    border: none;
    background: transparent;
    text-align: center;
    cursor: pointer;
}

 .footer {
    margin-bottom: 25px;
    padding: 20px;
    background: white;
    border-radius: 6px;
    box-shadow: 0 0 3px rgba(0, 0, 0, 0.08);
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
}
.footer div {
    display: flex;
    flex-direction: column;
    gap: 0.4rem;
  }
  .flow-container {
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 2rem 0;
  }

  .flow-item {
      display: flex;
      align-items: center;
  }

  .flow-circle {
      width: 120px;
      height: 120px;
      border: 3px solid #000;
      border-radius: 5%;
      display: flex;
      padding:10px;
      align-items: center;
      justify-content: center;
      font-weight: bold;
      text-align: center;
      background: #fff;
  }

  .flow-line {
      width: 120px;
      height: 3px;
      background: #000;
      position: relative;
      margin: 0 10px;
  }

  .flow-text {
      position: absolute;
      top: -22px;
      left: 50%;
      transform: translateX(-50%);
      font-size: 13px;
      font-weight: 600;
      background: #fff;
      padding: 0 6px;
  }

  .remarks-box {
    margin-top: 8px
    width: 220px;
    padding: 8px;
    border-radius: 6px;
    background-color: #f1f3f8;
    border-left: 4px solid #0c2d7c;
    font-size: 1.2rem;
  }

  .remarks-text {
    margin-top: 4px;
    color: #333;
  }
  
  .flex{
    flex-direction:column;
  }
  .status.not-required {
  background: white;
  border: 1px solid #ccc;
  width: 40px;
  height: 25px;
   border-radius: 6px;
}
</style>

<div id="loadingOverlay" class="loading-overlay">
  <div class="loading-box">
    <div class="spinner"></div>
    <div class="loading-text">Updating data...</div>
  </div>
</div>

<div class="container">
  <header class="header">
    <h1 style="color:white;">Skill Matrix</h1>
      <div class="header-info">
        <div>Reviewed on: <input type="date" id="docId" value="${header.reviewedOn!''}"/></div>
        <div style="margin-top:1rem;">Next Review on: <input type="date" id="revision" value="${header.nextReviewOn!''}"/></div>
        <div style="margin-top:1rem;">Update on: <input type="date" id="saveDate" value="${header.updateNo!''}"/></div>
        <div>Assessment Period : 
            <select id="assement">
                <option value="Every quarter" <#if (header.everyQuarter!'') == 'Every quarter'>selected</#if>>Every quarter</option>
                <option value="Half Yearly" <#if (header.everyQuarter!'') == 'Half Yearly'>selected</#if>>Half Yearly</option>
            </select>
        </div>
      </div>
  </header>
    <div style="display:flex; gap:24px; margin:20px 0;">

  <div class="legend-box">
    <h4>Skill Level</h4>
    <table class="legend-table">
      <tr><td class="lvl lvl-0">0</td><td>Not Applicable</td></tr>
      <tr><td class="lvl lvl-1">1</td><td>The Employee has a basic knowledge can do the task independently (Basic level)</td></tr>
      <tr><td class="lvl lvl-2">2</td><td>The Employee has the skill for independent task completion and quality that go beyond the basic(Advance level)</td></tr>
      <tr><td class="lvl lvl-3">3</td><td>The Employee has the skill for independent and qualitative task(Expert)</td></tr>
      <tr><td class="lvl lvl-4">4</td><td>The Employee has the skill for independent and qualitative task completion and may initiate optimization approaches,sources of error fix and work out solutions(specialist)</td></tr>
    </table>
  </div>

  <div class="legend-box">
    <h4>Training Status</h4>
    <table class="legend-table">
      <tr><td class="status lvl-0">H1</td><td>Training Identified &mdash; First Half</td></tr>
      <tr><td class="status planned">H1</td><td>Training Planned &mdash; First Half</td></tr>
      <tr><td class="status trained">H1</td><td>Training Completed &mdash; First Half</td></tr>
      <tr><td class="status lvl-0">H2</td><td>Training Identified &mdash; Second Half</td></tr>
      <tr><td class="status trained">H2</td><td>Training Planned &mdash; Second Half</td></tr>
      <tr><td class="status planned">H2</td><td>Training Completed &mdash; Second Half</td></tr>
       <td class="status not-required"></td>
      <td>Training Not Required</td>
    </tr>
    </table>
  </div>

</div>
  <div class="scroll-wrapper">
    <table id="skillTable">
      <thead>
        <tr>
            <th style="width:15rem"></th>
            <th style="width:15rem"></th>
            <th style="width:5rem"></th>
            <#list topicDetails as topic>
                <th colspan="${topic.SubHeader ?size}" style="text-align:center">${topic.Header.skillName}</th>
            </#list>
        </tr>
        <tr>
            <th>Staff</th>
            <th>Functions</th>
            <th>Skill Level</th>
            <#list topicDetails as topic>
                <#list topic.SubHeader as sub>
                    <th class="rotate" data-id="${sub.skillSubTitleId}">${sub.subTitleName}</th>
                </#list>
            </#list>
        </tr>
      </thead>
      <tbody>
      <#list skillOutDetails as data>
        <#-- Row 1: Employee ID and Should Values -->
        <tr style="border:3px solid black;border-bottom:0px;" class="emp-group">
            <td style="border-right:3px solid black;"><div class="cell-editable emp-id" contenteditable="true">${data.employe.empId}</div></td>
            <td style="border-right:3px solid black;" rowspan="3">
                <select class="emp-func">
                    <#list ["Marketing","NPD","PDC","NPD & PDC", "Purchase","Production","P.P","Supervisor- production","Maintenance In Charge","QC","Subcontract"] as func>
                        <option value="${func}" <#if data.employe.functionEmp == func>selected</#if>>${func}</option>
                    </#list>
                </select>
            </td>
            <td style="border-right:3px solid black;">Should</td>
            <#list data.skill as i> 
                <td style="border-right:3px solid black;">
                   <select class="skill-value should-val">
    <#list 0..4 as val>

        <#if val == 0>
            <#assign bgColor = "#b71c1c">
            <#assign txtColor = "white">
        <#elseif val == 1>
            <#assign bgColor = "#e53935">
            <#assign txtColor = "white">
        <#elseif val == 2>
            <#assign bgColor = "#fbc02d">
            <#assign txtColor = "black">
        <#elseif val == 3>
            <#assign bgColor = "#43a047">
            <#assign txtColor = "white">
        <#else>
            <#assign bgColor = "#1b5e20">
            <#assign txtColor = "white">
        </#if>

        <option value="${val}"
            style="background-color:${bgColor};color:${txtColor};"
            <#if i.should == val?string>selected</#if>>
            ${val}
        </option>

    </#list>
</select>
                </td>
            </#list>
        </tr>
        <#-- Row 2: Employee Name and Actual Values -->
        <tr style="border-left:3px solid black;border-right:3px solid black">
            <td style="border-right:3px solid black;"><div class="cell-editable emp-name" contenteditable="true">${data.employe.empName}</div></td>
            <td style="border-right:3px solid black;">Actual</td>
            <#list data.skill as i> 
                <td style="border-right:3px solid black;">
               <select class="skill-value actual-val">
    <#list 0..4 as val>

        <#if val == 0>
            <#assign bgColor = "#b71c1c">
            <#assign txtColor = "white">
        <#elseif val == 1>
            <#assign bgColor = "#e53935">
            <#assign txtColor = "white">
        <#elseif val == 2>
            <#assign bgColor = "#fbc02d">
            <#assign txtColor = "black">
        <#elseif val == 3>
            <#assign bgColor = "#43a047">
            <#assign txtColor = "white">
        <#else>
            <#assign bgColor = "#1b5e20">
            <#assign txtColor = "white">
        </#if>

        <option value="${val}"
            style="background-color:${bgColor};color:${txtColor};"
            <#if i.actual == val?string>selected</#if>>
            ${val}
        </option>

    </#list>
</select>
                </td>
            </#list>
        </tr>
        <#-- Row 3: Position and Training Plan -->
        <tr style="border:3px solid black;border-top:0px;">
            <td style="border-right:3px solid black;"><div class="cell-editable emp-pos" contenteditable="true">${data.employe.position}</div></td>
            <td style="border-right:3px solid black;">Training Plan</td>
            <#list data.skill as i> 
                <td style="border-right:3px solid black;" class="training-cell">
                    <select class="skill-value training-val" onchange="updateTrainingColor(this)">
                        <option value="0" <#if i.trainingPlan == "0">selected</#if>></option>
                        <option value="1" style="background-color:Red;color:white;" <#if i.trainingPlan == "1">selected</#if>>H1</option>
                        <option value="2" style="background-color:yellow;color:black;" <#if i.trainingPlan == "2">selected</#if>>H1</option>
                        <option value="3" style="background-color:green;color:white;" <#if i.trainingPlan == "3">selected</#if>>H1</option>
                        <option value="4" style="background-color:Red;color:white;" <#if i.trainingPlan == "4">selected</#if>>H2</option>
                        <option value="5" style="background-color:yellow;color:black;" <#if i.trainingPlan == "5">selected</#if>>H2</option>
                        <option value="6" style="background-color:green;color:white;" <#if i.trainingPlan == "6">selected</#if>>H2</option>
                    </select>
                </td>
            </#list>
        </tr>
      </#list>
      </tbody>
    </table>
  </div>
    <footer class="footer">
      <div>Prepared By:<input  id="preparer" value="${header.preparedBy!''}"/></div>
      
    </footer>
    
    <div style="display:flex; gap:10px;">
        <button id="FinalUpdateBtn" style="background-color:#0c2d7c; color:white; border-radius:4px; font-size:1.2rem;">
           Update
        </button>
      
      <button id="PrintBtn" style="background-color:#0c2d7c; border-radius:4px;">
         <a style="color:white; font-size:1.2rem; text-decoration:none;" href="skillMatrixReport?skillDocId=${header.skillDocId!''}">Print Document</a>
      </button>
    </div>
</div>
<#if approver?has_content>
<#else>
    <section class="card">
        <form method="post" id="sendForm" action="viewSkillMatrix">
            <input type="hidden" name="docId" value="${header.skillDocId}" />
            <input type="hidden" name="skillDocId" value="${header.skillDocId}" />
            <input type="hidden" name="approver" value="done" />
            <input type="hidden" name="createApprover" value="done" />
            <div class="grid">
                <div class="form-group">
                <label for="preparer">Send Document To</label>
                <select name="senderApprover">
                    <#list userLoginList as login>
                    <option value="${login.userLoginId}">${login.partyId}</option>
                    </#list>
                </select>
                </div>   
            </div>
            <button type="submit" >Send</button>
        </form>
    </section>
</#if>
<#if docStatus?has_content>
    <#if docStatus == "Open">
        <#if approvalBox?has_content>
        <section class="card">
            <form id="actionForm"
                    method="post"
                    action="viewSkillMatrix">
                <input type="hidden" name="flowId" value="${approvalBox.genId}" />  
                <input type="hidden" name="docId" value="${header.skillDocId}" />
                <input type="hidden" name="skillDocId" value="${header.skillDocId}" />
               <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <input type="hidden" name="open" value="done" />
                <footer class="footer">
                    <div>
                        <label>Submit for review/ approval</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                                <option value="${login.userLoginId}">
                                    ${login.partyId}
                                </option>
                            </#list>
                        </select>
                    </div>
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <label>Clearence/Closed</label>
                        <input type="text" name="role" required placeholder="Enter the Role"/>
                        <input type="text" name="roleName" placeholder="Enter the Name" required/>
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                </footer>
                <button type="button" id="approveBtn">Clearence</button>
                <button type="button" id="rejectBtn">Reject</button>
            </form>
            </section>
        <#else>
        <#if approvals?has_content>
        <section class="card">
            <form id="actionForm"
                method="post"
                action="viewSkillMatrix">
                <input type="hidden" name="flowId" value="${approvals.genId}" />  
                <input type="hidden" name="docId" value="${header.skillDocId}" />
                <input type="hidden" name="skillDocId" value="${header.skillDocId}" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <footer class="footer">
                    <div>
                        <label>Submit for review/ approval</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">
                                ${login.partyId}
                            </option>
                            </#list>
                        </select>
                    </div>
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <label>Approver/Reviewer</label>
                        <input type="text" name="role" required placeholder="Enter the Role"/>
                        <input type="text" name="roleName" placeholder="Enter the Name" required/>
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                     </footer>
                <button type="button" id="approveBtn"> Accept</button>
                <button type="button" id="rejectBtn">Reject</button>
            </form>
          </section>
        </#if>
        <#if closedRequest?has_content>
        <section class="card">
            <form id="actionForm"
                method="post"
                action="viewSkillMatrix">
                <input type="hidden" name="flowId" value="${closedRequest.genId}" />  
                <input type="hidden" name="docId" value="${header.skillDocId}" />
                <input type="hidden" name="skillDocId" value="${header.skillDocId}" />
                <input type="hidden" name="closedDoc" value="done" />
                <input type="hidden" name="approver" value="done" />
                <input type="hidden" name="approved" id="approvedFlag" />
                <footer class="footer">
                    <div>
                        <label>Submit for Close Request</label>
                        <select name="senderApprover" id="sender">
                            <option value=""></option>
                            <#list userLoginList as login>
                            <option value="${login.userLoginId}">
                                ${login.partyId}
                            </option>
                            </#list>
                        </select>
                    </div>
                    <div>
                        <label>Remarks</label>
                        <input type="text" name="remarks" required />
                    </div>
                    <div>
                        <input type="hidden" name="status"  required id="statusNew"/>
                    </div>
                     </footer>
                <button type="button" id="approveBtn"> Send</button>
                <button type="button" id="rejectBtn" style="display:none">Reject</button>
            </form>
            </section>
        </#if>
        </#if>
    </#if>
</#if>

<#if docSender?has_content>
    <section class="card">
        <form method="post" action="viewSkillMatrix">
            <input type="hidden" name="docId" value="${header.skillDocId}" />
            <input type="hidden" name="skillDocId" value="${header.skillDocId}" />
            <input type="hidden" name="approver" value="done" />
            <input type="hidden" name="viewer" value="done" />
            <div class="grid">
                <div class="form-group">
                <label for="preparer">Send the Document To View</label>
                <select name="senderApprover">
                    <option value=""></option>
                    <#list userLoginList as login>
                    <option value="${login.userLoginId}">${login.partyId}</option>
                    </#list>
                </select>
                </div>   
            </div>
            <button type="submit" >Send</button>
        </form>
    </section>
</#if>
<div class="flow-container">
    <#if header?has_content>
        <div class="flow-item">
            <div class="flow-circle">Prepared By  ${header.preparedBy!''}</div>
        </div>
        </#if>
    <#if approvalList?has_content>
  <#list approvalList as approval>

    <div class="flow-line">
      <span class="flow-text">Send To -</span>
    </div>

    <div class="flow-item">
      <div class="flow-circle flex">
        <p>
        ${approval.partyId}
        <br/>
        <#if approval.shiftStatusId?has_content>
          Approved
        <#else>
          ${approval.statusId}
        </#if>
        </p>
        
      
      <#if approval.remarksContent?has_content>
        <div class="remarks-box">
          <strong>Remarks:</strong>
          <div class="remarks-text">
            ${approval.remarksContent!""}
          </div>
        </div>
      </#if>
      </div>
    </div>

  </#list>
    </#if>
</div>

<script>
document.getElementById("approveBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "ti";
        console.log("work here")
        document.getElementById("actionForm").submit();
    });
    document.getElementById("rejectBtn")?.addEventListener("click", function () {
        document.getElementById("approvedFlag").value = "re"; // reject
        document.getElementById("actionForm").submit();
    });
function updateTrainingColor(sel) {
    const colors = {
        "0": {bg: "", text: ""},
        "1": {bg: "Red", text: "white"},
        "2": {bg: "yellow", text: "black"},
        "3": {bg: "green", text: "white"},
        "4": {bg: "Red", text: "white"},
        "5": {bg: "yellow", text: "black"},
        "6": {bg: "green", text: "white"}
    };
    const style = colors[sel.value];
    sel.style.backgroundColor = style.bg;
    sel.style.color = style.text;
    sel.parentElement.style.backgroundColor = style.bg;
}

// Initialize colors on load
document.querySelectorAll('.training-val').forEach(updateTrainingColor);

document.getElementById("FinalUpdateBtn").addEventListener("click", function() {
    const skillDocId = "${header.skillDocId!''}";
    const templateId = "${templateId!''}";
    
    const header = {
        skillDocId: skillDocId,
        templateId: templateId,
        department: "General", // Using a default since it wasn't in your view code
        review: document.getElementById("docId").value,
        nextreview: document.getElementById("revision").value,
        saveDate: document.getElementById("saveDate").value,
        assement: document.getElementById("assement").value,
        prepare: document.getElementById("preparer").value,
        prepareview: document.getElementById("previewer").value,
        approve: document.getElementById("approver").value
    };

    const skillTitles = [];
    document.querySelectorAll("th.rotate").forEach(th => skillTitles.push(th.getAttribute("data-id")));

    const employees = [];
    const rowGroups = document.querySelectorAll(".emp-group");

    rowGroups.forEach(groupRow => {
        const actualRow = groupRow.nextElementSibling;
        const trainingRow = actualRow.nextElementSibling;

        const employee = {
            employeeId: groupRow.querySelector(".emp-id").innerText.trim(),
            employeeName: actualRow.querySelector(".emp-name").innerText.trim(),
            designation: trainingRow.querySelector(".emp-pos").innerText.trim(),
            function: groupRow.querySelector(".emp-func").value,
            skills: []
        };

        const shouldSelects = groupRow.querySelectorAll(".should-val");
        const actualSelects = actualRow.querySelectorAll(".actual-val");
        const trainingSelects = trainingRow.querySelectorAll(".training-val");

        skillTitles.forEach((titleId, idx) => {
            employee.skills.push({
                skillTitleId: titleId,
                should: shouldSelects[idx].value,
                actual: actualSelects[idx].value,
                trainingPlan: trainingSelects[idx].value
            });
        });
        employees.push(employee);
    });

    const payload = JSON.stringify({ skillMatrixList: { header, employees } });

    document.getElementById("loadingOverlay").style.display = "flex";
    
    fetch("/AuditReport/control/updateSkillMatrix", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: payload
    })
    .then(response => {
        document.getElementById("loadingOverlay").style.display = "none";
        if (response.ok) {
            alert("Data updated successfully!");
            location.reload();
        } else {
            alert("Update failed.");
        }
    })
    .catch(err => {
        document.getElementById("loadingOverlay").style.display = "none";
        alert("Error: " + err);
    });
});


function updateCellColor(select){

    var td = select.closest("td");

    td.classList.remove(
        "cell-lvl-0",
        "cell-lvl-1",
        "cell-lvl-2",
        "cell-lvl-3",
        "cell-lvl-4"
    );

    if(select.value !== ""){
        td.classList.add("cell-lvl-" + select.value);
    }
}

document.addEventListener("DOMContentLoaded", function(){

    document.querySelectorAll(".should-val, .actual-val").forEach(function(select){

        updateCellColor(select);

        select.addEventListener("change", function(){
            updateCellColor(this);
        });

    });

});

</script>