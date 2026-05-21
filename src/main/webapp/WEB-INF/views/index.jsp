<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Welcome Page</title>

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
            width:400px;
            background:white;
            padding:40px;
            border-radius:15px;
            text-align:center;
            box-shadow:0 10px 25px rgba(0,0,0,0.2);
        }

        h2{
            color:#333;
            margin-bottom:20px;
            font-size:32px;
        }

        p{
            color:#666;
            margin-bottom:30px;
        }

        .btn{
            display:inline-block;
            padding:12px 25px;
            background:#4facfe;
            color:white;
            text-decoration:none;
            border-radius:8px;
            transition:0.3s;
            font-size:16px;
        }

        .btn:hover{
            background:#007bff;
        }

    </style>

</head>

<body>

<div class="container">

    <h2>Hello World! 🚀</h2>

    <p>
        Welcome to JSP & Servlet Programming
    </p>

    <a href="login" class="btn">
        Go to Login
    </a>

</div>

</body>
</html>