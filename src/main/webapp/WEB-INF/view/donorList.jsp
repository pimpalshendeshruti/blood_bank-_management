<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@include file="user_session.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Data List</title>
</head>
<body>
    <h1>Data List</h1>
    
    <table border="1">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <!-- Add more columns as needed -->
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${dataList}" var="data">
                <tr>
                    <td>${data.id}</td>
                    <td>${data.name}</td>
                    <!-- Add more columns as needed -->
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
