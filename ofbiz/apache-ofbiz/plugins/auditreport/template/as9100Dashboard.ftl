<style>
.tile-scroll-wrapper {
  overflow-x: auto;
  overflow-y: hidden;
  padding: 20px;
  -ms-overflow-style: none;
  scrollbar-width: none;
}
.tile-scroll-wrapper::-webkit-scrollbar {
  display: none;
}

.tile-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 20px;
  justify-content: center;
}

.tile-link {
  border: 1px solid #2a38b6;
  background-color: #f6f6f6;
  border-radius: 12px;
  padding: 3rem;
  display: flex;
  align-items: center;
  gap: 12px;
  width: 30rem;
  font-size: 18px;
  font-weight: 600;
  color: #000;
  text-decoration: none;
  transition: all 0.3s ease;
}

.tile-link:hover {
  box-shadow: 0 6px 14px rgba(0,0,0,0.15);
  transform: scale(1.04);
  border: none;
}

.tile-link img {
  width: 3rem;
  height: 3rem;
}

.header {
  background-color: #0c2d7c;
  height: 70px;
  border-top-left-radius: 8px;
  border-top-right-radius: 8px;
}

.footer {
  text-align: center;
  margin: 2rem 0;
}

.footer h2 {
  font-size: 36px;
  margin: 0;
}

.link {
  display: flex;
  justify-content: center;
  align-items: center;
  width: 12rem;
  padding: 18px;
  border-radius: 100px;
  background-color: #264387;
  color: white;
  text-decoration: none;
  margin: 3rem auto;
}
.link:hover {
  color: white;
}
</style>




<div class="footer">
  <h2>AS9100 Management</h2>
</div>



<div class="tile-scroll-wrapper">
  <div class="tile-grid">

    <a href="<@ofbizUrl>ListOfReport</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/clauses.png">
      <div>AS 9100 Clauses</div>
    </a>

    <a href="<@ofbizUrl>riskManagementSearch?list=it%20is</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/risk.png">
      <div>Risk Assessment</div>
    </a>

    <a href="<@ofbizUrl>AuditExport</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/kpi.png">
      <div>KPI</div>
    </a>

    <a href="<@ofbizUrl>ChangeMangement</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/change.jpg">
      <div>Change Management</div>
    </a>

    <a href="<@ofbizUrl>CongifMangement</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/config.png">
      <div>Configuration Management</div>
    </a>

    <a href="<@ofbizUrl>turtleSearch</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/turtle.png">
      <div>Turtle Diagram</div>
    </a>

    <a href="<@ofbizUrl>MRMMinutesSearch</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/mrm.jpg">
      <div>MRM Minutes of Meeting</div>
    </a>

    <a href="<@ofbizUrl>AuditManagement</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/audit.jpg">
      <div>Audit Management</div>
    </a>

    <a href="<@ofbizUrl>qpsSearch</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/qsp.png">
      <div>Quality System Procedure</div>
    </a>

    <a href="<@ofbizUrl>mopSearch</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/mop.jpg">
      <div>Measure of Performance</div>
    </a>

    <a href="<@ofbizUrl>ncreportSearch</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/nc.png">
      <div>Non-Conformance Report</div>
    </a>

    <a href="<@ofbizUrl>internalAuditNCSummary</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/summary.png">
      <div>Internal Audit NC Summary</div>
    </a>

    <a href="<@ofbizUrl>SkillMatrixSearch</@ofbizUrl>" class="tile-link">
      <img src="/DemoPage/images/skill.png">
      <div>Skill Matrix</div>
    </a>

  </div>



<a href="<@ofbizUrl controlPath="/DemoPage/control">main</@ofbizUrl>" class="link">
  Back To Menu
</a>
