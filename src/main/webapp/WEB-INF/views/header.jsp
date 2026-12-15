<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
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
    .top-left {
        display: flex;
        align-items: center;
        gap: 12px;
        min-width: 0;
    }
    .icon-btn {
        width: 38px;
        height: 38px;
        border-radius: 50%;
        border: none;
        background: transparent;
        color: #444746;
        font-size: 20px;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }
    .icon-btn:hover {
        background-color: #f0f4f9;
    }
    .brand {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        text-decoration: none;
        color: #444746;
        font-size: 22px;
        font-weight: 400;
        white-space: nowrap;
        flex-shrink: 0;
    }
    .brand-box {
        width: 34px;
        height: 34px;
        border-radius: 8px;
        background-color: #0f9d58;
        color: #ffffff;
        font-size: 17px;
        font-weight: 700;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }
    .brand-box svg {
        width: 19px;
        height: 19px;
        stroke: currentColor;
        fill: none;
        stroke-width: 2;
        stroke-linecap: round;
        stroke-linejoin: round;
    }
    .crumb-sep {
        color: #5f6368;
        font-size: 18px;
        flex-shrink: 0;
    }
    .crumb-title {
        font-size: 18px;
        font-weight: 400;
        color: #444746;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .top-right {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 13px;
        flex-shrink: 0;
    }
    .profile-wrap {
        position: relative;
        display: inline-block;
    }
    .avatar-circle-btn {
        width: 38px;
        height: 38px;
        border-radius: 50%;
        background-color: #1967d2;
        color: #ffffff;
        font-size: 15px;
        font-weight: 600;
        border: 2px solid #c2e7ff;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        text-transform: uppercase;
        transition: box-shadow 0.15s ease, transform 0.15s ease;
    }
    .avatar-circle-btn:hover {
        box-shadow: 0 2px 8px rgba(25, 103, 210, 0.28);
    }
    .profile-menu {
        display: none;
        position: absolute;
        right: 0;
        top: 46px;
        width: 268px;
        background-color: #ffffff;
        border: 1px solid #dadce0;
        border-radius: 16px;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.16);
        padding: 8px 0;
        z-index: 60;
    }
    .profile-menu.open {
        display: block;
    }
    .profile-header {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 10px 16px 12px;
        border-bottom: 1px solid #e0e3e7;
    }
    .profile-avatar {
        width: 38px;
        height: 38px;
        border-radius: 50%;
        background-color: #1967d2;
        color: #ffffff;
        font-size: 15px;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        text-transform: uppercase;
    }
    .profile-meta {
        min-width: 0;
    }
    .profile-name {
        font-size: 14px;
        font-weight: 600;
        color: #1f1f1f;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .profile-email {
        font-size: 12px;
        color: #5f6368;
        margin-top: 2px;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .profile-menu-btn {
        width: 100%;
        border: none;
        background: transparent;
        padding: 10px 16px;
        text-align: left;
        font-size: 13px;
        font-weight: 500;
        color: #1f1f1f;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 8px;
    }
    .profile-menu-btn:hover {
        background-color: #f0f4f9;
    }
    .menu-item-left {
        display: inline-flex;
        align-items: center;
        gap: 10px;
    }
    .menu-item-icon {
        width: 17px;
        height: 17px;
        stroke: currentColor;
        fill: none;
        stroke-width: 1.85;
        stroke-linecap: round;
        stroke-linejoin: round;
        flex-shrink: 0;
    }
    .switch-chevron-svg {
        width: 16px;
        height: 16px;
        stroke: #5f6368;
        fill: none;
        stroke-width: 2;
        stroke-linecap: round;
        stroke-linejoin: round;
        flex-shrink: 0;
        transition: transform 0.18s ease;
    }
    .switch-chevron-svg.rotated {
        transform: rotate(180deg);
    }
    .switch-list {
        display: none;
        background-color: #f8f9fa;
        border-top: 1px solid #eceff1;
        border-bottom: 1px solid #eceff1;
        max-height: 190px;
        overflow-y: auto;
        padding: 4px 0;
    }
    .switch-list.open {
        display: block;
    }
    .switch-empty {
        padding: 10px 16px;
        font-size: 12px;
        color: #5f6368;
    }
    .switch-user-item {
        width: 100%;
        border: none;
        background: transparent;
        padding: 8px 16px;
        text-align: left;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .switch-user-item:hover {
        background-color: #e8f0fe;
    }
    .switch-mini-avatar {
        width: 26px;
        height: 26px;
        border-radius: 50%;
        background-color: #1e8e3e;
        color: #ffffff;
        font-size: 11px;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        text-transform: uppercase;
    }
    .switch-user-text {
        min-width: 0;
    }
    .switch-user-name {
        font-size: 12px;
        font-weight: 600;
        color: #1f1f1f;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .switch-user-email {
        font-size: 11px;
        color: #5f6368;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .profile-divider {
        height: 1px;
        background-color: #e0e3e7;
        margin: 4px 0;
    }
    .profile-logout-link {
        display: flex;
        align-items: center;
        gap: 10px;
        width: 100%;
        padding: 10px 16px;
        text-decoration: none;
        color: #b3261e;
        font-size: 13px;
        font-weight: 600;
    }
    .profile-logout-link:hover {
        background-color: #fce8e6;
    }

    /* Profile Feedback Toast */
    .profile-toast {
        position: fixed;
        right: 22px;
        bottom: 22px;
        padding: 11px 16px;
        border-radius: 10px;
        font-size: 13px;
        font-weight: 500;
        color: #ffffff;
        background-color: #1f1f1f;
        box-shadow: 0 6px 18px rgba(0, 0, 0, 0.2);
        z-index: 95;
        transition: opacity 0.25s ease;
    }
    .profile-toast.error {
        background-color: #b3261e;
    }

    /* Edit Name Modal */
    .profile-modal-backdrop {
        display: none;
        position: fixed;
        inset: 0;
        background-color: rgba(31, 31, 31, 0.38);
        z-index: 80;
        align-items: center;
        justify-content: center;
        padding: 16px;
    }
    .profile-modal-backdrop.open {
        display: flex;
    }
    .profile-modal-card {
        width: 100%;
        max-width: 400px;
        background-color: #ffffff;
        border-radius: 20px;
        padding: 22px 24px;
        box-shadow: 0 10px 28px rgba(0, 0, 0, 0.2);
    }
    .profile-modal-head {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 14px;
    }
    .profile-modal-head h3 {
        margin: 0;
        font-size: 18px;
        font-weight: 500;
        color: #1f1f1f;
    }
    .profile-field-label {
        display: block;
        font-size: 12px;
        font-weight: 600;
        color: #444746;
        margin-bottom: 4px;
    }
    .profile-modal-card input {
        width: 100%;
        height: 38px;
        border: 1px solid #dadce0;
        border-radius: 8px;
        padding: 0 12px;
        margin-bottom: 12px;
        font-size: 13px;
        color: #1f1f1f;
    }
    .profile-modal-card input[readonly] {
        background-color: #f1f3f4;
        color: #5f6368;
        cursor: not-allowed;
    }
    .modal-pw-wrap {
        position: relative;
        margin-bottom: 12px;
    }
    .modal-pw-wrap input {
        margin-bottom: 0;
        padding-right: 40px;
    }
    .modal-eye-btn {
        position: absolute;
        right: 6px;
        top: 50%;
        transform: translateY(-50%);
        width: 30px;
        height: 30px;
        border: none;
        background: transparent;
        color: #5f6368;
        border-radius: 50%;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }
    .modal-eye-btn:hover {
        background-color: #e8eaed;
        color: #1f1f1f;
    }
    .modal-eye-btn svg {
        width: 18px;
        height: 18px;
        stroke: currentColor;
        fill: none;
        stroke-width: 1.9;
        stroke-linecap: round;
        stroke-linejoin: round;
    }
    .profile-modal-actions {
        display: flex;
        justify-content: flex-end;
        gap: 8px;
        margin-top: 6px;
    }
    .btn-prof-cancel {
        background: transparent;
        color: #444746;
        border: none;
        border-radius: 18px;
        padding: 8px 14px;
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
    }
    .btn-prof-save {
        background-color: #0b57d0;
        color: #ffffff;
        border: none;
        border-radius: 18px;
        padding: 8px 18px;
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
    }

    /* Notification Bell & Dropdown */
    .notif-wrap {
        position: relative;
        display: inline-flex;
        align-items: center;
        flex-shrink: 0;
    }
    .notif-btn {
        position: relative;
        width: 38px;
        height: 38px;
        border-radius: 50%;
        border: none;
        background: transparent;
        color: #444746;
        font-size: 18px;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }
    .notif-btn:hover {
        background-color: #f0f4f9;
    }
    .notif-badge {
        position: absolute;
        top: 2px;
        right: 2px;
        min-width: 17px;
        height: 17px;
        border-radius: 999px;
        background-color: #b3261e;
        color: #ffffff;
        font-size: 10px;
        font-weight: 700;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 0 4px;
    }
    .notif-dropdown {
        display: none;
        position: absolute;
        right: 0;
        top: 46px;
        width: 340px;
        max-height: 420px;
        overflow-y: auto;
        background-color: #ffffff;
        border: 1px solid #dadce0;
        border-radius: 14px;
        box-shadow: 0 10px 28px rgba(0, 0, 0, 0.18);
        z-index: 65;
        padding: 8px 0;
    }
    .notif-dropdown.open {
        display: block;
    }
    .notif-head {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 8px 14px;
        border-bottom: 1px solid #e0e3e7;
        font-size: 13px;
        font-weight: 600;
    }
    .notif-item-btn {
        width: 100%;
        border: none;
        background: transparent;
        text-align: left;
        padding: 10px 14px;
        cursor: pointer;
        border-bottom: 1px solid #f1f3f4;
        display: block;
    }
    .notif-item-btn.unread {
        background-color: #e8f0fe;
    }
    .notif-item-btn:hover {
        background-color: #f0f4f9;
    }
</style>

<header class="topbar">
    <div class="top-left">
        <button type="button" class="icon-btn" onclick="toggleSidebar()" title="Main menu">&#9776;</button>
        <a href="${pageContext.request.contextPath}/classroom" class="brand">
            <span class="brand-box" aria-hidden="true">
                <svg viewBox="0 0 24 24">
                    <path d="M22 10L12 5 2 10l10 5 10-5z"/>
                    <path d="M6 12v5c0 1.7 2.7 3 6 3s6-1.3 6-3v-5"/>
                </svg>
            </span>
            <span>Classroom</span>
        </a>
        <c:if test="${not empty headerSubTitle}">
            <span class="crumb-sep">&rsaquo;</span>
            <span class="crumb-title">${headerSubTitle}</span>
        </c:if>
    </div>

    <div class="top-right">
        <c:if test="${not empty headerExtraRight}">
            ${headerExtraRight}
        </c:if>

        <c:if test="${not empty currentUser}">
            <div class="notif-wrap" onclick="event.stopPropagation()">
                <button type="button" class="notif-btn" onclick="toggleNotifDropdown(event)" title="Notifications" aria-label="Notifications">
                    &#128276;
                    <c:if test="${unreadNotificationCount > 0}">
                        <span class="notif-badge">${unreadNotificationCount}</span>
                    </c:if>
                </button>

                <div id="notifDropdown" class="notif-dropdown">
                    <div class="notif-head">
                        <span>Notifications</span>
                        <c:if test="${not empty notifications}">
                            <div style="display:inline-flex; align-items:center; gap:10px;">
                                <c:if test="${unreadNotificationCount > 0}">
                                    <form action="${pageContext.request.contextPath}/classroom/notifications/read-all" method="post" style="margin:0;">
                                        <input type="hidden" name="redirectUrl" value="/classroom" />
                                        <button type="submit" style="border:none; background:transparent; color:#0b57d0; font-size:11px; font-weight:600; cursor:pointer; width:auto; margin:0; padding:0;">
                                            Mark all read
                                        </button>
                                    </form>
                                </c:if>
                                <form action="${pageContext.request.contextPath}/classroom/notifications/delete-all" method="post" style="margin:0;">
                                    <input type="hidden" name="redirectUrl" value="/classroom" />
                                    <button type="submit" style="border:none; background:transparent; color:#b3261e; font-size:11px; font-weight:600; cursor:pointer; width:auto; margin:0; padding:0;">
                                        Delete
                                    </button>
                                </form>
                            </div>
                        </c:if>
                    </div>

                    <c:choose>
                        <c:when test="${empty notifications}">
                            <div style="font-size:12px; color:#5f6368; padding:16px; text-align:center;">No notifications yet.</div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="n" items="${notifications}">
                                <form action="${pageContext.request.contextPath}/classroom/notifications/${n.id}/read" method="post" style="margin:0;">
                                    <input type="hidden" name="redirectUrl" value="${n.linkUrl}" />
                                    <button type="submit" class="notif-item-btn ${!n.read ? 'unread' : ''}">
                                        <div style="font-size:12px; color:#1f1f1f; font-weight:${!n.read ? '600' : '400'};">
                                            <c:out value="${n.message}"/>
                                        </div>
                                        <div style="font-size:11px; color:#5f6368; margin-top:2px;">${n.formattedCreatedAt}</div>
                                    </button>
                                </form>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <div class="profile-wrap" onclick="event.stopPropagation()">
                <button type="button"
                        class="avatar-circle-btn"
                        onclick="toggleProfileMenu(event)"
                        title="${currentUser.fullName} (${currentUser.email})"
                        aria-label="Account profile menu">
                    ${not empty currentUser.fullName ? fn:substring(currentUser.fullName, 0, 1) : 'U'}
                </button>

                <div id="profileDropdownMenu" class="profile-menu">
                    <div class="profile-header">
                        <div class="profile-avatar">
                            ${not empty currentUser.fullName ? fn:substring(currentUser.fullName, 0, 1) : 'U'}
                        </div>
                        <div class="profile-meta">
                            <div class="profile-name">${currentUser.fullName}</div>
                            <c:if test="${not empty currentUser.email}">
                                <div class="profile-email">${currentUser.email}</div>
                            </c:if>
                        </div>
                    </div>

                    <button type="button" class="profile-menu-btn" onclick="openEditProfileModal()">
                        <span class="menu-item-left">
                            <svg class="menu-item-icon" viewBox="0 0 24 24" aria-hidden="true">
                                <path d="M12 20h9"/>
                                <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/>
                            </svg>
                            <span>Edit profile</span>
                        </span>
                    </button>

                    <button type="button" class="profile-menu-btn" onclick="toggleSwitchAccountList(event)">
                        <span class="menu-item-left">
                            <svg class="menu-item-icon" viewBox="0 0 24 24" aria-hidden="true">
                                <path d="M7 16V4m0 0L3 8m4-4l4 4"/>
                                <path d="M17 8v12m0 0l4-4m-4 4l-4-4"/>
                            </svg>
                            <span>Switch account</span>
                        </span>
                        <svg id="switchArrow" class="switch-chevron-svg" viewBox="0 0 24 24" aria-hidden="true">
                            <polyline points="6 9 12 15 18 9"/>
                        </svg>
                    </button>

                    <div id="switchAccountList" class="switch-list">
                        <c:set var="otherUserCount" value="0"/>
                        <c:forEach var="u" items="${users}">
                            <c:if test="${u.id != currentUser.id}">
                                <c:set var="otherUserCount" value="${otherUserCount + 1}"/>
                                <form action="${pageContext.request.contextPath}/classroom/switch-user" method="post" style="margin:0;">
                                    <input type="hidden" name="userId" value="${u.id}" />
                                    <button type="submit" class="switch-user-item">
                                        <span class="switch-mini-avatar">
                                            ${not empty u.fullName ? fn:substring(u.fullName, 0, 1) : 'U'}
                                        </span>
                                        <span class="switch-user-text">
                                            <div class="switch-user-name">${u.fullName}</div>
                                            <div class="switch-user-email">${u.email}</div>
                                        </span>
                                    </button>
                                </form>
                            </c:if>
                        </c:forEach>
                        <c:if test="${otherUserCount == 0}">
                            <div class="switch-empty">No other accounts</div>
                        </c:if>
                    </div>

                    <div class="profile-divider"></div>

                    <a href="${pageContext.request.contextPath}/logout" class="profile-logout-link">
                        <svg class="menu-item-icon" viewBox="0 0 24 24" aria-hidden="true">
                            <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                            <polyline points="16 17 21 12 16 7"/>
                            <line x1="21" y1="12" x2="9" y2="12"/>
                        </svg>
                        <span>Logout</span>
                    </a>
                </div>
            </div>
        </c:if>
    </div>
</header>

<c:if test="${not empty currentUser}">
    <div id="editProfileModal" class="profile-modal-backdrop" onclick="if(event.target === this) closeEditProfileModal()">
        <div class="profile-modal-card">
            <div class="profile-modal-head">
                <h3>Edit profile</h3>
                <button type="button" class="icon-btn" onclick="closeEditProfileModal()">&times;</button>
            </div>
            <form action="${pageContext.request.contextPath}/profile/update" method="post" style="margin:0;">
                <label class="profile-field-label">Full Name</label>
                <input type="text" name="fullName" value="${currentUser.fullName}" required />

                <label class="profile-field-label">Email</label>
                <input type="email" value="${currentUser.email}" readonly tabindex="-1" />

                <label class="profile-field-label">Password</label>
                <div class="modal-pw-wrap">
                    <c:set var="displayPw" value=""/>
                    <c:catch var="pwErr">
                        <c:set var="displayPw" value="${currentUser.password}"/>
                    </c:catch>
                    <input type="password" id="editModalPasswordInput" value="${not empty displayPw ? displayPw : '********'}" readonly tabindex="-1" />
                    <button type="button" class="modal-eye-btn" onclick="toggleModalPasswordVisibility('editModalPasswordInput', this)" title="Show password" aria-label="Show or hide password">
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

                <div class="profile-modal-actions">
                    <button type="button" class="btn-prof-cancel" onclick="closeEditProfileModal()">Cancel</button>
                    <button type="submit" class="btn-prof-save">Save</button>
                </div>
            </form>
        </div>
    </div>
</c:if>

<c:if test="${not empty profileSuccessMsg}">
    <div id="profileToast" class="profile-toast"><c:out value="${profileSuccessMsg}"/></div>
</c:if>
<c:if test="${not empty profileErrorMsg}">
    <div id="profileToast" class="profile-toast error"><c:out value="${profileErrorMsg}"/></div>
</c:if>

<script>
    function toggleNotifDropdown(event) {
        if (event) event.stopPropagation();
        var profileMenu = document.getElementById('profileDropdownMenu');
        if (profileMenu) profileMenu.classList.remove('open');
        var dd = document.getElementById('notifDropdown');
        if (dd) dd.classList.toggle('open');
    }

    function toggleProfileMenu(event) {
        if (event) event.stopPropagation();
        var dd = document.getElementById('notifDropdown');
        if (dd) dd.classList.remove('open');
        var menu = document.getElementById('profileDropdownMenu');
        if (menu) menu.classList.toggle('open');
    }

    function toggleSwitchAccountList(event) {
        if (event) event.stopPropagation();
        var list = document.getElementById('switchAccountList');
        var arrow = document.getElementById('switchArrow');
        if (!list) return;
        var isOpen = list.classList.toggle('open');
        if (arrow) {
            if (isOpen) arrow.classList.add('rotated');
            else arrow.classList.remove('rotated');
        }
    }

    function openEditProfileModal() {
        var menu = document.getElementById('profileDropdownMenu');
        if (menu) menu.classList.remove('open');
        var modal = document.getElementById('editProfileModal');
        if (modal) modal.classList.add('open');
    }

    function closeEditProfileModal() {
        var modal = document.getElementById('editProfileModal');
        if (modal) modal.classList.remove('open');
        var pwInput = document.getElementById('editModalPasswordInput');
        if (pwInput) pwInput.type = 'password';
        var eyeOpen = document.querySelector('.modal-eye-btn .icon-eye');
        var eyeOff = document.querySelector('.modal-eye-btn .icon-eye-off');
        if (eyeOpen) eyeOpen.style.display = 'block';
        if (eyeOff) eyeOff.style.display = 'none';
    }

    function toggleModalPasswordVisibility(inputId, btn) {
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

    document.addEventListener('click', function () {
        var menu = document.getElementById('profileDropdownMenu');
        if (menu) menu.classList.remove('open');
        var dd = document.getElementById('notifDropdown');
        if (dd) dd.classList.remove('open');
    });

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            var menu = document.getElementById('profileDropdownMenu');
            if (menu) menu.classList.remove('open');
            var dd = document.getElementById('notifDropdown');
            if (dd) dd.classList.remove('open');
            closeEditProfileModal();
        }
    });

    (function () {
        var toast = document.getElementById('profileToast');
        if (toast) {
            setTimeout(function () {
                toast.style.opacity = '0';
                setTimeout(function () {
                    if (toast && toast.parentNode) toast.parentNode.removeChild(toast);
                }, 260);
            }, 2600);
        }
    })();
</script>