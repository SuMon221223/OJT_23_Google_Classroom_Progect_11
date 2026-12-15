<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Classroom</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
            background-color: #f8f9fa;
            color: #1f1f1f;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .box {
            background-color: #ffffff;
            border: 1px solid #dadce0;
            border-radius: 16px;
            padding: 28px 34px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(31, 31, 31, 0.06);
        }
        a {
            color: #0b57d0;
            font-weight: 600;
            text-decoration: none;
        }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="box">
        <p style="margin:0;">Redirecting to <a href="${pageContext.request.contextPath}/classroom">Classroom Home</a>...</p>
    </div>
</body>
</html>