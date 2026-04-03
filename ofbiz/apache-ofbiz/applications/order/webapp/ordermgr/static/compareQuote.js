document.addEventListener("DOMContentLoaded", function() {
    console.log('It is working')
     document.querySelectorAll('.item-list').forEach(row => {
        // Check if there's a frozen cell (green)
        const frozenCell = row.querySelector('span[style*="color: green"]');
        if (frozenCell) {
            console.log('it is working here')
            // Disable all radios in this row
            row.querySelectorAll('input.price-radio').forEach(radio => {
                console.log('it is working here')
                radio.style.display = "none";
            });
        }
    });
document.getElementById("freezeBtn").addEventListener("click", () => {
  const selected = [];
  
  // For each product row, find the checked radio
  document.querySelectorAll("input[type=radio]:checked").forEach(radio => {
    selected.push(radio.value); // compItemId comes from value
  });
  const quoteId=document.getElementById('quoteId')
  selected.push(quoteId)
  console.log("Selected compItemIds:", selected);
  const payload = JSON.stringify({ finalPriceListIds : selected });
  
                // Prepare the XHR request
                const xhr = new XMLHttpRequest();
                    xhr.open("POST", "/ordermgr/control/QuoteFinalService", true);
                    xhr.setRequestHeader("Content-Type", "application/json");
                
                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                        if (xhr.status === 200) {
                            console.log("Success:", xhr.responseText);
                            alert("Data Stored successfully.");
                            window.location.href = "/ordermgr/control/QuoteCompareItemList?quoteId=" + encodeURIComponent(quoteId.value);
                        } else {
                            console.error("Error:", xhr.status, xhr.statusText);
                            alert("Failed to submit data.");
                        }
                        }
                    };
                
                    // Send the request
                    xhr.send(payload);
});
});