<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page import="java.util.*,dao.ScoreDAO" %>

<html>
<head>
<title>Leaderboard</title>
<meta charset="UTF-8">

<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="card">
<h2>🏆 Leaderboard</h2>

<table border="1" width="100%" style="text-align:center">
<tr>
<th>Rank</th>
<th>Name</th>
<th>Score</th>
<th>Accuracy</th>
<th>Level</th>
</tr>

<%
List<Map<String,Object>> list = ScoreDAO.getLeaderboard();
int rank = 1;

for(Map<String,Object> m : list){
%>

<tr>
<td><%=rank++%></td>
<td><%=m.get("name")%></td>
<td><%=m.get("score")%></td>
<td><%=m.get("accuracy")%></td>
<td><%=m.get("level")%></td>
</tr>

<% } %>

</table>

<br>
<a href="dashboard.jsp"><button>Back</button></a>

</div>

</body>
</html>
