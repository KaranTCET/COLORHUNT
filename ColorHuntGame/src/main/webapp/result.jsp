<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Game Result</title>
<link rel="stylesheet" href="css/style.css">
<style>
    body {
        background: #0f172a;
        color: white;
        font-family: Arial, sans-serif;
        text-align: center;
        padding-top: 60px;
    }

    .card {
        background: #111827;
        width: 400px;
        margin: auto;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 0 20px rgba(0,255,255,0.3);
    }

    h1 {
        color: #38bdf8;
    }

    .score {
        font-size: 28px;
        margin: 15px 0;
    }

    .btn {
        margin-top: 20px;
        padding: 10px 25px;
        font-size: 16px;
        border: none;
        border-radius: 10px;
        background: linear-gradient(45deg,#22c55e,#06b6d4);
        color: black;
        cursor: pointer;
    }
</style>
</head>
<body>

<div class="card">
    <h1>🎮 Game Over</h1>

    <div class="score">Score: <b>${score}</b></div>
    <div class="score">Accuracy: <b>${accuracy}%</b></div>
    <div class="score">Level Reached: <b>${level}</b></div>

    <a href="dashboard.jsp"><button class="btn">🏠 Back To Dashboard</button></a>
    <br><br>
    <a href="GameServlet"><button class="btn">🔁 Play Again</button></a>
</div>

</body>
</html>
