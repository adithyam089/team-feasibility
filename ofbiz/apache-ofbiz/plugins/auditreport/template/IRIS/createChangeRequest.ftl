<style>
 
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
<div class="form-container">
  <h2>Change Request Form</h2>

  <form method="post" action="<@ofbizUrl>createChangeRequest</@ofbizUrl>" onsubmit="return validateForm()">

    <div class="grid">

      <div class="form-group">
        <label >Doc No</label>
        <input type="text" name="docNo" required>
      </div>
      <div class="form-group">
        <label >Doc Name</label>
        <input type="text" name="docName" required>
      </div>
      <div class="form-group">
        <label >DCA No</label>
        <input type="text" name="dcaNo" required>
      </div>
      <div class="form-group">
        <label>Rev No</label>
        <input type="text" name="revNo" value="01">
      </div>

      <div class="form-group">
        <label >Rev Date</label>
        <input type="date" name="revDate" required>
      </div>

      <div class="form-group">
        <label>Originator</label>
        <input type="text" name="originator" value="${userLogin.userLoginId}" readonly class="readonly">
      </div>

      <div class="form-group">
        <label >Department</label>
        <select name="department" required>
          <option value="">-- Select --</option>
          <option value="Purchase">Purchase</option>
          <option value="Marketing">Marketing</option>
          <option value="Stores">Stores</option>
          <option value="Production">Production</option>
          <option value="Quality">Quality</option>
          <option value="Maintenance">Maintenance</option>
          <option value="HR">HR</option>
          <option value="Outsourcing">Outsourcing (Subcontract)</option>
          <option value="MaterialPlanning">Material Planning</option>
          <option value="NewProductDevelopment">New Product Development</option>
        </select>        
      </div>
 <div class="form-group ">
        <label >Document Status</label>
        <select name="docStatus" required>
          <option value="">-- Select --</option>
          <option value="New">New</option>
          <option value="Existing">Existing</option>
        </select>
      </div>

      <div class="form-group grid-2">
        <label >Type of Change</label>
        <select name="changeType" required>
          <option value="">-- Select --</option>
          <option value="Engineering">Engineering</option>
          <option value="Method">Method</option>
          <option value="Material">Material</option>
          <option value="Man">Man</option>
          <option value="Machine">Machine</option>
        </select>
      </div>
      
      <div class="form-group grid-3">
        <label >Change Description</label>
        <textarea name="changeDescription" rows="4" required></textarea>
      </div>

      <div class="form-group">
        <label>From (Rev No)</label>
        <input type="text" name="fromRevNo">
      </div>

      <div class="form-group">
        <label>To (Rev No)</label>
        <input type="text" name="toRevNo">
      </div>

      <div class="form-group">
        <label >Date</label>
        <input type="date" name="originatorDate" required>
      </div>

<div class="form-group">
  <label >Email From</label>
  <input type="email" name="emailFrom" required>
</div>

<div class="form-group">
  <label >Email To</label>
  <input type="email" name="emailTo" required>
</div>

<div class="form-group">
  <label>Email CC</label>
  <input type="email" name="emailCc">
</div>

    </div>

    <div class="btn-area">
      <button type="submit">Submit Change Request</button>
    </div>

  </form>
</div>

<script>
  function validateForm() {
    const fields = document.querySelectorAll('[required]');
    for (let field of fields) {
      if (!field.value.trim()) {
        alert("Please fill all required fields.");
        field.focus();
        return false;
      }
    }
    return true;
  }
</script>
