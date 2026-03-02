
<style>
body {
  font-family: "Segoe UI", sans-serif;
  background: linear-gradient(135deg, #eef2f3, #d9e4f5);
}

.form-container {
  max-width: 900px;
  margin: 40px auto;
  background: #ffffff;
  padding: 30px;
  border-radius: 14px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

h2 {
  text-align: center;
  color: #2c3e50;
  margin-bottom: 25px;
}

.section-title {
  margin: 30px 0 15px 0;
  color: #1e3c72;
  font-size: 18px;
  font-weight: bold;
  border-left: 4px solid #2a5298;
  padding-left: 10px;
}

.grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 18px;
}

.grid-2 {
  grid-column: span 2;
}

.grid-3 {
  grid-column: span 3;
}

.form-group {
  display: flex;
  flex-direction: column;
}

label {
  font-weight: 600;
  margin-bottom: 6px;
  color: #34495e;
}

input, select, textarea {
  padding: 10px 12px;
  border-radius: 6px;
  border: 1px solid #ccc;
  font-size: 14px;
  transition: 0.3s;
}

input:focus, select:focus, textarea:focus {
  border-color: #3498db;
  outline: none;
  box-shadow: 0 0 6px rgba(52,152,219,0.3);
}

textarea {
  resize: none;
}

.readonly {
  background-color: #f3f3f3;
}

.btn-area {
  text-align: center;
  margin-top: 25px;
}

button {
  padding: 12px 30px;
  border: none;
  border-radius: 30px;
  background: linear-gradient(135deg, #1e3c72, #2a5298);
  color: #fff;
  font-size: 16px;
  cursor: pointer;
  transition: 0.3s;
}

button:hover {
  transform: scale(1.05);
  background: linear-gradient(135deg, #2a5298, #1e3c72);
  box-shadow: 0 8px 18px rgba(0,0,0,0.25);
}

.required::after {
  content: " *";
  color: red;
}

@media(max-width: 768px) {
  .grid {
    grid-template-columns: 1fr;
  }
  .grid-2, .grid-3 {
    grid-column: span 1;
  }
}
/* Center container */
.access-wrapper {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 60vh;
}

/* Card style */
.access-card {
    background: #ffffff;
    padding: 35px 50px;
    border-radius: 12px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    text-align: center;
    max-width: 650px;
    width: 90%;
    border-left: 6px solid #e74c3c;
}

/* Title */
.access-card h2 {
    margin-bottom: 15px;
    color: #2c3e50;
    font-weight: 600;
}

/* Message */
.access-card p {
    color: #e74c3c;
    font-size: 16px;
    font-weight: 500;
    margin: 0;
}
.top-title-container{
    display: flex;
    align-items: center;
    justify-content: flex-end;
  }
  .top-title-container h1{
      font-size:25px !important;
  }
</style>
  


<div class="top-title-container">
    <h1></h1>
    <a style="color:white;font-size:1.2rem;" href="EngineeringChangeNote?list=it+is"><button id="printBtn">Back</button></a> 
  </div>
<#if button?has_content>
<div class="form-container">

  <h2>Change Request Approval & Incorporation</h2>

  <form method="post" action="<@ofbizUrl>updateChangeRequest</@ofbizUrl>">

    <div class="grid grid-3">
      <div class="form-group grid-3">
        <label >Change Request ID</label>
        <input type="text" name="changeRequestId">
      </div>
    </div>

    <!-- APPROVAL BLOCK -->
    <h3 class="section-title">Approval Section (MR)</h3>
    <div class="grid">

      <div class="form-group">
        <label >Approval Status</label>
        <select name="approvalStatus">
          <option value="APPROVED">Approve</option>
          <option value="REJECTED">Reject</option>
        </select>
      </div>

      <div class="form-group grid-2">
        <label>MR Remarks</label>
        <textarea name="mrRemarks"></textarea>
      </div>
    </div>


    <!-- INCORPORATION BLOCK -->
    <h3 class="section-title">Incorporation Section (Engineering)</h3>
    <div class="grid">

      <div class="form-group">
        <label >Change Incorporated</label>
        <select name="changeIncorporated">
          <option value="YES">Yes</option>
          <option value="NO">No</option>
        </select>
      </div>

      <div class="form-group">
        <label >Final Rev No</label>
        <input type="text" name="finalRevNo">
      </div>

      <div class="form-group">
        <label >Final Rev Date</label>
        <input type="date" name="finalRevDate">
      </div>
    </div>

    <!-- SUBMIT BUTTON -->
    <div class="btn-area">
      <button type="submit">Submit</button>
    </div>

  </form>
</div>
<#else>
<div class="access-wrapper">
    <div class="access-card">
        <h2> Access Restricted</h2>
        <p>You don't have approval level access to perform this action.</p>
    </div>
</div>

</#if>