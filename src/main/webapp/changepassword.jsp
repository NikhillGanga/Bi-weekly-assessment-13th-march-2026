<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>
</head>

<body>

<div class="container">
<h2 class="text-center">Change Password</h2>

<s:form action="login" theme="simple">

<s:fielderror/>
<div class="row mt-3">
<div class="col-md-6">
<label>Username</label>
<s:textfield name="username" cssClass="form-control"/>
</div>
</div>

<div class="row mt-3">
<div class="col-md-6">
<label>Password</label>
<s:password name="password" cssClass="form-control"/>
</div>
</div>

<div class="mt-3">
<s:submit value="ChangePassowrd" cssClass="btn btn-success"/>
</div>

</s:form>

</div>
</body>
</html>