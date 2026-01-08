<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<html>
<head>
    <title>Danh sách nhân viên</title>
    <style>
        .red {
            color: red;
            font-weight: bold;
        }
        table {
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid black;
            padding: 8px;
        }
    </style>
</head>
<body>

<h2>Danh sách nhân viên</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Lương</th>
        <th>Xếp loại</th>
    </tr>

    <c:forEach var="e" items="${employees}">
        <tr class="${e.salary > 1000 ? 'red' : ''}">
            <td>${e.id}</td>
            <td>${e.name}</td>
            <td>${e.salary}</td>
            <td>
                <c:choose>
                    <c:when test="${e.salary > 1000}">
                        Giỏi
                    </c:when>
                    <c:otherwise>
                        Khá
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>

</table>

</body>
</html>
