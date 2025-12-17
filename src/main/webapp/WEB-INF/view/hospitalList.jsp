<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hospital List</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Additional custom styles */
        .table-container {
            margin-top: 20px;
        }

        /* Background gradient */
        body {
            font-family: 'Montserrat', sans-serif;
            background: linear-gradient(to right, #2980b9, #6dd5fa); /* Change colors as needed */
            height: 100vh; /* Ensure the background covers the entire viewport */
            margin: 0; /* Remove default margin */
            padding: 0; /* Remove default padding */
            display: flex; /* Use flexbox for centering content */
            justify-content: center; /* Center content horizontally */
            align-items: center; /* Center content vertically */
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row">
        <div class="col">
            <h2 class="mt-4 mb-4 text-white">Hospital List</h2>
            <div class="table-container">
                <table class="table table-striped">
                    <thead class="thead-dark">
                        <tr>
                            <th scope="col">Hospital Name</th> 
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${hospitalList}" var="hospital">
                            <tr>
                                <td><c:out value="${hospital.name}" /></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS (optional, for certain Bootstrap features) -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
