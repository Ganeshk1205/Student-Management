<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.lang.String"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Professional SignUp</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css"/>
<style>
/* Reset */
* { margin:0; padding:0; box-sizing:border-box; font-family: 'Segoe UI', sans-serif; }

/* Body */
body {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea, #764ba2);
}

/* Container */
.signup-container {
  background: #fff;
  padding: 2.5rem;
  border-radius: 12px;
  width: 400px;
  box-shadow: 0 15px 40px rgba(0,0,0,0.2);
  text-align: center;
}

/* Header */
.signup-container h2 {
  margin-bottom: 2rem;
  color: #333;
  font-weight: 600;
}

/* Inputs */
.signup-container input {
  width: 100%;
  padding: 14px 12px;
  margin: 12px 0;
  border: 1px solid #ccc;
  border-radius: 8px;
  font-size: 16px;
  transition: all 0.3s ease;
}

.signup-container input:focus {
  border-color: #667eea;
  box-shadow: 0 0 8px rgba(102,126,234,0.4);
  outline: none;
}

/* Buttons */
.signup-container button {
  width: 100%;
  padding: 14px;
  margin-top: 1.5rem;
  border: none;
  border-radius: 8px;
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.signup-container button:hover {
  background: linear-gradient(135deg, #764ba2, #667eea);
  transform: translateY(-2px);
  box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* Links */
.signup-container .login-link {
  margin-top: 1rem;
  font-size: 14px;
}
.signup-container a {
  color: #667eea;
  text-decoration: none;
  transition: color 0.3s;
}
.signup-container a:hover { color: #764ba2; }

/* Messages */
.message {
  margin-bottom: 1rem;
  padding: 10px;
  border-radius: 6px;
  font-weight: 600;
  font-size: 14px;
}
.failure { background: #f8d7da; color: #721c24; }
.success { background: #d4edda; color: #155724; }
.reset   { background: #fff3cd; color: #856404; }

</style>
</head>
<body>

<div class="signup-container">
<%
  String msg = (String)request.getAttribute("failure");
  if(msg != null){ %>
    <div class="message failure"><%= msg %></div>
<% } %>

<h2>Create Account</h2>
<form action="signup" method="post">
    <input type="text" placeholder="Full Name" name="name" required>
    <input type="email" placeholder="Email Address" name="mail" required>
    <input type="tel" placeholder="Phone Number" pattern="[0-9]{10}" name="phone" required>
    <input type="password" placeholder="Password" name="password" required>
    <input type="password" placeholder="Confirm Password" name="Cpassword" required>
    <button type="submit">Sign Up</button>
    <p class="login-link">Already have an account? <a href="LogIn.jsp">Login</a></p>
</form>

</div>
</body>
</html>
