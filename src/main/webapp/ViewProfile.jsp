<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="in.pentagonspace.studentapp.dto.student" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession session1 = request.getSession(false);
    student stu = (student) session1.getAttribute("student");
    if (stu == null) {
        response.sendRedirect("LogIn.jsp");
        return;
    }

    String success = (String)request.getAttribute("success"); 
    String failure = (String)request.getAttribute("failure");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Profile</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #4b79a1, #283e51);
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
    color: white;
}

.profile-card {
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(12px);
    border-radius: 15px;
    padding: 40px 50px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.3);
    text-align: center;
    width: 400px;
    border: 1px solid rgba(255,255,255,0.2);
}

.profile-card i {
    font-size: 60px;
    color: #ffd700;
    margin-bottom: 10px;
}

h1 {
    font-size: 28px;
    color: #ffd700;
    margin-bottom: 20px;
}

p {
    font-size: 18px;
    margin: 10px 0;
    color: #f5f5f5;
}

.button-group {
    margin-top: 30px;
    display: flex;
    justify-content: center;
    gap: 15px;
}

.btn {
    padding: 10px 22px;
    background-color: #ffd700;
    color: #333;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-weight: bold;
    text-decoration: none;
    transition: 0.3s;
}

.btn:hover {
    background-color: #ffcc00;
}

/* Success / Failure Messages */
.message {
    text-align: center;
    margin-bottom: 20px;
    font-size: 18px;
    font-weight: bold;
}

.success {
    color: #00ff88;
}

.failure {
    color: #ff4c4c;
}
</style>
</head>

<body>
    <div class="profile-card">
        <% if (success != null) { %>
            <div class="message success"><%= success %></div>
        <% } else if (failure != null) { %>
            <div class="message failure"><%= failure %></div>
        <% } %>

        <i class="fa-solid fa-user-graduate"></i>
        <h1>Your Profile</h1>
        <p><strong>Name:</strong> <%= stu.getName() %></p>
        <p><strong>Phone:</strong> <%= stu.getPhone() %></p>
        <p><strong>Email:</strong> <%= stu.getMail() %></p>

        <div class="button-group">
            <a href="UpdateProfile.jsp" class="btn">Update Profile</a>
            <a href="DashBoard.jsp" class="btn">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
