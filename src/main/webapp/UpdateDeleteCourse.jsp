<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="in.pentagonspace.studentapp.dto.student" %>
<%@ page import="in.pentagonspace.studentapp.dao.studentDAO" %>
<%@ page import="in.pentagonspace.studentapp.dao.studentDAOImp" %>
<%@ page import="in.pentagonspace.studentapp.dao.coursesDAO" %>
<%@ page import="in.pentagonspace.studentapp.dao.courseDAOImp" %>
<%@ page import="in.pentagonspace.studentapp.dto.Courses" %>
<%@ page import="in.pentagonspace.studentapp.dto.Payment" %>
<%@ page import="in.pentagonspace.studentapp.dao.paymentDAO" %>
<%@ page import="in.pentagonspace.studentapp.dao.paymentDAOImp" %>
<%@ page import="java.util.*" %>

<%
coursesDAO cdao = new courseDAOImp();
ArrayList<Courses> courses = cdao.getCourse();
String success = (String) request.getAttribute("success");
String failure = (String) request.getAttribute("failure");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Courses</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #74b9ff, #0984e3);
    margin: 0;
    padding: 0;
}

.container {
    margin: 60px auto;
    width: 90%;
    max-width: 1000px;
    background: white;
    border-radius: 12px;
    padding: 30px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    color: #0984e3;
    margin-bottom: 20px;
}

.message {
    text-align: center;
    padding: 10px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-weight: bold;
}

.success {
    background: #55efc4;
    color: #2d3436;
}

.failure {
    background: #ff7675;
    color: white;
}

table {
    width: 100%;
    border-collapse: collapse;
    text-align: center;
}

th, td {
    border: 1px solid #dfe6e9;
    padding: 12px;
    font-size: 15px;
}

th {
    background: #0984e3;
    color: white;
    text-transform: uppercase;
}

tr:nth-child(even) {
    background: #f5f6fa;
}

tr:hover {
    background: #dfe6e9;
}

button, .update-btn, .back-btn {
    border: none;
    border-radius: 20px;
    padding: 8px 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

/* Delete button */
button {
    background: #ff7675;
    color: white;
}

button:hover {
    background: #d63031;
}

/* Update button */
.update-btn {
    background: #00cec9;
    color: white;
    text-decoration: none;
    display: inline-block;
}

.update-btn:hover {
    background: #00b894;
}

/* Back to Admin Panel button */
.back-btn {
    display: inline-block;
    margin-top: 20px;
    background: #ffeaa7;
    color: #2d3436;
    text-decoration: none;
    padding: 10px 20px;
    border-radius: 25px;
    transition: 0.3s;
}

.back-btn:hover {
    background: #fab1a0;
}
</style>
</head>

<body>
<div class="container">
    <h2><i class="fa-solid fa-book"></i> Manage Courses</h2>

    <% if(success != null){ %>
        <div class="message success"><%= success %></div>
    <% } %>
    <% if(failure != null){ %>
        <div class="message failure"><%= failure %></div>
    <% } %>

    <table>
        <tr>
            <th>Course Id</th>
            <th>Course Name</th>
            <th>Course Info</th>
            <th>Duration (Months)</th>
            <th>Fee (₹)</th>
            <th>Delete</th>
            <th>Update</th>
        </tr>
        <% for(Courses c : courses) { %>
        <tr>
            <td><%= c.getCourseId() %></td>
            <td><%= c.getCourseName() %></td>
            <td><%= c.getCourseInfo() %></td>
            <td><%= c.getMonth() %></td>
            <td><%= c.getFees() %></td>
            <td>
                <form action="DeleteCourse" method="POST">
                    <input type="hidden" name="id" value="<%= c.getCourseId() %>">
                    <button type="submit"><i class="fa-solid fa-trash"></i> Delete</button>
                </form>
            </td>
            <td>
                <a href="UpdateCourse.jsp" class="update-btn"><i class="fa-solid fa-pen"></i> Update</a>
            </td>
        </tr>
        <% } %>
    </table>

    <div style="text-align:center;">
        <a href="Admin.jsp" class="back-btn"><i class="fa-solid fa-arrow-left"></i> Back to Admin Panel</a>
    </div>
</div>
</body>
</html>
