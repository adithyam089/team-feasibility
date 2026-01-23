<#-- ========================================================= -->
<#--  Secure Tile Macro (OFBiz Standard Security)              -->
<#-- ========================================================= -->
<#macro secureTile perm controlPath img label css>
  <#if security.hasEntityPermission(perm, "_VIEW", session)>
    <div>
      <a href="<@ofbizUrl controlPath=controlPath>main</@ofbizUrl>"
         class="tile-link ${css}">
        <img src="${img}" alt="${label}">
        <div>${label}</div>
      </a>
    </div>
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

</style>

<#-- ========================================================= -->
<#--  Render only if user is logged in                         -->
<#-- ========================================================= -->
<#if userLogin?has_content>



<div class="footer">
  <h2 style="font-size:36px;">AI Integrated ERP</h2>
</div>

<div class="tile-scroll-wrapper">
  <div class="tile-grid">

    <@secureTile
      perm="MANUFACTURING"
      controlPath="/manufacturing/control"
      img="/Home/images/manufacturing.jpg"
      label="Manufacturing"
      css="blue"
    />

    <@secureTile
      perm="ACCOUNTING"
      controlPath="/accounting/control"
      img="/Home/images/accunitiong.png"
      label="Accounting"
      css="purple"
    />

    <@secureTile
      perm="ORDERMGR"
      controlPath="/ordermgr/control"
      img="/Home/images/order.png"
      label="Order Management"
      css="orange"
    />

    <@secureTile
      perm="CATALOG"
      controlPath="/catalog/control"
      img="/Home/images/product.jpg"
      label="Product Management"
      css="red"
    />

    <@secureTile
      perm="FACILITY"
      controlPath="/facility/control"
      img="/Home/images/inventory.png"
      label="Inventory Management"
      css="magenta"
    />

    <@secureTile
      perm="PARTYMGR"
      controlPath="/partymgr/control"
      img="/Home/images/organisation.png"
      label="Organisation Management"
      css="pink"
    />

    <@secureTile
      perm="SFA"
      controlPath="/sfa/control"
      img="/Home/images/sale.jpg"
      label="Sales Force Automation"
      css="purple"
    />

    <@secureTile
      perm="HUMANRES"
      controlPath="/humanres/control"
      img="/Home/images/hr.png"
      label="HR Management"
      css="teal"
    />

    <@secureTile
      perm="MARKETING"
      controlPath="/marketing/control"
      img="/Home/images/marketting.png"
      label="Marketing"
      css="magenta"
    />

    <@secureTile
      perm="PROJECTMGR"
      controlPath="/projectmgr/control"
      img="/Home/images/project.png"
      label="Project Management"
      css="orange"
    />

    <@secureTile
      perm="ASSETMAINT"
      controlPath="/assetmaint/control"
      img="/Home/images/aset.png"
      label="Asset Management"
      css="pink"
    />

    <@secureTile
      perm="EXAMPLE"
      controlPath="/example/control"
      img="/Home/images/aset.png"
      label="Dashboard"
      css="magenta"
    />

  </div>
</div>

<a href="<@ofbizUrl controlPath='/Home/control'>main</@ofbizUrl>" class="link">
  Back To Menu
</a>

<#else>
<div style="text-align:center; padding:40px;">
  Please login to access the system.
</div>
</#if>
