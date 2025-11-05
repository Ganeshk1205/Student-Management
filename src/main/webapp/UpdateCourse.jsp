<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="in.pentagonspace.studentapp.dao.coursesDAO" %>
<%@ page import="in.pentagonspace.studentapp.dao.courseDAOImp" %>
<%@ page import="in.pentagonspace.studentapp.dto.Courses" %>
<%@ page import="java.util.*"%>

<%
String success = (String)request.getAttribute("success");
String failure = (String)request.getAttribute("failure");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Course</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #74b9ff, #0984e3);
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}

.container {
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(10px);
    border-radius: 15px;
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.3);
    padding: 40px 50px;
    width: 400px;
    text-align: center;
    color: white;
}

h2 {
    margin-bottom: 20px;
    color: #ffeaa7;
    font-size: 26px;
    text-transform: uppercase;
    letter-spacing: 1px;
}

form {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 12px;
}

input[type="number"], input[type="text"] {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 25px;
    outline: none;
    font-size: 15px;
    text-align: center;
    background: rgba(255, 255, 255, 0.9);
    color: #2d3436;
}

input[type="submit"] {
    width: 150px;
    padding: 12px;
    background: #00cec9;
    color: white;
    border: none;
    border-radius: 25px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background: #00b894;
}

/* Back button */
.back-btn {
    display: inline-block;
    margin-top: 15px;
    padding: 10px 20px;
    background: #ffeaa7;
    color: #2d3436;
    border-radius: 25px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.back-btn:hover {
    background: #fab1a0;
}

/* Messages */
.message {
    margin-bottom: 15px;
    padding: 10px;
    border-radius: 8px;
    width: 100%;
    text-align: center;
    font-weight: bold;
}

.success {
    background: rgba(85, 239, 196, 0.8);
    color: #2d3436;
}

.failure {
    background: rgba(255, 118, 117, 0.8);
    color: white;
}
</style>
</head>

<body>
<div class="container">
    <h2><i class="fa-solid fa-pen-to-square"></i> Update Course</h2>

    <% if(success != null){ %>
        <div class="message success"><%= success %></div>
    <% } %>
    <% if(failure != null){ %>
        <div class="message failure"><%= failure %></div>
    <% } %>

    <form action="UpdateCourse" method="POST">
        <input type="number" placeholder="Enter Course ID to Update" name="id" required>
        <input type="text" placeholder="Enter New Course Name" name="name" required>
        <input type="text" placeholder="Enter New Course Info" name="info" required>
        <input type="number" placeholder="Enter New Duration (Months)" name="month" required>
        <input type="number" placeholder="Enter New Fees (₹)" name="fee" required>
        <input type="submit" value="Update Course">
    </form>

    <a href="Admin.jsp" class="back-btn">Back to Admin Panel</a>
</div>
</body>
</html>
