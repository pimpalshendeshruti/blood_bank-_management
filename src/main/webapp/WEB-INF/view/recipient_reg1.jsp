<!DOCTYPE html>
<html lang="en">
<%@include file="header.jsp"%>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Recipient regi1</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    body{
        font-family: 'Montserrat', sans-serif;
    
    }
        .gradient-custom-2 {
            /* fallback for old browsers */
            background: red;

            /* Chrome 10-25, Safari 5.1-6 */
            background: -webkit-linear-gradient(to right, #787878, #585858, #383838, #121212);

            /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */
            background: linear-gradient(to right, #787878#585858, #383838, #121212);
        }

        @media (min-width: 768px) {
            .gradient-form {
                height: 100vh !important;
            }
        }

        @media (min-width: 769px) {
            .gradient-custom-2 {
                border-top-right-radius: .3rem;
                border-bottom-right-radius: .3rem;
            }
        }
         #message {
            color: green; /* Change the color to green */
            font-size: 18px; /* Change the font size to 18 pixels */
        }
    </style>
</head>

       

<body>
    <section class="h-100 gradient-form" style="background-color: #eee;">
        <div class="container py-5 h-100">
            <div class="row d-flex justify-content-center align-items-center h-100">
                <div class="col-xl-10">
                    <div class="card rounded-3 text-black">
                        <div class="row g-0">
                            <div class="col-lg-6">
                                <div class="card-body p-md-5 mx-md-4">
                                    <div class="text-center">
                                        <img src="images/logo3.jpg" height="75px" style="border-radius: 50%;">
                
                                        <h4 class="mt-1 mb-5 pb-1">Register with The Saviour Zone</h4>
                                    </div>
                                    
                           <div id="message">
    //    <p>${sessionScope.message}</p>
   			 </div>
                                    <form  action="registerRecipient" method="post">
                                        <p>Please fill in the registration details</p>
                                        <div class="form-outline mb-4">
				 <label class="form-label" for="form2Example11">Name</label>

                                            <input type="text" id="form2Example11" class="form-control"
                                                placeholder="name" name="name"/>
                                        </div>
                                         
                                        <div class="form-outline mb-4">
                                         <label class="form-label" for="form2Example12">Email</label>
                                            <input name="email" type="email" id="form2Example12" class="form-control"
                                                placeholder="Your email address" />
                                           
                                        </div>
                                          <div class="form-outline mb-4">
                                          <label class="form-label" for="form2Example12">Mobile</label>
                                            <input name="mobNo" type="text" id="form2Example12" class="form-control"
                                                placeholder="Your MobNo " />
                                            
                                        </div>
                                        
                                        
                                       
                                        <div class="form-outline mb-4">
                                        <label class="form-label" for="form2Example22">Password</label>
                                            <input type="password" id="form2Example22" name="password" class="form-control" />
                                            
                                        </div>
                                        <div class="text-center pt-1 mb-5 pb-1">
                                            <button class="btn btn-primary btn-block fa-lg gradient-custom-2 mb-3"
                                                type="submit">Register</button>
                                        </div>
                                        <div class="d-flex align-items-center justify-content-center pb-4">
                                            <p class="mb-0 me-2">Already have an account?</p>
                                            <a href="/get" class="btn btn-outline-danger">Log in</a>
                                        </div>
                                    </form>
	                                 </div>
                            </div>
                            <div class="col-lg-6 d-flex align-items-center gradient-custom-2">
                                <div class="text-white px-3 py-4 p-md-5 mx-md-4">
                                    <h4 class="mb-4">Join The Saviour Zone Today</h4>
                                    <p class="small mb-0">Saviour zone is all about a health related website , which mainly focuses on  to overcome Thalassemia disease with new innovations..</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
 <script type="text/javascript">
        // Function to hide the message after a delay
        function hideMessage() {
            var messageElement = document.getElementById('message');
            if (messageElement) {
                setTimeout(function() {
                    messageElement.style.display = 'none';
                }, 2000); // 2000 milliseconds = 2 seconds
            }
        }
        // Call the hideMessage function when the page loads
        window.onload = hideMessage;
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
        crossorigin="anonymous"></script>
</body>

</html>
