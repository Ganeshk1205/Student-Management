<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="in.pentagonspace.studentapp.dto.student" %>
<%@ page import="in.pentagonspace.studentapp.dao.studentDAO" %>
<%@ page import="in.pentagonspace.studentapp.dao.studentDAOImp" %>

<%
studentDAO sdao = new studentDAOImp();
ArrayList<student> students = sdao.getStudent();
String success = (String) request.getAttribute("deleted");
String failure = (String) request.getAttribute("NotDeleted");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Users</title>

<style>
body {
    background: linear-gradient(to right, #6a11cb, #2575fc);
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
}

.container {
    max-width: 1200px;
    margin: auto;
    background: #fff;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 10px 20px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    font-size: 32px;
    margin-bottom: 20px;
    color: #6a11cb;
    text-transform:uppercase;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background-color: #6a11cb;
    color: #fff;
    font-weight: bold;
    text-transform: uppercase;
}

tr:nth-child(even) {
    background-color: #f9f9f9;
}

tr:hover {
    background-color: #e0e0e0;
    transition: 0.3s;
}

button.delete-btn {
    padding: 8px 15px;
    background-color: #e74c3c;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: 0.3s;
}

button.delete-btn:hover {
    background-color: #c0392b;
}

a.button {
    display: inline-block;
    margin: 20px auto 0;
    padding: 12px 25px;
    background: #6a11cb;
    color: #fff;
    border-radius: 6px;
    font-size: 16px;
    text-decoration: none;
    text-align: center;
    transition: 0.3s;
}

a.button:hover {
    background: #2575fc;
}

.message {
    text-align: center;
    margin-top: 15px;
    font-weight: bold;
}

.message.success { color: green; }
.message.failure { color: red; }
</style>
</head>

<body>
<div class="container">
    <h2>View and Delete Users</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Mail</th>
            <th>Date</th>
            <th>Action</th>
        </tr>
        <% if(students != null && !students.isEmpty()) {
            for(student s : students) { %> 
        <tr>  
            <td><%= s.getId() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getPhone() %></td>
            <td><%= s.getMail() %></td>
            <td><%= s.getDate() %></td>
            <td>
                <form action="DeleteUser" method="POST" style="display:inline;">
                    <input type="hidden" name="id" value="<%= s.getId() %>">
                    <button type="submit" class="delete-btn">Delete</button>
                </form>
            </td>
        </tr>
        <% }} else { %>
        <tr>
            <td colspan="6" style="color:red;">No users found.</td>
        </tr>
        <% } %>
    </table>

    <% if(success != null) { %>
       <p class="message success"><%= success %></p>
    <% } %>
    <% if(failure != null) { %>
       <p class="message failure"><%= failure %></p>
    <% } %>

    <div style="text-align:center;">
        <a href="Admin.jsp" class="button">Back to Admin Panel</a>
    </div>
</div>
</body>
</html>
