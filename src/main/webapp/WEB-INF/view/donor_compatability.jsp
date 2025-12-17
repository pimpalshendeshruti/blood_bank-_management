<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>compatibility</title>
    <link rel="stylesheet" href="/resources/css/compatibility.css">
    <style>
    body{
    background: url(images/small.jpeg);
    background-size: cover;
    color: white;
    font-family: 'Montserrat', sans-serif ;
    border-style: solid;
    border-color: brown;
}
div{
    border-color: firebrick;
    /* border-style: solid; */
    padding-bottom: 2rem;
   
}
h2{
    color:rgb(73, 11, 24);
    /* text-align: center; */
    font-size: 45px;
    margin-left: 43%;
}
.compatibility{
    box-shadow: 2px 10px 2px rgb(167, 66, 66);;
}
.blood{
    display: flex;
    flex-direction:row ;
}
.laya{
    margin-left: 20px;
}
.bhaga{
    
    background: url(bloodd.jpeg);
    width: 108px;
    height: 130px;
    animation: walk 1s steps(1) infinite,
                forward 5s linear infinite;
    
}
@keyframes walk {
    0%{
        background-position: 100px;
    }
    100%{
        background-position: 300px;
    }
}
@keyframes forward {
    0%{
        transform: translateX(30px);
    }
    100%{
        transform: translateX(900px);
    }
}
.power{
    
   margin-left: 58%;
    /* position: fixed; */
}
h4{
    color:crimson;
    text-align: center;
    font-size: 25px;
}
p{
    margin-left: 3rem;
    font-size: 20px;
}
select{
    margin-left: 3rem;
}
input{
    margin-left: 3rem;
    font-size: 20px;
    
}
button{
    margin-left: 50%;
    margin-top: 5px;
    padding: 1rem;
    color: rgb(184, 62, 62);
    

}
button:hover{
    box-shadow: 2px 10px 2px rgb(167, 66, 66);
    color: red;
   
}
.ques{
    display: flex;
    flex-direction : row;
    
   
   
}
.ques2{
    display: flex;
    flex-direction : row;
}
.ques3{
    text-align: center;
    margin-left: 20px;
    margin-right: 20px;
}
.B_G{
    background: url(images/fent.jpeg);
    background-size: cover;
    display: flex;
    flex-direction: column;
    border-style: solid;
    justify-content: left;
    margin-left: 19%;
    padding-right: 2rem;
    border-radius: 20%;
    text-align: center;
    background-color: rgb(240, 164, 139);
    color: rgb(23, 23, 23);
}
.Gender{
    background: url(images/fent.jpeg);
    background-size: cover;
    color: rgb(15, 14, 14);
    display: flex;
    flex-direction: column;
    border-style: solid;
    margin-left: 10%;
    padding: 3rem;
    border-radius: 20%;
    background-color: darksalmon;
    
    
}
.Location{
    background: url(images/fent.jpeg);
    background-size: cover;
    color: rgb(26, 24, 24);
    display: flex;
    flex-direction: column;
    border-style: solid;
    margin-left: 20%;
    padding-left:  2.5rem;
    padding-top:  1rem;
    padding-right:  1.8rem;
    border-radius: 20%;
    background-color: darksalmon;
}
.Time{
    background: url(images/fent.jpeg);
    background-size: cover;
    color: rgb(23, 21, 21);
    display: flex;
    flex-direction: column;
    border-style: solid;
    margin-left: 10%;
    padding: 2rem;
    border-radius: 20%;
    background-color: darksalmon;
}
.Ill{
    background: url(images/fent.jpeg);
    background-size: cover;
    color: rgb(11, 11, 11);
    border-style: solid;
    margin: 2rem;
    padding: 2rem;
    border-radius: 20%;
    background-color: darksalmon;

}
    </style>
</head>
<body>
    <div>
    <h2> Compatibility <img src="images/compati.jpeg" height="100px" style="border-radius: 50%; " class="compatibility">
    </h2>
    <div class="blood">
        <img src="images/logo3.jpg" height="100px" style="border-radius: 50%;">
        <div class="laya">
            <img src="images/blooda.jpg" height="200px">
        </div>
        <div class="bhaga">
        <img src="images/bloodd.jpeg">
            
             
        </div>
        <div class="power">
            <img src="images/bloodb.jpg" height="200px" >
        </div>
    </div>
    <h4> Answer the following question correctly for finding your angle!! :) </h4>
    <form action="saveDonorAns" method="post">
<div class="ques">
    
    <div class="B_G">
    <p> Q1. What is your precious Blood Group ?</p>
       
    <select name="bloodGroup" required>
        <option> Select option</option>
        <option>A+</option>
        <option>A-</option>
        <option>B+</option>
        <option>B-</option>
        <option>AB+</option>
        <option>AB-</option>
        <option>O+</option>
        <option>O-</option>
        <option>Bombay</option>
    </select>
    </div>

    <div class="Gender">
    <p> Q2. What is your Gender?</p>
        <input type="radio" id="Female" name="Gender" value="Female" required>
        <label>Female</label>
        <input type="radio" id="Male" name="Gender" value="Male" required>
        <label>Male</label>
        <input type="radio" id="Others" name="Gender" value="Others" required>
        <label>Others</label>
    </div>
</div>
<div class="ques2">
    <div class="Location">
    <p> Q3. What is your nearest location ?</p>
    <input type="radio" id="Automotive" name="location" value="Automotive">
    <label>Automotive</label>
    <input type="radio" id="Burdi" name="location" value="Burdi">
    <label>Burdi</label>
    <input type="radio" id="Khapri" name="Location" value="Khapri">
    <label>Khapri</label>
    <input type="radio" id="Lokmanya" name="Location" value="Lokmanya">
    <label>Lokmanya</label>
    <input type="radio" id="Prajapati" name="Location" value="Prajapati">
    <label>Prajapati</label>
    </div>

    <div class="Time">
    <p>Q4. Donating blood for first time?</p>
    <input type="radio" id="Yes" name="firstTimeDonor" value="Yes">
    <label>Yes</label>
    <input type="radio" id="No" name="firstTimeDonor" value="No">
    <label>No</label>
    </div>
</div>

    

<div class="ques3">
    <div class="Ill">
    <p>Q5. when did you last fall ill ?</p>
    <select name="lastIllness" required>
        <option> Select option</option>
        <option>last month</option>
        <option> 2 months ago</option>
        <option>6 months ago</option>
        <option>last year</option>
    </select>
    </div>
</div>
    <br>
    
    <button type="submit">Submit</button>
</div>
</form>
</body>
</html>