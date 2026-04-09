document.addEventListener("DOMContentLoaded", function() {
    console.log("work from the quote")
         document.getElementById('quoteCompareBtn').addEventListener('click',()=>{
            const supplierId = document.getElementById('supplierId').value;
                const quotationNo = document.getElementById("quotationNo").value;;
                const quotationDate = document.getElementById("quotationDate").value;
                const quoteId = document.getElementById("quoteId").value;
                const deliveryDate = document.getElementById("deliveryDate").value;
                const items = [];
                document.querySelectorAll('.item-list').forEach(row => {
                    const inputs = row.querySelectorAll('input');
                     const price = inputs[2].value;
                    let discount = inputs[3].value;
                    let deliveryDateIndividual = inputs[4].value;
                    if (!price || price.trim() === "") {
                        return;
                    }
                    if (!discount || discount.trim() === "") {
                        discount = "0";
                    }
                    if (!deliveryDateIndividual || deliveryDateIndividual.trim() === "") {
                        deliveryDateIndividual = deliveryDate;
                    }
                    items.push({
                    productId: inputs[0].value,
                    quantity: inputs[1].value,
                    price: inputs[2].value,
                    discount: discount,
                    deliveryDate:deliveryDateIndividual,
                    });
                });

                const quoteData = {
                    supplierId,
                    quotationNo,
                    quotationDate,
                    quoteId,
                    deliveryDate,
                    items
                };

                console.log(quoteData);
                const payload = JSON.stringify({ supplierQuoteData : quoteData });
  
                // Prepare the XHR request
                const xhr = new XMLHttpRequest();
                    xhr.open("POST", "/ordermgr/control/QuoteItemLoader", true);
                    xhr.setRequestHeader("Content-Type", "application/json");
                
                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                        if (xhr.status === 200) {
                            console.log("Success:", xhr.responseText);
                            alert("Data Stored successfully.");
                            window.location.href = "/ordermgr/control/QuoteItemEntry?quoteId=" + quoteId;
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
