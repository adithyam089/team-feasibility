document.addEventListener("DOMContentLoaded", () => {
document.getElementById("addBtn").addEventListener("click", function (event) {
    event.preventDefault(); // prevent form submit if inside form

    // Read input values
    const docId = document.querySelector("input[name='docId']").value;
    const docVersion = document.querySelector("input[name='docVersion']").value;
    const projectName = document.querySelector("input[name='projectName']").value;
    const projectManager = document.querySelector("input[name='projectManager']").value;
    const audited = document.querySelector("input[name='audited']").value;
    const rootCauses = document.querySelector("textarea[name='rootCauses']").value;

    // Validation (optional)
    if (!docId || !docVersion || !projectName || !projectManager || !audited) {
        alert("Please fill all fields!");
        return;
    }

    // Add new row in table
    const tbody = document.querySelector("table tbody");
    const newRow = document.createElement("tr");

    newRow.innerHTML = `
        <td><div>${docId}</div></td>
        <td><div>${docVersion}</div></td>
        <td><div>${projectName}</div></td>
        <td><div>${projectManager}</div></td>
        <td><div>${audited}</div></td>
        <td><div>${rootCauses}</div></td>
    `;

    tbody.appendChild(newRow);

    // Clear fields after adding
    document.querySelector("input[name='docId']").value = "";
    document.querySelector("input[name='docVersion']").value = "";
    document.querySelector("input[name='projectName']").value = "";
    document.querySelector("input[name='projectManager']").value = "";
    document.querySelector("input[name='audited']").value = "";
    document.querySelector("textarea[name='rootCauses']").value = "";
});

})