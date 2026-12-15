<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Calendar - Classroom</title>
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
        .main-area { flex: 1; max-width: 1280px; margin: 0 auto; padding: 18px 28px 40px; }
        .cal-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 20px;
            margin-bottom: 18px;
        }
        .filter-select {
            min-width: 190px;
            height: 40px;
            border: 1px solid #0b57d0;
            border-radius: 6px;
            padding: 0 12px;
            background-color: #ffffff;
            font-size: 13px;
        }
        .week-range { font-size: 13px; font-weight: 500; color: #1f1f1f; }
        .week-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            border: 1px solid #e0e3e7;
            border-radius: 8px;
            overflow: hidden;
            min-height: 420px;
        }
        .day-col {
            border-right: 1px solid #e0e3e7;
            padding: 14px 8px;
            text-align: center;
        }
        .day-col:last-child { border-right: none; }
        .day-name { font-size: 11px; color: #5f6368; margin-bottom: 6px; }
        .day-num {
            display: inline-flex;
            width: 34px;
            height: 34px;
            border-radius: 50%;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }
        .day-num.today {
            background-color: #0b57d0;
            color: #ffffff;
            font-weight: 600;
        }
    </style>
</head>
<body>
<header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand-link">Classroom</a>
        <span class="crumb-sep">&rsaquo;</span>
        <span style="font-size:18px; color:#444746;">Calendar</span>
    </div>
    <div>
        <a href="${pageContext.request.contextPath}/classroom" style="color:#0b57d0; text-decoration:none; font-size:13px; font-weight:600;">Back to Home</a>
    </div>
</header>

<div class="shell">
    <jsp:include page="sidebar.jsp"/>

    <main class="main-area">
        <div class="cal-toolbar">
            <form method="get" action="${pageContext.request.contextPath}/classroom/calendar" style="margin:0;">
                <select name="classId" class="filter-select" onchange="this.form.submit()">
                    <option value="">All classes</option>
                    <c:forEach var="c" items="${classes}">
                        <option value="${c.id}" ${selectedClassId == c.id ? 'selected' : ''}>${c.className}</option>
                    </c:forEach>
                </select>
            </form>
            <div class="week-range">Nov 22 - Nov 28, 2026</div>
        </div>

        <div class="week-grid">
            <div class="day-col"><div class="day-name">Sun</div><div class="day-num">22</div></div>
            <div class="day-col"><div class="day-name">Mon</div><div class="day-num">23</div></div>
            <div class="day-col"><div class="day-name">Tue</div><div class="day-num">24</div></div>
            <div class="day-col"><div class="day-name">Wed</div><div class="day-num">25</div></div>
            <div class="day-col"><div class="day-name" style="color:#0b57d0; font-weight:600;">Thu</div><div class="day-num today">26</div></div>
            <div class="day-col"><div class="day-name">Fri</div><div class="day-num">27</div></div>
            <div class="day-col"><div class="day-name">Sat</div><div class="day-num">28</div></div>
        </div>
    </main>
</div>
</body>
</html>