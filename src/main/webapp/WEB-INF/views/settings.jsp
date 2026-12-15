<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settings - Classroom</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
            background-color: #f8f9fa;
            color: #1f1f1f;
        }
        .shell {
            display: flex;
            align-items: flex-start;
            min-height: calc(100vh - 64px);
        }
        .main-area {
            flex: 1;
            max-width: 780px;
            margin: 0 auto;
            padding: 28px 24px 56px;
            min-width: 0;
        }
        .page-head {
            margin-bottom: 22px;
        }
        .page-head h1 {
            margin: 0 0 4px 0;
            font-size: 26px;
            font-weight: 500;
            color: #1f1f1f;
        }
        .page-head p {
            margin: 0;
            font-size: 13.5px;
            color: #5f6368;
        }
        .alert-ok {
            background-color: #e6f4ea;
            color: #137333;
            border: 1px solid #ceead6;
            padding: 11px 14px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 18px;
        }
        .alert-err {
            background-color: #fce8e6;
            color: #b3261e;
            border: 1px solid #fad2cf;
            padding: 11px 14px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 18px;
        }
        .settings-card {
            background-color: #ffffff;
            border: 1px solid #dadce0;
            border-radius: 16px;
            padding: 22px 24px;
            margin-bottom: 20px;
        }
        .settings-card h2 {
            margin: 0 0 4px 0;
            font-size: 18px;
            font-weight: 600;
            color: #1f1f1f;
        }
        .settings-sub {
            margin: 0 0 18px 0;
            font-size: 13px;
            color: #5f6368;
        }
        .profile-row {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 18px;
            padding-bottom: 16px;
            border-bottom: 1px solid #eceff1;
        }
        .profile-avatar {
            width: 52px;
            height: 52px;
            border-radius: 50%;
            background-color: #1967d2;
            color: #ffffff;
            font-size: 20px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-transform: uppercase;
            flex-shrink: 0;
        }
        .field-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 16px;
        }
        @media (max-width: 600px) {
            .field-grid { grid-template-columns: 1fr; }
        }
        .field-group label {
            display: block;
            font-size: 12.5px;
            font-weight: 600;
            color: #3c4043;
            margin-bottom: 6px;
        }
        .field-group input[type="text"],
        .field-group input[type="email"] {
            width: 100%;
            height: 40px;
            padding: 0 12px;
            border: 1px solid #dadce0;
            border-radius: 9px;
            font-size: 13.5px;
            font-family: inherit;
            color: #1f1f1f;
            background-color: #ffffff;
            outline: none;
        }
        .field-group input:focus {
            border-color: #0b57d0;
            box-shadow: 0 0 0 3px rgba(11, 87, 208, 0.12);
        }
        .field-group input[readonly] {
            background-color: #f1f3f4;
            color: #5f6368;
            cursor: not-allowed;
        }
        .mode-group {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 18px;
        }
        .mode-pill {
            position: relative;
            cursor: pointer;
        }
        .mode-pill input {
            position: absolute;
            opacity: 0;
            width: 0;
            height: 0;
        }
        .mode-pill span {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            border-radius: 999px;
            border: 1px solid #dadce0;
            background-color: #ffffff;
            color: #444746;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.15s ease;
        }
        .mode-pill input:checked + span {
            background-color: #e8f0fe;
            border-color: #0b57d0;
            color: #0b57d0;
        }

        /* Toggle Switch Rows */
        .toggle-list {
            display: flex;
            flex-direction: column;
        }
        .toggle-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 13px 0;
            border-bottom: 1px solid #eceff1;
        }
        .toggle-row:last-child {
            border-bottom: none;
        }
        .toggle-title {
            font-size: 14px;
            font-weight: 500;
            color: #1f1f1f;
        }
        .toggle-desc {
            font-size: 12px;
            color: #5f6368;
            margin-top: 2px;
        }
        .switch {
            position: relative;
            display: inline-block;
            width: 42px;
            height: 24px;
            flex-shrink: 0;
        }
        .switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }
        .slider {
            position: absolute;
            cursor: pointer;
            inset: 0;
            background-color: #dadce0;
            border-radius: 999px;
            transition: background-color 0.18s ease;
        }
        .slider::before {
            content: "";
            position: absolute;
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background-color: #ffffff;
            border-radius: 50%;
            box-shadow: 0 1px 3px rgba(0,0,0,0.25);
            transition: transform 0.18s ease;
        }
        .switch input:checked + .slider {
            background-color: #0b57d0;
        }
        .switch input:checked + .slider::before {
            transform: translateX(18px);
        }

        /* Per-class mute list */
        .class-mute-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 11px 12px;
            border: 1px solid #e0e3e7;
            border-radius: 10px;
            margin-bottom: 8px;
            background-color: #fafbfc;
        }
        .class-mute-left {
            display: flex;
            align-items: center;
            gap: 12px;
            min-width: 0;
        }
        .class-badge {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background-color: #0f9d58;
            color: #ffffff;
            font-size: 13px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            text-transform: uppercase;
        }
        .mute-checkbox-lbl {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            font-size: 12.5px;
            font-weight: 600;
            color: #b3261e;
            cursor: pointer;
            white-space: nowrap;
        }
        .card-actions {
            display: flex;
            justify-content: flex-end;
            margin-top: 16px;
        }
        .btn-blue {
            background-color: #0b57d0;
            color: #ffffff;
            border: none;
            border-radius: 999px;
            padding: 9px 22px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-blue:hover {
            background-color: #0842a0;
        }
    </style>
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="shell">
    <jsp:include page="sidebar.jsp"/>

    <main class="main-area">
        <div class="page-head">
            <h1>Settings</h1>
            <p>Manage your profile, home view, and notification preferences.</p>
        </div>

        <c:if test="${not empty settingsSavedMsg}">
            <div class="alert-ok"><c:out value="${settingsSavedMsg}"/></div>
        </c:if>
        <c:if test="${not empty settingsErrorMsg}">
            <div class="alert-err"><c:out value="${settingsErrorMsg}"/></div>
        </c:if>

        <%-- 1. PROFILE SECTION --%>
        <section class="settings-card">
            <h2>Profile</h2>
            <p class="settings-sub">Update how your name appears to teachers and classmates.</p>

            <div class="profile-row">
                <div class="profile-avatar">
                    ${not empty currentUser.fullName ? fn:substring(currentUser.fullName, 0, 1) : 'U'}
                </div>
                <div>
                    <div style="font-size:15px; font-weight:600;"><c:out value="${currentUser.fullName}"/></div>
                    <div style="font-size:13px; color:#5f6368;"><c:out value="${currentUser.email}"/></div>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/classroom/settings/profile" method="post" style="margin:0;">
                <div class="field-grid">
                    <div class="field-group">
                        <label for="profileFullName">Full Name</label>
                        <input type="text" id="profileFullName" name="fullName"
                               value="<c:out value='${currentUser.fullName}'/>" required />
                    </div>
                    <div class="field-group">
                        <label for="profileEmail">Email Address</label>
                        <input type="email" id="profileEmail" value="<c:out value='${currentUser.email}'/>" readonly />
                    </div>
                </div>
                <div class="card-actions">
                    <button type="submit" class="btn-blue">Save Profile</button>
                </div>
            </form>
        </section>

        <%-- 2. PREFERENCES & NOTIFICATIONS SECTION --%>
        <form action="${pageContext.request.contextPath}/classroom/settings/preferences" method="post" style="margin:0;">
            <section class="settings-card">
                <h2>Home Screen</h2>
                <p class="settings-sub">Choose which tab opens first when you visit Classroom.</p>

                <div class="mode-group">
                    <label class="mode-pill">
                        <input type="radio" name="defaultHomeMode" value="enrolled"
                               ${settings.defaultHomeMode != 'teaching' ? 'checked' : ''} />
                        <span>Enrolled classes</span>
                    </label>
                    <label class="mode-pill">
                        <input type="radio" name="defaultHomeMode" value="teaching"
                               ${settings.defaultHomeMode == 'teaching' ? 'checked' : ''} />
                        <span>Teaching classes</span>
                    </label>
                </div>
            </section>

            <section class="settings-card">
                <h2>Notifications</h2>
                <p class="settings-sub">Turn off specific notification types you don't want to receive.</p>

                <div class="toggle-list">
                    <div class="toggle-row">
                        <div>
                            <div class="toggle-title">Announcements</div>
                            <div class="toggle-desc">When a teacher or classmate posts an announcement in Stream</div>
                        </div>
                        <label class="switch">
                            <input type="checkbox" name="notifyAnnouncements" value="true"
                                   ${settings.notifyAnnouncements ? 'checked' : ''} />
                            <span class="slider"></span>
                        </label>
                    </div>

                    <div class="toggle-row">
                        <div>
                            <div class="toggle-title">Assignments &amp; Submissions</div>
                            <div class="toggle-desc">New assignments posted or student work submitted</div>
                        </div>
                        <label class="switch">
                            <input type="checkbox" name="notifyAssignments" value="true"
                                   ${settings.notifyAssignments ? 'checked' : ''} />
                            <span class="slider"></span>
                        </label>
                    </div>

                    <div class="toggle-row">
                        <div>
                            <div class="toggle-title">Grades &amp; Auto-grading</div>
                            <div class="toggle-desc">When your teacher grades or auto-grades your submission</div>
                        </div>
                        <label class="switch">
                            <input type="checkbox" name="notifyGrades" value="true"
                                   ${settings.notifyGrades ? 'checked' : ''} />
                            <span class="slider"></span>
                        </label>
                    </div>

                    <div class="toggle-row">
                        <div>
                            <div class="toggle-title">Comments &amp; Replies</div>
                            <div class="toggle-desc">When someone comments on your post or replies to your comment</div>
                        </div>
                        <label class="switch">
                            <input type="checkbox" name="notifyComments" value="true"
                                   ${settings.notifyComments ? 'checked' : ''} />
                            <span class="slider"></span>
                        </label>
                    </div>
                </div>
            </section>

            <section class="settings-card">
                <h2>Class Notifications</h2>
                <p class="settings-sub">Mute individual classes to stop receiving alerts from them.</p>

                <c:choose>
                    <c:when test="${empty classes}">
                        <div style="font-size:13px; color:#5f6368;">You are not in any classes yet.</div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="c" items="${classes}">
                            <div class="class-mute-row">
                                <div class="class-mute-left">
                                    <span class="class-badge">
                                        ${not empty c.className ? fn:substring(c.className, 0, 1) : 'C'}
                                    </span>
                                    <div style="min-width:0;">
                                        <div style="font-size:14px; font-weight:600; color:#1f1f1f;">
                                            <c:out value="${c.className}"/>
                                        </div>
                                        <div style="font-size:12px; color:#5f6368;">
                                            <c:out value="${c.subject}"/> &bull; <c:out value="${c.teacherName}"/>
                                        </div>
                                    </div>
                                </div>
                                <label class="mute-checkbox-lbl">
                                    <input type="checkbox" name="mutedClassIds" value="${c.id}"
                                           ${mutedClassSet.contains(c.id) ? 'checked' : ''} />
                                    <span>Mute class</span>
                                </label>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>

                <div class="card-actions">
                    <button type="submit" class="btn-blue">Save Preferences</button>
                </div>
            </section>
        </form>
    </main>
</div>

</body>
</html>