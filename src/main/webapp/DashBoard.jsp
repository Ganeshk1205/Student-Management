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
    String success = (String)request.getAttribute("success");
    student s = (student) session.getAttribute("student");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Dashboard</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', Roboto, sans-serif;
    display: flex;
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    color: #333;
    overflow: hidden;
}
nav {
    width: 260px;
    height: 100vh;
    background: brown;
    backdrop-filter: blur(15px);
    border-right: 1px solid rgba(255, 255, 255, 0.2);
    color: #fff;
    display: flex;
    flex-direction: column;
    padding: 25px 15px;
    box-shadow: 3px 0 15px rgba(0,0,0,0.2);
    transition: 0.3s ease;
}
nav:hover {
    background:brown;
}

.profile {
    text-align: center;
    margin-bottom: 40px;
}
.profile i {
    font-size: 70px;
    color: #ffd700;
    margin-bottom: 10px;
}
.profile h2 {
    font-size: 20px;
    margin-bottom: 5px;
    color: #fff;
}
.profile p {
    color: #e0e0e0;
    font-size: 14px;
}

ul.menu {
    list-style: none;
    padding: 0;
    margin: 0;
}
ul.menu li {
    font-size: 16px;
    margin: 15px 0;
    display: flex;
    align-items: center;
    padding: 10px 15px;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.3s ease;
    color: #fff;
}
ul.menu li i {
    margin-right: 12px;
    font-size: 18px;
    transition: 0.3s;
}
ul.menu li:hover {
    background: rgba(255,255,255,0.25);
    transform: translateX(5px);
    color: #ffd700;
}
ul.menu li:hover i {
    color: #ffd700;
}
a {
    text-decoration: none;
    color: inherit;
}

.main-content {
    flex-grow: 1;
    padding: 30px 40px;
    overflow-y: auto;
    background: orange;
}

.content-card {
    background: black;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    animation: fadeIn 0.6s ease-in-out;
}

.content-header {
    
    top: 0;
    background: #fff;
    padding: 20px;
    border-radius: 15px 15px 0 0;
    border-bottom: 2px solid #eee;
    z-index: 10;
}
.content-header h2 {
    margin: 0;
    font-size: 26px;
    color: #4a4a4a;
    text-transform: uppercase;
}
.success-message {
    color: #1abc9c;
    font-weight: bold;
    margin-top: 10px;
    font-size: 15px;
}

.content-body {
    margin-top: 20px;
    overflow-y: auto;
}
.content-body h1 {
    font-size: 22px;
    color: orange;
    margin-bottom: 20px;
}
.course-card {
    background: linear-gradient(135deg, #ffffff, #f3f6ff);
    border: 1px solid #e1e5ee;
    border-radius: 12px;
    padding: 20px;
    margin-bottom: 15px;
    transition: 0.3s ease;
}
.course-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}
.course-card h3 {
    margin: 0;
    color: #444;
}
.course-card h5 {
    color: #777;
    margin: 5px 0;
}
.course-card p {
    color: #555;
    margin-top: 10px;
}


@keyframes fadeIn {
    from {opacity: 0; transform: translateY(20px);}
    to {opacity: 1; transform: translateY(0);}
}

@media (max-width: 900px) {
    nav {
        width: 200px;
    }
    .content-card {
        padding: 20px;
    }
}
@media (max-width: 700px) {
    body {
        flex-direction: column;
    }
    nav {
        width: 100%;
        height: auto;
        flex-direction: row;
        justify-content: space-around;
        padding: 10px;
    }
    .profile {
        display: none;
    }
    ul.menu {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
    }
    ul.menu li {
        margin: 10px;
    }
}
</style>
</head>
<body>
   
    <nav>
        <div class="profile">
            <i class="fa-solid fa-graduation-cap"></i>
            <h2><%= s.getName() %></h2>
            <p><%= s.getMail() %></p>
        </div>
        <ul class="menu">
            <a href="EnrollCourse.jsp"><li><i class="fa-solid fa-plus"></i> Enroll Course</li></a>
            <a href="ViewProfile.jsp"><li><i class="fa-solid fa-user"></i> View Account</li></a>
           <a href="UpdateProfile.jsp"><li><i class="fa-solid fa-pen-to-square"></i> Update Account</li></a> 
            <a href="ViewPayments.jsp"><li><i class="fa-solid fa-credit-card"></i> View Payments</li></a>
            <a href="LogOut"><li><i class="fa-solid fa-right-from-bracket"></i> LogOut</li></a>
        </ul>
    </nav>

 
    <div class="main-content">
        <div class="content-card">
            <div class="content-header">
                <h2>Welcome <%= s.getName() %></h2>
                <% if(success != null) { %>
                    <p class="success-message"><%= success %></p>
                <% } %>
            </div>

            <div class="content-body">
                <h1>Purchase History</h1>
                <%
                    studentDAO sdao = new studentDAOImp();
                    coursesDAO cdao = new courseDAOImp();
                    paymentDAO pdao = new paymentDAOImp();
                    ArrayList<Payment> payments = pdao.getPaymentByStudentId(s.getId());

                    if (payments == null || payments.isEmpty()) {
                %>
                    <h2>No Courses Enrolled — Add Courses to See Them Here</h2>
                <%
                    } else {
                        for (Payment p : payments) {
                            Courses c = cdao.getCourse(p.getCourseId());
                %>
                    <div class="course-card">
                        <h3>Course: <%= c.getCourseName() %></h3>
                        <h5>Status: <%= p.getStatus() %></h5>
                        <p>
                            <% if (p.getStatus().equalsIgnoreCase("PENDING")) { %>
                                Awaiting admin approval. You’ll be enrolled once approved.
                            <% } else { %>
                                You are successfully enrolled in this course!
                            <% } %>
                        </p>
                    </div>
                <%
                        }
                    }
                %>
            </div>
        </div>
    </div>
</body>
</html>
