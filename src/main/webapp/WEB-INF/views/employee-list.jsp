<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Employee List</title>
</head>
<body>
    <h1>Employee List</h1>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>Full Name</th>
            <th>Department</th>
            <th>Salary</th>
            <th>Đánh giá</th>
        </tr>
        <c:forEach items="${employees}" var="employee">
            <tr>
                <td>${employee.id}</td>
                <td>${employee.fullName}</td>
                <td>${employee.department}</td>
                <td>${employee.salary}</td>
                <td>
                    <c:choose>
                        <c:when test="${employee.salary >= 10000}">
                            Mức lương cao
                        </c:when>
                        <c:otherwise>
                            Mức lương cơ bản
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
