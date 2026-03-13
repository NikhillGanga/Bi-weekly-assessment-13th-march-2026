<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>
<style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
        font-family: 'Segoe UI', Arial, sans-serif;
        background: #f4f6f8;
        color: #333;
        padding: 40px 20px;
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .container {
        background: #fff;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        padding: 36px 40px;
        width: 100%;
        max-width: 460px;
    }

    .page-header {
        margin-bottom: 28px;
        padding-bottom: 16px;
        border-bottom: 2px solid #e0e0e0;
    }

    h2 {
        font-size: 20px;
        font-weight: 600;
        color: #222;
    }

    .errors { margin-bottom: 20px; }
    .errors ul { list-style: none; }
    .errors li, .errors span {
        font-size: 13px;
        color: #c0392b;
        background: #fdf0ee;
        border-left: 3px solid #c0392b;
        padding: 8px 12px;
        border-radius: 0 4px 4px 0;
        margin-bottom: 6px;
        display: block;
    }

    .form-group { margin-bottom: 18px; }

    label {
        display: block;
        font-size: 13px;
        font-weight: 500;
        color: #555;
        margin-bottom: 6px;
    }

    input[type="text"],
    input[type="number"],
    input[type="email"] {
        width: 100%;
        padding: 10px 12px;
        border: 1.5px solid #d0d5dd;
        border-radius: 5px;
        font-family: 'Segoe UI', Arial, sans-serif;
        font-size: 14px;
        color: #333;
        background: #fff;
        outline: none;
        transition: border-color 0.2s, box-shadow 0.2s;
    }
    input[type="text"]:focus,
    input[type="number"]:focus {
        border-color: #3b82f6;
        box-shadow: 0 0 0 3px rgba(59,130,246,0.12);
    }

    .btn-submit {
        width: 100%;
        padding: 11px;
        background: #3b82f6;
        color: #fff;
        border: none;
        border-radius: 5px;
        font-family: 'Segoe UI', Arial, sans-serif;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        margin-top: 8px;
        transition: background 0.2s;
    }
    .btn-submit:hover { background: #2563eb; }

    .back-section {
        margin-top: 16px;
        text-align: center;
    }
    .back-section input[type="submit"] {
        background: none;
        border: none;
        color: #3b82f6;
        font-size: 13px;
        cursor: pointer;
        font-family: 'Segoe UI', Arial, sans-serif;
        text-decoration: underline;
        padding: 0;
    }
    .back-section input[type="submit"]:hover { color: #2563eb; }
</style>
</head>
<body>

<div class="container">

    <div class="page-header">
        <h2>Add New Employee</h2>
    </div>

    <s:debug/>

    <div class="errors">
        <s:fielderror/>
        <s:actionerror/>
    </div>

    <s:form action="addEmployee" method="post" theme="simple">

        <div class="form-group">
            <label>Name</label>
            <s:textfield name="name"/>
        </div>

        <div class="form-group">
            <label>Department</label>
            <s:textfield name="department"/>
        </div>

        <div class="form-group">
            <label>Salary</label>
            <s:textfield name="salary"/>
        </div>

        <s:submit cssClass="btn-submit" value="Add Employee"/>

    </s:form>

    <div class="back-section">
        <s:form action="employees" method="get">
            <s:submit value="← Back to Employee List"/>
        </s:form>
    </div>

</div>

</body>
</html>
