<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            color: #202124;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .auth-box {
            width: 100%;
            max-width: 390px;
            background-color: #ffffff;
            border: 1px solid #dadce0;
            border-radius: 10px;
            padding: 28px;
            box-shadow: 0 2px 6px rgba(32, 33, 36, 0.06);
        }
        .brand {
            font-size: 18px;
            font-weight: 700;
            color: #3c4043;
            margin-bottom: 14px;
        }
        .brand span {
            background-color: #1e8e3e;
            color: #ffffff;
            padding: 3px 8px;
            border-radius: 6px;
            margin-right: 8px;
        }
        h2 { margin: 0 0 18px 0; font-size: 22px; }
        label { font-size: 13px; font-weight: 600; color: #3c4043; }
        input {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #dadce0;
            border-radius: 6px;
            background-color: #ffffff;
            color: #202124;
            margin-top: 6px;
            font-size: 14px;
        }
        button {
            width: 100%;
            background-color: #1967d2;
            color: #ffffff;
            border: none;
            padding: 10px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        button:hover { background-color: #174ea6; }
        .msg-ok {
            background-color: #e6f4ea;
            color: #137333;
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 13px;
            margin-bottom: 12px;
        }
        .msg-err {
            background-color: #fce8e6;
            color: #c5221f;
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 13px;
            margin-bottom: 12px;
        }
        .link-row {
            margin-top: 16px;
            text-align: center;
            font-size: 13px;
            color: #5f6368;
        }
        .link-row a { color: #1967d2; font-weight: 600; text-decoration: none; }
    </style>
</head>
<body>
    <div class="auth-box">
        <div class="brand"><span>G</span>Classroom</div>
        <h2>Login</h2>

        <c:if test="${not empty successMsg}">
            <div class="msg-ok">${successMsg}</div>
        </c:if>

        <c:if test="${not empty errorMsg}">
            <div class="msg-err">${errorMsg}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div>
                <label>Email:</label>
                <input type="email" name="email" required />
            </div><br/>

            <div>
                <label>Password:</label>
                <input type="password" name="password" required />
            </div><br/>

            <button type="submit">Login</button>
        </form>

        <div class="link-row">
            Create new account? <a href="${pageContext.request.contextPath}/register">Register</a>
        </div>
    </div>
</body>
</html>