<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
    <style>
        body {
    margin: 0;
    font-family: Arial, sans-serif;
}

header {
    height:55px;
    width:100%;
     
    
  
    color: black;
    padding: 10px 20px;
   
}




.user-info {
	position: absolute;
	top: 10px;
	right: 10px;
}


    </style>
<body>
    <header>
       
        <div class="user-info">
		<c:if test="${not empty sessionScope.username}">
            Welcome, ${user.name}!
            </c:if>
	</div>
    </header>       

    <main>
        <!-- Your main content here -->
    </main>
</body>
</html>
