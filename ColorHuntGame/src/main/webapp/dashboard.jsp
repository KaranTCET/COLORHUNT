<%@ page import="model.User" %>
<%
User u=(User)session.getAttribute("user");
%>

<html>
<head>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="card">
<h2>Welcome <%=u.getName()%></h2>
<a href="GameServlet"><button>Play Game</button></a>
<a href="leaderboard.jsp"><button>Leaderboard</button></a>
<a href="LogoutServlet"><button>Logout</button></a>
</div>

</body>
</html>
