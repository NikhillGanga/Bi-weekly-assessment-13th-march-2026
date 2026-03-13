<%@ include file="header.jsp" %>

<div class="container">

<h2 class="text-center mt-4">Admin Panel</h2>

<h4 class="mt-4">Customer List</h4>

<table class="table table-bordered">
<thead>
<tr>
<th>ID</th>
<th>Username</th>
<th>Email</th>
<th>Full Name</th>
<th>Balance</th>
</tr>
</thead>

<tbody id="customerTableBody">
</tbody>

</table>


<h4 class="mt-4">Register Customer</h4>

<s:form id="registerForm" action="registerCustomer" theme="simple">

<s:fielderror/>

<div class="row mt-3">

<div class="col-md-6">
<label>Username</label>
<s:textfield name="username" id="username" cssClass="form-control"/>
</div>

<div class="col-md-6">
<label>Password</label>
<s:password name="password" id="password" cssClass="form-control"/>
</div>

</div>


<div class="row mt-3">

<div class="col-md-6">
<label>Email</label>
<s:textfield name="email" id="email" cssClass="form-control"/>
</div>

<div class="col-md-6">
<label>Full Name</label>
<s:textfield name="fullName" id="fullName" cssClass="form-control"/>
</div>

</div>


<div class="row mt-3">

<div class="col-md-6">
<label>Initial Amount</label>
<s:textfield name="initialAmount" id="balance" cssClass="form-control"/>
</div>

</div>


<div class="mt-3">
<s:submit value="Add Customer" cssClass="btn btn-success"/>
</div>

</s:form>

</div>


<script>

document.addEventListener("DOMContentLoaded", function () {

    let tableBody = document.getElementById("customerTableBody");

    fetch("http://localhost:8080/core_banking_system/Users")

    .then(function(response){
        return response.json();
    })

    .then(function(customers){

        console.log("Customers:", customers);

        customers.forEach(function(customer){

            if(customer.username != null){

                let tr = document.createElement("tr");

                let id = document.createElement("td");
                id.innerText = customer.id;

                let username = document.createElement("td");
                username.innerText = customer.username;

                let email = document.createElement("td");
                email.innerText = customer.email;

                let fullName = document.createElement("td");
                fullName.innerText = customer.fullName;

                let balance = document.createElement("td");
                balance.innerText = customer.balance;

                tr.appendChild(id);
                tr.appendChild(username);
                tr.appendChild(email);
                tr.appendChild(fullName);
                tr.appendChild(balance);

                tableBody.appendChild(tr);
            }

        });

    })

    .catch(function(error){
        console.error("Error:", error);
    });

});



document.getElementById("registerForm").addEventListener("submit", function(e){

    e.preventDefault();

    let username = document.getElementById("username").value;
    let password = document.getElementById("password").value;
    let email = document.getElementById("email").value;
    let fullName = document.getElementById("fullName").value;
    let balance = document.getElementById("balance").value;

    let url = "http://localhost:8080/core_banking_system/addUser"
        + "?username=" + username
        + "&email=" + email
        + "&balance=" + balance
        + "&fullName=" + encodeURIComponent(fullName)
        + "&password=" + password
        + "&role=USER";

    fetch(url,{
        method:"POST"
    })
    .then(response => response.text())
    .then(data => {
        alert("Customer Added Successfully");
        location.reload();
    })
    .catch(error => console.error(error));

});

</script>

<%@ include file="footer.jsp" %>