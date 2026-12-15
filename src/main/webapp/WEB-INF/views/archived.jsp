<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Archived classes - Classroom</title>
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
        .top-left { display: flex; align-items: center; gap: 14px; }
        .icon-btn {
            width: 38px; height: 38px; border-radius: 50%; border: none;
            background: transparent; color: #444746; font-size: 20px; cursor: pointer;
            display: inline-flex; align-items: center; justify-content: center;
        }
        .icon-btn:hover { background-color: #f0f4f9; }
        .brand {
            text-decoration: none; color: #444746; font-size: 21px; font-weight: 400;
        }
        .crumb { color: #5f6368; font-size: 18px; }
        .back-link {
            color: #0b57d0; text-decoration: none; font-size: 13px; font-weight: 600;
            padding: 6px 12px; border-radius: 999px;
        }
        .back-link:hover { background-color: #f0f4f9; }
        .shell {
            display: flex;
            align-items: flex-start;
            min-height: calc(100vh - 64px);
        }
        .main-content {
            flex: 1; max-width: 1180px; margin: 0 auto; padding: 28px 28px 48px; min-width: 0;
        }
        .empty-card {
            max-width: 440px;
            margin: 40px auto;
            border: 1px solid #e0e3e7;
            border-radius: 16px;
            padding: 36px 28px;
            text-align: center;
            background-color: #ffffff;
        }
        .empty-icon {
            width: 68px; height: 68px; border-radius: 50%;
            background-color: #e8f0fe; color: #0b57d0;
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 28px; margin-bottom: 14px;
        }
        .empty-card h3 { margin: 0 0 8px 0; font-size: 18px; font-weight: 500; }
        .empty-card p { margin: 0 0 20px 0; font-size: 13px; color: #5f6368; line-height: 1.5; }
        .btn-blue {
            background-color: #0b57d0; color: #ffffff; border: none;
            border-radius: 999px; padding: 9px 20px; font-size: 13px; font-weight: 600;
            text-decoration: none; display: inline-block; cursor: pointer;
        }
        .btn-blue:hover { background-color: #0842a0; }

        .archived-grid {
            display: grid; grid-template-columns: repeat(auto-fill, minmax(270px, 1fr)); gap: 20px;
        }
        .archived-card {
            border: 1px solid #dadce0; border-radius: 14px; overflow: hidden; background-color: #ffffff;
        }
        .archived-banner {
            height: 98px; padding: 14px 16px;
            background: linear-gradient(120deg, #eceff1 0%, #cfd8dc 100%);
            color: #1f1f1f;
        }
        .archived-title { font-size: 18px; font-weight: 500; margin: 0 0 4px 0; }
        .archived-sub { font-size: 12px; color: #444746; }
        .archived-body {
            padding: 14px 16px; display: flex; justify-content: space-between; align-items: center;
        }
        .archived-badge {
            font-size: 11px; font-weight: 600; color: #5f6368;
            background-color: #f1f3f4; padding: 4px 10px; border-radius: 999px;
        }
    </style>
</head>
<body>
<%-- <header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand">Classroom</a>
        <span class="crumb">&rsaquo;</span>
        <span class="crumb">Archived classes</span>
    </div>
    <div>
        <a href="${pageContext.request.contextPath}/classroom" class="back-link">Back to Home</a>
    </div>
</header> --%>

<c:set var="headerSubTitle" value="Archived classes" scope="request"/>
<jsp:include page="header.jsp"/>

<div class="shell">
    <c:set var="activeNav" value="archived" scope="request"/>
    <jsp:include page="sidebar.jsp"/>

    <main class="main-content">
        <c:choose>
            <c:when test="${empty archivedClasses}">
                <div class="empty-card">
                    <div class="empty-icon">&#128230;</div>
                    <h3>No archived classes yet</h3>
                    <p>Classes you archive will appear here while keeping their posts, assignments, and grades intact.</p>
                    <a href="${pageContext.request.contextPath}/classroom?mode=teaching" class="btn-blue">Back to active classes</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="archived-grid">
                    <c:forEach var="c" items="${archivedClasses}">
                        <article class="archived-card">
                            <div class="archived-banner">
                                <div class="archived-title">${c.className}</div>
                                <div class="archived-sub">${c.subject} &bull; ${c.teacherName}</div>
                            </div>
                            <div class="archived-body">
                                <span class="archived-badge">Archived</span>
                                <form action="${pageContext.request.contextPath}/classroom/${c.id}/restore" method="post" style="margin:0;">
                                    <button type="submit" class="btn-blue" style="padding:6px 14px; font-size:12px;">Restore</button>
                                </form>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </main>
</div>
</body>
</html>