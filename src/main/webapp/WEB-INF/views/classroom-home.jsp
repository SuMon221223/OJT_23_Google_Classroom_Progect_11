<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
            display: flex; align-items: center; gap: 10px;
            text-decoration: none; color: #444746; font-size: 22px; font-weight: 400;
        }
        .brand-box {
            width: 34px; height: 34px; border-radius: 8px;
            background-color: #1e8e3e; color: #ffffff;
            font-size: 17px; font-weight: 700;
            display: inline-flex; align-items: center; justify-content: center;
        }
        .top-right { display: flex; align-items: center; gap: 10px; font-size: 13px; }
        select {
            height: 32px; border: 1px solid #dadce0; border-radius: 16px;
            padding: 0 10px; background-color: #f8f9fa; color: #1f1f1f;
            font-size: 12px; cursor: pointer;
        }
        .user-pill {
            background-color: #c2e7ff; color: #001d35;
            padding: 5px 12px; border-radius: 999px; font-weight: 600; font-size: 12px;
        }
        .logout-btn {
            color: #444746; text-decoration: none; font-weight: 500;
            padding: 6px 10px; border-radius: 16px;
        }
        .logout-btn:hover { background-color: #f0f4f9; }
        .shell {
            display: flex;
            align-items: flex-start;
            min-height: calc(100vh - 64px);
            position: relative;
        }
        .main-content { flex: 1; max-width: 1280px; margin: 0 auto; padding: 20px 28px 48px; min-width: 0; }

        .invite-banner {
            background-color: #f0f7ff;
            border: 1px solid #c2e7ff;
            border-radius: 14px;
            padding: 14px 18px;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            flex-wrap: wrap;
        }
        .invite-banner-title { font-size: 14px; color: #1f1f1f; line-height: 1.45; }
        .invite-banner-meta { font-size: 12px; color: #5f6368; margin-top: 2px; }
        .invite-actions { display: inline-flex; align-items: center; gap: 8px; }
        .btn-accept-banner {
            background-color: #0b57d0; color: #ffffff; border: none;
            border-radius: 999px; padding: 7px 16px; font-size: 12px; font-weight: 600; cursor: pointer;
        }
        .btn-cancel-banner {
            background-color: #ffffff; color: #444746; border: 1px solid #dadce0;
            border-radius: 999px; padding: 7px 16px; font-size: 12px; font-weight: 600; cursor: pointer;
        }

        .toast-notice {
            display: none;
            background-color: #1f1f1f;
            color: #ffffff;
            padding: 10px 16px;
            border-radius: 10px;
            font-size: 13px;
            margin-bottom: 14px;
        }
        .toast-notice.show { display: block; }

        .error-alert {
            background-color: #fce8e6; color: #b3261e;
            padding: 10px 16px; border-radius: 12px; margin-bottom: 16px;
            font-size: 13px; font-weight: 500;
        }

        .mode-switch {
            display: inline-flex;
            border: 1px solid #747775;
            border-radius: 999px;
            overflow: hidden;
            margin-bottom: 18px;
            background-color: #ffffff;
        }
        .mode-btn {
            border: none;
            background: transparent;
            color: #1f1f1f;
            padding: 8px 18px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
        }
        .mode-btn.active {
            background-color: #c2e7ff;
            color: #001d35;
        }
        .mode-btn + .mode-btn {
            border-left: 1px solid #747775;
        }

        .due-box {
            background-color: #ffffff;
            border: 1px solid #e0e3e7;
            border-radius: 16px;
            padding: 18px 22px;
            margin-bottom: 20px;
        }
        .due-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .due-title {
            font-size: 18px;
            font-weight: 400;
            color: #1f1f1f;
        }
        .todo-link {
            color: #0b57d0;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
        }
        .todo-link:hover { text-decoration: underline; }
        .due-body {
            text-align: center;
            color: #444746;
            font-size: 13px;
            padding: 18px 0 6px;
        }

        .classes-wrap {
            background-color: #f0f4f9;
            border-radius: 20px;
            padding: 20px 22px 26px;
        }
        .classes-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }
        .classes-top h2 {
            margin: 0;
            font-size: 20px;
            font-weight: 400;
            color: #1f1f1f;
        }
        .add-class-link {
            border: none;
            background: transparent;
            color: #0b57d0;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            padding: 6px 10px;
            border-radius: 999px;
        }
        .add-class-link:hover { background-color: #e3eaf5; }
        .plus-wrap { position: relative; display: inline-block; }
        .plus-menu {
            display: none; position: absolute; right: 0; top: 40px;
            min-width: 155px; background-color: #ffffff; border: 1px solid #dadce0;
            border-radius: 12px; box-shadow: 0 6px 18px rgba(0, 0, 0, 0.12);
            padding: 6px 0; z-index: 45;
        }
        .plus-menu.open { display: block; }
        .plus-menu button {
            width: 100%; border: none; background: transparent; text-align: left;
            padding: 10px 16px; font-size: 13px; font-weight: 500; color: #1f1f1f;
            cursor: pointer;
        }
        .plus-menu button:hover { background-color: #f0f4f9; }

        .cards-row {
            display: grid; grid-template-columns: repeat(auto-fill, minmax(265px, 1fr));
            gap: 20px;
        }
        .course-card {
            background-color: #ffffff; border: 1px solid #dadce0;
            border-radius: 12px; display: flex;
            flex-direction: column; justify-content: space-between; min-height: 255px;
            position: relative;
        }
        .course-banner {
            height: 104px; padding: 14px 16px; color: #1f1f1f; position: relative;
            border-radius: 12px 12px 0 0;
            background: linear-gradient(120deg, #fce4ec 0%, #f8bbd0 65%, #ffe0b2 100%);
        }
        .course-card:nth-child(4n+2) .course-banner {
            background: linear-gradient(120deg, #455a64 0%, #607d8b 100%);
            color: #ffffff;
        }
        .course-card:nth-child(4n+3) .course-banner {
            background: linear-gradient(120deg, #1967d2 0%, #4285f4 100%);
            color: #ffffff;
        }
        .course-card:nth-child(4n+4) .course-banner {
            background: linear-gradient(120deg, #263238 0%, #37474f 100%);
            color: #ffffff;
        }
        .course-title-link {
            display: block;
            margin: 0 54px 4px 0;
            font-size: 18px;
            font-weight: 500;
            color: inherit;
            text-decoration: none;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .course-title-link:hover { text-decoration: underline; }
        .course-sub {
            margin: 0;
            font-size: 12px;
            opacity: 0.9;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .course-teacher {
            margin-top: 2px;
            font-size: 12px;
            opacity: 0.85;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .course-avatar {
            width: 56px;
            height: 56px;
            border-radius: 50%;
            background-color: #7b1fa2;
            color: #ffffff;
            font-size: 20px;
            font-weight: 500;
            border: 3px solid #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            position: absolute;
            right: 14px;
            bottom: -26px;
            text-transform: uppercase;
        }
        .course-card:nth-child(4n+2) .course-avatar { background-color: #d81b60; }
        .course-card:nth-child(4n+3) .course-avatar { background-color: #5e35b1; }
        .course-card:nth-child(4n+4) .course-avatar { background-color: #00897b; }

        .course-body {
            padding: 32px 16px 12px;
            flex: 1;
            font-size: 12px;
            color: #444746;
        }
        .course-footer {
            border-top: 1px solid #e0e3e7;
            padding: 8px 14px;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 12px;
            background-color: #ffffff;
            border-radius: 0 0 12px 12px;
        }
        .footer-action {
            color: #444746;
            background: transparent;
            border: none;
            text-decoration: none;
            font-size: 16px;
            padding: 6px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        .footer-action:hover { background-color: #f0f4f9; }

        /* 3-dots Dropdown Menu */
        .dots-wrap { position: relative; display: inline-block; }
        .dots-menu {
            display: none;
            position: absolute;
            right: 0;
            bottom: 36px;
            min-width: 156px;
            background-color: #ffffff;
            border: 1px solid #dadce0;
            border-radius: 8px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.16);
            padding: 6px 0;
            z-index: 50;
        }
        .dots-menu.open { display: block; }
        .dots-menu button,
        .dots-menu form button {
            width: 100%;
            border: none;
            background: transparent;
            text-align: left;
            padding: 9px 16px;
            font-size: 13px;
            color: #1f1f1f;
            cursor: pointer;
            display: block;
        }
        .dots-menu button:hover,
        .dots-menu form button:hover {
            background-color: #f0f4f9;
        }

        .modal-backdrop {
            display: none; position: fixed; inset: 0;
            background-color: rgba(31, 31, 31, 0.35); z-index: 60;
            align-items: center; justify-content: center; padding: 16px;
        }
        .modal-backdrop.open { display: flex; }
        .modal-card {
            width: 100%; max-width: 430px; background-color: #ffffff;
            border-radius: 20px; padding: 22px; box-shadow: 0 8px 28px rgba(0, 0, 0, 0.18);
        }
        .modal-head {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 14px;
        }
        .modal-head h3 { margin: 0; font-size: 18px; font-weight: 500; }
        .modal-card input {
            width: 100%; height: 38px; border: 1px solid #dadce0; border-radius: 8px;
            padding: 0 12px; margin-bottom: 12px; font-size: 13px;
        }
        .modal-actions { display: flex; justify-content: flex-end; gap: 8px; margin-top: 6px; }
        .btn-cancel {
            background: transparent; color: #444746; border: none; border-radius: 18px;
            padding: 8px 14px; font-size: 13px; font-weight: 600; cursor: pointer;
        }
        .btn-primary {
            background-color: #0b57d0; color: #ffffff; border: none; border-radius: 18px;
            padding: 8px 18px; font-size: 13px; font-weight: 600; cursor: pointer;
        }
        .classes-top {
            flex-wrap: wrap;
            gap: 12px;
        }
        .classes-top-right {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .class-search-box {
            position: relative;
            display: inline-flex;
            align-items: center;
        }
        .class-search-input {
            width: 240px;
            height: 36px;
            border: 1px solid #dadce0;
            border-radius: 999px;
            padding: 0 32px 0 34px;
            font-size: 13px;
            color: #1f1f1f;
            background-color: #ffffff;
            outline: none;
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }
        .class-search-input:focus {
            border-color: #0b57d0;
            box-shadow: 0 0 0 2px rgba(11, 87, 208, 0.14);
        }
        .class-search-icon {
            position: absolute;
            left: 12px;
            color: #5f6368;
            font-size: 13px;
            pointer-events: none;
        }
        .class-search-clear {
            display: none;
            position: absolute;
            right: 8px;
            width: 22px;
            height: 22px;
            border: none;
            border-radius: 50%;
            background: transparent;
            color: #5f6368;
            font-size: 15px;
            cursor: pointer;
            align-items: center;
            justify-content: center;
        }
        .class-search-clear:hover {
            background-color: #e8eaed;
            color: #1f1f1f;
        }
        .search-empty-msg {
            display: none;
            margin: 12px 0 0;
            color: #5f6368;
            font-size: 13px;
            text-align: center;
            padding: 20px 10px;
        }
    </style>
</head>
<body>

<%-- <header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand">
            <span class="brand-box">G</span>
            <span>Classroom</span>
        </a>
    </div>

    <div class="top-right">
        <div class="plus-wrap">
            <button type="button" class="icon-btn" onclick="togglePlusMenu(event, 'topPlusMenu')" title="Create or join class">+</button>
            <div id="topPlusMenu" class="plus-menu">
                <button type="button" onclick="openModal('joinModal')">Join class</button>
                <button type="button" onclick="openModal('createModal')">Create class</button>
            </div>
        </div>

        <c:if test="${not empty users}">
            <form action="${pageContext.request.contextPath}/classroom/switch-user" method="post" style="margin:0;">
                <select name="userId" onchange="this.form.submit()" title="Switch Account">
                    <c:forEach var="u" items="${users}">
                        <option value="${u.id}" ${currentUser != null && currentUser.id == u.id ? 'selected' : ''}>
                            ${u.fullName}
                        </option>
                    </c:forEach>
                </select>
            </form>
        </c:if>

        <c:if test="${not empty currentUser}">
            <span class="user-pill">${currentUser.fullName}</span>
        </c:if>

        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Logout</a>
    </div>
</header> --%>
<jsp:include page="header.jsp"/>

<div class="shell">
    <c:set var="activeNav" value="home" scope="request"/>
    <jsp:include page="sidebar.jsp"/>

    <main class="main-content">
        <div id="toastNotice" class="toast-notice"></div>

        <c:forEach var="inv" items="${pendingInvites}">
            <div class="invite-banner">
                <div>
                    <div class="invite-banner-title">
                        <strong>${inv.inviterName}</strong> invited you to <strong>${inv.className}</strong>
                        as <strong>${inv.role}</strong> — want to accept?
                    </div>
                    <div class="invite-banner-meta">
                        ${inv.targetEmail}<c:if test="${not empty inv.subject}"> &bull; ${inv.subject}</c:if>
                    </div>
                </div>
                <div class="invite-actions">
                    <form action="${pageContext.request.contextPath}/classroom/${inv.classId}/invite/accept" method="post" style="margin:0;">
                        <input type="hidden" name="targetUserId" value="${inv.targetUserId}" />
                        <input type="hidden" name="role" value="${inv.role}" />
                        <input type="hidden" name="redirectTo" value="home" />
                        <button type="submit" class="btn-accept-banner">Accept</button>
                    </form>
                    <form action="${pageContext.request.contextPath}/classroom/${inv.classId}/invite/cancel" method="post" style="margin:0;">
                        <input type="hidden" name="targetUserId" value="${inv.targetUserId}" />
                        <input type="hidden" name="role" value="${inv.role}" />
                        <input type="hidden" name="redirectTo" value="home" />
                        <button type="submit" class="btn-cancel-banner">Cancel</button>
                    </form>
                </div>
            </div>
        </c:forEach>

        <c:if test="${not empty errorMsg}">
            <div class="error-alert">${errorMsg}</div>
        </c:if>

        <div class="mode-switch">
            <a href="${pageContext.request.contextPath}/classroom?mode=teaching"
               class="mode-btn ${activeMode == 'teaching' ? 'active' : ''}">
                <c:if test="${activeMode == 'teaching'}">&#10003;</c:if>
                <span>Teaching</span>
            </a>
            <a href="${pageContext.request.contextPath}/classroom?mode=enrolled"
               class="mode-btn ${activeMode == 'enrolled' ? 'active' : ''}">
                <c:if test="${activeMode == 'enrolled'}">&#10003;</c:if>
                <span>Enrolled</span>
            </a>
        </div>

        <c:choose>
            <c:when test="${activeMode == 'teaching'}">
                <section class="due-box">
                    <div class="due-header">
                        <span class="due-title">Recently due</span>
                        <a href="${pageContext.request.contextPath}/classroom/to-review" class="todo-link" title="Open To review">&#8599;</a>
                    </div>
                    <div class="due-body">No work recently due</div>
                </section>
            </c:when>
            <c:otherwise>
                <section class="due-box">
                    <div class="due-header">
                        <span class="due-title">Due soon</span>
                        <a href="${pageContext.request.contextPath}/classroom/todo" class="todo-link">View To-do</a>
                    </div>
                    <div class="due-body">You don't have any work due in the next 7 days</div>
                </section>
            </c:otherwise>
        </c:choose>

        <c:set var="visibleClasses" value="${activeMode == 'teaching' ? teachingClasses : enrolledClasses}"/>
        <section class="classes-wrap">
           <div class="classes-top">
                <h2>Classes</h2>
                <div class="classes-top-right">
                    <div class="class-search-box">
                        <span class="class-search-icon" aria-hidden="true">&#128269;</span>
                        <input type="text"
                               id="classSearchInput"
                               class="class-search-input"
                               placeholder="Search classes..."
                               oninput="filterClassCards()"
                               autocomplete="off" />
                        <button type="button"
                                id="classSearchClear"
                                class="class-search-clear"
                                onclick="clearClassSearch()"
                                title="Clear search">&times;</button>
                    </div>
                    <div class="plus-wrap">
                        <button type="button" class="add-class-link" onclick="togglePlusMenu(event, 'listPlusMenu')">+ Add class</button>
                        <div id="listPlusMenu" class="plus-menu">
                            <button type="button" onclick="openModal('joinModal')">Join class</button>
                            <button type="button" onclick="openModal('createModal')">Create class</button>
                        </div>
                    </div>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty visibleClasses}">
                    <p style="margin:0; color:#444746; font-size:13px;">
                        ${activeMode == 'teaching' ? 'No teaching classes yet.' : 'No enrolled classes yet.'} Click "+ Add class" to create or join a class.
                    </p>
                </c:when>
                <c:otherwise>
                    <div id="classCardsGrid" class="cards-row">
                        <c:forEach var="c" items="${visibleClasses}">
                            <article class="course-card" data-class-id="${c.id}">
                                <div>
                                    <div class="course-banner">
                                        <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=stream" class="course-title-link">
                                            ${c.className}
                                        </a>
                                        <c:if test="${not empty c.subject}">
                                            <div class="course-sub">${c.subject}</div>
                                        </c:if>
                                        <div class="course-teacher">${c.teacherName}</div>
                                        <div class="course-avatar">
                                            ${not empty c.teacherName ? c.teacherName.substring(0, 1) : 'C'}
                                        </div>
                                    </div>
                                    <div class="course-body"></div>
                                </div>

                                <div class="course-footer">
                                    <c:choose>
                                        <c:when test="${activeMode == 'teaching'}">
                                            <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=grades"
                                               class="footer-action" title="Open gradebook for &quot;${c.className}&quot;">&#128200;</a>
                                            <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=classwork"
                                               class="footer-action" title="Classwork">&#128193;</a>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=classwork"
                                               class="footer-action" title="Your work">&#128100;</a>
                                            <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=stream"
                                               class="footer-action" title="Stream">&#128193;</a>
                                        </c:otherwise>
                                    </c:choose>

                                    <div class="dots-wrap">
                                        <button type="button" class="footer-action"
                                                onclick="toggleDotsMenu(event, 'dots-${c.id}')"
                                                title="More options">&#8942;</button>
                                        <div id="dots-${c.id}" class="dots-menu" onclick="event.stopPropagation()">
                                            <c:choose>
                                                <c:when test="${activeMode == 'teaching'}">
                                                    <button type="button" onclick="copyInviteLink('${c.classCode}', '${c.className}')">Copy invite link</button>
                                                    <button type="button" onclick="openEditModal('${c.id}', '${c.className}', '${c.subject}')">Edit</button>
                                                    <form action="${pageContext.request.contextPath}/classroom/${c.id}/copy" method="post" style="margin:0;">
                                                        <button type="submit">Copy</button>
                                                    </form>
                                                    <form action="${pageContext.request.contextPath}/classroom/${c.id}/archive" method="post" style="margin:0;">
                                                        <button type="submit">Archive</button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <button type="button" onclick="moveCardLeft('${c.id}')">Move</button>
                                                    <button type="button" onclick="hideCard('${c.id}')">Hide</button>
                                                    <form action="${pageContext.request.contextPath}/classroom/${c.id}/unenroll" method="post" style="margin:0;">
                                                        <button type="submit">Unenroll</button>
                                                    </form>
                                                    <button type="button" onclick="reportAbuse('${c.className}')">Report abuse</button>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                    <p id="searchEmptyMsg" class="search-empty-msg">No classes match your search.</p>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
</div>

<div id="joinModal" class="modal-backdrop" onclick="if(event.target === this) closeModal('joinModal')">
    <div class="modal-card">
        <div class="modal-head">
            <h3>Join class</h3>
            <button type="button" class="icon-btn" onclick="closeModal('joinModal')">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/classroom/join" method="post">
            <input type="text" name="classCode" placeholder="Class code" maxlength="10" required />
            <div class="modal-actions">
                <button type="button" class="btn-cancel" onclick="closeModal('joinModal')">Cancel</button>
                <button type="submit" class="btn-primary">Join</button>
            </div>
        </form>
    </div>
</div>

<div id="createModal" class="modal-backdrop" onclick="if(event.target === this) closeModal('createModal')">
    <div class="modal-card">
        <div class="modal-head">
            <h3>Create class</h3>
            <button type="button" class="icon-btn" onclick="closeModal('createModal')">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/classroom/create" method="post">
            <input type="text" name="className" placeholder="Class name" required />
            <input type="text" name="subject" placeholder="Subject" required />
            <div class="modal-actions">
                <button type="button" class="btn-cancel" onclick="closeModal('createModal')">Cancel</button>
                <button type="submit" class="btn-primary">Create</button>
            </div>
        </form>
    </div>
</div>

<div id="editModal" class="modal-backdrop" onclick="if(event.target === this) closeModal('editModal')">
    <div class="modal-card">
        <div class="modal-head">
            <h3>Edit class</h3>
            <button type="button" class="icon-btn" onclick="closeModal('editModal')">&times;</button>
        </div>
        <form id="editClassForm" method="post">
            <input id="editClassName" type="text" name="className" placeholder="Class name" required />
            <input id="editClassSubject" type="text" name="subject" placeholder="Subject" required />
            <div class="modal-actions">
                <button type="button" class="btn-cancel" onclick="closeModal('editModal')">Cancel</button>
                <button type="submit" class="btn-primary">Save</button>
            </div>
        </form>
    </div>
</div>

<script>
    function closeAllMenus() {
        document.querySelectorAll('.plus-menu, .dots-menu').forEach(function (m) {
            m.classList.remove('open');
        });
    }
    function togglePlusMenu(event, menuId) {
        event.stopPropagation();
        var menu = document.getElementById(menuId);
        var willOpen = menu && !menu.classList.contains('open');
        closeAllMenus();
        if (willOpen) menu.classList.add('open');
    }
    function toggleDotsMenu(event, menuId) {
        event.stopPropagation();
        var menu = document.getElementById(menuId);
        var willOpen = menu && !menu.classList.contains('open');
        closeAllMenus();
        if (willOpen) menu.classList.add('open');
    }
    function openModal(modalId) {
        closeAllMenus();
        var m = document.getElementById(modalId);
        if (m) m.classList.add('open');
    }
    function closeModal(modalId) {
        var m = document.getElementById(modalId);
        if (m) m.classList.remove('open');
    }
    function openEditModal(classId, className, subject) {
        closeAllMenus();
        var form = document.getElementById('editClassForm');
        var nameInput = document.getElementById('editClassName');
        var subInput = document.getElementById('editClassSubject');
        if (form) {
            form.action = '${pageContext.request.contextPath}/classroom/' + classId + '/edit';
        }
        if (nameInput) nameInput.value = className || '';
        if (subInput) subInput.value = subject || '';
        openModal('editModal');
    }
    function showToast(msg) {
        var t = document.getElementById('toastNotice');
        if (!t) return;
        t.textContent = msg;
        t.classList.add('show');
        setTimeout(function () { t.classList.remove('show'); }, 3000);
    }
    function copyInviteLink(classCode, className) {
        closeAllMenus();
        var text = classCode ? ('Class code for ' + className + ': ' + classCode) : ('Class: ' + className);
        if (navigator.clipboard && classCode) {
            navigator.clipboard.writeText(classCode).catch(function () {});
        }
        showToast('Copied invite code: ' + (classCode || className));
    }
    function moveCardLeft(classId) {
        closeAllMenus();
        var grid = document.getElementById('classCardsGrid');
        var card = grid ? grid.querySelector('[data-class-id="' + classId + '"]') : null;
        if (grid && card && card.previousElementSibling) {
            grid.insertBefore(card, card.previousElementSibling);
            showToast('Moved class position');
        }
    }
    function hideCard(classId) {
        closeAllMenus();
        var card = document.querySelector('[data-class-id="' + classId + '"]');
        if (card) {
            card.style.display = 'none';
            showToast('Hidden from view');
        }
    }
    function reportAbuse(className) {
        closeAllMenus();
        showToast('Reported abuse for "' + className + '"');
    }
    document.addEventListener('click', function () {
        closeAllMenus();
    });
    function filterClassCards() {
        var input = document.getElementById('classSearchInput');
        var clearBtn = document.getElementById('classSearchClear');
        var emptyMsg = document.getElementById('searchEmptyMsg');
        var grid = document.getElementById('classCardsGrid');
        if (!input || !grid) return;

        var keyword = input.value.trim().toLowerCase();
        if (clearBtn) {
            clearBtn.style.display = keyword.length > 0 ? 'inline-flex' : 'none';
        }

        var cards = grid.querySelectorAll('.course-card');
        var visibleCount = 0;

        cards.forEach(function (card) {
            var title = card.querySelector('.course-title-link');
            var sub = card.querySelector('.course-sub');
            var teacher = card.querySelector('.course-teacher');
            var text = ((title ? title.textContent : '') + ' '
                      + (sub ? sub.textContent : '') + ' '
                      + (teacher ? teacher.textContent : '')).toLowerCase();

            var match = !keyword || text.indexOf(keyword) !== -1;
            card.style.display = match ? '' : 'none';
            if (match) visibleCount++;
        });

        if (emptyMsg) {
            emptyMsg.style.display = (keyword.length > 0 && visibleCount === 0) ? 'block' : 'none';
        }
    }

    function clearClassSearch() {
        var input = document.getElementById('classSearchInput');
        if (input) {
            input.value = '';
            filterClassCards();
            input.focus();
        }
    }
</script>

</body>
</html>