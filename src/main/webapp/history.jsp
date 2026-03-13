<%@ include file="header.jsp" %>

<div class="container">

<h2 class="text-center mt-3">Transaction History</h2>

<table class="table table-bordered mt-4">

<thead>
<tr>
<th>ID</th>
<th>Account No</th>
<th>Transaction Type</th>
<th>Amount</th>
<th>Date</th>
</tr>
</thead>

<tbody id="transactionTableBody">

</tbody>

</table>

</div>


<script>

document.addEventListener("DOMContentLoaded", function () {

    let bankId = sessionStorage.getItem("id");

    let tableBody = document.getElementById("transactionTableBody");

    fetch("historyList.action?bankId=" + bankId)

    .then(function(response){
        return response.json();
    })

    .then(function(transactions){

        if(!transactions || transactions.length === 0){
            let tr = document.createElement("tr");
            let td = document.createElement("td");
            td.colSpan = 5;
            td.innerText = "No transactions found.";
            td.style.textAlign = "center";
            tr.appendChild(td);
            tableBody.appendChild(tr);
            return;
        }

        transactions.forEach(function(t){

            let tr = document.createElement("tr");

            let id = document.createElement("td");
            id.innerText = t.id;

            let accountNo = document.createElement("td");
            accountNo.innerText = t.accountNumber;

            let type = document.createElement("td");
            type.innerText = t.transactionType;

            let amount = document.createElement("td");
            amount.innerText = t.amount;

            let date = document.createElement("td");
            date.innerText = t.date;

            tr.appendChild(id);
            tr.appendChild(accountNo);
            tr.appendChild(type);
            tr.appendChild(amount);
            tr.appendChild(date);

            tableBody.appendChild(tr);

        });

    })

    .catch(function(error){
        console.error("Error fetching transactions:", error);
    });

});

</script>

<%@ include file="footer.jsp" %>
