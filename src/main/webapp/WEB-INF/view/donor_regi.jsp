<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@include file="user_session.jsp"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Bundle JS -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

    <!-- jQuery library -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

    <!-- Latest compiled JavaScript -->
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <style>
       body {
            background: white;
            font-family: 'Montserrat', sans-serif;
            color: black;
        }

        .container {
            background-image: url("images/back2.jpg");
            background-size: cover;
            border-radius: 1rem;
             max-height: 80vh; /* Set a maximum height */
            overflow-y: auto;
        }
       
    
        h4 {
            color: black;
            font-size: 35px;
        }

        .form-control:focus {
            box-shadow: none;
            border-color: #e20e0e;
            background-color: grey;
        }

        .profile-button {
            background: rgb(15, 10, 11);
            box-shadow: none;
            border: none;
        }

        .profile-button:hover,
        .profile-button:focus,
        .profile-button:active {
            background: #af2424;
            box-shadow: #af2424;
        }

        .back:hover {
            color: #2a272b;
            cursor: pointer;
        }

        .labels {
            font-size: 15px;
        }

        .add-experience:hover {
            background: red;
            color: #cc2b2b;
            cursor: pointer;
            border: solid 1px #BA68C8;
        }

        span {
            color: black;
            font-size: 30px;
        }

        /* Styling for loader */
        #loader {
            display: none; /* Initially hidden */
        }
        .col-md-12{
        color:black;
        }
    </style>
</head>
    
<body>
    <%@include file="header.jsp"%>
    
    <div class="container">
        <div class="row">
            <div class="col-md-6 border-right">
                <div class="d-flex flex-column align-items-center text-center p-3 py-5">
                    <img class="rounded-circle mt-5" width="150px" src="images/logo3.jpg"> <span>Welcome to saviour zone !</span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="p-3 py-5">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h4 >Personal Details !</h4>
                    </div>
                    <form id="profileForm" action="/saveDonor" method="post">
                        <input type="hidden" name="email" value="${donor.email}">

                        <div class="row mt-2">
                            <div class="col-md-6">
                                <label class="labels">Name</label>
                                <input type="text" name="name" class="form-control" placeholder="Name" value="${donor.name}">
                            </div>
                        </div>
                        <div class="row mt-3">
                            <div class="col-md-12">
                                <label class="labels">Age</label>
                                <input type="text" name="age" class="form-control" placeholder="Age" value="${donor.age}">
                            </div>
                            <div class="col-md-12">
                                <label class="labels">Weight</label>
                                <input type="text" name="weight" class="form-control" placeholder="Weight" value="${donor.weight}">
                            </div>
                            <div class="col-md-12">
                                <label class="labels">DOB</label>
                                <input type="text" name="dob" class="form-control" placeholder="DOB" value="${donor.dob}">
                            </div>
                            <div class="col-md-12">
                                <label class="labels">Phone number</label>
                                <input type="text" name="phoneno" class="form-control" placeholder="Phone number" value="${donor.phoneno}">
                            </div>
                            <div class="col-md-12">
                                <label class="labels">Last Donation date</label>
                                <input type="text" name="lastDonation" class="form-control" placeholder="Last Donation date" value="${donor.lastDonation}">
                            </div>
                            <div class="col-md-12">
                                <label for="health-issue">Do you have any health issues?</label><br>
                                <input type="radio" id="health-issue-yes" name="health_isssues" value="yes" ${donor.health_isssues == 'yes' ? 'checked' : ''}>
                                <label for="health-issue-yes">Yes</label><br>
                                <input type="radio" id="health-issue-no" name="health_isssues" value="no" ${donor.health_isssues == 'no' ? 'checked' : ''}>
                                <label for="health-issue-no">No</label><br><br>
                            </div>
                        </div>
                        <div class="row mt-3">
                            <div class="col-md-6">
                                <label class="labels">Blood Group</label>
                                <select id="blood_group" name="bloodGroup" required>
                                    <option value="">Select</option>
                                    <option value="A+" ${donor.bloodGroup == 'A+' ? 'selected' : ''}>A+</option>
                                    <option value="A-" ${donor.bloodGroup == 'A-' ? 'selected' : ''}>A-</option>
                                    <option value="B+" ${donor.bloodGroup == 'B+' ? 'selected' : ''}>B+</option>
                                    <option value="B-" ${donor.bloodGroup == 'B-' ? 'selected' : ''}>B-</option>
                                    <option value="AB+" ${donor.bloodGroup == 'AB+' ? 'selected' : ''}>AB+</option>
                                    <option value="AB-" ${donor.bloodGroup == 'AB-' ? 'selected' : ''}>AB-</option>
                                    <option value="O+" ${donor.bloodGroup == 'O+' ? 'selected' : ''}>O+</option>
                                    <option value="O-" ${donor.bloodGroup == 'O-' ? 'selected' : ''}>O-</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="labels">Gender</label>
                                <select id="gender" name="gender">
                                    <option value="male" ${donor.gender == 'male' ? 'selected' : ''}>Male</option>
                                    <option value="female" ${donor.gender == 'female' ? 'selected' : ''}>Female</option>
                                    <option value="other" ${donor.gender == 'other' ? 'selected' : ''}>Other</option>
                                </select>
                            </div>
                        </div>
                        <div class="p-3 py-5">
                            <div class="d-flex justify-content-between align-items-center experience">
                                <span>Other Details :</span>
                            </div>
                            <br>
                            <div class="col-md-12">
                                <label class="labels">Address</label>
                                <input type="text" name="address" class="form-control" placeholder="Address" value="${donor.address}">
                            </div>
                            <br>
                            <div class="col-md-12">
                                <label class="labels">Pin code</label>
                                <input type="text" name="pincode" class="form-control" placeholder="Pin code" value="${donor.pincode}">
                            </div>
                            <div class="col-md-12">
                                <label class="labels">State</label>
                                <input type="text" name="state" class="form-control" placeholder="State" value="${donor.state}">
                            </div>
                            <br>
                        </div>
                        <div class="mt-5 text-center">
                            <button id="submitButton" class="btn btn-primary profile-button" type="submit">Save</button>
                            <div id="loader"></div> <!-- Loader -->
                        </div>
                    </form>
                    
        </div>
    </div>
</div>
</div>
</div>
<script>
    $(document).ready(function(){
        $('#submitButton').click(function(){
            $('#loader').show();
        });
    });
</script>
</body>
</html>
                    