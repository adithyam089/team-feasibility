<style>
  .success-container {
    max-width: 500px;
    margin: 80px auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 14px;
    text-align: center;
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
    animation: fadeIn 0.6s ease-in-out;
  }

  .success-icon {
    font-size: 60px;
    color: #28a745;
    margin-bottom: 10px;
  }

  .success-title {
    color: #28a745;
    font-size: 24px;
    margin-bottom: 12px;
    font-weight: 600;
  }

  .success-text {
    font-size: 16px;
    color: #555;
    margin-bottom: 10px;
  }

  .request-number {
    font-size: 18px;
    color: #2c3e50;
    background: #f2f6ff;
    padding: 10px;
    border-radius: 8px;
    display: inline-block;
    margin: 12px 0 20px;
  }

  .action-btn {
    display: inline-block;
    padding: 12px 28px;
    border-radius: 30px;
    background: linear-gradient(135deg, #1e3c72, #2a5298);
    color: #fff;
    text-decoration: none;
    font-size: 15px;
    transition: 0.3s;
  }

  .action-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 8px 20px rgba(0,0,0,0.25);
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(15px); }
    to { opacity: 1; transform: translateY(0); }
  }
</style>

<div class="success-container">

  <div class="success-title">
    Change Request Submitted Successfully
  </div>

  <div class="success-text">
    Your request has been recorded with the following number:
  </div>

  <div class="request-number">
    <b>${parameters.changeRequestId!""}</b>
  </div>

  <br>

  <a class="action-btn" 
     href="<@ofbizUrl>CreateEngineeringChangeNote</@ofbizUrl>">
     Create Another Request
  </a>
</div>
