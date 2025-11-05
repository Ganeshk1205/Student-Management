<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="in.pentagonspace.studentapp.dao.coursesDAO" %>
<%@ page import="in.pentagonspace.studentapp.dao.courseDAOImp" %>
<%@ page import="in.pentagonspace.studentapp.dto.Courses" %>
<%@ page import="java.util.*" %>
<%
String success = (String)request.getAttribute("success");
String failure = (String)request.getAttribute("failure");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Enroll in Course</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    margin: 0;
    padding: 0;
    display: flex;
    flex-direction: column;
    align-items: center;
    color: white;
    min-height: 100vh;
}

.container {
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);
    border-radius: 15px;
    padding: 30px;
    margin-top: 50px;
    width: 85%;
    max-width: 1000px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.3);
    display: flex;
    flex-direction: column;
    align-items: center;
}

h1 {
    text-align: center;
    color: #ffd700;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(255,255,255,0.15);
    border-radius: 10px;
    overflow: hidden;
}
th, td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.2);
}
th {
    background: rgba(0,0,0,0.2);
    color: #ffd700;
    text-transform: uppercase;
}
tr:hover {
    background: rgba(255,255,255,0.2);
    transition: 0.3s ease;
}

form {
    margin-top: 30px;
    display: flex;
    flex-direction: column;
    align-items: center;
    width: 100%;
}

label {
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 8px;
}

input[type="number"], select {
    width: 300px;
    padding: 10px;
    border: none;
    border-radius: 8px;
    margin-bottom: 15px;
    text-align: center;
    font-size: 16px;
    outline: none;
}
input[type="number"]:focus, select:focus {
    box-shadow: 0 0 5px #ffd700;
}
select {
    background: #fff;
    color: #333;
}

input[type="submit"], .btn-dashboard {
    background: #ffd700;
    color: #333;
    font-weight: bold;
    border: none;
    border-radius: 8px;
    padding: 10px 25px;
    cursor: pointer;
    font-size: 16px;
    transition: 0.3s;
    margin-top: 10px;
    text-decoration: none;
    text-align: center;
}
input[type="submit"]:hover, .btn-dashboard:hover {
    background: #ffcc00;
}

.alert {
    width: 100%;
    padding: 15px;
    margin: 15px 0;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

.alert-success {
    background: #d4edda;
    color: #155724;
}

.alert-failure {
    background: #f8d7da;
    color: #721c24;
}

/* Icon */
h1 i {
    margin-right: 10px;
}
</style>
</head>

<body>
<div class="container">
    <h1><i class="fa-solid fa-user-graduate"></i> Available Courses</h1>

    <% if(success != null) { %>
        <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> <%= success %></div>
    <% } %>
    <% if(failure != null) { %>
        <div class="alert alert-failure"><i class="fa-solid fa-triangle-exclamation"></i> <%= failure %></div>
    <% } %>

    <%
        coursesDAO cdao = new courseDAOImp();
        ArrayList<Courses> courses = cdao.getCourse();
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Description</th>
            <th>Duration (Months)</th>
            <th>Fees (₹)</th>
        </tr>
        <% for(Courses c : courses) { %>
        <tr>
            <td><%= c.getCourseId() %></td>
            <td><%= c.getCourseName() %></td>
            <td><%= c.getCourseInfo() %></td>
            <td><%= c.getMonth() %></td>
            <td><%= c.getFees() %></td>
        </tr>
        <% } %>
    </table>

    <form action="EnrollCourse" method="POST">
        <label for="id">Enter Course ID to Enroll:</label>
        <input type="number" name="id" id="id" required>

        <label for="method">Select Payment Method:</label>
        <select name="method" id="method" required>
            <option value="">-- Select Payment Method --</option>
            <option value="CASH">Cash</option>
            <option value="UPI">UPI</option>
            <option value="CREDIT_CARD">Credit Card</option>
            <option value="DEBIT_CARD">Debit Card</option>
        </select>

        <input type="submit" value="EnrollCourse">
    </form>

    <a href="DashBoard.jsp" class="btn-dashboard"><i class="fa-solid fa-arrow-left"></i> Back to Dashboard</a>
</div>
</body>
</html>
