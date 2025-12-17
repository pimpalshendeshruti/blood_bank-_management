<!DOCTYPE html>
<html lang="en">
<%@include file="user_session.jsp"%>

  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Recipient dashboard</title>
  <style>
    body {
    background:url(images/dashbg3.jpg);
    background-size: cover;
    font-family: 'Montserrat', sans-serif;
      margin: 0;
      padding: 0;
     
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
        
      background-color: #fff;
      border-radius: 10px;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
      padding: 20px;
      max-width: 700px;
      width: 100%;
      text-align: center;
    }

   .main2 h2 {
      color: red;
      padding:50px;
      margin-bottom:30px;
    }

    .buttons-container {
      display: flex;
      justify-content: center;
      margin-bottom: 20px;
    }

    .button {
      display: inline-block;
      padding: 20px 30px;
      width:100px;
      background-color: #eae1df;
      color: black;
      border: none;
      border-radius: 25px;
      cursor: pointer;
      text-decoration: none;
      margin: 0 50px;
      transition: background-color 0.3s ease;
    }

    .button:hover {
      background-color:  #c0392b;
    }

    .button.logout {
      background-color: #eae1df;
      
    }

    .button.logout:hover {
      background-color: #c0392b;
    }
header {
    height:55px;
    width:100%;
     
    background-color: white;
  
    color: black;
    padding: 10px 20px;
   
}
 .main h1{
 text-align:center;
 color:red;
       }


.user-info {
	position: absolute;
	top: 10px;
	right: 10px;
}
   

   
  </style>
</head>
<body>
 <div class="main">
 <h1> Recipient </h1>
    
  <div class="container">
   <header>
       
        <div class="user-info">
		<c:if test="${not empty sessionScope.username}">
            Welcome, ${user.name}!
            </c:if>
	</div>
    </header>       
  <div class="main2">
    </div>
    <div class="buttons-container">
      <a href="/patient-regi" class="button">Profile</a>
      <a href="/compatibility" class="button">Compatibility</a>
    </div>
    <div class="buttons-container">
      <a href="#" class="button">Hospital List</a>
      <a href="/logout" class="button logout">Log Out</a>
    </div>
    <div class="buttons-container">
       <a href="#" class="button">your recipient</a>
      </div>
    
  </div>
  </div>

</body>
</html>
