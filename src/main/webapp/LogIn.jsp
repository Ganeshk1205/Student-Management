<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Professional Login</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css"/>
<style>
/* Reset */
* { margin:0; padding:0; box-sizing:border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

/* Body */
body {
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
}

/* Container */
.container {
    background: #fff;
    border-radius: 12px;
    padding: 2.5rem;
    width: 400px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.2);
    text-align: center;
}

/* Header */
.container h2 {
    margin-bottom: 2rem;
    color: #333;
    font-weight: 600;
}

/* Inputs */
.container input {
    width: 100%;
    padding: 14px 12px;
    margin: 12px 0;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 16px;
    transition: all 0.3s ease;
}
.container input:focus {
    border-color: #667eea;
    box-shadow: 0 0 8px rgba(102,126,234,0.4);
    outline: none;
}

/* Password wrapper */
.pw-wrapper {
    position: relative;
}
.pw-wrapper input {
    padding-right: 45px;
}
.pw-toggle {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    background: transparent;
    border: none;
    cursor: pointer;
    color: #666;
    font-size: 18px;
    transition: color 0.3s ease;
}
.pw-toggle:hover { color: #667eea; }

/* Buttons */
.container button[type="submit"] {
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
.container button[type="submit"]:hover {
    background: linear-gradient(135deg, #764ba2, #667eea);
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* Links */
.container .forgot-link,
.container .signin-link {
    margin-top: 1rem;
    font-size: 14px;
    text-align: left;
}
.container a {
    color: #667eea;
    text-decoration: none;
    transition: color 0.3s;
}
.container a:hover { color: #764ba2; }

/* Messages */
.message {
    margin-bottom: 1rem;
    padding: 10px;
    border-radius: 6px;
    font-weight: 600;
    font-size: 14px;
}
.success { background: #d4edda; color: #155724; }
.failure { background: #f8d7da; color: #721c24; }
.reset   { background: #fff3cd; color: #856404; }

</style>
</head>
<body>

<div class="container">
<%
    String success = (String)request.getAttribute("success"); 
    String failure = (String)request.getAttribute("Failure");
    String reset = (String)request.getAttribute("reset");
    if(success != null){ %>
        <div class="message success"><%= success %></div>
<% } else if(failure != null){ %>
        <div class="message failure"><%= failure %></div>
<% } else if(reset != null){ %>
        <div class="message reset"><%= reset %></div>
<% } %>

<h2>Welcome Back</h2>
<form action="login" method="post">
    <input type="email" placeholder="Email" name="mail" required>

    <div class="pw-wrapper">
        <input id="password" type="password" placeholder="Password" name="password" required>
        <button class="pw-toggle" type="button" id="togglePassword" aria-label="Show password" aria-pressed="false">
            <i class="fa-solid fa-eye"></i>
        </button>
    </div>

    <button type="submit">Log In</button>
    <p class="forgot-link"><a href="PassWord.jsp">Forgot Password?</a></p>
    <p class="signin-link">Don't have an account? <a href="SignUp.jsp">Sign Up</a></p>
</form>

<script>
const password = document.getElementById("password");
const toggleBtn = document.getElementById("togglePassword");
const icon = toggleBtn.querySelector("i");

toggleBtn.addEventListener("click", () => {
    if(password.type === "password") {
        password.type = "text";
        icon.classList.replace("fa-eye","fa-eye-slash");
        toggleBtn.setAttribute("aria-label","Hide Password");
        toggleBtn.setAttribute("aria-pressed","true");
    } else {
        password.type = "password";
        icon.classList.replace("fa-eye-slash","fa-eye");
        toggleBtn.setAttribute("aria-label","Show Password");
        toggleBtn.setAttribute("aria-pressed","false");
    }
});
</script>

</div>
</body>
</html>
