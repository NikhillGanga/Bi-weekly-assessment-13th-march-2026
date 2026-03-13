<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f4f6f8;
            color: #333;
            padding: 40px 20px;
        }

        .container {
            max-width: 820px;
            margin: 0 auto;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 32px;
        }

        .page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 2px solid #e0e0e0;
        }

        h2 {
            font-size: 22px;
            font-weight: 600;
            color: #222;
        }

        .btn-add {
            background: #3b82f6;
            color: #fff;
            text-decoration: none;
            padding: 9px 18px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 500;
            transition: background 0.2s;
        }
        .btn-add:hover { background: #2563eb; }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        thead th {
            background: #3b82f6;
            color: #fff;
            padding: 11px 14px;
            text-align: left;
            font-weight: 500;
        }
        thead th:first-child { border-radius: 5px 0 0 0; }
        thead th:last-child  { border-radius: 0 5px 0 0; }

        tbody tr {
            border-bottom: 1px solid #e8e8e8;
            transition: background 0.15s;
        }
        tbody tr:nth-child(even) { background: #f8f9fb; }
        tbody tr:hover { background: #eef4ff; }

        tbody td {
            padding: 10px 14px;
            color: #444;
        }

        .no-data {
            text-align: center;
            padding: 32px;
            color: #888;
            font-size: 14px;
            background: #fafafa;
            border: 1px dashed #ddd;
            border-radius: 6px;
        }
    </style>
</head>
<body>

<div class="container">

    <div class="page-header">
        <h2>Employee List</h2>
        <a href="addEmployee.jsp" class="btn-add">+ Add Employee</a>
    </div>

    <s:debug/>

    <s:if test="employees != null && employees.size() > 0">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Salary</th>
                </tr>
            </thead>
            <tbody>
                <s:iterator value="employees">
                    <tr>
                        <td><s:property value="id"/></td>
                        <td><s:property value="name"/></td>
                        <td><s:property value="department"/></td>
                        <td><s:property value="salary"/></td>
                    </tr>
                </s:iterator>
            </tbody>
        </table>
    </s:if>
    <s:else>
        <div class="no-data">No employees found. Check your service layer.</div>
    </s:else>

</div>

</body>
</html>
