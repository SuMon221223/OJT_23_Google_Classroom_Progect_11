<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Settings - Classroom</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
            background-color: #ffffff;
            color: #1f1f1f;
        }
        .topbar {
            height: 64px;
            background-color: #ffffff;
            border-bottom: 1px solid #e0e3e7;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
            position: sticky;
            top: 0;
            z-index: 40;
        }
        .top-left { display: flex; align-items: center; gap: 12px; }
        .icon-btn {
            width: 38px; height: 38px; border-radius: 50%; border: none;
            background: transparent; color: #444746; font-size: 20px; cursor: pointer;
        }
        .icon-btn:hover { background-color: #f0f4f9; }
        .brand-link { text-decoration: none; color: #1f1f1f; font-size: 20px; font-weight: 500; }
        .crumb-sep { color: #5f6368; margin: 0 6px; }
        .shell { display: flex; min-height: calc(100vh - 64px); }
        .main-area { flex: 1; max-width: 820px; margin: 0 auto; padding: 24px 24px 48px; }
        .set-card {
            border: 1px solid #dadce0;
            border-radius: 12px;
            padding: 22px 24px;
            margin-bottom: 20px;
            background-color: #ffffff;
        }
        .set-card h2 { margin: 0 0 14px 0; font-size: 20px; font-weight: 400; }
        .set-card h3 { margin: 16px 0 6px 0; font-size: 15px; font-weight: 500; }
        .set-sub { font-size: 12px; color: #5f6368; margin-bottom: 12px; }
        .toggle-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            font-size: 13px;
        }
        .toggle-row input[type="checkbox"] {
            width: 36px;
            height: 20px;
            cursor: pointer;
        }
    </style>
</head>
<body>
<header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand-link">Classroom</a>
        <span class="crumb-sep">&rsaquo;</span>
        <span style="font-size:18px; color:#444746;">Settings</span>
    </div>
    <div>
        <a href="${pageContext.request.contextPath}/classroom" style="color:#0b57d0; text-decoration:none; font-size:13px; font-weight:600;">Back to Home</a>
    </div>
</header>

<div class="shell">
    <jsp:include page="sidebar.jsp"/>

    <main class="main-area">
        <section class="set-card">
            <h2>Profile</h2>
            <div style="font-size:14px; font-weight:600;">${currentUser.fullName}</div>
            <div class="set-sub">${currentUser.email}</div>
        </section>

        <section class="set-card">
            <h2>Notifications</h2>
            <h3>Email</h3>
            <div class="set-sub">These settings apply to notifications in your classroom.</div>
            <div class="toggle-row">
                <span>Allow email notifications</span>
                <input type="checkbox" checked />
            </div>

            <h3>Comments</h3>
            <div class="toggle-row">
                <span>Comments on your posts</span>
                <input type="checkbox" checked />
            </div>
            <div class="toggle-row">
                <span>Comments that mention you</span>
                <input type="checkbox" checked />
            </div>
        </section>
    </main>
</div>
</body>
</html>