
document.addEventListener("DOMContentLoaded", () => {
        function updateFemaNumber(femano, rev) {
            let cleaned = femano.replace(/_R\d+$/, ""); // remove _R followed by digits at the end
            return cleaned + "_R" + rev;
        }
        function collectKpiTableData() {
            const data = [];
            const table = document.getElementById("editorTable");

             let i=0;
        for (let row of table.rows) {
                let rowData = [];
                if(i > 0){
                // Loop through cells in each row
                if(row.cells[0].textContent !=""){
                for (let cell of row.cells) {

                    rowData.push(cell.textContent.trim());
                }
                data.push(rowData);}}
                i++;
            }


            return JSON.stringify(data);
        }

        document.getElementById("SaveBtn").addEventListener("click", function () {
            const docId = document.getElementById("docId").value.trim();
            const revision = document.getElementById("saveDate").value.trim();
            const saveDate = document.getElementById("issueDate").value;
            const prepareview = document.getElementById("reviewer").value.trim();
            const approve = document.getElementById("approver").value.trim();
            const prepare = document.getElementById("preparer").value;
            const data = [];
            if (docId == ""){
                
                alert('Enter the Document No:')
                return;
            } else if (saveDate == "") {
                alert('Enter the Date Field')
                return;
            }
            console.log('inside work')
            docIdNew=updateFemaNumber(docId, revision);
            const rows = document.querySelector("table tbody tr");
           
           
                console.log(rows)
                const rowData = {};
                const cells = rows.querySelectorAll("td");
                const inputTypes = Array.from(cells).map(cell => {
                if (cell.querySelector("div.cell-editable")) return "editable";
                return "text";
                });
                    rowData["supplier"] = document.getElementById("supplier")?.value.trim() || "";
                    rowData["input"] = document.getElementById("inputData")?.value.trim() || "";
                    rowData["resources"] = document.getElementById("resources")?.value.trim() || "";
                    rowData["risk"] = document.getElementById("risk")?.value.trim() || "";
                    rowData["content"] = document.getElementById("content")?.value.trim() || "";
                    rowData["personnel"] = document.getElementById("personnel")?.value.trim() || "";
                    rowData["oppurtunities"] = document.getElementById("opportunities")?.value.trim() || "";
                    rowData["process"] =  document.getElementById("process")?.value.trim() || "";
                    rowData["kpi"] = collectKpiTableData();
                    rowData["output"] = document.getElementById("outputData")?.value.trim() || "";
                    rowData["customer"] = document.getElementById("customer")?.value.trim() || "";
                    data.push(rowData);
         

            rowDataHeader={
                docId :docIdNew,
                revision:revision,
                saveDate:saveDate,
                previewer:prepareview,
                approver:approve,
                preparer:prepare,
                type:"TURTLE"
            }
            console.log("running")
            console.log(docIdNew)
            console.log(docId)
            data.push(rowDataHeader);
            console.log(data)
             const payload = JSON.stringify({ TurtleDetails : data });
                document.getElementById("loadingOverlay").style.display = "flex";

                // Prepare the XHR request
                const xhr = new XMLHttpRequest();
                xhr.open("POST", "/AuditReport/control/createTurtleDoc", true);
                xhr.setRequestHeader("Content-Type", "application/json");
                setTimeout
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === 4) {
                    document.getElementById("loadingOverlay").style.display = "none";
                    document.getElementById("SaveBtn").style.display="none";
                    document.getElementById("turtleBtn").style.display="block";
                    document.getElementById("turtleNewBtn").href=`TurtleReport?turtle=done&docId=${docIdNew}`
                    if (xhr.status === 200) {
                    
                        console.log("Success:", xhr.responseText);
                        alert("Data Stored successfully.");
                    } else {
                        console.error("Error:", xhr.status, xhr.statusText);
                        alert("Failed to submit data.");
                    }
                    }
                };
            
                // Send the request
                xhr.send(payload);
           
        });
    })