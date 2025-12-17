<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<html lang="en">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Donor</title>
    <link rel="stylesheet" href="style.css">
  </head>
  
  <body>
	   <c:if test="${not empty message}">
        <p style="color: green;">${message}</p>
    </c:if>
	<h1> Hi donor</h1>
  </body>
</html>