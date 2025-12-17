<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="icon" href="images/logo3.jpg">
    <title>Saviour Zone - The Life Saver</title>
   
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
body{
    font-family: 'Montserrat', sans-serif;
    margin: 0;
    background-color: #000;
    color: #fff;
    overflow: hidden;
}

.main{
    display: flex;
    height: 100vh;
    padding: 0.5rem;
}

.sidebar{
    background-color: #000;
    width: 340px;
    border-radius: 1rem;  
    margin-right: 0.5rem;
}
.main-content{
    background-color: #222021;
    flex: 1;
    border-radius: 1rem;
    overflow: auto;
    padding: 0 1.5rem 0 1.5rem;
}
.footer-line{
    background-color: black;
    position: fixed;
    bottom: 0;
    width: 100%;
    height: 100px;
}
.footer-line p{
    text-align: center;
}
a{
    text-decoration: none;
    color: #fff;
}

.nav{
    background-color: #222021;
    border-radius: 1rem;
    display: flex;
    flex-direction: column;
    justify-content: center;
    height: 100px;
    padding: 0.5rem 0.75rem;

}

.nav-option{
    line-height: 2.5rem;
    opacity: 0.7;
    padding: 0.5rem 0.75rem;
}
.nav-option:hover{
    opacity: 1;
}
.nav-option i{
    font-size: 1.25rem;
}
.nav-option a{
    font-size: 1rem;
    margin-left: 1rem;
}
.library{
    background-color: #222021;
    border-radius: 1rem;
    height: 100%;
    margin-top: 0.5rem;
    padding:0.5rem 0.75rem ;
}

.sidename{
    display: flex;
    flex-direction: column;
    margin-left: 1rem;
   
}
.sidename i{
    margin-right: 1.5rem;
}
.sidename a i{
    margin-top: 2rem;
}
 .sidename a{
    opacity: 0.75;
} 
.sidename a:hover{
    opacity:1 ;
}
.badge{
    background-color: #fff;
    border: none;
    border-radius: 100px;
    padding: 0.25rem 1rem;
    font-weight: 700;
    margin-top: 0.5rem;
    height: 2rem;
    width: fit-content;
}
.dark-badge{
    background-color: #000;
    color: #fff;
}
.sticky-nav{
    position: sticky;
    top: 0;
    background-color: #222021;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1rem 0 1rem 0;
    z-index: 10;
}

.sticky-nav-icons{
    margin-left: 0.75rem;
}

.sticky-nav-options{
    display: flex;
    justify-content: center;
    align-items: center;
    
}
.nav-item{
    margin-right: 1rem;
}
@media (max-width:1000px) {
    .hide{
        display: none;
    }
}
.card{
    background-color: #000;
    width: 150px;
    border-radius: 0.5rem;
    padding: 1rem;
    margin-left: 1.5rem;
    margin-top: 1rem;
    margin-right: 9rem;
}
.card-container{
    display: flex;
    flex-wrap: wrap;
}
.card-img{
    width: 100%;
    border-radius: 0.5rem;
}
.card-title{
    font-weight: 600;
    text-align: center;
}
.card-info{
    font-size: 0.75rem;
    opacity: 0.8;
}

.footer{
    height: 300px;
    display: flex;
    align-items: center;
    justify-content: center;
 }

    </style>
</head>
<body>

    <div class="main">
        <div class="sidebar">
            <div class="nav">
                <div class="nav-option" style="opacity: 1;">
                    <i class="fa-solid fa-house"></i>
                    <a href="#">Home</a>
                </div>
                <div class="nav-option">
                    <i class="fa-solid fa-video"></i>
                    <a href="/video">Video</a>
                </div>
            </div>
            <div class="library">
                <div class="sidename">   
                <a href="/getaboutthalassemia"> <i class="fa-solid fa-person-circle-plus"></i>About Thalassemia</a>
                <a href="/getEligibility"><i class="fa-solid fa-thumbs-up"></i>Eligibility</a>
                <a href="/getaboutus"> <i class="fa-solid fa-person"></i>About us</a>
               
                <a href="/gethelp"><i class="fa-solid fa-hand-holding-hand"></i>Help</a>
                </div>
            </div>
        </div>
        <div class="main-content">
            <div class="sticky-nav">
                <div class="sticky-nav-icons">
                    <img src="images/logo3.jpg" height="75px" style="border-radius: 65%;">
                </div>
               <div class="sticky-nav-options">
                <a href="register">
                <button class="badge nav-item hide">Sign up</button>
                </a>
                <a href="get">
                <button class="badge nav-item dark-badge"><i class="fa-solid fa-arrow-right-to-bracket" style="margin-right: 5px;"></i>Log in</button>
                </a>
                <a href="#">
                <i class="fa-regular fa-user nav-item"></i>
                </a>
               </div>
                
            </div>
           
        <h2 style="margin-left: 1rem;">ब्लड डोनेशन की ओर बढो,
            थेलेसीमीया को पीछे छोड़ो।</h2>
        <a href="/getrewards">   
        <div class="card-container">
                 <div class="card">
                     <img src="images/reward.jpg" class="card-img">
                     <p class="card-title">Rewards</p>
                     <p class="card-info">You deserve recognition...</p>
                </div>
        </div>
        </a>
        

           <h3 style="margin-left: 2rem; margin-top: 2rem;">Who Are You ?</h3>
            <div class="card-container">
                <a href="/register">
                 <div class="card">
                     <img src="images/Donor.jpg" class="card-img">
                     <p class="card-title">Donor</p>
                     <p class="card-info">Your Selflessness is changing Lives....</p>
                </div>
                </a>
            
                <a href="/recipient_reg">
                <div class="card">
    <img src="images/dropblood.jpg" class="card-img">
    <p class="card-title">Recipient</p>
    <p class="card-info">Remember, Every small step counts....</p>
</div>

               </a>

               <a href="/getHosp">
               <div class="card">
                <img src="images/hospital.jpg" class="card-img">
                <p class="card-title">Hospital</p>
                <p class="card-info">You're Amazing Healers...</p>
               </div>
               </a>

               
           
            </div>  
            
          
         <div class="footer"></div>
         
        </div>

        
        <div class="footer-line">
             <h4 style="color: rgb(218, 69, 69);">Saviour Zone</h4>
             <p>&copy; 2024 Blood Donation Organization. All rights reserved. | 
                <a href="privacy-policy.html">Privacy Policy</a> | 
                <a href="terms-of-service.html">Terms of Service</a>
              </p>
        </div>
    </div>

</body>
</html>