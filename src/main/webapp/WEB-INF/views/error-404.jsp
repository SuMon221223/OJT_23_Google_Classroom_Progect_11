<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Page Not Found | Classroom</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
            background: radial-gradient(circle at top left, #e8f0fe 0%, #f8f9fa 45%, #e6f4ea 100%);
            color: #1f1f1f;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            overflow-x: hidden;
        }
        .error-card {
            width: 100%;
            max-width: 520px;
            background: rgba(255, 255, 255, 0.94);
            backdrop-filter: blur(10px);
            border: 1px solid #e0e3e7;
            border-radius: 24px;
            padding: 40px 32px 34px;
            text-align: center;
            box-shadow: 0 18px 45px rgba(11, 87, 208, 0.08), 0 4px 12px rgba(0, 0, 0, 0.04);
            animation: cardPop 0.45s ease-out;
        }
        @keyframes cardPop {
            from { opacity: 0; transform: translateY(16px) scale(0.98); }
            to   { opacity: 1; transform: translateY(0) scale(1); }
        }
        .illustration {
            width: 150px;
            height: 120px;
            margin: 0 auto 12px;
            animation: floatY 3.2s ease-in-out infinite;
        }
        @keyframes floatY {
            0%, 100% { transform: translateY(0); }
            50%      { transform: translateY(-7px); }
        }
        .badge-404 {
            display: inline-block;
            background-color: #e8f0fe;
            color: #0b57d0;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 5px 14px;
            border-radius: 999px;
            margin-bottom: 10px;
        }
        .error-code {
            font-size: 76px;
            font-weight: 800;
            line-height: 1;
            margin: 0 0 8px 0;
            background: linear-gradient(135deg, #0b57d0 0%, #0f9d58 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: -2px;
        }
        .error-title {
            font-size: 22px;
            font-weight: 600;
            margin: 0 0 8px 0;
            color: #1f1f1f;
        }
        .error-desc {
            font-size: 14px;
            color: #5f6368;
            line-height: 1.6;
            margin: 0 0 18px 0;
        }
        .error-path {
            display: inline-block;
            background-color: #f1f3f4;
            border: 1px dashed #dadce0;
            color: #444746;
            font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
            font-size: 12px;
            padding: 7px 14px;
            border-radius: 10px;
            margin-bottom: 24px;
            max-width: 100%;
            overflow-wrap: break-word;
        }
        .actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .btn-home {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background-color: #0b57d0;
            color: #ffffff;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            padding: 11px 24px;
            border-radius: 999px;
            box-shadow: 0 4px 12px rgba(11, 87, 208, 0.25);
            transition: transform 0.15s ease, background-color 0.15s ease;
        }
        .btn-home:hover {
            background-color: #0842a0;
            transform: translateY(-1px);
        }
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background-color: #ffffff;
            color: #444746;
            border: 1px solid #dadce0;
            font-size: 14px;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 999px;
            cursor: pointer;
            transition: background-color 0.15s ease;
        }
        .btn-back:hover {
            background-color: #f0f4f9;
        }
    </style>
</head>
<body>
    <div class="error-card">
        <div class="illustration" aria-hidden="true">
            <svg viewBox="0 0 180 140" fill="none" xmlns="http://www.w3.org/2000/svg">
                <rect x="22" y="18" width="124" height="86" rx="14" fill="#E8F0FE" stroke="#0B57D0" stroke-width="3"/>
                <rect x="32" y="28" width="104" height="66" rx="8" fill="#0F9D58" fill-opacity="0.14"/>
                <path d="M46 48H96" stroke="#0B57D0" stroke-width="4" stroke-linecap="round"/>
                <path d="M46 62H82" stroke="#0F9D58" stroke-width="4" stroke-linecap="round"/>
                <path d="M46 76H70" stroke="#9AA0A6" stroke-width="4" stroke-linecap="round"/>
                <circle cx="126" cy="84" r="24" fill="#FFFFFF" stroke="#0B57D0" stroke-width="4"/>
                <path d="M119 78C119 74.5 122 72 126 72C130 72 133 74.5 133 78C133 80.8 130.8 82.2 128.5 83.4C127 84.2 126 85.2 126 87" stroke="#0B57D0" stroke-width="3.2" stroke-linecap="round"/>
                <circle cx="126" cy="94" r="2" fill="#0B57D0"/>
                <line x1="143" y1="101" x2="159" y2="117" stroke="#0B57D0" stroke-width="6" stroke-linecap="round"/>
            </svg>
        </div>

        <span class="badge-404">Error 404</span>
        <div class="error-code">404</div>
        <h1 class="error-title">Page Not Found</h1>
        <p class="error-desc">
            Oops! The classroom page or link you are looking for doesn't exist or may have been moved.
        </p>

        <c:if test="${not empty requestScope['javax.servlet.error.request_uri']}">
            <div class="error-path">
                <c:out value="${requestScope['javax.servlet.error.request_uri']}" />
            </div>
        </c:if>

        <div class="actions">
            <a href="${pageContext.request.contextPath}/classroom" class="btn-home">
                <span>&#8962;</span>
                <span>Back to Classroom</span>
            </a>
            <button type="button" class="btn-back" onclick="history.back()">
                <span>&larr;</span>
                <span>Go Back</span>
            </button>
        </div>
    </div>
</body>
</html>