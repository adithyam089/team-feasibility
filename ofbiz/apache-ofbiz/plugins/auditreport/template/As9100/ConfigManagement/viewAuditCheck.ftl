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
      Configuration Management Audit CheckList
    </div>
<form name="questionAddForm" action="<@ofbizUrl>editAuditCheckList</@ofbizUrl>" method="post">
    <div class="accordion-body">
    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <input type="hidden" name="genId" value="${auditCheckList.genId!""}" />
          <div class="form-group"><label>Formate Number</label><input value="${auditCheckList.formateId!" "}" type="text" name="formateId" readonly></div>
          <div class="form-group"><label>Revision</label><input type="text" value="${auditCheckList.revision!" "}"  name="revision" readonly></div> 
          <div class="form-group"><label>Audit Date</label><input type="date" value="${(auditCheckList.date?string('yyyy-MM-dd'))!" "}" name="date" readonly></div>          
        </div>
      </section>
      <section class="card">
        <h2 class="card-title">Information</h2>
        <div class="grid">
          <div class="form-group full"><label>Document Number</label><input type="text" value="${auditCheckList.docId!" "}" name="docId" readonly></div>
          <div class="form-group full"><label>Document Version Information</label><input type="text" value="${auditCheckList.docVersion!" "}" name="docVersion" readonly></div>
          <div class="form-group full" ><label>Project Name&nbsp;&nbsp;&nbsp;</label><input type="text" value="${auditCheckList.projectName!" "}" name="projectName" readonly></div>
           <div class="form-group full"><label>Project Manager</label><input type="text" name="projectManager" value="${auditCheckList.projectManager!" "}" readonly></div>
          <div class="form-group full"><label>Audited By</label><input type="text" name="audited" value="${auditCheckList.audited!" "}" readonly></div>
           <div class="form-group full"><label>Project Number</label><input type="text" name="projectNo" value="${auditCheckList.projectNo!" "}" readonly></div>
          <div class="form-group full"><label>Part Number</label><input type="text" name="partId" value="${auditCheckList.partId!" "}" readonly></div>
          <div class="form-group full"><label>Auditees</label><input type="text" name="auditees" value="${auditCheckList.auditees!" "}" readonly></div>
        </div>
      </section>
      <div class="form-actions">
        <button id="editBtn" style="color:white; font-size:1.4rem;">Edit</button>
        <input class="btn btn-primary" style="display:none" type="submit" id ="submitBtn1"/>
      </div>
    </main>
    </div>
    </form>
  </div>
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
document.addEventListener("DOMContentLoaded", () => {
document.getElementById("editBtn").addEventListener("click", function (e) {
 debugger;
  event.preventDefault();
  // Enable all textareas
  document.querySelectorAll("input").forEach(t => {
    t.removeAttribute("readonly");
  }); 
  document.getElementById("submitBtn1").style.display = "inline-block";
  document.getElementById("editBtn").style.display = "none";
});
});
</script>