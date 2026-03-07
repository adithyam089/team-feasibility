import React from "react";

interface TopBarProps {
  activeTab: string;
  setActiveTab: (tab: string) => void;
  permissions: string[];
  isAdmin: boolean;
}

const tabs = ["ALL", "Orders", "Quotes", "Requests", "Productions & Work Orders"];

const TAB_PERMISSIONS: Record<string, string[]> = {
  Orders: ["ORDERMGR_ADMIN"],
  Quotes: ["ORDERMGR_CRQ_ADMIN", "ORDERMGR_CRQ_CREATE"],
  Requests: ["PARTYMGR_ADMIN", "PARTYMGR_VIEW"],
  "Productions & Work Orders": ["MANUFACTURING_ADMIN", "WORKEFFORTMGR_ADMIN"],
};

const TopBar: React.FC<TopBarProps> = ({
  activeTab,
  setActiveTab,
  permissions,
  isAdmin,
}) => {

  const visibleTabs = tabs.filter((tab) => {

    // ✅ ONLY ADMIN CAN SEE "ALL"
    if (tab === "ALL") {
      return isAdmin;
    }

    const requiredPerms = TAB_PERMISSIONS[tab] || [];

    return (
      isAdmin ||
      requiredPerms.some((perm) => permissions.includes(perm))
    );
  });

  return (
    <div className="topbar">
      {visibleTabs.map((tab) => (
        <button
          type="button"
          key={tab}
          className={`topbar-btn ${activeTab === tab ? "active" : ""}`}
          onClick={() => setActiveTab(tab)}
        >
          {tab}
        </button>
      ))}
    </div>
  );
};

export default TopBar;