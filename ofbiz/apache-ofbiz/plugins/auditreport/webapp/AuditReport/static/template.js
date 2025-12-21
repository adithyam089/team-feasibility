
document.addEventListener("DOMContentLoaded", function () {

    let mainCount = 0;

    document.getElementById("addMainSkillBtn").addEventListener("click", function () {

        const mainInput = document.getElementById("mainSkillInput");
        const mainSkill = mainInput.value.trim();

        if (!mainSkill) {
            alert("Enter main skill");
            return;
        }

        let table = document.getElementById("skillsTable");

        // Create table only once
        if (!table) {
            table = document.createElement("table");
            table.id = "skillsTable";
            table.className = "skill-table";

            table.innerHTML = `
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Main Skill</th>
                        <th>Sub Skills</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody></tbody>
            `;

            document.getElementById("tableWrapper").appendChild(table);
        }

        mainCount++;
        const tbody = table.querySelector("tbody");

        const row = document.createElement("tr");
        row.dataset.index = mainCount;

        row.innerHTML = `
            <td>${mainCount}</td>

            <td>
                ${mainSkill}
                <input type="hidden" name="mainSkills[${mainCount}][name]" value="${mainSkill}">
            </td>

            <td>
                <input type="text" placeholder="Sub skill" class="subSkillInput">
                <button type="button" class="addSubBtn">+</button>
                <ul class="subSkillList"></ul>
            </td>

            <td>
                <button type="button" onclick="this.closest('tr').remove()">Delete</button>
            </td>
        `;

        tbody.appendChild(row);
        mainInput.value = "";

        // Sub-skill add handler
        row.querySelector(".addSubBtn").addEventListener("click", function () {

            const subInput = row.querySelector(".subSkillInput");
            const subValue = subInput.value.trim();
            if (!subValue) return;

            const ul = row.querySelector(".subSkillList");

            const li = document.createElement("li");
            li.innerHTML = `
                ${subValue}
                <input type="hidden" 
                       name="mainSkills[${mainCount}][subs][]" 
                       value="${subValue}">
                <span style="cursor:pointer;color:red;margin-left:8px;"
                      onclick="this.parentElement.remove()">✖</span>
            `;

            ul.appendChild(li);
            subInput.value = "";
        });
    });
document.getElementById("submitBtn").addEventListener("click", function () {

    const result = [];
    const templateName=document.getElementById("templateName").value;
    result.push(templateName);
    const rows = document.querySelectorAll("#skillsTable tbody tr");

    rows.forEach(row => {

        const mainSkill = row.querySelector(
            'input[name^="mainSkills"][name$="[name]"]'
        ).value;

        const subSkillInputs = row.querySelectorAll(
            'input[name$="[subs][]"]'
        );

        const subSkills = [];
        subSkillInputs.forEach(input => {
            subSkills.push(input.value);
        });

        result.push({
            mainSkill: mainSkill,
            subSkills: subSkills
        });
    });

    console.log("Final Object Array:", result);

    const payload = JSON.stringify({ TemplateList : result });
    const xhr = new XMLHttpRequest();
    xhr.open("POST", "/AuditReport/control/createSKillTemplate", true);
    xhr.setRequestHeader("Content-Type", "application/json");
    setTimeout
    xhr.onreadystatechange = function () {
        if (xhr.status === 200) {
            console.log("Success:", xhr.responseText);

            alert("Data Stored successfully.");
            // window.location.href = "/AuditReport/control/ViewAuditSchedule?docId=" + encodeURIComponent(formateId);
        } else {
            console.error("Error:", xhr.status, xhr.statusText);
            alert("Failed to submit data.");
        }
    }
    xhr.send(payload);
});
});
