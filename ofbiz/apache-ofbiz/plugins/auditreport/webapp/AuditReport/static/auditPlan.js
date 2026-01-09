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
    let deptrow = `<tr ><td style="border="0pt"">${department}</td>`;
    let planRow ="<td >Planned</td>";
    let actRow ="<td ></td>";
    actRow+="<td >Actual</td>";
    months.forEach(m => {
        console.log(m)
    let planInput = document.querySelector(`input[name="${m}_plan"]`);
    let actualInput = document.querySelector(`input[name="${m}_actual"]`);

    let planValue = planInput ? planInput.value : "";
    let actualValue = actualInput ? actualInput.value : "";
        console.log(planInput)
        console.log(actualInput)
    planRow += `<td><input type="date" value="${planValue}"/></td>`;
    actRow += `<td><input type="date" value="${actualValue}"/></td>`;
});

    planRow += "</td>";
    actRow += "</td>";
    deptrow += planRow + "</tr>"  ;
    newRow = "<tr >" + actRow + "</tr>";
    document
  .getElementById("tableBody")
  .insertAdjacentHTML("beforeend", deptrow);
  document
  .getElementById("tableBody")
  .insertAdjacentHTML("beforeend", newRow);

});

})
