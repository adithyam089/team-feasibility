<style>
    .mop-form-container {
        display: inline-flex;
        align-items: center;
        gap: 12px;
        background: #ffffff;
        padding: 12px 16px;
        border-radius: 12px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        border: 1px solid #eee;
    }

    .mop-select {
        padding: 8px 12px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        background: #fafafa;
        transition: all 0.3s ease;
    }

    .mop-select:focus {
        border-color: #007bff;
        background: #fff;
        outline: none;
        box-shadow: 0 0 6px rgba(0,123,255,0.3);
    }

    .mop-button {
        background: #007bff;
        border: none;
        padding: 8px 16px;
        border-radius: 8px;
        color: #fff;
        font-size: 14px;
        cursor: pointer;
        margin:0pt !important;
        transition: 0.3s ease;
    }

    .mop-button:hover {
        background: #0056b3;
    }
</style>

        <#assign months = {
            "1":"Jan",
            "2":"Feb",
            "3":"Mar",
            "4":"Apr",
            "5":"May",
            "6":"Jun",
            "7":"Jul",
            "8":"Aug",
            "9":"Sep",
            "10":"Oct",
            "11":"Nov",
            "12":"Dec"
        } />

<div class="mop-form-container">
    <form method="get" action="<@ofbizUrl>createMRMMinutes</@ofbizUrl>" style="display:flex;align-item:center;gap:3rem;">
        <div>
        <label>Month</label>
        <select name="startMonth" class="mop-select">
                <#list months?keys as key>
                    <option value="${key}">${months[key]}</option>
                </#list>
        </select>
        </div>
        <div style="gap:1rem">
            <#assign currentYear = .now?string("yyyy")?number>
            <#assign startYear = 2015>
            <label>Year</label>
            <select name="startYear" class="mop-select" id="startYear">
                <#list startYear..currentYear as y>
                    <option value="${y}">${y}</option>
                </#list>
            </select>
        </div>
        <input type="submit" value="${uiLabelMap.CommonCreate}"  class="mop-button"/>
    </form>
</div>