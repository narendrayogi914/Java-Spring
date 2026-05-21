<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String user = (String) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>

<head>

    <title>Welcome</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:linear-gradient(135deg,#4facfe,#00f2fe);
        }

        .container{
            width:420px;
            background:white;
            padding:40px;
            border-radius:20px;
            text-align:center;
            box-shadow:0 10px 30px rgba(0,0,0,0.2);
        }

        .avatar{
            width:90px;
            height:90px;
            background:#4facfe;
            color:white;
            border-radius:50%;
            display:flex;
            justify-content:center;
            align-items:center;
            font-size:35px;
            margin:0 auto 20px;
            font-weight:bold;
        }

        h1{
            color:#333;
            margin-bottom:10px;
        }

        p{
            color:#666;
            margin-bottom:30px;
        }

        .btn{
            display:inline-block;
            padding:12px 25px;
            text-decoration:none;
            border-radius:8px;
            color:white;
            margin:10px;
            transition:0.3s;
            font-size:16px;
        }

        .logout{
            background:#28a745;
        }

        .logout:hover{
            background:#218838;
        }

        .delete{
            background:#dc3545;
        }

        .delete:hover{
            background:#c82333;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="avatar">
        <%= user.substring(0,1).toUpperCase() %>
    </div>

    <h1>Welcome, <%= user %> 🎉</h1>

    <p>
        Successfully Logged In
    </p>

    <a href="logout" class="btn logout">
        Logout
    </a>

    <a href="delete" class="btn delete">
        Delete Account
    </a>

</div>

</body>
</html>