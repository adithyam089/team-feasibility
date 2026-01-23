<#macro secureTile perm controlPath event img label css>
  <#if security.hasEntityPermission(perm, "_VIEW", session)>
    <a href="<@ofbizUrl controlPath=controlPath>${event}</@ofbizUrl>"
       class="tile-link ${css}">
      <img src="${img}">
      <div>${label}</div>
    </a>
  </#if>
</#macro>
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
  border: 1px solid #2a38b6ff;
  background-color: #fff;
  padding: 3.5rem;
  border-radius: 12px;
  display: flex;
  align-items: center;
  gap: 10px;
  width: 30rem;
  font-size: 18px;
  color: #000;
  font-weight: 600;
  transition: all 0.3s;
}
.tile-link:hover {
  box-shadow: 0 4px 10px rgba(0,0,0,0.2);
  transform: scale(1.03);
  border: 0;
}
.tile-link img {
  width: 3rem;
  height: 3rem;
}
.blue,.orange,.red,.magenta,.pink,.purple,.teal {
  background-color: #f4f3f0;
}

.footer {
  margin-top: 2%;
  text-align: center;
  padding: 20px;
  font-size: 18px;
  color: rgb(95,99,104);
}
.link {
  display: flex;
  justify-content: center;
  align-items: center;
  width: 10rem;
  background-color: #264387ff;
  padding: 19px;
  border-radius: 100px;
  margin: 4rem auto;
  color: white;
}
.screenlet > .screenlet-body > div{
  margin:0px;
}
.screenlet > .screenlet-body{
  padding: 0rem;
}
.contentarea {
    padding: 0pt !important; 
}
</style>
<div class="header-main">

    <footer class="footer">
   <h2 class="landing" style="font-size:36px;">Iso Audit Pro</h2>
    
  </footer>
<div class="tile-scroll-wrapper">
  <div class="tile-grid">
 <div class="tile-grid">
   <@secureTile
        perm="AUDITREPORT"
        controlPath="/AuditReport/control"
        event="As9100Land"
        img="/Home/images/manufacturing.jpg"
        label="AS9100 Reporting"
        css="blue"
      />

   <#--  <a href="<@ofbizUrl controlPath="/AuditReport/control">irismenu</@ofbizUrl>" class="tile-link purple"> <img src="/Home/images/manufacturing.jpg"><div >IRIS Reporting</div></a>
   <a href="<@ofbizUrl controlPath="/AuditReport/control">ListOfReport</@ofbizUrl>" class="tile-link orange"> <img src="/Home/images/manufacturing.jpg"><div >ISO9001 Reporting</div></a>
   <a href="<@ofbizUrl controlPath="/AuditReport/control">main</@ofbizUrl>" class="tile-link red"> <img src="/Home/images/manufacturing.jpg"><div >API Reporting</div></a>
   <a href="<@ofbizUrl controlPath="/AuditReport/control">main</@ofbizUrl>" class="tile-link magenta"> <img src="/Home/images/manufacturing.jpg"><div >UAVPro Reporting</div></a>
   <a href="<@ofbizUrl controlPath="/AuditReport/control">kpi</@ofbizUrl>" class="tile-link pink"><img src="/Home/images/manufacturing.jpg"> <div>KPI</div></a>
      -->
    <!-- Add more tiles -->
  </div>

</div>
<a style="margin-top:4rem;" href="<@ofbizUrl controlPath="/Home/control">main</@ofbizUrl>" class="link blue"> <div > Back To Menu</div></a>
</div>
  
