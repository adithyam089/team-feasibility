<#if subcontractDetails?has_content>

<style>
    .subcontract-container {
        background: #ffffff;
        padding: 20px;
        margin-top: 15px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.08);
    }

    #routingTable {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }

    #routingTable th {
        background: #f7f9fc;
        padding: 12px;
        font-weight: 600;
        text-align: left;
        border-bottom: 2px solid #dfe3e8;
        font-size: 14px;
    }

    #routingTable td {
        padding: 10px;
        border-bottom: 1px solid #eceff1;
        font-size: 14px;
    }

    #routingTable tr:hover {
        background: #f4f7fb;
    }

    .input-field {
        width: 120px;
        padding: 7px;
        border: 1px solid #ccd5df;
        border-radius: 6px;
        outline: none;
        transition: 0.2s;
    }

    .input-field:focus {
        border-color: #3c7bff;
        box-shadow: 0 0 5px rgba(60,123,255,0.3);
    }

    .select-field {
        padding: 7px;
        border: 1px solid #ccd5df;
        border-radius: 6px;
        outline: none;
        width: 100px;
        transition: 0.2s;
    }

    .select-field:focus {
        border-color: #3c7bff;
        box-shadow: 0 0 5px rgba(60,123,255,0.3);
    }
</style>

<div class="subcontract-container">
    <h3 style="margin-bottom:15px;color:#333;">Subcontract Routing Details</h3>

    <table id="routingTable" class="table table-striped">
        <thead>
            <tr>
                <th style="display:none;">Routing Job ID</th>
                <th>Product ID</th>
                <th>Routing Name</th>
                <th>Routing Task</th>
                <th>Priority</th>
                <th>Total Time (min)</th>
                <th>Sub Contract</th>
            </tr>
        </thead>

        <tbody>
            <#list subcontractDetails as job>
            <tr>
                <td class="routing-id" style="display:none;">${job.subContractId}</td>
                <td class="routing-product">${job.productId}</td>
                <td class="routing-name">${job.routingName}</td>
                <td class="routing-task">${job.routingTaskName}</td>
                <td class="routing-priority">${job.priority}</td>
                <td>
                    <input type="number" 
                           class="input-field routing-time"
                           min="0"
                           placeholder="minutes" value="${job.totalTime!""}">
                </td>
                <td>
                    <select class="select-field" name="include_${job.subContractId}">
                        <#if job.statusId?has_content>
                            <#if job.statusId == "Y">
                                <option value="${job.statusId}">Yes</option>
                                <option value="N">No</option>
                                <#elseif job.priority == "N">
                                <option value="${job.statusId}">No</option>
                                <option value="Y">Yes</option>
                                <#else>
                                <option value="Y">Yes</option>
                                <option value="N">No</option>
                            </#if>
                        <#else>
                                <option value="Y">Yes</option>
                                <option value="N">No</option>
                        
                        </#if>
                    </select>
                </td>
            </tr>
            </#list>
        </tbody>
    </table>
</div>

<script>
function collectRoutingSelections() {
    const rows = document.querySelectorAll("#routingTable tbody tr");
    let routingData = [];

    for (const row of rows) {
        const taskTime = row.querySelector(".routing-time").value.trim();
        routingData.push({
            subContractId: row.querySelector(".routing-id").innerText.trim(),
            routingName: row.querySelector(".routing-name").innerText.trim(),
            routingTaskName: row.querySelector(".routing-task").innerText.trim(),
            priority: Number(row.querySelector(".routing-priority").innerText.trim()),
            productId: row.querySelector(".routing-product").innerText.trim(),
            includeFlag: row.querySelector("select").value,
            taskTime: Number(taskTime)
        });
    }

    document.getElementById("CreateProductionRun_subContractData").value =
        JSON.stringify(routingData);

    console.log("Collected JSON:", routingData);
}
</script>

</#if>
