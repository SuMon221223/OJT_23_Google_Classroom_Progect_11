<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Classroom</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
            background: linear-gradient(180deg, #eef4ff 0%, #f8fafc 100%);
            color: #1f1f1f;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .auth-card {
            width: 100%;
            max-width: 410px;
            background-color: #ffffff;
            border-radius: 22px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 14px 34px rgba(15, 23, 42, 0.08);
            overflow: hidden;
        }
        .card-accent {
            height: 5px;
            background: linear-gradient(90deg, #0f9d58 0%, #1967d2 100%);
        }
        .card-body {
            padding: 32px 30px 28px;
        }
        .card-header {
            text-align: center;
            margin-bottom: 24px;
        }
        .brand-circle {
            width: 52px;
            height: 52px;
            border-radius: 16px;
            background-color: #e6f4ea;
            color: #0f9d58;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
        }
        .brand-circle svg {
            width: 26px;
            height: 26px;
            stroke: currentColor;
            fill: none;
            stroke-width: 2;
            stroke-linecap: round;
            stroke-linejoin: round;
        }
        .card-header h2 {
            margin: 0 0 4px 0;
            font-size: 22px;
            font-weight: 700;
            color: #0f172a;
        }
        .card-header p {
            margin: 0;
            font-size: 13px;
            color: #64748b;
        }
        .msg-err {
            background-color: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 9px 12px;
            border-radius: 12px;
            font-size: 13px;
            margin-bottom: 14px;
        }
        .field-group {
            margin-bottom: 15px;
        }
        .field-group label {
            display: block;
            font-size: 12.5px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
            padding-left: 2px;
        }
        .input-box {
            position: relative;
            display: flex;
            align-items: center;
        }
        .input-icon {
            position: absolute;
            left: 13px;
            width: 17px;
            height: 17px;
            stroke: #64748b;
            fill: none;
            stroke-width: 1.9;
            stroke-linecap: round;
            stroke-linejoin: round;
            pointer-events: none;
        }
        .input-box input {
            width: 100%;
            height: 44px;
            padding: 0 14px 0 40px;
            border: 1.5px solid transparent;
            border-radius: 12px;
            background-color: #f1f5f9;
            color: #0f172a;
            font-size: 14px;
            font-family: inherit;
            outline: none;
            transition: background-color 0.16s ease, border-color 0.16s ease, box-shadow 0.16s ease;
        }
        .input-box input:focus {
            background-color: #ffffff;
            border-color: #1967d2;
            box-shadow: 0 0 0 3px rgba(25, 103, 210, 0.12);
        }
        .input-box input.has-eye {
            padding-right: 42px;
        }
        .eye-btn {
            position: absolute;
            right: 7px;
            width: 30px;
            height: 30px;
            padding: 0;
            background: transparent;
            border: none;
            color: #64748b;
            cursor: pointer;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .eye-btn:hover {
            background-color: #e2e8f0;
            color: #0f172a;
        }
        .eye-btn svg {
            width: 17px;
            height: 17px;
            stroke: currentColor;
            fill: none;
            stroke-width: 1.9;
            stroke-linecap: round;
            stroke-linejoin: round;
        }
        .field-err {
            display: block;
            color: #dc2626;
            font-size: 12px;
            margin-top: 5px;
            padding-left: 2px;
        }
        .submit-btn {
            width: 100%;
            height: 44px;
            background-color: #1967d2;
            color: #ffffff;
            border: none;
            border-radius: 999px;
            font-size: 14.5px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 6px;
            transition: background-color 0.15s ease, box-shadow 0.15s ease, transform 0.1s ease;
        }
        .submit-btn:hover {
            background-color: #1557b0;
            box-shadow: 0 6px 16px rgba(25, 103, 210, 0.25);
        }
        .submit-btn:active {
            transform: scale(0.99);
        }
        .link-row {
            margin-top: 20px;
            text-align: center;
            font-size: 13px;
            color: #64748b;
        }
        .link-row a {
            color: #1967d2;
            font-weight: 600;
            text-decoration: none;
        }
        .link-row a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="auth-card">
        <div class="card-accent"></div>
        <div class="card-body">
            <div class="card-header">
                <div class="brand-circle" aria-hidden="true">
                    <svg viewBox="0 0 24 24">
                        <path d="M22 10L12 5 2 10l10 5 10-5z"/>
                        <path d="M6 12v5c0 1.7 2.7 3 6 3s6-1.3 6-3v-5"/>
                    </svg>
                </div>
                <h2>Create Account</h2>
                <p>Join Classroom to start learning</p>
            </div>

            <c:if test="${not empty errorMsg}">
                <div class="msg-err"><c:out value="${errorMsg}"/></div>
            </c:if>

            <form:form action="${pageContext.request.contextPath}/register"
                       method="post"
                       modelAttribute="userDto"
                       autocomplete="off"
                       novalidate="novalidate">

                <div class="field-group">
                    <label for="fullName">Full Name</label>
                    <div class="input-box">
                        <svg class="input-icon" viewBox="0 0 24 24" aria-hidden="true">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                            <circle cx="12" cy="7" r="4"/>
                        </svg>
                        <form:input id="fullName" path="fullName" type="text"
                                    placeholder="Enter your full name" autocomplete="off" />
                    </div>
                    <form:errors path="fullName" cssClass="field-err" />
                </div>

                <div class="field-group">
                    <label for="email">Email</label>
                    <div class="input-box">
                        <svg class="input-icon" viewBox="0 0 24 24" aria-hidden="true">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                            <polyline points="22,6 12,13 2,6"/>
                        </svg>
                        <form:input id="email" path="email" type="email"
                                    placeholder="you@example.com"
                                    autocomplete="off" readonly="true"
                                    onfocus="this.removeAttribute('readonly');" />
                    </div>
                    <form:errors path="email" cssClass="field-err" />
                </div>

                <div class="field-group">
                    <label for="password">Password</label>
                    <div class="input-box">
                        <svg class="input-icon" viewBox="0 0 24 24" aria-hidden="true">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                        </svg>
                        <form:password id="password" path="password"
                                       cssClass="has-eye"
                                       placeholder="Create a password"
                                       autocomplete="new-password" readonly="true"
                                       onfocus="this.removeAttribute('readonly');" />
                        <button type="button" class="eye-btn"
                                onclick="togglePasswordVisibility('password', this)"
                                title="Show password" aria-label="Show or hide password">
                            <svg class="icon-eye" viewBox="0 0 24 24">
                                <path d="M1 12s4-7 11-7 11 7 11 7-4 7-11 7-11-7-11-7z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                            <svg class="icon-eye-off" viewBox="0 0 24 24" style="display:none;">
                                <path d="M17.94 17.94A10.94 10.94 0 0 1 12 19c-7 0-11-7-11-7a21.77 21.77 0 0 1 5.06-5.94"/>
                                <path d="M9.9 4.24A9.12 9.12 0 0 1 12 5c7 0 11 7 11 7a21.8 21.8 0 0 1-2.16 3.19"/>
                                <path d="M14.12 14.12a3 3 0 1 1-4.24-4.24"/>
                                <line x1="1" y1="1" x2="23" y2="23"/>
                            </svg>
                        </button>
                    </div>
                    <form:errors path="password" cssClass="field-err" />
                </div>

                <button type="submit" class="submit-btn">Register</button>
            </form:form>

            <div class="link-row">
                Already have an account? <a href="${pageContext.request.contextPath}/login">Login</a>
            </div>
        </div>
    </div>

    <script>
        function togglePasswordVisibility(inputId, btn) {
            var input = document.getElementById(inputId);
            if (!input) return;
            var showText = (input.type === 'password');
            input.type = showText ? 'text' : 'password';
            if (btn) {
                var eyeOpen = btn.querySelector('.icon-eye');
                var eyeOff = btn.querySelector('.icon-eye-off');
                if (eyeOpen) eyeOpen.style.display = showText ? 'none' : 'block';
                if (eyeOff) eyeOff.style.display = showText ? 'block' : 'none';
                btn.title = showText ? 'Hide password' : 'Show password';
            }
        }
    </script>
</body>
</html>