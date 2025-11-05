<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
    String success = (String) request.getAttribute("success");
    String failure = (String) request.getAttribute("failure");
%>

<style>
body {
    background: linear-gradient(135deg, #6a11cb, #2575fc);
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    padding: 0;
}

.container {
    max-width: 500px;
    margin: 100px auto;
    background: #fff;
    padding: 30px 40px;
    border-radius: 20px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
}

h2 {
    text-align: center;
    font-size: 28px;
    color: #6a11cb;
    margin-bottom: 25px;
   
}

.message {
    text-align: center;
    margin-bottom: 20px;
    font-weight: bold;
}

.message p.success {
    color: green;
}

.message p.failure {
    color: red;
}

form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

input[type="text"],
input[type="number"] {
    padding: 12px 15px;
    border: 1px solid #ccc;
    border-radius: 10px;
    font-size: 16px;
    transition: 0.3s;
}

input[type="text"]:focus,
input[type="number"]:focus {
    border-color: #6a11cb;
    outline: none;
    box-shadow: 0 0 8px rgba(106, 17, 203, 0.3);
}

input[type="submit"] {
    padding: 12px;
    background-color: #6a11cb;
    color: white;
    font-size: 16px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background-color: #2575fc;
}
a.button {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 25px;
    background: #6a11cb;
    color: #fff;
    border-radius: 10px;
    font-size: 16px;
    text-decoration: none;
    transition: 0.3s;
}

a.button:hover {
    background: #2575fc;
}
</style>

<div class="container">

    <div class="message">
        <% if (success != null) { %>
            <p class="success"><%= success %></p>
        <% } else if (failure != null) { %>
            <p class="failure"><%= failure %></p>
        <% } %>
    </div>

    <h2>Add New Course</h2>

    <form action="AddCourse" method="post">
        <input type="text" name="name" placeholder="Enter Course Name" required>
        <input type="text" name="info" placeholder="Enter Course Information" required>
        <input type="number" name="duration" placeholder="Course Duration (months)" required>
        <input type="number" name="fee" placeholder="Course Fee" required>
        <input type="submit" value="Add Course">
    </form>
    <div style="text-align:center;">
        <a href="Admin.jsp" class="button">Back to Admin Panel</a>
    </div>
</div>
