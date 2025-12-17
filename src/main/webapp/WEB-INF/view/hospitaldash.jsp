<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Hospital Dashboard</title>
<!-- Link to Chart.js library -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
    body {
        font-family: 'Montserrat', sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f0f0f0;
    }
    .container {
        max-width: 1200px;
        margin: 20px auto;
        display: flex;
        background-color: #fff;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }
    .sidebar {
        width: 250px;
        padding: 20px;
        background-color: #333;
        color: #fff;
    }
    .sidebar ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }
    .sidebar li {
        margin-bottom: 10px;
    }
    .sidebar a {
        text-decoration: none;
        color: #fff;
        display: block;
        padding: 10px;
        border-radius: 5px;
    }
    .sidebar a:hover {
        background-color: #555;
    }
    .main-content {
        flex: 1;
        padding: 20px;
    }
    .dashboard-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
    }
    .dashboard-header h1 {
        margin: 0;
        color: red;
    }
    canvas {
        max-width: 100%;
        height: auto;
    }
</style>
</head>
<body>

<div class="container">
    <div class="sidebar">
        <ul class="dashboard-menu">
            <li><a href="/hospital_profile">Profile</a></li>
            <li><a href="#">Donor List</a></li>
            <li><a href="#">Recipient List</a></li>
            <li><a href="#">Compatibility</a></li>
            <li><a href="#">Logout</a></li>
        </ul>
    </div>
    <div class="main-content">
        <div class="dashboard-header">
            <h1>Hospital Dashboard</h1>
        </div>
        <!-- Graph for Donors -->
        <div>
            <h2>Donor Graph</h2>
            <canvas id="donorChart"></canvas>
        </div>
        <!-- Graph for Recipients -->
        <div>
            <h2>Recipient Graph</h2>
            <canvas id="recipientChart"></canvas>
        </div>
    </div>
</div>

<script>
    // Sample data for Donor and Recipient
    var donorData = {
        labels: ['January', 'February', 'March', 'April', 'May' , 'June' ,'july'],
        datasets: [{
            label: 'Number of Donors',
            data: [50, 70, 60, 80, 90 ,50 ,60],
            backgroundColor: 'rgba(139, 0, 0, 0.7)', // Dark red color
            borderColor: 'rgba(139, 0, 0, 1)', // Dark red border color
            borderWidth: 1
        }]
    };

    var recipientData = {
        labels: ['January', 'February', 'March', 'April', 'May'],
        datasets: [{
            label: 'Number of Recipients',
            data: [30, 40, 50, 60, 70],
            backgroundColor: 'rgba(10, 10, 10, 0.7)', // Dark black color
            borderColor: 'rgba(10, 10, 10, 1)', // Dark black border color
            borderWidth: 1
        }]
    };

    // Render Donor Chart
    var donorCtx = document.getElementById('donorChart').getContext('2d');
    var donorChart = new Chart(donorCtx, {
        type: 'bar',
        data: donorData,
        options: {
            scales: {
                y: {
                    beginAtZero: true
                }
            }
        }
    });

    // Render Recipient Chart
    var recipientCtx = document.getElementById('recipientChart').getContext('2d');
    var recipientChart = new Chart(recipientCtx, {
        type: 'bar',
        data: recipientData,
        options: {
            scales: {
                y: {
                    beginAtZero: true
                }
            }
        }
    });
</script>

</body>
</html>
