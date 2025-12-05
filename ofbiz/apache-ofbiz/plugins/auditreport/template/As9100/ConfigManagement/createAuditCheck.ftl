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
</style>
<div class="app-container">
    <header class="app-header" >
      <h1 style="color:white">Configuration Management Audit CheckList</h1>
    </header>
<form name="questionAddForm" action="<@ofbizUrl>createAuditCheckList</@ofbizUrl>" method="post">
    <main class="form-wrapper">
      <section class="card">
        <h2 class="card-title">Document Details</h2>
        <div class="grid">
          <div class="form-group"><label>Formate Number</label><input type="text" name="formateId" ></div>
          <div class="form-group"><label>Revision</label><input type="text" value="0" name="revision"></div> 
          <div class="form-group"><label>Audit Date</label><input type="date" name="date"></div>          
        </div>
      </section>
      <section class="card">
        <h2 class="card-title">Information</h2>
        <div class="grid">
          <div class="form-group full"><label>Document Number</label><input type="text" name="docId"></div>
          <div class="form-group full"><label>Document Version Information</label><input type="text" name="docVersion"></div>
          <div class="form-group full" ><label>Project Name&nbsp;&nbsp;&nbsp;</label><input type="text" name="projectName"></div>
           <div class="form-group full"><label>Project Manager</label><input type="text" name="projectManager"></div>
          <div class="form-group full"><label>Audited By</label><input type="text" name="audited"></div>
           <div class="form-group full"><label>Project Number</label><input type="text" name="projectNo"></div>
          <div class="form-group full"><label>Part Number</label><input type="text" name="partId"></div>
          <div class="form-group full"><label>Auditees</label><input type="text" name="auditees"></div>
        </div>
      </section>
      <div class="form-actions">
       
        <input class="btn btn-primary" type="submit"/>
      </div>
    </main>
    </form>
  </div>