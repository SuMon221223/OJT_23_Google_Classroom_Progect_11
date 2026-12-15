<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${classroom.className} - Classroom</title>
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
            gap: 14px;
            position: sticky;
            top: 0;
            z-index: 40;
        }
        .top-left { display: flex; align-items: center; gap: 10px; min-width: 0; }
        .icon-btn {
            width: 38px; height: 38px; border-radius: 50%; border: none;
            background: transparent; color: #444746; font-size: 20px; cursor: pointer;
            flex-shrink: 0;
        }
        .icon-btn:hover { background-color: #f0f4f9; }
        .brand-link { text-decoration: none; color: #1f1f1f; font-size: 19px; font-weight: 400; white-space: nowrap; }
        .crumb-title { font-size: 18px; font-weight: 400; color: #1f1f1f; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

        .nav-tabs {
            display: flex;
            align-items: center;
            height: 100%;
            gap: 24px;
        }
        .nav-tabs a {
            text-decoration: none;
            color: #444746;
            font-size: 14px;
            font-weight: 500;
            height: 100%;
            display: inline-flex;
            align-items: center;
            border-bottom: 3px solid transparent;
            white-space: nowrap;
        }
        .nav-tabs a.active {
            color: #0b57d0;
            border-bottom-color: #0b57d0;
            font-weight: 600;
        }
        .role-pill {
            background-color: #c2e7ff;
            color: #001d35;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 600;
            margin-left: 6px;
        }
        .shell {
            display: flex;
            align-items: flex-start;
            min-height: calc(100vh - 64px);
        }
        .main-area { flex: 1; max-width: 1120px; margin: 0 auto; padding: 20px 28px 48px; min-width: 0; }

        .class-hero {
            height: 200px;
            border-radius: 16px;
            padding: 24px;
            color: #1f1f1f;
            background: linear-gradient(120deg, #d3e3fd 0%, #e8f0fe 60%, #fef7e0 100%);
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            margin-bottom: 22px;
        }
        .class-hero h1 { margin: 0 0 6px 0; font-size: 32px; font-weight: 500; }
        .class-hero p { margin: 0; font-size: 14px; color: #3c4043; }

        .stream-layout {
            display: grid;
            grid-template-columns: 210px 1fr;
            gap: 20px;
            align-items: start;
        }
        @media (max-width: 780px) {
            .stream-layout { grid-template-columns: 1fr; }
        }
        .left-stack { display: flex; flex-direction: column; gap: 14px; }
        .code-box, .upcoming-box {
            border: 1px solid #dadce0; border-radius: 12px; padding: 14px; background-color: #ffffff;
        }
        .code-box h4, .upcoming-box h4 { margin: 0 0 8px 0; font-size: 14px; font-weight: 600; }
        .code-value { font-size: 20px; font-weight: 700; color: #0b57d0; letter-spacing: 1.5px; }
        .upcoming-box p { margin: 0 0 10px 0; font-size: 12px; color: #5f6368; line-height: 1.45; }
        .upcoming-box a { color: #0b57d0; text-decoration: none; font-size: 12px; font-weight: 600; float: right; }

        .new-ann-btn {
            background-color: #c2e7ff; color: #001d35; border: none;
            border-radius: 999px; padding: 12px 20px; font-size: 13px; font-weight: 600;
            cursor: pointer; margin-bottom: 14px;
        }
        .panel-card {
            border: 1px solid #dadce0; border-radius: 12px; padding: 16px 18px;
            background-color: #ffffff; margin-bottom: 14px;
        }
        .ann-composer { display: none; margin-bottom: 16px; }
        .ann-composer.open { display: block; }
        .ann-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px; }
        .ann-author-wrap { display: flex; align-items: center; gap: 12px; }
        .ann-avatar {
            width: 36px; height: 36px; border-radius: 50%; background-color: #0b57d0;
            color: #ffffff; display: flex; align-items: center; justify-content: center;
            font-weight: 600; font-size: 14px;
        }
        .ann-text { margin: 0; font-size: 13px; line-height: 1.5; white-space: pre-line; color: #1f1f1f; }

        .cw-container { max-width: 820px; margin: 0 auto; }
        .cw-top-bar {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 22px; gap: 12px;
        }
        .create-pill-btn {
            background-color: #0b57d0; color: #ffffff; border: none;
            border-radius: 999px; padding: 10px 20px; font-size: 14px; font-weight: 600;
            cursor: pointer; display: inline-flex; align-items: center; gap: 8px;
        }
        .create-pill-btn:hover { background-color: #0842a0; }
        .collapse-link {
            border: none; background: transparent; color: #0b57d0;
            font-size: 13px; font-weight: 500; cursor: pointer; padding: 6px 10px; border-radius: 999px;
        }
        .collapse-link:hover { background-color: #f0f4f9; }
        .cw-form-box { display: none; margin-bottom: 20px; }
        .cw-form-box.open { display: block; }

        .topic-heading {
            font-size: 24px; font-weight: 400; color: #0b57d0;
            padding-bottom: 10px; border-bottom: 1px solid #dadce0;
            margin-bottom: 8px; display: flex; justify-content: space-between; align-items: center;
        }
        .cw-row {
            display: flex; justify-content: space-between; align-items: center;
            padding: 13px 12px; border-bottom: 1px solid #e0e3e7; gap: 12px;
        }
        .cw-row-left { display: flex; align-items: center; gap: 14px; min-width: 0; }
        .cw-doc-icon {
            width: 34px; height: 34px; border-radius: 50%; background-color: #d3e3fd;
            color: #0b57d0; display: inline-flex; align-items: center; justify-content: center;
            font-size: 15px; flex-shrink: 0;
        }
        .cw-row-title { font-size: 14px; font-weight: 500; color: #1f1f1f; }
        .cw-row-sub { font-size: 12px; color: #5f6368; margin-top: 2px; }
        .cw-row-right { display: flex; align-items: center; gap: 12px; font-size: 12px; color: #5f6368; white-space: nowrap; }

        .people-container { max-width: 780px; margin: 0 auto; }
        .people-section-head {
            display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid #0b57d0; padding-bottom: 12px; margin-top: 24px; margin-bottom: 6px;
        }
        .people-section-head h2 { margin: 0; font-size: 28px; font-weight: 400; color: #0b57d0; }
        .people-count { font-size: 13px; color: #444746; font-weight: 500; }
        .invite-icon-btn {
            width: 36px; height: 36px; border-radius: 50%; border: none;
            background: transparent; color: #444746; font-size: 17px; cursor: pointer;
            display: inline-flex; align-items: center; justify-content: center;
        }
        .invite-icon-btn:hover { background-color: #f0f4f9; color: #1f1f1f; }
        .person-row {
            display: flex; align-items: center; justify-content: space-between;
            padding: 12px 8px; border-bottom: 1px solid #e0e3e7; gap: 12px;
        }
        .person-info { display: flex; align-items: center; gap: 14px; min-width: 0; }
        .person-avatar {
            width: 34px; height: 34px; border-radius: 50%; background-color: #1967d2;
            color: #ffffff; font-size: 13px; font-weight: 600;
            display: inline-flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .person-avatar.invited-avatar {
            background-color: #dadce0;
            color: #ffffff;
        }
        .invited-label {
            font-size: 14px;
            color: #80868b;
            font-weight: 400;
        }
        .invited-tag {
            font-size: 13px;
            color: #80868b;
            margin-left: 4px;
        }
        .invite-action-group {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            flex-shrink: 0;
        }
        .btn-accept-invite {
            background-color: #0b57d0;
            color: #ffffff;
            border: none;
            border-radius: 999px;
            padding: 6px 16px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-accept-invite:hover { background-color: #0842a0; }
        .btn-cancel-invite {
            background-color: #ffffff;
            color: #444746;
            border: 1px solid #dadce0;
            border-radius: 999px;
            padding: 6px 16px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-cancel-invite:hover { background-color: #fce8e6; color: #b3261e; border-color: #f9dedc; }
        .people-toolbar {
            display: flex; justify-content: space-between; align-items: center;
            padding: 10px 8px; border-bottom: 1px solid #e0e3e7;
        }
        .actions-btn {
            border: 1px solid #dadce0; background-color: #f8f9fa; color: #5f6368;
            border-radius: 6px; padding: 6px 14px; font-size: 13px; cursor: pointer;
        }

        .invite-backdrop {
            display: none; position: fixed; inset: 0;
            background-color: rgba(31, 31, 31, 0.35); z-index: 60;
            align-items: center; justify-content: center; padding: 16px;
        }
        .invite-backdrop.open { display: flex; }
        .invite-modal {
            width: 100%; max-width: 490px; max-height: 85vh;
            background-color: #ffffff; border-radius: 24px;
            padding: 22px 24px 18px; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.22);
            display: flex; flex-direction: column;
        }
        .invite-modal h3 { margin: 0 0 6px 0; font-size: 20px; font-weight: 400; color: #1f1f1f; }
        .invite-sub { margin: 0 0 14px 0; font-size: 12px; color: #5f6368; }
        .invite-link-box {
            display: flex; align-items: center; justify-content: space-between; gap: 10px;
            border-bottom: 1px solid #dadce0; padding-bottom: 10px; margin-bottom: 12px;
        }
        .invite-link-text {
            font-size: 12px; color: #444746; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
        }
        .copy-link-btn {
            border: none; background: transparent; color: #444746; cursor: pointer;
            font-size: 15px; padding: 4px 8px; border-radius: 50%;
        }
        .copy-link-btn:hover { background-color: #f0f4f9; }
        .invite-search-input {
            width: 100%; border: none; border-bottom: 2px solid #0b57d0;
            border-radius: 0; padding: 8px 4px; margin-bottom: 10px; font-size: 14px; outline: none;
        }
        .candidate-list {
            overflow-y: auto; max-height: 270px; margin-bottom: 12px;
        }
        .candidate-item {
            display: flex; align-items: center; justify-content: space-between; gap: 12px;
            padding: 9px 8px; border-radius: 10px; cursor: pointer;
        }
        .candidate-item:hover { background-color: #f0f4f9; }
        .candidate-item.selected { background-color: #e8f0fe; }
        .invite-footer {
            display: flex; justify-content: flex-end; gap: 10px; padding-top: 6px;
        }
        .btn-text-cancel {
            border: none; background: transparent; color: #0b57d0;
            font-size: 13px; font-weight: 600; padding: 8px 14px; border-radius: 18px; cursor: pointer;
        }
        .btn-invite-submit {
            border: none; background-color: #0b57d0; color: #ffffff;
            font-size: 13px; font-weight: 600; padding: 8px 18px; border-radius: 18px; cursor: pointer;
        }
        .btn-invite-submit:disabled {
            background-color: #e0e3e7; color: #9aa0a6; cursor: default;
        }

        .grades-toolbar { margin-bottom: 14px; display: flex; align-items: center; gap: 12px; }
        .sort-btn {
            border: 1px solid #dadce0; background-color: #ffffff; color: #1f1f1f;
            border-radius: 6px; padding: 8px 14px; font-size: 13px; font-weight: 500; cursor: pointer;
        }
        .grades-table-wrap { overflow-x: auto; border: 1px solid #dadce0; border-radius: 8px; background-color: #ffffff; }
        .grades-table { width: 100%; border-collapse: collapse; min-width: 560px; }
        .grades-table th, .grades-table td {
            border: 1px solid #dadce0; padding: 12px 14px; text-align: left; font-size: 13px; vertical-align: middle;
        }
        .grades-table thead th { background-color: #ffffff; font-weight: 500; color: #1f1f1f; }
        .avg-row td { background-color: #f8f9fa; font-weight: 500; }
        .grade-score-green { color: #137333; font-weight: 600; }
        .grade-input {
            width: 64px; padding: 5px 8px; border: 1px solid #dadce0; border-radius: 6px; font-size: 13px; margin: 0;
        }

        input, textarea {
            width: 100%; padding: 9px 12px; border: 1px solid #dadce0;
            border-radius: 8px; margin-bottom: 10px; font-family: inherit; font-size: 13px;
        }
        .btn-blue {
            background-color: #0b57d0; color: #ffffff; border: none;
            border-radius: 18px; padding: 8px 18px; font-size: 13px; font-weight: 600; cursor: pointer;
        }
        .btn-delete {
            background: transparent; color: #b3261e; border: none;
            font-size: 12px; font-weight: 600; cursor: pointer; padding: 4px 8px; border-radius: 8px;
        }
        .btn-delete:hover { background-color: #fce8e6; }
        .meta { font-size: 12px; color: #5f6368; }
    </style>
</head>
<body>
<header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand-link">Classroom</a>
        <span style="color:#5f6368;">&rsaquo;</span>
        <span class="crumb-title">${classroom.className}</span>
    </div>

    <div class="nav-tabs">
        <a href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=stream"
           class="${activeTab == 'stream' ? 'active' : ''}">Stream</a>
        <a href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=classwork"
           class="${activeTab == 'classwork' ? 'active' : ''}">Classwork</a>
        <a href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=people"
           class="${activeTab == 'people' ? 'active' : ''}">People</a>
        <c:if test="${isTeacher}">
            <a href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=grades"
               class="${activeTab == 'grades' ? 'active' : ''}">Grades</a>
        </c:if>
    </div>

    <div style="font-size:12px; white-space:nowrap;">
        <strong>${currentUser.fullName}</strong>
        <c:if test="${isTeacher}"><span class="role-pill">Teacher</span></c:if>
        <c:if test="${isStudent}"><span class="role-pill">Student</span></c:if>
    </div>
</header>

<div class="shell">
    <jsp:include page="sidebar.jsp"/>

    <main class="main-area">
        <%-- 1. STREAM TAB --%>
        <c:if test="${activeTab == 'stream'}">
            <div class="class-hero">
                <h1>${classroom.className}</h1>
                <p>${classroom.subject} &bull; ${classroom.teacherName}</p>
            </div>

            <div class="stream-layout">
                <div class="left-stack">
                    <c:if test="${isTeacher}">
                        <div class="code-box">
                            <h4>Class code</h4>
                            <div class="code-value">${classroom.classCode}</div>
                        </div>
                    </c:if>

                    <aside class="upcoming-box">
                        <h4>Upcoming</h4>
                        <p>No work due soon</p>
                        <a href="${pageContext.request.contextPath}/classroom/${classroom.id}?tab=classwork">View all</a>
                        <div style="clear:both;"></div>
                    </aside>
                </div>

                <div>
                    <button type="button" class="new-ann-btn" onclick="toggleComposer()">&#9998; New announcement</button>

                    <div id="annComposer" class="panel-card ann-composer">
                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/posts" method="post" style="margin:0;">
                            <textarea name="message" rows="3" placeholder="Announce something to your class..." required></textarea>
                            <button type="submit" class="btn-blue">Post</button>
                        </form>
                    </div>

                    <c:forEach var="p" items="${posts}">
                        <article class="panel-card">
                            <div class="ann-header">
                                <div class="ann-author-wrap">
                                    <div class="ann-avatar">
                                        ${not empty p.authorName ? p.authorName.substring(0, 1) : 'U'}
                                    </div>
                                    <div>
                                        <div style="font-size:13px; font-weight:600;">${p.authorName}</div>
                                        <div class="meta">${p.createdAt}</div>
                                    </div>
                                </div>
                                <c:if test="${isTeacher}">
                                    <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/posts/${p.id}/delete" method="post" style="margin:0;">
                                        <button type="submit" class="btn-delete">Delete</button>
                                    </form>
                                </c:if>
                            </div>
                            <p class="ann-text">${p.message}</p>
                        </article>
                    </c:forEach>
                </div>
            </div>
        </c:if>

        <%-- 2. CLASSWORK TAB --%>
        <c:if test="${activeTab == 'classwork'}">
            <div class="cw-container">
                <div class="cw-top-bar">
                    <div>
                        <c:if test="${isTeacher}">
                            <button type="button" class="create-pill-btn" onclick="toggleCreateForm()">
                                <span>+</span>
                                <span>Create</span>
                            </button>
                        </c:if>
                    </div>
                    <button type="button" class="collapse-link" onclick="toggleTopicList()">&#8693; Collapse all</button>
                </div>

                <c:if test="${isTeacher}">
                    <div id="createAssignmentBox" class="panel-card cw-form-box">
                        <h3 style="margin:0 0 12px 0;">New Assignment</h3>
                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/assignments" method="post" style="margin:0;">
                            <input type="text" name="title" placeholder="Title" required />
                            <textarea name="description" rows="2" placeholder="Instructions (optional)"></textarea>
                            <input type="number" name="totalMarks" value="100" required />
                            <label class="meta">Due Date:</label>
                            <input type="datetime-local" name="dueDateStr" />
                            <button type="submit" class="btn-blue">Assign</button>
                        </form>
                    </div>
                </c:if>

                <div class="topic-heading">
                    <span>No topic</span>
                    <span style="font-size:14px; color:#5f6368; cursor:pointer;" onclick="toggleTopicList()">&#8963;</span>
                </div>

                <div id="topicItems">
                    <c:choose>
                        <c:when test="${empty assignments}">
                            <p class="meta" style="padding:14px 8px;">No assignments in this class yet.</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="a" items="${assignments}">
                                <div class="cw-row">
                                    <div class="cw-row-left">
                                        <span class="cw-doc-icon">&#128203;</span>
                                        <div>
                                            <div class="cw-row-title">${a.title}</div>
                                            <c:if test="${not empty a.description}">
                                                <div class="cw-row-sub">${a.description}</div>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="cw-row-right">
                                        <span>${not empty a.dueDate ? a.dueDate : 'Assigned'}</span>
                                        <span>&#8942;</span>
                                    </div>
                                </div>

                                <c:if test="${!isTeacher}">
                                    <div class="panel-card" style="margin-top:8px;">
                                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions" method="post" style="margin:0;">
                                            <input type="hidden" name="assignmentId" value="${a.id}" />
                                            <textarea name="answerText" rows="2" placeholder="Your work / answer..." required></textarea>
                                            <input type="text" name="fileLink" placeholder="Link (optional)" />
                                            <button type="submit" class="btn-blue">Turn in</button>
                                        </form>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:if>

        <%-- 3. PEOPLE TAB (TEACHER vs STUDENT + ACCEPT | CANCEL INVITE) --%>
        <c:if test="${activeTab == 'people'}">
            <div class="people-container">
                <div class="people-section-head">
                    <h2>Teachers</h2>
                    <c:if test="${isTeacher}">
                        <button type="button" class="invite-icon-btn" onclick="openInviteModal('teacher')" title="Invite teachers" aria-label="Invite teachers">
						    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
						        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
						        <circle cx="9" cy="7" r="4"/>
						        <line x1="19" y1="8" x2="19" y2="14"/>
						        <line x1="22" y1="11" x2="16" y2="11"/>
						    </svg>
						</button>
                    </c:if>
                </div>

                <div class="person-row">
                    <div class="person-info">
                        <span class="person-avatar">
                            ${not empty classroom.teacherName ? classroom.teacherName.substring(0, 1) : 'T'}
                        </span>
                        <span style="font-size:14px; font-weight:500;">${classroom.teacherName}</span>
                    </div>
                </div>

                <c:forEach var="inv" items="${invitedTeachers}">
                    <c:set var="isInvitedUser" value="${currentUser != null && ((currentUser.id != null && currentUser.id == inv.userId) || (currentUser.email != null && currentUser.email.equalsIgnoreCase(inv.email)))}"/>
                    <div class="person-row">
                        <div class="person-info">
                            <span class="person-avatar invited-avatar">&#128100;</span>
                            <span class="invited-label">
                                ${inv.email} <span class="invited-tag">(invited)</span>
                            </span>
                        </div>ြါ့

                        <c:if test="${isInvitedUser}">
                            <div class="invite-action-group">
                                <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/accept" method="post" style="margin:0;">
                                    <input type="hidden" name="targetUserId" value="${currentUser.id}" />
                                    <input type="hidden" name="role" value="teacher" />
                                    <button type="submit" class="btn-accept-invite">Accept</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/cancel" method="post" style="margin:0;">
                                    <input type="hidden" name="targetUserId" value="${inv.userId}" />
                                    <input type="hidden" name="role" value="teacher" />
                                    <button type="submit" class="btn-cancel-invite">Cancel</button>
                                </form>
                            </div>
                        </c:if>
                        <c:if test="${!isInvitedUser && isTeacher}">
                            <div class="invite-action-group">
                                <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/cancel" method="post" style="margin:0;">
                                    <input type="hidden" name="targetUserId" value="${inv.userId}" />
                                    <input type="hidden" name="role" value="teacher" />
                                    <button type="submit" class="btn-cancel-invite">Cancel</button>
                                </form>
                            </div>
                        </c:if>
                    </div>
                </c:forEach>

                <div class="people-section-head">
                    <h2>${isTeacher ? 'Students' : 'Classmates'}</h2>
                    <div style="display:flex; align-items:center; gap:14px;">
                        <span class="people-count">${not empty students ? students.size() : 0} students</span>
                        <c:if test="${isTeacher}">
                            <button type="button" class="invite-icon-btn" onclick="openInviteModal('student')" title="Invite students" aria-label="Invite students">
    							<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
								        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
								        <circle cx="9" cy="7" r="4"/>
								        <line x1="19" y1="8" x2="19" y2="14"/>
								        <line x1="22" y1="11" x2="16" y2="11"/>
								    </svg>
								</button>
                        </c:if>
                    </div>
                </div>

                <c:if test="${isTeacher}">
                    <div class="people-toolbar">
                        <div style="display:flex; align-items:center; gap:14px;">
                            <input type="checkbox" style="width:auto; margin:0;" />
                            <button type="button" class="actions-btn">Actions &#9662;</button>
                        </div>
                        <span class="meta" title="Sort">&#8645;</span>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${empty students && empty invitedStudents}">
                        <p class="meta" style="padding:14px 8px;">No students in this class yet.</p>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="st" items="${students}">
                            <div class="person-row">
                                <div class="person-info">
                                    <c:if test="${isTeacher}">
                                        <input type="checkbox" style="width:auto; margin:0;" />
                                    </c:if>
                                    <span class="person-avatar" style="background-color:#1e8e3e;">
                                        ${not empty st.student.fullName ? st.student.fullName.substring(0, 1) : 'S'}
                                    </span>
                                    <div>
                                        <div style="font-size:14px; font-weight:500;">${st.student.fullName}</div>
                                        <c:if test="${isTeacher}">
                                            <div class="meta">${st.student.email}</div>
                                        </c:if>
                                    </div>
                                </div>
                                <c:if test="${isTeacher}">
                                    <span style="color:#5f6368;">&#8942;</span>
                                </c:if>
                            </div>
                        </c:forEach>

                        <c:forEach var="invS" items="${invitedStudents}">
                            <c:set var="isInvitedStudentUser" value="${currentUser != null && ((currentUser.id != null && currentUser.id == invS.userId) || (currentUser.email != null && currentUser.email.equalsIgnoreCase(invS.email)))}"/>
                            <div class="person-row">
                                <div class="person-info">
                                    <span class="person-avatar invited-avatar">&#128100;</span>
                                    <span class="invited-label">
                                        ${invS.email} <span class="invited-tag">(invited)</span>
                                    </span>
                                </div>

                                <c:if test="${isInvitedStudentUser}">
                                    <div class="invite-action-group">
                                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/accept" method="post" style="margin:0;">
                                            <input type="hidden" name="targetUserId" value="${currentUser.id}" />
                                            <input type="hidden" name="role" value="student" />
                                            <button type="submit" class="btn-accept-invite">Accept</button>
                                        </form>
                                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/cancel" method="post" style="margin:0;">
                                            <input type="hidden" name="targetUserId" value="${invS.userId}" />
                                            <input type="hidden" name="role" value="student" />
                                            <button type="submit" class="btn-cancel-invite">Cancel</button>
                                        </form>
                                    </div>
                                </c:if>
                                <c:if test="${!isInvitedStudentUser && isTeacher}">
                                    <div class="invite-action-group">
                                        <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite/cancel" method="post" style="margin:0;">
                                            <input type="hidden" name="targetUserId" value="${invS.userId}" />
                                            <input type="hidden" name="role" value="student" />
                                            <button type="submit" class="btn-cancel-invite">Cancel</button>
                                        </form>
                                    </div>
                                </c:if>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>

            <div id="inviteModal" class="invite-backdrop" onclick="if(event.target === this) closeInviteModal()">
                <div class="invite-modal">
                    <h3 id="inviteModalTitle">Invite students</h3>
                    <p id="inviteModalDesc" class="invite-sub" style="display:none;">
                        Teachers you add can do everything you can, except delete the class.
                    </p>

                    <div id="inviteLinkRow" class="invite-link-box">
                        <div style="min-width:0;">
                            <div style="font-size:12px; font-weight:600; color:#1f1f1f;">Invite link</div>
                            <div id="inviteCodeDisplay" class="invite-link-text">
                                Class code: ${classroom.classCode}
                            </div>
                        </div>
                        <button type="button" class="copy-link-btn" onclick="copyClassCode()" title="Copy class code">&#128203;</button>
                    </div>

                    <form id="inviteForm" action="${pageContext.request.contextPath}/classroom/${classroom.id}/invite" method="post" style="margin:0; display:flex; flex-direction:column; flex:1; min-height:0;">
                        <input type="hidden" id="inviteRoleInput" name="role" value="student" />
                        <input type="hidden" id="selectedTargetUserId" name="targetUserId" value="" />

                        <input type="text" id="inviteSearchInput" class="invite-search-input"
                               placeholder="Type a name or email" oninput="filterInviteCandidates()" autocomplete="off" />

                        <div id="candidateList" class="candidate-list">
                            <c:forEach var="u" items="${users}">
                                <div class="candidate-item"
                                     data-userid="${u.id}"
                                     data-search="${u.fullName} ${u.email}"
                                     onclick="selectCandidate(this, '${u.id}')">
                                    <div style="display:flex; align-items:center; gap:12px; min-width:0;">
                                        <span class="person-avatar" style="background-color:#7b1fa2;">
                                            ${not empty u.fullName ? u.fullName.substring(0, 1) : 'U'}
                                        </span>
                                        <div style="min-width:0;">
                                            <div style="font-size:13px; font-weight:500; color:#1f1f1f;">${u.fullName}</div>
                                            <div class="meta" style="overflow:hidden; text-overflow:ellipsis;">${u.email}</div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="invite-footer">
                            <button type="button" class="btn-text-cancel" onclick="closeInviteModal()">Cancel</button>
                            <button type="submit" id="inviteSubmitBtn" class="btn-invite-submit" disabled>Invite</button>
                        </div>
                    </form>
                </div>
            </div>
        </c:if>

        <%-- 4. GRADES TAB (TEACHER) --%>
        <c:if test="${activeTab == 'grades' && isTeacher}">
            <div class="grades-toolbar">
                <button type="button" class="sort-btn" onclick="sortGradesTable()">Sort by last name &#9662;</button>
            </div>

            <div class="grades-table-wrap">
                <table id="gradesTable" class="grades-table">
                    <thead>
                        <tr>
                            <th style="width:230px;"></th>
                            <c:forEach var="a" items="${assignments}">
                                <th>
                                    <div class="meta">No due date</div>
                                    <div style="color:#0b57d0; font-weight:500; margin:2px 0;">${a.title}</div>
                                    <div class="meta">out of ${a.totalMarks}</div>
                                </th>
                            </c:forEach>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class="avg-row">
                            <td>
                                <span style="margin-right:10px;">&#128101;</span>
                                <span>Class average</span>
                            </td>
                            <c:forEach var="a" items="${assignments}">
                                <td></td>
                            </c:forEach>
                        </tr>

                        <c:forEach var="st" items="${students}">
                            <tr class="student-grade-row">
                                <td>
                                    <div style="display:flex; align-items:center; gap:10px;">
                                        <span class="person-avatar" style="width:30px; height:30px; font-size:12px;">
                                            ${not empty st.student.fullName ? st.student.fullName.substring(0, 1) : 'S'}
                                        </span>
                                        <span class="student-name-cell">${st.student.fullName}</span>
                                    </div>
                                </td>
                                <c:forEach var="a" items="${assignments}">
                                    <td>
                                        <c:set var="matchedSub" value="${null}"/>
                                        <c:forEach var="s" items="${submissions}">
                                            <c:if test="${s.assignmentTitle == a.title && s.studentName == st.student.fullName}">
                                                <c:set var="matchedSub" value="${s}"/>
                                            </c:if>
                                        </c:forEach>

                                        <c:choose>
                                            <c:when test="${matchedSub != null}">
                                                <form action="${pageContext.request.contextPath}/classroom/${classroom.id}/submissions/${matchedSub.id}/grade"
                                                      method="post" style="display:inline-flex; align-items:center; gap:4px; margin:0;">
                                                    <input type="number" name="marksGiven" value="${matchedSub.marksGiven}"
                                                           min="0" max="${a.totalMarks}" class="grade-input" required />
                                                    <span class="grade-score-green">/ ${a.totalMarks}</span>
                                                    <button type="submit" class="btn-blue" style="padding:4px 10px; font-size:11px;">Save</button>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="meta">__ / ${a.totalMarks}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </c:forEach>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </main>
</div>

<script>
    function toggleComposer() {
        var c = document.getElementById('annComposer');
        if (c) c.classList.toggle('open');
    }
    function toggleCreateForm() {
        var box = document.getElementById('createAssignmentBox');
        if (box) box.classList.toggle('open');
    }
    function toggleTopicList() {
        var list = document.getElementById('topicItems');
        if (!list) return;
        list.style.display = (list.style.display === 'none') ? 'block' : 'none';
    }
    function sortGradesTable() {
        var table = document.getElementById('gradesTable');
        if (!table) return;
        var tbody = table.querySelector('tbody');
        var rows = Array.from(tbody.querySelectorAll('tr.student-grade-row'));
        rows.sort(function (a, b) {
            var nameA = (a.querySelector('.student-name-cell') ? a.querySelector('.student-name-cell').textContent.trim() : '').toLowerCase();
            var nameB = (b.querySelector('.student-name-cell') ? b.querySelector('.student-name-cell').textContent.trim() : '').toLowerCase();
            return nameA.localeCompare(nameB);
        });
        rows.forEach(function (r) {
            tbody.appendChild(r);
        });
    }

    function openInviteModal(role) {
        var modal = document.getElementById('inviteModal');
        var title = document.getElementById('inviteModalTitle');
        var desc = document.getElementById('inviteModalDesc');
        var linkRow = document.getElementById('inviteLinkRow');
        var roleInput = document.getElementById('inviteRoleInput');
        var searchInput = document.getElementById('inviteSearchInput');
        var userInput = document.getElementById('selectedTargetUserId');
        var submitBtn = document.getElementById('inviteSubmitBtn');

        if (!modal) return;
        roleInput.value = role;
        userInput.value = '';
        if (submitBtn) submitBtn.disabled = true;
        if (searchInput) {
            searchInput.value = '';
            filterInviteCandidates();
        }
        document.querySelectorAll('.candidate-item').forEach(function (el) {
            el.classList.remove('selected');
        });

        if (role === 'teacher') {
            if (title) title.textContent = 'Invite teachers';
            if (desc) desc.style.display = 'block';
            if (linkRow) linkRow.style.display = 'none';
        } else {
            if (title) title.textContent = 'Invite students';
            if (desc) desc.style.display = 'none';
            if (linkRow) linkRow.style.display = 'flex';
        }

        modal.classList.add('open');
        if (searchInput) setTimeout(function () { searchInput.focus(); }, 40);
    }

    function closeInviteModal() {
        var modal = document.getElementById('inviteModal');
        if (modal) modal.classList.remove('open');
    }

    function selectCandidate(el, userId) {
        document.querySelectorAll('.candidate-item').forEach(function (item) {
            item.classList.remove('selected');
        });
        el.classList.add('selected');
        var userInput = document.getElementById('selectedTargetUserId');
        var submitBtn = document.getElementById('inviteSubmitBtn');
        if (userInput) userInput.value = userId;
        if (submitBtn) submitBtn.disabled = false;
    }

    function filterInviteCandidates() {
        var input = document.getElementById('inviteSearchInput');
        var q = (input ? input.value : '').trim().toLowerCase();
        document.querySelectorAll('.candidate-item').forEach(function (item) {
            var hay = (item.getAttribute('data-search') || '').toLowerCase();
            item.style.display = (!q || hay.indexOf(q) !== -1) ? 'flex' : 'none';
        });
    }

    function copyClassCode() {
        var code = '${classroom.classCode}';
        if (navigator.clipboard && code) {
            navigator.clipboard.writeText(code).catch(function () {});
        }
    }
</script>
</body>
</html>