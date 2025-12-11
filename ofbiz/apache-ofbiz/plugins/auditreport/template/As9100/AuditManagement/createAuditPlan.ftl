<form id="auditPlanForm" method="post" action="<@ofbizUrl>SaveInternalAuditPlan</@ofbizUrl>">

<style>
/* ==========================================================
   Modern Container
========================================================== */
.iap-container {
    background: #ffffff;
    padding: 40px 45px;
    border-radius: 18px;
    box-shadow: 0px 8px 25px rgba(0,0,0,0.12);
    width: 100%;
    max-width: 1350px;
    margin: auto;
    font-family: "Inter", "Segoe UI", Arial, sans-serif;
    font-size: 1.1rem;
}

/* Title */
.iap-title {
    text-align: center;
    margin-bottom: 40px;
}
.iap-title h2 {
    margin: 0;
    font-size: 2.4rem;
    font-weight: 800;
    color: #0d47a1;
}
.iap-title h3 {
    margin: 10px 0 0;
    font-size: 1.7rem;
    color: #1565c0;
}

/* ==========================================================
   Scroll Container
========================================================== */
.audit-scroll {
    max-height: 600px;
    overflow-y: auto;
    overflow-x: auto;
    margin-top: 20px;
    padding-bottom: 10px;
    border-radius: 12px;
    border: 1px solid #d0d4e8;
    background: #ffffff;
}

/* Nice scrollbar */
.audit-scroll::-webkit-scrollbar {
    height: 10px;
    width: 10px;
}
.audit-scroll::-webkit-scrollbar-track {
    background: #e8eaf6;
    border-radius: 10px;
}
.audit-scroll::-webkit-scrollbar-thumb {
    background: #9fa8da;
    border-radius: 10px;
}
.audit-scroll::-webkit-scrollbar-thumb:hover {
    background: #5c6bc0;
}

/* ==========================================================
   Table Design
========================================================== */
.audit-table {
    width: 100%;
    border-collapse: collapse;
    border-radius: 14px;
    overflow: hidden;
    font-size: 1.05rem;
}

.audit-table th {
    background: linear-gradient(135deg, #1e3c72, #2a5298);
    color: white;
    padding: 14px;
    text-align: center;
    border: 1px solid #d0d0d0;
    font-weight: 600;
}

.audit-table td {
    border: 1px solid #dcdcdc;
    padding: 12px;
    text-align: center;
    background: #fafbfd;
}

.audit-table tr:nth-child(even) td {
    background: #f3f5fa;
}

/* Department Column */
.dept-col {
    background: #e3e9ff !important;
    font-weight: 700;
    font-size: 1.1rem;
    width: 180px;
}

/* Hover Effect */
.audit-table tr:hover td {
    background: #eef2ff;
    transition: 0.2s ease-in-out;
}

/* ==========================================================
   Inputs
========================================================== */
.audit-input {
    width: 95%;
    height: 40px;
    border-radius: 10px;
    border: 1px solid #9ea9d9;
    padding: 8px 10px;
    background: #ffffff;
    font-size: 1rem;
    transition: 0.2s ease-in-out;
}

.audit-input:focus {
    border-color: #3949ab;
    box-shadow: 0 0 6px rgba(57,73,171,0.4);
    outline: none;
}

/* Footer fields */
.iap-container label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    font-size: 1.1rem;
    color: #0d47a1;
}

/* ==========================================================
   Submit Button
========================================================== */
.submit-btn {
    background: linear-gradient(135deg, #283593, #1a237e);
    color: white;
    padding: 15px 35px;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    margin-top: 35px;
    font-size: 1.2rem;
    font-weight: 700;
    letter-spacing: 0.5px;
    transition: 0.25s ease;
}

.submit-btn:hover {
    background: linear-gradient(135deg, #1a237e, #0d1758);
    transform: translateY(-2px);
}
</style>


<div class="iap-container">

    <div class="iap-title">
        <h2>INTERNAL AUDIT PLAN</h2>
        <h3>YEAR - ${.now?string("yyyy")}</h3>
    </div>

    <!-- Scroll Container -->
    <div class="audit-scroll">

        <table class="audit-table">
            <tr>
                <th rowspan="2" class="dept-col">Department</th>
                <#list ["JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"] as m>
                    <th>${m}</th>
                </#list>
            </tr>

            <tr>
                <#list 1..12 as i><th></th></#list>
            </tr>

            <#assign deptList = [
                "Top Management",
                "Marketing",
                "NPD",
                "HR",
                "Production",
                "Quality",
                "Maintenance",
                "Stores-RM & Bought out",
                "Stores-Consumables",
                "Purchase"
            ] />

            <#list deptList as dept>
                <tr>
                    <td rowspan="2" class="dept-col">${dept}</td>

                    <#list 1..12 as m>
                        <td>
                            <input type="date"
                                   class="audit-input"
                                   name="${dept?replace(' ','')?replace('&','')}PLAN${m}">
                        </td>
                    </#list>
                </tr>

                <tr>
                    <#list 1..12 as m>
                        <td>
                            <input type="date"
                                   class="audit-input"
                                   name="${dept?replace(' ','')?replace('&','')}ACTUAL${m}">
                        </td>
                    </#list>
                </tr>
            </#list>

        </table>

    </div> <!-- end scroll -->


    <!-- Footer Section -->
    <div style="margin-top:30px; display:flex; gap:25px;">
        <div style="flex:1;">
            <label><b>Prepared By</b></label>
            <input type="text" name="preparedBy" class="audit-input">
        </div>
        <div style="flex:1;">
            <label><b>Reviewed By</b></label>
            <input type="text" name="reviewBy" class="audit-input">
        </div>
        <div style="flex:1;">
            <label><b>Approved By</b></label>
            <input type="text" name="approveBy" class="audit-input">
        </div>
    </div>

    <div style="text-align:center;">
        <button type="submit" class="submit-btn">Submit Plan</button>
    </div>

</div> <!-- container -->


<script>
document.getElementById("auditPlanForm").addEventListener("submit", function(e) {
    e.preventDefault();
    const form = e.target;

    if (!form.preparedBy.value.trim()) {
        alert("Please enter Prepared By");
        return;
    }

    const formData = new FormData(form);

    const xhr = new XMLHttpRequest();
    xhr.open("POST", form.action, true);

    xhr.onreadystatechange = function() {
        if (xhr.readyState === 4) {
            if (xhr.status === 200) {
                alert("Internal Audit Plan Saved Successfully!");
                form.reset();
            } else {
                alert("Error Saving Audit Plan");
            }
        }
    };

    xhr.send(formData);
});
</script>

</form>
