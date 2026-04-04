let fullPriceHistory = [];

/* OPEN MODAL */
function showPriceHistory(productId) {

    fetch("getPriceHistory", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: "productId=" + productId + "&orderType=" + "PURCHASE_ORDER"
    })
    .then(res => res.json())
    .then(data => {

        fullPriceHistory = data.priceHistory || [];

        renderTable(fullPriceHistory);

        populatePartyDropdown(fullPriceHistory);

        document.getElementById("priceModal").classList.add("show");
    });
}

function populatePartyDropdown(data) {

    let dropdown = document.getElementById("partyFilter");

    dropdown.innerHTML = `<option value="">All Suppliers</option>`;

    let uniqueParties = new Map();

    data.forEach(row => {

        let partyId = row.customer;
        let customerName = row.customer || row.customerName || partyId;

        if (partyId) {
            uniqueParties.set(partyId, customerName);
        }
    });

    console.log("Unique Parties:", uniqueParties); // DEBUG

    uniqueParties.forEach((name, id) => {
        let option = document.createElement("option");
        option.value = id;
        option.textContent = name + " (" + id + ")";
        dropdown.appendChild(option);
    });
}

/* RENDER TABLE */
function renderTable(data) {
    let tbody = document.getElementById("priceHistoryBody");
    tbody.innerHTML = "";

    if (data.length > 0) {

        data.forEach(row => {
            let tr = document.createElement("tr");

            tr.innerHTML = `
                <td>${row.customer || ""}</td>
                <td>${row.orderId || ""}</td>
                <td>${formatDate(row.orderDate)}</td>
                <td>${row.quantity || ""}</td>
                <td>₹ ${row.rate || ""}</td>
                <td>${row.discount || ""}</td>
                <td><b>₹ ${row.finalRate || ""}</b></td>
            `;

            tbody.appendChild(tr);
        });

    } else {
        tbody.innerHTML = `<tr><td colspan="7">No Data Found</td></tr>`;
    }
}
function applyFilter() {

    let selectedParty = document.getElementById("partyFilter").value;

    console.log("Selected Party:", selectedParty);

    if (!selectedParty) {
        renderTable(fullPriceHistory);
        return;
    }

    let filtered = fullPriceHistory.filter(row => {

        let partyId =
            row.partyId ||
            row.orderPartyId ||
            row.customerId ||
            row.customer;  // fallback

        console.log("Row Party:", partyId);

        return partyId == selectedParty;
    });

    console.log("Filtered:", filtered);

    renderTable(filtered);
}

/* CLEAR FILTER */
function clearFilter() {
    document.getElementById("partyFilter").value = "";
    renderTable(fullPriceHistory);
}

/* CLOSE MODAL */
function closePriceModal() {
    document.getElementById("priceModal").classList.remove("show");
}

/* DATE FORMAT */
function formatDate(dateStr) {
    if (!dateStr) return "";
    let d = new Date(dateStr);
    return d.toISOString().split("T")[0];
}