<%@ include file="header.jsp" %>

<div class="container">

<h2 class="text-center mt-3">Customer Page</h2>

<h4 class="mt-4">Customer Information</h4>

<div class="row mt-3">
<div class="col-md-6">
<p><strong>Username :</strong> <span id="username"></span></p>
</div>

<div class="col-md-6">
<p><strong>Email :</strong> <span id="email"></span></p>
</div>
</div>

<div class="row mt-2">
<div class="col-md-6">
<p><strong>Full Name :</strong> <span id="fullName"></span></p>
</div>

<div class="col-md-6">
<p><strong>Balance :</strong> <span id="balance"></span></p>
</div>
</div>


<h4 class="mt-4">Withdraw</h4>

<form id="withdrawForm">

<div class="row mt-3">
<div class="col-md-6">
<label>Amount</label>
<input type="number" name="amount" id="withdrawAmount" class="form-control"/>
</div>
</div>

<div class="mt-3">
<button type="submit" class="btn btn-success">Withdraw</button>
<a href="history.jsp" class="btn btn-success ms-2">History</a>
</div>

</form>


<h4 class="mt-4">Deposit</h4>

<form id="depositForm">

<div class="row mt-3">
<div class="col-md-6">
<label>Amount</label>
<input type="number" name="amount" id="depositAmount" class="form-control"/>
</div>
</div>

<div class="mt-3">
<button type="submit" class="btn btn-success">Deposit</button>
<a href="history.jsp" class="btn btn-success ms-2">History</a>
</div>

</form>

</div>


<script>

let customerId = sessionStorage.getItem("id");

function loadCustomerDetails() {

    fetch("details.action?bankId=" + customerId)
    .then(response => response.json())
    .then(customer => {

        document.getElementById("username").innerText = customer.username;
        document.getElementById("email").innerText = customer.email;
        document.getElementById("fullName").innerText = customer.fullName;
        document.getElementById("balance").innerText = customer.balance;

    })
    .catch(error => console.error("Error fetching customer details:", error));

}

document.addEventListener("DOMContentLoaded", function() {

    loadCustomerDetails();

    setInterval(loadCustomerDetails, 5000);

});



document.getElementById("withdrawForm").addEventListener("submit", function(e){

e.preventDefault();

let amount = document.getElementById("withdrawAmount").value;

if(!amount || amount <= 0){
    alert("Please enter a valid amount");
    return;
}

let url = "withdraw.action?id=" + customerId + "&amount=" + amount;

fetch(url, {
    method: "POST"
})
.then(response => {
    if(response.ok){
        alert("Withdraw Successful");
        document.getElementById("withdrawAmount").value = "";
        loadCustomerDetails();
    } else {
        return response.text().then(msg => { alert("Withdraw Failed: " + msg); });
    }
})
.catch(error => console.error(error));

});



document.getElementById("depositForm").addEventListener("submit", function(e){

e.preventDefault();

let amount = document.getElementById("depositAmount").value;

if(!amount || amount <= 0){
    alert("Please enter a valid amount");
    return;
}

let url = "depositCash.action?id=" + customerId + "&amount=" + amount;

fetch(url, {
    method: "POST"
})
.then(response => {
    if(response.ok){
        alert("Deposit Successful");
        document.getElementById("depositAmount").value = "";
        loadCustomerDetails();
    } else {
        return response.text().then(msg => { alert("Deposit Failed: " + msg); });
    }
})
.catch(error => console.error(error));

});

</script>


<%@ include file="footer.jsp" %>
