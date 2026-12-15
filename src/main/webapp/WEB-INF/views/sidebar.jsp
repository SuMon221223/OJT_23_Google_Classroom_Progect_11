<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    .sidebar {
        width: 72px;
        height: calc(100vh - 64px);
        position: sticky;
        top: 64px;
        overflow-y: auto;
        overflow-x: hidden;
        background-color: #ffffff;
        border-right: 1px solid #f0f4f9;
        padding: 12px 8px;
        display: flex;
        flex-direction: column;
        gap: 6px;
        flex-shrink: 0;
        transition: width 0.2s ease;
        z-index: 35;
    }
    .sidebar.no-anim { transition: none !important; }
    .sidebar.expanded {
        width: 256px;
        box-shadow: 4px 0 16px rgba(31, 31, 31, 0.06);
    }
    .side-item {
        min-height: 46px;
        width: 100%;
        padding: 6px 14px;
        border-radius: 999px;
        display: flex;
        align-items: center;
        gap: 14px;
        color: #444746;
        text-decoration: none;
        font-size: 14px;
        font-weight: 500;
        white-space: nowrap;
        overflow: hidden;
        border: none;
        background: transparent;
        cursor: pointer;
        text-align: left;
    }
    .sidebar:not(.expanded) .side-item {
        justify-content: center;
        padding: 0;
    }
    .side-icon {
        width: 24px;
        height: 24px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }
    .side-icon svg {
        width: 20px;
        height: 20px;
        stroke: currentColor;
        fill: none;
        stroke-width: 1.9;
        stroke-linecap: round;
        stroke-linejoin: round;
    }
    .side-class-badge {
        width: 28px;
        height: 28px;
        border-radius: 50%;
        background-color: #1967d2;
        color: #ffffff;
        font-size: 12px;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        text-transform: uppercase;
    }
    .side-class-badge.teach { background-color: #1e8e3e; }
    .side-label { display: none; flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis; }
    .sidebar.expanded .side-label { display: inline; }
    .side-item.active {
        background-color: #c2e7ff;
        color: #001d35;
        font-weight: 600;
    }
    .side-item:hover:not(.active) { background-color: #f0f4f9; }
    .side-divider {
        height: 1px;
        background-color: #e0e3e7;
        margin: 6px 4px;
    }

    /* Collapsible Group Header (Teaching / Enrolled) - No border by default */
    .side-group-btn {
        display: none;
        width: 100%;
        min-height: 44px;
        padding: 8px 14px;
        border: none;
        background: transparent;
        border-radius: 999px;
        color: #1f1f1f;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
    }
    .sidebar.expanded .side-group-btn { display: flex; }
    .side-group-btn:hover { background-color: #f0f4f9; }
    .side-group-btn:focus,
    .side-group-btn:active {
        outline: none;
        box-shadow: none;
    }
    .side-group-left {
        display: inline-flex;
        align-items: center;
        gap: 14px;
        min-width: 0;
    }
    .side-chevron {
        font-size: 12px;
        color: #444746;
        flex-shrink: 0;
    }
    .side-group-items {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }
    .side-group-items.collapsed {
        display: none;
    }
    .side-class-sub {
        display: block;
        font-size: 11px;
        color: #5f6368;
        font-weight: 400;
    }
    .sidebar:not(.expanded) .side-class-sub { display: none; }
</style>

<aside id="asideBar" class="sidebar no-anim">
    <a href="${pageContext.request.contextPath}/classroom"
       class="side-item ${activeNav == 'home' ? 'active' : ''}" title="Home">
        <span class="side-icon">
            <svg viewBox="0 0 24 24">
                <path d="M3 10.5L12 3l9 7.5V20a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1v-9.5z"/>
            </svg>
        </span>
        <span class="side-label">Home</span>
    </a>

    <a href="${pageContext.request.contextPath}/classroom/calendar"
       class="side-item ${activeNav == 'calendar' ? 'active' : ''}" title="Calendar">
        <span class="side-icon">
            <svg viewBox="0 0 24 24">
                <rect x="3" y="4" width="18" height="17" rx="2"/>
                <path d="M16 2v4M8 2v4M3 10h18"/>
            </svg>
        </span>
        <span class="side-label">Calendar</span>
    </a>

    <c:if test="${not empty teachingClasses}">
        <div class="side-divider"></div>
        <button type="button" id="teachingGroupBtn" class="side-group-btn" onclick="toggleGroupSection('teaching')">
            <span class="side-group-left">
                <span class="side-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                        <circle cx="9" cy="7" r="4"/>
                        <path d="M22 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/>
                    </svg>
                </span>
                <span>Teaching</span>
            </span>
            <span id="teachingChevron" class="side-chevron">&#8963;</span>
        </button>

        <div id="teachingGroupItems" class="side-group-items">
            <a href="${pageContext.request.contextPath}/classroom/to-review"
               class="side-item ${activeNav == 'to-review' ? 'active' : ''}" title="To review">
                <span class="side-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M9 5H7a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-2"/>
                        <path d="M9 12h6M9 16h4"/>
                    </svg>
                </span>
                <span class="side-label">To review</span>
            </a>

            <c:forEach var="c" items="${teachingClasses}">
                <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=stream"
                   class="side-item ${selectedClassId != null && selectedClassId == c.id ? 'active' : ''}" title="${c.className}">
                    <span class="side-class-badge teach">
                        ${not empty c.className ? c.className.substring(0, 1) : 'T'}
                    </span>
                    <span class="side-label">
                        ${c.className}
                        <c:if test="${not empty c.subject}">
                            <span class="side-class-sub">${c.subject}</span>
                        </c:if>
                    </span>
                </a>
            </c:forEach>
        </div>
    </c:if>

    <c:if test="${not empty enrolledClasses}">
        <div class="side-divider"></div>
        <button type="button" id="enrolledGroupBtn" class="side-group-btn" onclick="toggleGroupSection('enrolled')">
            <span class="side-group-left">
                <span class="side-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M22 10L12 5 2 10l10 5 10-5z"/>
                        <path d="M6 12v5c0 1.66 2.69 3 6 3s6-1.34 6-3v-5"/>
                    </svg>
                </span>
                <span>Enrolled</span>
            </span>
            <span id="enrolledChevron" class="side-chevron">&#8963;</span>
        </button>

        <div id="enrolledGroupItems" class="side-group-items">
            <a href="${pageContext.request.contextPath}/classroom/todo"
               class="side-item ${activeNav == 'todo' ? 'active' : ''}" title="To-do">
                <span class="side-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M9 6h11M9 12h11M9 18h11"/>
                        <path d="M4 6l1.2 1.2L7.5 5M4 12l1.2 1.2L7.5 11M4 18l1.2 1.2L7.5 17"/>
                    </svg>
                </span>
                <span class="side-label">To-do</span>
            </a>

            <c:forEach var="c" items="${enrolledClasses}">
                <a href="${pageContext.request.contextPath}/classroom/${c.id}?tab=stream"
                   class="side-item ${selectedClassId != null && selectedClassId == c.id ? 'active' : ''}" title="${c.className}">
                    <span class="side-class-badge">
                        ${not empty c.className ? c.className.substring(0, 1) : 'C'}
                    </span>
                    <span class="side-label">
                        ${c.className}
                        <c:if test="${not empty c.subject}">
                            <span class="side-class-sub">${c.subject}</span>
                        </c:if>
                    </span>
                </a>
            </c:forEach>
        </div>
    </c:if>

    <div class="side-divider"></div>

    <a href="${pageContext.request.contextPath}/classroom/archived"
       class="side-item ${activeNav == 'archived' ? 'active' : ''}" title="Archived classes">
        <span class="side-icon">
            <svg viewBox="0 0 24 24">
                <path d="M21 8v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8"/>
                <path d="M1 3h22v5H1z"/>
                <path d="M10 12h4"/>
            </svg>
        </span>
        <span class="side-label">Archived classes</span>
    </a>

    <a href="${pageContext.request.contextPath}/classroom/settings"
       class="side-item ${activeNav == 'settings' ? 'active' : ''}" title="Settings">
        <span class="side-icon">
            <svg viewBox="0 0 24 24">
                <circle cx="12" cy="12" r="3"/>
                <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/>
            </svg>
        </span>
        <span class="side-label">Settings</span>
    </a>
</aside>

<script>
    (function () {
        var SIDEBAR_KEY = 'classroom_sidebar_expanded';
        var TEACH_COLLAPSE_KEY = 'classroom_teaching_collapsed';
        var ENROLL_COLLAPSE_KEY = 'classroom_enrolled_collapsed';

        function readBool(key, nameTag) {
            try {
                if (window.name && window.name.indexOf(nameTag + '=1') !== -1) return true;
                if (window.name && window.name.indexOf(nameTag + '=0') !== -1) return false;
            } catch (e) {}
            try {
                return localStorage.getItem(key) === 'true';
            } catch (e) {
                return false;
            }
        }

        function writeBool(key, nameTag, val) {
            try {
                localStorage.setItem(key, val ? 'true' : 'false');
            } catch (e) {}
            try {
                var base = (window.name || '').replace(new RegExp('(?:^|;\\s*)' + nameTag + '=[01]', 'g'), '').replace(/^;\s*|;\s*$/g, '');
                var pair = nameTag + '=' + (val ? '1' : '0');
                window.name = base ? (base + ';' + pair) : pair;
            } catch (e) {}
        }

        function renderGroup(groupName, isCollapsed) {
            var items = document.getElementById(groupName + 'GroupItems');
            var chev = document.getElementById(groupName + 'Chevron');
            if (items) {
                if (isCollapsed) items.classList.add('collapsed');
                else items.classList.remove('collapsed');
            }
            if (chev) {
                chev.innerHTML = isCollapsed ? '&#8964;' : '&#8963;';
            }
        }

        function applyAllStates() {
            var aside = document.getElementById('asideBar');
            if (aside) {
                aside.classList.add('no-anim');
                if (readBool(SIDEBAR_KEY, 'SIDEBAR_EXPANDED')) {
                    aside.classList.add('expanded');
                } else {
                    aside.classList.remove('expanded');
                }
                requestAnimationFrame(function () {
                    aside.classList.remove('no-anim');
                });
            }
            renderGroup('teaching', readBool(TEACH_COLLAPSE_KEY, 'TEACH_COLLAPSED'));
            renderGroup('enrolled', readBool(ENROLL_COLLAPSE_KEY, 'ENROLLED_COLLAPSED'));
        }

        applyAllStates();
        window.addEventListener('pageshow', applyAllStates);

        window.toggleSidebar = function () {
            var el = document.getElementById('asideBar');
            if (!el) return;
            var nowExpanded = el.classList.toggle('expanded');
            writeBool(SIDEBAR_KEY, 'SIDEBAR_EXPANDED', nowExpanded);
        };

        window.toggleGroupSection = function (groupName) {
            var items = document.getElementById(groupName + 'GroupItems');
            if (!items) return;
            var nowCollapsed = !items.classList.contains('collapsed');
            renderGroup(groupName, nowCollapsed);
            if (groupName === 'teaching') {
                writeBool(TEACH_COLLAPSE_KEY, 'TEACH_COLLAPSED', nowCollapsed);
            } else if (groupName === 'enrolled') {
                writeBool(ENROLL_COLLAPSE_KEY, 'ENROLLED_COLLAPSED', nowCollapsed);
            }
        };
    })();
</script>