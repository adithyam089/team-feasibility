<#assign routingJobs = [
    {"subContractId":"RJ001", "routingName":"Cutting Process","routingTaskName":"Cutting Process","priority":10,"productId":"Yoke"},
    {"subContractId":"RJ002", "routingName":"Welding Operation","routingTaskName":"Welding Operation","priority":20,"productId":"Yoke"},
    {"subContractId":"RJ003", "routingName":"Painting Section","routingTaskName":"Painting Section","priority":40,"productId":"Yoke"}
] />


<table id="routingTable" class="table table-striped" style="width:100%;border-collapse:collapse;">
    <thead>
        <tr style="background:#f0f0f0;">
            <th style="padding:8px;display:none;">Routing Job ID</th>
            <th style="padding:8px;">Routing Name</th>
            <th style="padding:8px;">Routing Task</th>
            <th style="padding:8px;">Priority</th>
            <th style="padding:8px;">Product ID</th>
            <th style="padding:8px;">Include?</th>
        </tr>
    </thead>

    <tbody>
        <#list routingJobs as job>
        <tr>
            <td class="routing-id" style="padding:8px;display:none;">${job.subContractId}</td>
            <td class="routing-name" style="padding:8px;">${job.routingName}</td>
            <td class="routing-task" style="padding:8px;">${job.routingTaskName}</td>
            <td class="routing-priority" style="padding:8px;">${job.priority}</td>
            <td class="routing-product" style="padding:8px;">${job.productId}</td>
            <td style="padding:8px;">
                <select name="include_${job.subContractId}" style="padding:6px;border:1px solid #ccc;border-radius:4px;">
                    <option value="Y">Yes</option>
                    <option value="N">No</option>
                </select>
            </td>
        </tr>
        </#list>
    </tbody>
</table>
<script>
function collectRoutingSelections() {
    const rows = document.querySelectorAll("#routingTable tbody tr");
    let routingData = [];

    rows.forEach(row => {
        const subContractId = row.querySelector(".routing-id").innerText.trim();
        const routingName = row.querySelector(".routing-name").innerText.trim();
        const routingTaskName = row.querySelector(".routing-task").innerText.trim();
        const priority = row.querySelector(".routing-priority").innerText.trim();
        const productId = row.querySelector(".routing-product").innerText.trim();
        const include = row.querySelector("select").value;

        routingData.push({
            subContractId: subContractId,
            routingName: routingName,
            routingTaskName: routingTaskName,
            priority: Number(priority),
            productId: productId,
            includeFlag: include
        });
    });

    const hiddenInput = document.getElementById("CreateProductionRun_subContractData");
    hiddenInput.value = JSON.stringify(routingData);
    console.log("Collected JSON:", hiddenInput.value);
}
</script>