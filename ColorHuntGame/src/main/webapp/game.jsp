<html>
<head>
<link rel="stylesheet" href="css/style.css">
<script src="js/game.js"></script>
</head>
<body>

<div class="game-card ">
<h2>Color Hunt Game</h2>
<h3>Target: <span id="target"></span></h3>
<h3>Score: <span id="score">0</span></h3>
<h3>Time: <span id="timer">60</span></h3>

<button onclick="setLevel('easy')">Easy</button>
<button onclick="setLevel('medium')">Medium</button>
<button onclick="setLevel('hard')">Hard</button>

<div id="grid" class="grid"></div>
</div>

</body>
</html>
