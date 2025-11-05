<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password</title>

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css"/>

<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI', sans-serif; }

body {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background: linear-gradient(135deg, #6a11cb, #2575fc);
}

.container {
    background: #fff;
    padding: 2rem;
    border-radius: 15px;
    width: 350px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    text-align: center;
}

.container h2 {
    margin-bottom: 1.5rem;
    color: #333;
}

.container input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border: 1px solid #ddd;
    border-radius: 8px;
    outline: none;
    transition: 0.3s;
}

.container input:focus {
    border-color: #2575fc;
    box-shadow: 0 0 5px rgba(37,117,252,0.4);
}

.container button {
    width: 100%;
    padding: 12px;
    margin-top: 1rem;
    border: none;
    border-radius: 8px;
    background: #2575fc;
    color: #fff;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

.container button:hover {
    background: #1a5edc;
}

/* Message styling */
.message {
    margin-bottom: 1rem;
    padding: 10px;
    border-radius: 5px;
    font-weight: bold;
}
.success { background: #d4edda; color: #155724; }
.failure { background: #f8d7da; color: #721c24; }
</style>
</head>
<body>

<div class="container">
    <h2>Reset Password</h2>

    <%-- Display messages if any --%>
    <%
        String success = (String)request.getAttribute("success");
        String failure = (String)request.getAttribute("failure");
        if(success != null) { %>
            <div class="message success"><%= success %></div>
    <%  } else if(failure != null) { %>
            <div class="message failure"><%= failure %></div>
    <%  } %>

    <form action="password" method="post">
        <input type="text" placeholder="Enter Phone Number" name="phone" required>
        <input type="email" placeholder="Enter Email ID" name="mail" required>
        <input type="password" placeholder="Enter New Password" name="password" required>
        <input type="password" placeholder="Confirm Password" name="CPassword" required>
        <button type="submit">Reset Password</button>
    </form>

    <p class="signin-link" style="margin-top:1rem;">Remembered your password? <a href="LogIn.jsp">Login</a></p>
</div>

</body>
</html>
