<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
HttpSession session3 = request.getSession(false);
student s = (student) session3.getAttribute("student");
paymentDAO pdao = new paymentDAOImp();
ArrayList<Payment> payments = pdao.getPaymentByStudentId(s.getId());
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment History</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #283e51, #485563);
    margin: 0;
    padding: 0;
    color: white;
}

/* Wrapper for content */
.container {
    max-width: 1000px;
    margin: 100px auto;
    background: rgba(255, 255, 255, 0.08);
    backdrop-filter: blur(8px);
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.3);
}

/* Title */
h2 {
    text-align: center;
    color: #ffd700;
    margin-bottom: 25px;
}

/* Table styling */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
    overflow-x: auto;
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
}

th {
    background-color: rgba(255, 215, 0, 0.2);
    color: #ffd700;
    text-transform: uppercase;
}

tr:hover {
    background-color: rgba(255, 255, 255, 0.1);
}

/* Buttons */
.btn {
    display: inline-block;
    background-color: #ffd700;
    color: #333;
    border: none;
    border-radius: 8px;
    padding: 10px 20px;
    font-weight: bold;
    text-decoration: none;
    margin-top: 20px;
    transition: 0.3s;
}

.btn:hover {
    background-color: #ffcc00;
}

/* Ensure no overlap */
.container {
    overflow-y: auto;
}
</style>
</head>

<body>
<div class="container">
    <h2><i class="fa-solid fa-credit-card"></i> Payment History</h2>

    <table>
        <tr>
            <th>Payment ID</th>
            <th>Course ID</th>
            <th>Transaction ID</th>
            <th>Status</th>
            <th>Payment Type</th>
            <th>Date</th>
        </tr>

        <% for(Payment p : payments) { %>
        <tr>
            <td><%= p.getPaymentId() %></td>
            <td><%= p.getCourseId() %></td>
            <td><%= p.getTransactionId() %></td>
            <td><%= p.getStatus() %></td>
            <td><%= p.getMethod() %></td>
            <td><%= p.getDate() %></td>
        </tr>
        <% } %>
    </table>

    <div style="text-align:center;">
        <a href="DashBoard.jsp" class="btn">Back to Dashboard</a>
    </div>
</div>
</body>
</html>
