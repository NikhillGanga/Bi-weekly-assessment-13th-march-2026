<%@ include file="header.jsp" %>

<div class="container">

<h2 class="text-center">Login</h2>

<s:form id="loginForm" theme="simple">

<div class="row mt-3">
<div class="col-md-6">
<label>Username</label>
<s:textfield name="username" id="username" cssClass="form-control"/>
</div>
</div>

<div class="row mt-3">
<div class="col-md-6">
<label>Password</label>
<s:password name="password" id="password" cssClass="form-control"/>
</div>
</div>

<div class="mt-3">
<s:submit value="Login" cssClass="btn btn-success"/>
</div>

</s:form>

</div>

<script>

document.getElementById("loginForm").addEventListener("submit", function(e){

e.preventDefault();

let username = document.getElementById("username").value;
let password = document.getElementById("password").value;

fetch("http://localhost:8080/core_banking_system/login"
+ "?username=" + encodeURIComponent(username)
+ "&password=" + encodeURIComponent(password))

.then(res => res.json())

.then(user => {

if(user.username === username){

// store all user details in sessionStorage
sessionStorage.setItem("username", user.username);
sessionStorage.setItem("password", user.password);
sessionStorage.setItem("email", user.email);
sessionStorage.setItem("fullName", user.fullName);
sessionStorage.setItem("balance", user.balance);
sessionStorage.setItem("id", user.id);

if(user.role === "ADMIN"){
window.location.href = "adminpage.jsp";
}else{
window.location.href = "customerpage.jsp";
}

}else{
alert("Invalid Login");
}

})

.catch(err => console.error(err));

});

</script>

<%@ include file="footer.jsp" %>
