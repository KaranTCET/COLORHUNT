<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*,dao.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<title>Admin Dashboard</title>
<meta charset="UTF-8">

<link rel="stylesheet" href="css/style.css">
<style>

body{
    background: linear-gradient(120deg,#667eea,#764ba2);
    font-family: Segoe UI;
}

.admin-card{
    width: 85%;
    max-width: 900px;
    margin: 50px auto;
    background: #0f172a;
    border-radius: 18px;
    padding: 25px;
    box-shadow: 0 0 25px rgba(0,255,255,0.4);
    color: white;
}

.admin-header{
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}

.admin-header h2{
    font-size: 26px;
    letter-spacing: 1px;
}

.admin-header button{
    background: linear-gradient(135deg,#22c55e,#06b6d4);
    color: black;
    padding: 10px 20px;
    border: none;
    border-radius: 10px;
    font-weight: bold;
    cursor: pointer;
}

.admin-header button:hover{
    transform: scale(1.05);
}

table{
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
    border-radius: 12px;
    overflow: hidden;
}

th{
    background: #1e293b;
    padding: 14px;
    text-transform: uppercase;
    letter-spacing: 1px;
}

td{
    padding: 12px;
    text-align: center;
    background: #020617;
}

tr:nth-child(even) td{
    background: #020617cc;
}

tr:hover td{
    background: rgba(56,189,248,0.15);
    transition: 0.3s;
}

</style>
</head>

<body>

<div class="admin-card">

<div class="admin-header">
    <h2>👨‍💻 Admin Dashboard</h2>
    <a href="LogoutServlet"><button>Logout</button></a>
</div>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
</tr>

<%
Connection con = DBConnection.getConnection();
ResultSet rs = con.createStatement().executeQuery("SELECT * FROM users");

while(rs.next()){
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("email")%></td>
</tr>

<% } %>

</table>

</div>

</body>
</html>
