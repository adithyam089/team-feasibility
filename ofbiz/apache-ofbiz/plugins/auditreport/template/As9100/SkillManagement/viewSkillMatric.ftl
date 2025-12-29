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
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-bottom: 2px solid #000;
      padding-bottom: 10px;
    }

    .header h1 {
      background: #0c2d7c;
      padding: 10px;
      color:white;
      margin: 0;
      height:9rem;
      vertical-align:center;
      flex-grow: 1;
         
    }

    .header-info {
      text-align: right;
      padding-left: 10px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
      min-width: 1800px;
    }

    th, td {
      border: 1px solid #000;
      padding: 8px;
      text-align: left;
    }

    .footer {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
    }

    input {
      border: 0px;
      margin-left: 1rem;
      padding: 1rem;
      border-bottom: 1px dashed black;
    }

    input[type="date"] {
      width: 16rem;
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
    width:1rem;
    writing-mode: vertical-rl;
    transform: rotate(180deg);
    white-space: nowrap;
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
  </style>


<div class="container">
  <header class="header">
    <h1 style="color:white;">Skill Matrix</h1>
      <div class="header-info">
        <div>Reviewed on: <input  id="docId" value="${header.reviewedOn}"/></div>
        <div style="margin-top:1rem;">Next Review on: <input  id="revision" value="${header.nextReviewOn}"/></div>
        <div style="margin-top:1rem;">Update on: <input  id="saveDate" value="${header.updateNo!""}"/></div>
        <div>Assessment Period : <input  value="${header.everyQuarter!""}"/></div>
      </div>
  </header>
    
  <div class="scroll-wrapper">
    <table>
      <thead>
        <tr>
            <th style="width:15rem">Staff</th>
            <th style="width:15rem">Functions</th>
            <th style="width:5rem">Skill Level</th>
            <#list topicDetails as topic>
                <th colspan="${topic.SubHeader ?size}" style="text-align:center">${topic.Header.skillName}</th>
            </#list>
        </tr>
        <tr>
            <th ></th>
            <th ></th>
            <th ></th>
            <#list topicDetails as topic>
            <#list topic.SubHeader as sub>
                <th class="rotate">${sub.subTitleName}</th>
                </#list>
            </#list>
        </tr>
        
      </thead>
      <#assign totalSubHeaders = 0>
      <#list topicDetails as item>
            <#assign totalSubHeaders = totalSubHeaders + (item.SubHeader?size)>
        </#list>
      <tbody>
      <#list skillOutDetails as data>
        <tr style="border:3px solid black;border-bottom:0px;">
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">${data.employe.empId}</div></td>
            <td style="border-right:3px solid black;" rowspan="3"><div  >${data.employe.functionEmp}</div></td>
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Should</div></td>
        <#list data.skill as i> 
            
              <td style="border-right:3px solid black;">${i.should}</td>
            
        </#list>
        </tr>
        <tr style="border-left:3px solid black;border-right:3px solid black">
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">${data.employe.empName}</div></td>
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Actual</div></td>
         <#list data.skill as i> 
              <td style="border-right:3px solid black;">${i.actual}</td>
        </#list>
        </tr>
        <tr style="border:3px solid black;border-top:0px;">
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">${data.employe.position}</div></td>
            <td style="border-right:3px solid black;"><div class="cell-editable" contenteditable="true">Training Plan</div></td>
            <#list data.skill as i> 
              <#if "0" == i.trainingPlan>
                <td style="border-right:3px solid black;">
              <#elseif '1' == i.trainingPlan>
                <td style="border-right:3px solid black;background-color:Red;color:white;">H1
              <#elseif '2' == i.trainingPlan>
                <td style="border-right:3px solid black;background-color:yello;color:white;">H1
              <#elseif '3' == i.trainingPlan>
                <td style="border-right:3px solid black;background-color:green;color:white;">H1
              <#elseif '4' == i.trainingPlan>
                <td style="border-right:3px solid black;background-color:Red;color:white;">H2
              <#elseif '5' == i.trainingPlan>
                <td style="border-right:3px solid black;background-color:yellow;color:white;">H2
              <#elseif '6' == i.trainingPlan>
                <td style="border-right:3px solid black;background-color:green;color:white;">H2
              </#if></td>
        </#list>
        </tr>
        </#list>
      </tbody>
    </table>
  </div>
    <footer class="footer">
      <div>Prepared By:<input  id="preparer" value="${header.preparedBy}"/></div>
      <div>Preview By:<input id="previewer" value="${header.reviewedBy}"/></div>
      <div>Approved By:<input id="approver" value="${header.approvedBy}"/></div>
    </footer>
    <button ><a style="color:white; font-size:1.2rem;" href="skillMatrixReport?skillDocId=${header.skillDocId}">Print Document</a></button>

</div>







