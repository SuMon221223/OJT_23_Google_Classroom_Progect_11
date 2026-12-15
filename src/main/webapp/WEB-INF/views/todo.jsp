<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>To-do - Classroom</title>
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

        .section-block { margin-bottom: 14px; }
        .section-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 6px;
            border-bottom: 1px solid #e0e3e7;
            cursor: pointer;
            user-select: none;
        }
        .section-title { font-size: 16px; font-weight: 400; color: #1f1f1f; }
        .section-meta { display: flex; align-items: center; gap: 10px; font-size: 13px; color: #0b57d0; }
        .section-body.collapsed { display: none; }

        .work-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 10px;
            border-bottom: 1px solid #eceff1;
            gap: 12px;
        }
        .work-left { display: flex; align-items: center; gap: 14px; }
        .work-icon {
            width: 36px; height: 36px; border-radius: 50%;
            background-color: #e8eaed; color: #3c4043;
            display: flex; align-items: center; justify-content: center;
            font-size: 15px; flex-shrink: 0;
        }
        .work-title { font-size: 14px; font-weight: 500; color: #1f1f1f; }
        .work-sub { font-size: 12px; color: #5f6368; margin-top: 2px; }
        .work-meta { font-size: 12px; color: #5f6368; white-space: nowrap; }
        .empty-box {
            text-align: center;
            padding: 36px 16px;
            color: #5f6368;
            font-size: 13px;
        }
    </style>
</head>
<body>
<%-- <header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand-link">Classroom</a>
        <span class="crumb-sep">&rsaquo;</span>
        <span style="font-size:18px; color:#444746;">To-do</span>
    </div>
    <div>
        <a href="${pageContext.request.contextPath}/classroom" style="color:#0b57d0; text-decoration:none; font-size:13px; font-weight:600;">Back to Home</a>
    </div>
</header> --%>

<c:set var="headerSubTitle" value="To-do" scope="request"/>
<jsp:include page="header.jsp"/>

<div class="shell">
    <c:set var="activeNav" value="todo" scope="request"/>
    <jsp:include page="sidebar.jsp"/>

    <main class="main-area">
        <div class="subtabs">
            <a href="${pageContext.request.contextPath}/classroom/todo?filter=assigned${selectedClassId != null ? '&classId='.concat(selectedClassId) : ''}"
               class="${activeFilter == 'assigned' ? 'active' : ''}">Assigned</a>
            <a href="${pageContext.request.contextPath}/classroom/todo?filter=missing${selectedClassId != null ? '&classId='.concat(selectedClassId) : ''}"
               class="${activeFilter == 'missing' ? 'active' : ''}">Missing</a>
            <a href="${pageContext.request.contextPath}/classroom/todo?filter=done${selectedClassId != null ? '&classId='.concat(selectedClassId) : ''}"
               class="${activeFilter == 'done' ? 'active' : ''}">Done</a>
        </div>

        <form method="get" action="${pageContext.request.contextPath}/classroom/todo">
            <input type="hidden" name="filter" value="${activeFilter}"/>
            <select name="classId" class="filter-select" onchange="this.form.submit()">
                <option value="">All classes</option>
                <c:forEach var="c" items="${classes}">
                    <option value="${c.id}" ${selectedClassId == c.id ? 'selected' : ''}>${c.className}</option>
                </c:forEach>
            </select>
        </form>

        <c:choose>
            <%-- DONE TAB: Database Submissions --%>
            <c:when test="${activeFilter == 'done'}">
                <div class="section-block">
                    <div class="section-bar" onclick="toggleSection(this)">
                        <span class="section-title">Turned in</span>
                        <span class="section-meta">${submissions.size()} <span>&#8963;</span></span>
                    </div>
                    <div class="section-body">
                        <c:choose>
                            <c:when test="${empty submissions}">
                                <div class="empty-box">No turned-in work in database.</div>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="s" items="${submissions}">
                                    <div class="work-row">
                                        <div class="work-left">
                                            <div class="work-icon">&#128203;</div>
                                            <div>
                                                <div class="work-title">${s.assignmentTitle}</div>
                                                <div class="work-sub">
                                                    <c:if test="${s.marksGiven != null}">
                                                        Marks: ${s.marksGiven} / ${s.totalMarks}
                                                    </c:if>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="work-meta">${s.status}</div>
                                    </div>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:when>

            <%-- MISSING TAB --%>
            <c:when test="${activeFilter == 'missing'}">
                <div class="empty-box">
                    <div style="font-size:44px; margin-bottom:10px;">&#128062;</div>
                    <div>Looks like nothing is missing. Nice work!</div>
                </div>
            </c:when>

            <%-- ASSIGNED TAB: Database Assignments --%>
            <c:otherwise>
                <div class="section-block">
                    <div class="section-bar" onclick="toggleSection(this)">
                        <span class="section-title">Assignments</span>
                        <span class="section-meta">${assignments.size()} <span>&#8963;</span></span>
                    </div>
                    <div class="section-body">
                        <c:choose>
                            <c:when test="${empty assignments}">
                                <div class="empty-box">No assignments found in database.</div>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="a" items="${assignments}">
                                    <div class="work-row">
                                        <div class="work-left">
                                            <div class="work-icon">&#128203;</div>
                                            <div>
                                                <div class="work-title">${a.title}</div>
                                                <div class="work-sub">${a.description}</div>
                                            </div>
                                        </div>
                                        <div class="work-meta">
                                            <c:if test="${not empty a.dueDate}">Due: ${a.dueDate} &bull; </c:if>
                                            ${a.totalMarks} pts
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </main>
</div>

<script>
    function toggleSection(bar) {
        var body = bar.nextElementSibling;
        if (body) body.classList.toggle('collapsed');
    }
</script>
</body>
</html>