<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>To review - Classroom</title>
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
        .shell {
            display: flex;
            align-items: flex-start;
            min-height: calc(100vh - 64px);
        }
        .main-area { flex: 1; max-width: 980px; margin: 0 auto; padding: 8px 28px 48px; }

        .subtabs {
            display: flex;
            gap: 28px;
            border-bottom: 1px solid #e0e3e7;
            margin-bottom: 22px;
        }
        .subtabs a {
            text-decoration: none;
            color: #444746;
            font-size: 14px;
            font-weight: 600;
            padding: 13px 4px;
            border-bottom: 3px solid transparent;
        }
        .subtabs a.active {
            color: #0b57d0;
            border-bottom-color: #0b57d0;
        }
        .filter-select {
            min-width: 190px;
            height: 40px;
            border: 1px solid #0b57d0;
            border-radius: 6px;
            padding: 0 12px;
            background-color: #ffffff;
            color: #1f1f1f;
            font-size: 13px;
            margin-bottom: 20px;
        }
        .work-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 12px;
            border: 1px solid #e0e3e7;
            border-radius: 12px;
            margin-bottom: 10px;
            gap: 12px;
        }
        .work-title { font-size: 14px; font-weight: 600; color: #1f1f1f; }
        .work-sub { font-size: 12px; color: #5f6368; margin-top: 3px; }
        .work-meta { font-size: 12px; color: #0b57d0; font-weight: 600; white-space: nowrap; }
        .empty-state {
            text-align: center;
            padding: 56px 16px;
            color: #5f6368;
        }
        .empty-state h3 { margin: 12px 0 6px; font-size: 16px; font-weight: 500; color: #1f1f1f; }
        .empty-state p { margin: 0; font-size: 13px; }
    </style>
</head>
<body>
<%-- <header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand-link">Classroom</a>
        <span class="crumb-sep">&rsaquo;</span>
        <span style="font-size:18px; color:#444746;">To review</span>
    </div>
    <div>
        <a href="${pageContext.request.contextPath}/classroom" style="color:#0b57d0; text-decoration:none; font-size:13px; font-weight:600;">Back to Home</a>
    </div>
</header> --%>
<c:set var="headerSubTitle" value="To review" scope="request"/>
<jsp:include page="header.jsp"/>

<div class="shell">
    <c:set var="activeNav" value="to-review" scope="request"/>
    <jsp:include page="sidebar.jsp"/>

    <main class="main-area">
        <div class="subtabs">
            <a href="${pageContext.request.contextPath}/classroom/to-review?tab=pending${selectedClassId != null ? '&classId='.concat(selectedClassId) : ''}"
               class="${activeReviewTab != 'reviewed' ? 'active' : ''}">To review</a>
            <a href="${pageContext.request.contextPath}/classroom/to-review?tab=reviewed${selectedClassId != null ? '&classId='.concat(selectedClassId) : ''}"
               class="${activeReviewTab == 'reviewed' ? 'active' : ''}">Reviewed</a>
        </div>

        <form method="get" action="${pageContext.request.contextPath}/classroom/to-review">
            <input type="hidden" name="tab" value="${activeReviewTab}"/>
            <select name="classId" class="filter-select" onchange="this.form.submit()">
                <option value="">All classes</option>
                <c:forEach var="c" items="${teachingClasses}">
                    <option value="${c.id}" ${selectedClassId == c.id ? 'selected' : ''}>${c.className}</option>
                </c:forEach>
            </select>
        </form>

        <c:set var="displayList" value="${activeReviewTab == 'reviewed' ? reviewedSubmissions : pendingSubmissions}"/>
        <c:choose>
            <c:when test="${empty displayList}">
                <div class="empty-state">
                    <div style="font-size:44px;">&#128194;</div>
                    <h3>${activeReviewTab == 'reviewed' ? 'No reviewed work yet' : 'Nothing to review right now'}</h3>
                    <p>${activeReviewTab == 'reviewed' ? "This is where you'll see work you've marked as reviewed" : "This is where you can track assignments and other work across all your classes"}</p>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="s" items="${displayList}">
                    <div class="work-row">
                        <div>
                            <div class="work-title">${s.assignmentTitle}</div>
                            <div class="work-sub">Student: <strong>${s.studentName}</strong> &bull; Status: ${s.status}</div>
                        </div>
                        <div class="work-meta">
                            ${s.marksGiven != null ? s.marksGiven : '-'} / ${s.totalMarks} pts
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </main>
</div>
</body>
</html>