document.addEventListener("DOMContentLoaded", () => {

    document.getElementById("addBtn").addEventListener("click", function () {

    let department = document.getElementById("department").value;

    if (!department) {
        alert("Enter Department");
        return;
    }
    let existingRows = document.querySelectorAll("#tableBody tr");

    for (let row of existingRows) {
        if (row.firstElementChild && row.firstElementChild.innerText === department) {
            alert("This department is already added!");
            return;
        }
    }

    let months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];

    let planRow = `<tr><td rowspan="2">${department}</td>`;
    let actRow = "<tr>";
    planRow +="<td >Planned</td>";
    actRow +="<td >Actual</td>";
    months.forEach(m => {
        let planValue = document.getElementById(`${m}_plan`).value || "";
        let actualValue = document.getElementById(`${m}_actual`).value || "";

        planRow += `<td><input type="date" value="${planValue}"/></td>`;
        actRow += `<td><input type="date" value="${actualValue}"/></td>`;
    });

    planRow += "</tr>";
    actRow += "</tr>";

    document.getElementById("tableBody").innerHTML += planRow + actRow;

});
})
