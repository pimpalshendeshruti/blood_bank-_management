<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Welcome</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
    <style>
        .gradient-custom-2 {
            /* fallback for old browsers */
            background: #fccb90;
            /* Chrome 10-25, Safari 5.1-6 */
            background: -webkit-linear-gradient(to right, #ee7724, #d8363a, #dd3675, #b44593);
            /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */
            background: linear-gradient(to right, #ee7724, #d8363a, #dd3675, #b44593);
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

        /* Loader Styles */
        .loader {
            display: none; /* Initially hidden */
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

        .btn-login {
    margin-bottom: 10px;
    padding-top: 2pxs; /* Adjust the value as needed */
}

.btn-register {
    margin-top: 10px; /* Adjust the value as needed */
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

                                <!-- Display Session Message -->
                                <div th:if="${message}" class="alert alert-info mb-4">
                                    <p th:text="${message}"></p>
                                </div>

                                <div class="text-center">
                                    <img src="images/logo3.jpg" height="75px" style="border-radius: 50%;">
                
                                    <h4 class="mt-1 mb-5 pb-1"> Saviour zone !</h4>
                                </div>

                                <form id="loginForm" action="login" method="post">
                                    <h2>LOGIN</h2>
                                    <div class="form-group">
                                        <label for="email">Email</label> <input type="email"
                                                                                 class="form-control" id="email"
                                                                                 name="email" required>
                                    </div>
                                    <div class="form-group">
                                        <label for="password">Password</label> <input type="password"
                                                                                        class="form-control"
                                                                                        id="password" name="password"
                                                                                        required>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-block" id="loginButton">Login</button>
                                    <div class="loader"></div> <!-- Loader -->

                                    <!-- Student Register Button -->
                                    <button type="button" class="btn btn-secondary btn-block"
                                            onclick="location.href='/register'">
                                        Register
                                    </button>

                                </form>
                            </div>
                        </div>
                        <div class="col-lg-6 d-flex align-items-center gradient-custom-2">
                            <div class="text-white px-3 py-4 p-md-5 mx-md-4">
                                <h4 class="mb-4">Join The saviour Zone Today</h4>
                                <p class="small mb-0">Saviour zone is all about a health related website , which mainly focuses on  to overcome Thalassemia disease with new innovations..</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
        crossorigin="anonymous"></script>

<script>
    document.getElementById('loginForm').addEventListener('submit', function () {
        document.querySelector('.loader').style.display = 'block';
    });
</script>
</body>
</html>
