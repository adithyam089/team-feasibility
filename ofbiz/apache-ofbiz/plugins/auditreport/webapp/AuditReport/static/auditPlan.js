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
    months.forEach(m => {
        console.log(m)
    let planInput = document.getElementById(`${m}_plan`);
    let actualInput = document.querySelector(`${m}_actual`);
        console.log(planInput)
    let planValue = planInput ? planInput.value : "";
        console.log(planInput)
        console.log(actualInput)
    planRow += `<td><input type="month" value="${planValue}"/></td>`;
});

    planRow += "</td>";
    deptrow += planRow + "</tr>"  ;
    document
  .getElementById("tableBody")
  .insertAdjacentHTML("beforeend", deptrow);
  // Clear department field
document.getElementById("department").value = "";

// Clear all month inputs
 month = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
month.forEach(m => {
    let input = document.getElementById(`${m}_plan`);
    if (input) input.value = "";
});

});

})
