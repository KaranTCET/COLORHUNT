<%@ page import="java.sql.*,dao.DBConnection" %>

<h2>Game Analytics</h2>

<table border="1">
<tr><th>User</th><th>Score</th><th>Level</th><th>Accuracy</th></tr>

<%
Connection con=DBConnection.getConnection();
ResultSet rs=con.createStatement().executeQuery(
"SELECT u.name,g.score,g.level,g.accuracy FROM games g JOIN users u ON g.user_id=u.id");

while(rs.next()){
%>
<tr>
<td><%=rs.getString(1)%></td>
<td><%=rs.getInt(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getFloat(4)%>%</td>
</tr>
<% } %>
</table>
