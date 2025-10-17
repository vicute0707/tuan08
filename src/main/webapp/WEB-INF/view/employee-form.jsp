<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Employee List</title>
</head>
<body>
<h2 style="text-align:center;">EMPLOYEE LIST</h2>

<table border="1" width="90%" align="center">
    <tr>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Gender</th>
        <th>Date of birth</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Action</th>
    </tr>
    <c:forEach var="emp" items="${employees}">
        <tr>
            <td>${emp.firstName}</td>
            <td>${emp.lastName}</td>
            <td>${emp.gender}</td>
            <td>${emp.dateOfBirth}</td>
            <td>${emp.email}</td>
            <td>${emp.phone}</td>
            <td>
                <a href="employees/edit/${emp.id}">Update</a> |
                <a href="employees/delete/${emp.id}">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>

<br>
<div style="text-align:center;">
    <a href="employees/add">Add Employee</a>
</div>
</body>
</html>
    