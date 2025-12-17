<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Profile</title>
    <style>
        html {
  height: 100%;
  min-height: 800px;
  background: url(images/bg1.png);
  background-size: cover;
}

        body {
            font-family: 'Montserrat', sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        .profile-wrapper {
            max-width: 600px;
            margin: 20px auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .profile-img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            overflow: hidden;
            margin: 0 auto 20px;
            border: 5px solid #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
        }
        .profile-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .upload-btn {
            display: block;
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .upload-btn:hover {
            background-color: #0056b3;
        }
        .field {
            margin-bottom: 15px;
        }
        label {
            font-weight: bold;
        }
        input[type="text"],
        input[type="tel"],
        input[type="file"] {
            width: calc(100% - 20px);
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            border: none;
            background-color: #007bff;
            color: #fff;
            cursor: pointer;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="profile-wrapper">
        <h2>Hospital Profile</h2>
        <div class="profile-img">
            <img src="images/logo3.jpg" alt="Profile Photo" id="profile-photo">
        </div>
       
        <form>
            <div class="field">
                <label for="hospital-name">Hospital Name:</label>
                <input type="text" id="hospital-name" name="name" value="${hospital.name}" required>
            </div>
            <div class="field">
                <label for="license-no">License Number:</label>
                <input type="text" id="license-no" name="license_no" value="${hospital.license_no}"required>
            </div>
            <div class="field">
                <label for="street">Street:</label>
                <input type="text" id="street" name="street" value="${hospital.street}" required>
            </div>
            <div class="field">
                <label for="city">City:</label>
                <input type="text" id="city" name="city" value="${hospital.city}" required>
            </div>
            <div class="field">
                <label for="pincode">Pincode:</label>
                <input type="text" id="pincode" name="pincode" value="${hospital.pincode}" required>
            </div>
            <div class="field">
                <label for="state">State:</label>
                <input type="text" id="state" name="state" value="${hospital.state}" required>
            </div>
            <div class="field">
                <label for="country">Country:</label>
                <input type="text" id="country" name="country" value="${hospital.country}" required>
            </div>
            <div class="field">
                <label for="phone">Phone:</label>
                <input type="tel" id="phone" name="helpLineNo" value="${hospital.helpLineNo}"required>
            </div>
            <div class="field">
                <label for="hospital-no">Hospital Number:</label>
                <input type="tel" id="hospital-no" name="hospitalno"  value="${hospital.hospitalno}"required>
            </div>
            <input type="submit" value="Save">
        </form>
    </div>

   
</body>
</html>
