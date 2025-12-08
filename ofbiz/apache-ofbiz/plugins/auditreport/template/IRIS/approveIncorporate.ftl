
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


</style>

<div class="form-container">

  <h2>Change Request Approval & Incorporation</h2>

  <form method="post" action="<@ofbizUrl>updateChangeRequest</@ofbizUrl>">

    <div class="grid grid-3">
      <div class="form-group grid-3">
        <label class="required">Change Request ID</label>
        <input type="text" name="changeRequestId">
      </div>
    </div>

    <!-- APPROVAL BLOCK -->
    <h3 class="section-title">Approval Section (MR)</h3>
    <div class="grid">

      <div class="form-group">
        <label class="required">Approval Status</label>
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
        <label class="required">Change Incorporated</label>
        <select name="changeIncorporated">
          <option value="YES">Yes</option>
          <option value="NO">No</option>
        </select>
      </div>

      <div class="form-group">
        <label class="required">Final Rev No</label>
        <input type="text" name="finalRevNo">
      </div>

      <div class="form-group">
        <label class="required">Final Rev Date</label>
        <input type="date" name="finalRevDate">
      </div>
    </div>

    <!-- SUBMIT BUTTON -->
    <div class="btn-area">
      <button type="submit">Update Change Request</button>
    </div>

  </form>
</div>

