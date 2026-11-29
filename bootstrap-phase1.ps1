# ==========================================================
# UPI Integration Framework
# Phase 1 Bootstrap Generator
# ==========================================================

$root = "C:\Users\aiclo\Desktop\GitProjects\upi-integration-framework"

Write-Host ""
Write-Host "Creating UPI Integration Framework..."
Write-Host ""

# ----------------------------------------------------------
# Folders
# ----------------------------------------------------------

$folders = @(
"$root",

"$root\services",
"$root\services\auth-service",
"$root\services\merchant-service",
"$root\services\payment-service",
"$root\services\qr-service",
"$root\services\sandbox-npci",

"$root\web",
"$root\web\admin-dashboard",

"$root\gateway",

"$root\database",

"$root\scripts",

"$root\docs",

"$root\openapi"
)

foreach($folder in $folders)
{
    New-Item -Path $folder -ItemType Directory -Force | Out-Null
}

# ----------------------------------------------------------
# docker-compose.yml
# ----------------------------------------------------------

@'
version: "3.9"

services:

  postgres:
    image: postgres:16
    container_name: upi-postgres
    environment:
      POSTGRES_DB: upi
      POSTGRES_USER: upi
      POSTGRES_PASSWORD: upi123
    ports:
      - "5432:5432"

  redis:
    image: redis:7
    container_name: upi-redis
    ports:
      - "6379:6379"

  sandbox-npci:
    image: nginx:alpine
    container_name: sandbox-npci
    volumes:
      - ./services/sandbox-npci:/usr/share/nginx/html
    ports:
      - "8090:80"

  admin-dashboard:
    image: nginx:alpine
    container_name: admin-dashboard
    volumes:
      - ./web/admin-dashboard:/usr/share/nginx/html
    ports:
      - "8080:80"

'@ | Set-Content "$root\docker-compose.yml"

# ----------------------------------------------------------
# SQL
# ----------------------------------------------------------

@'
CREATE TABLE merchants(
    id SERIAL PRIMARY KEY,
    merchant_id VARCHAR(100) UNIQUE,
    name VARCHAR(200),
    status VARCHAR(20)
);

CREATE TABLE transactions(
    id SERIAL PRIMARY KEY,
    txn_id VARCHAR(100),
    amount NUMERIC,
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
'@ | Set-Content "$root\database\init.sql"

# ----------------------------------------------------------
# Sandbox NPCI
# ----------------------------------------------------------

@'
<!DOCTYPE html>
<html>
<head>
<title>NPCI Simulator</title>
<style>
body{
font-family:Arial;
padding:40px;
background:#0b1020;
color:white;
}
button{
padding:10px;
margin:10px;
}
</style>
</head>
<body>

<h1>NPCI UPI Simulator</h1>

<button onclick="approve()">Approve</button>
<button onclick="fail()">Fail</button>

<p id="result"></p>

<script>

function approve(){
document.getElementById('result').innerText =
'Transaction Approved';
}

function fail(){
document.getElementById('result').innerText =
'Transaction Failed';
}

</script>

</body>
</html>
'@ | Set-Content "$root\services\sandbox-npci\index.html"

# ----------------------------------------------------------
# Browser Dashboard
# ----------------------------------------------------------

@'
<!DOCTYPE html>
<html>

<head>

<title>UPI Admin Dashboard</title>

<style>

body{
font-family:Segoe UI;
background:#f4f6f9;
padding:20px;
}

.card{
background:white;
padding:20px;
margin:10px;
border-radius:10px;
box-shadow:0 2px 10px rgba(0,0,0,.1);
display:inline-block;
width:250px;
}

.metric{
font-size:34px;
font-weight:bold;
color:#0c63e7;
}

button{
padding:10px 20px;
margin-top:10px;
}

table{
width:100%;
background:white;
margin-top:20px;
}

th,td{
padding:12px;
border-bottom:1px solid #eee;
text-align:left;
}

</style>

</head>

<body>

<h1>UPI Integration Framework Dashboard</h1>

<div class="card">
<div>Total Merchants</div>
<div id="m" class="metric">5</div>
</div>

<div class="card">
<div>Total Transactions</div>
<div id="t" class="metric">150</div>
</div>

<div class="card">
<div>Total Revenue</div>
<div id="r" class="metric">₹50K</div>
</div>

<br>

<button onclick="simulateTxn()">
Generate Transaction
</button>

<table>

<thead>
<tr>
<th>Txn ID</th>
<th>Amount</th>
<th>Status</th>
</tr>
</thead>

<tbody id="txns">
</tbody>

</table>

<script>

let counter = 1000;

function simulateTxn(){

counter++;

let row = document.createElement("tr");

row.innerHTML =
"<td>UPI"+counter+
"</td><td>500</td><td>SUCCESS</td>";

document.getElementById("txns")
.appendChild(row);

let current =
parseInt(
document.getElementById("t")
.innerText);

document.getElementById("t")
.innerText=current+1;

}

</script>

</body>
</html>
'@ | Set-Content "$root\web\admin-dashboard\index.html"

# ----------------------------------------------------------
# Start Script
# ----------------------------------------------------------

@'
@echo off

docker-compose up -d

echo.
echo Dashboard:
echo http://localhost:8080
echo.
echo NPCI Simulator:
echo http://localhost:8090
echo.

pause
'@ | Set-Content "$root\scripts\start.bat"

# ----------------------------------------------------------
# Stop Script
# ----------------------------------------------------------

@'
@echo off
docker-compose down
pause
'@ | Set-Content "$root\scripts\stop.bat"

# ----------------------------------------------------------
# README
# ----------------------------------------------------------

@'
UPI Integration Framework

Phase 1 Demo

Start:

scripts\start.bat

Dashboard:
http://localhost:8080

NPCI Simulator:
http://localhost:8090
'@ | Set-Content "$root\README.md"

Write-Host ""
Write-Host "Project structure generated."
Write-Host ""
Write-Host "Run:"
Write-Host "cd $root"
Write-Host ".\scripts\start.bat"
Write-Host ""
