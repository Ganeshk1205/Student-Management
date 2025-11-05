<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Update Profile</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.7.2/css/all.min.css">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #283e51, #485563);
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
    color: white;
}

.update-card {
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(12px);
    border-radius: 15px;
    padding: 40px;
    width: 400px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.3);
    text-align: center;
}

.update-card h1 {
    color: #ffd700;
    font-size: 28px;
    margin-bottom: 20px;
}

.update-card i {
    font-size: 50px;
    color: #ffd700;
    margin-bottom: 10px;
}

form {
    display: flex;
    flex-direction: column;
    align-items: center;
}

input[type="text"],
input[type="number"],
input[type="email"] {
    width: 80%;
    padding: 10px;
    margin: 10px 0;
    border: none;
    border-radius: 8px;
    text-align: center;
    font-size: 16px;
    outline: none;
}

input:focus {
    box-shadow: 0 0 5px #ffd700;
}

.btn {
    background-color: #ffd700;
    color: #333;
    border: none;
    border-radius: 8px;
    padding: 10px 25px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 15px;
    transition: 0.3s;
    text-decoration: none;
    display: inline-block;
}

.btn:hover {
    background-color: #ffcc00;
}

.button-group {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-top: 20px;
}

p {
    margin-top: 20px;
    font-size: 15px;
}

a.link {
    color: #ffd700;
    text-decoration: none;
    font-weight: bold;
}

a.link:hover {
    text-decoration: underline;
}
</style>
</head>

<body>
<div class="update-card">
    <i class="fa-solid fa-user-pen"></i>
    <h1>Update Profile</h1>

    <form action="updateprofile" method="POST">
        <input type="text" name="name" placeholder="Enter New Name" required>
        <input type="number" name="phone" placeholder="Enter New Phone Number" required>
        <input type="email" name="mail" placeholder="Enter New Email" required>

        <div class="button-group">
            <input type="submit" value="Update" class="btn">
            <a href="DashBoard.jsp" class="btn">Back to Dashboard</a>
        </div>
    </form>

    <p>If you want to update password, visit 
        <a href="PassWord.jsp" class="link">Forgot Password</a>
    </p>
</div>
</body>
</html>
