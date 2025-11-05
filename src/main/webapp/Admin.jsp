	<%@ page language="java" contentType="text/html; charset=UTF-8"
	    pageEncoding="UTF-8"%>
	<%@ page import="in.pentagonspace.studentapp.dto.student" %>
	<%@ page import="in.pentagonspace.studentapp.dto.Payment" %>
	<%@page import="in.pentagonspace.studentapp.dao.paymentDAO" %>
	<%@page import="in.pentagonspace.studentapp.dao.paymentDAOImp" %>
	<%@ page import="java.util.*" %>
	<%
	String success = (String) request.getAttribute("success");
	String successs= (String) request.getAttribute("successs");
	String failure = (String) request.getAttribute("failures");
	student s = (student) session.getAttribute("student");
	%>
	
	<!DOCTYPE html>
	<html lang="en">
	<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>ADMIN DASHBOARD</title>
	<!-- Font Awesome -->
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">
	
	<style>

	* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI', sans-serif; }
	body { min-height:100vh; background: linear-gradient(135deg, #6a11cb, #2575fc); display:flex; }
	
	
	nav {
	    width: 250px;
	    height: 100vh;
	    background: #fff;
	    border-radius: 0 20px 20px 0;
	    box-shadow: 0 5px 25px rgba(0,0,0,0.1);
	    display:flex; flex-direction:column; padding-top:20px; position:fixed;
	}
	.profile { text-align:center; margin-bottom:30px; }
	.profile i { font-size:50px; margin-bottom:10px; color:#6a11cb; }
	.profile h2 { font-size:20px; color:#333; margin-bottom:5px; }
	nav ul.menu { list-style:none; padding:0; margin:0; }
	nav ul.menu li {
	    font-size:16px; margin:10px 0; cursor:pointer; display:flex; align-items:center;
	    padding:10px 15px; border-radius:8px; transition:0.3s;
	}
	nav ul.menu li i { margin-right:10px; color:#6a11cb; }
	nav ul.menu li:hover { background: #6a11cb; color: #fff; }
	
	
	.content {
	    margin-left:270px; flex-grow:1; padding:20px; display:flex; flex-direction:column;
	}
	header.horizontal {
	    position:sticky; top:0; background:#fff; padding:15px 20px; border-radius:12px;
	    border-bottom:2px solid #ccc; box-shadow:0 2px 5px rgba(0,0,0,0.1); z-index:10;
	}
	header.horizontal h1 { font-size:22px; color:#333; }
	header.horizontal p { margin-top:5px; color:green; font-weight:bold; }
	
	.dynamic-content {
	    flex-grow:1; overflow-y:auto; margin-top:20px; padding:20px;
	    background:#fff; border-radius:12px; box-shadow:0 5px 15px rgba(0,0,0,0.05);
	}
	.success{
	width:100%;
	padding:10px;
	background:orange;
	font-color:red;
	
	}
	a{
	text-decoration:none;
	color:black;
	}
	

.dynamic-content {
    flex-grow: 1;
    overflow-y: auto;
    margin-top: 20px;
    padding: 25px;
    background: #f9f9f9;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}


.dynamic-content table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

.dynamic-content th, .dynamic-content td {
    padding: 12px 15px;
    text-align: center;

}

.dynamic-content th {
    background-color: #6a11cb;
    color: #fff;
    font-weight: bold;
    text-transform: uppercase;
}

.dynamic-content tr:nth-child(even) {
    background-color: #ffffff;
}

.dynamic-content tr:hover {
    background-color: #e6e6e6;
    transition: 0.3s;
}


.dynamic-content button {
    padding: 8px 15px;
    background-color: #6a11cb;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: 0.3s;
}

.dynamic-content button:hover {
    background-color: #2575fc;
}
	
	</style>
	</head>
	<body>
	
	<nav>
	    <div class="profile">
	        <i class="fa-solid fa-user-tie"></i>
	        <h2><%= s.getName() %></h2>
	        <p style="font-size:12px;color:#555;"><%= s.getMail() %></p>
	    </div>
	    <ul class="menu">
	       <a href="DeleteUser.jsp"><li><i class="fa-solid fa-user-slash"></i> View & Delete Users</li></a> 
	       <a href="AddCourse.jsp"><li><i class="fa-solid fa-plus"></i> Add Course</li></a>
	        <a href="UpdateDeleteCourse.jsp"><li><i class="fa-solid fa-pen-to-square"></i> Update and Delete Course</li></a>
	        <a href="LogOut"><li><i class="fa-solid fa-right-from-bracket"></i> Logout</li></a>
	    </ul>
	</nav>
	
	<div class="content">
	    <header class="horizontal">
	        <h1>Welcome <%=s.getName() %></h1>
	        <% if(success != null) { %>
	            <p class="success"><%= success %></p>
	        <% } %>
	    </header>
	
	    <div class="dynamic-content">
	    <%if(successs!=null){%>
	    <p><%=successs %></p>
	    <%} %>
	        <div>
	        <h1> View Payments</h1>
	         <table>
	        <tr>
	        <th>PaymentId</th>
	        <th>StudentId</th>
	        <th>CourseId</th>
	        <th>Transaction Id</th>
	        <th>Status</th>
	        <th>Date</th>
	        <th>Accept</th>
	        </tr>
	        
	        <%Payment p=new Payment();
	        ArrayList<Payment> payments=new ArrayList<>();
	        paymentDAO pdao=new paymentDAOImp();
	        payments=pdao.getPayment();
	        if(payments!=null){
	        	for(Payment payment:payments){	
	        
	        %>
	        <tr>
	        <td><%=payment.getPaymentId() %></td>
	        <td><%=payment.getStudentId() %></td>
	        <td><%=payment.getCourseId() %></td>
	        <td><%=payment.getTransactionId() %></td>
	        <td><%=payment.getStatus() %></td>
	        <td><%=payment.getDate() %></td>
	        
	        <td>
	        <form action="ApprovePayment" method="POST">
	        <input type="hidden" name="id" value="<%=payment.getPaymentId()%>">
	        <button type="submit">Approve</button> </form></td>
	       
	        </tr>
	        <%}%>
	        </table>
	        <% }else{%>
	        <h3>No payment History Found</h3>
	        <%}%>
	        </div>
	    </div>
	</div>
	
	
	</body>
	</html>
