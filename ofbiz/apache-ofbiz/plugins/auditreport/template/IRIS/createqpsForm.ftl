<style>
    .qps-form-container {
        display: inline-flex;
        align-items: center;
        gap: 12px;
        background: #ffffff;
        padding: 12px 16px;
        border-radius: 12px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        border: 1px solid #eee;
    }

    .qps-select {
        padding: 8px 12px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        background: #fafafa;
        transition: all 0.3s ease;
    }

    .qps-select:focus {
        border-color: #007bff;
        background: #fff;
        outline: none;
        box-shadow: 0 0 6px rgba(0,123,255,0.3);
    }

    .qps-button {
        background: #007bff;
        border: none;
        padding: 8px 16px;
        border-radius: 8px;
        color: #fff;
        font-size: 14px;
        cursor: pointer;
        transition: 0.3s ease;
    }

    .mrm-button:hover {
        background: #0056b3;
    }
</style>

        <#assign department = {
            "1":"PURCHASE",
            "2":"MARKETING",
            "3":"STORES",
            "4":"PRODUCTION",
            "5":"QUALITY",
            "6":"MAINTENANCE",
            "7":"HR",
            "8":"OUTSOURCING (SUBCONTRACT)",
            "9":"MATERIAL PLANNING",
            "10":"New Product Development"
        } />

<div class="qps-form-container">
    <form method="get" action="<@ofbizUrl>createQSPReport</@ofbizUrl>">
        <select name="selectedDept" class="qps-select">
            <#list department?keys as key>
                <option value="${key}">${department[key]}</option>
            </#list>
        </select>

        <input type="submit" value="${uiLabelMap.CommonCreate}" class="qps-button"/>
    </form>
</div>