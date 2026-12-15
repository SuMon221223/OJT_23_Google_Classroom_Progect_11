<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calendar - Classroom</title>
    <style>
        * {
            box-sizing: border-box;
        }
        body {
            margin: 0;
            background-color: #ffffff;
            color: #202124;
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
        }
        .shell {
            display: flex;
            align-items: flex-start;
            min-height: calc(100vh - 64px);
            width: 100%;
        }
        .main-content {
            flex: 1;
            min-width: 0;
            padding: 24px 28px 48px;
            background-color: #ffffff;
        }
        .calendar-toolbar {
            background-color: #ffffff;
            border: 1px solid #dadce0;
            border-radius: 12px;
            padding: 14px 20px;
            margin-bottom: 20px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            width: 100%;
        }
        .toolbar-group {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .btn-cal {
            padding: 7px 14px;
            border: 1px solid #dadce0;
            background-color: #ffffff;
            color: #3c4043;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
        }
        .btn-cal:hover {
            background-color: #f1f3f4;
        }
        .month-title {
            font-size: 18px;
            font-weight: 500;
            color: #202124;
            min-width: 170px;
            text-align: center;
        }
        .filter-select {
            padding: 8px 14px;
            border: 1px solid #dadce0;
            border-radius: 8px;
            font-size: 14px;
            color: #3c4043;
            background-color: #ffffff;
            min-width: 210px;
        }
        .calendar-layout {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 310px;
            gap: 20px;
            align-items: start;
            width: 100%;
        }
        @media (max-width: 980px) {
            .calendar-layout {
                grid-template-columns: 1fr;
            }
        }
        .calendar-card, .sidebar-panel {
            background-color: #ffffff;
            border: 1px solid #dadce0;
            border-radius: 12px;
            overflow: hidden;
            width: 100%;
        }
        .weekdays {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            background-color: #f8f9fa;
            border-bottom: 1px solid #dadce0;
        }
        .weekday {
            padding: 10px 6px;
            text-align: center;
            font-size: 12px;
            font-weight: 600;
            color: #5f6368;
            text-transform: uppercase;
        }
        .days-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
        }
        .day-cell {
            min-height: 104px;
            border-right: 1px solid #eeeeee;
            border-bottom: 1px solid #eeeeee;
            padding: 6px;
            background-color: #ffffff;
            display: flex;
            flex-direction: column;
            gap: 4px;
            min-width: 0;
        }
        .day-cell:nth-child(7n) {
            border-right: none;
        }
        .day-cell.other-month {
            background-color: #fafafa;
            color: #9aa0a6;
        }
        .day-num {
            font-size: 12px;
            font-weight: 500;
            width: 26px;
            height: 26px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }
        .day-cell.today .day-num {
            background-color: #1a73e8;
            color: #ffffff;
            font-weight: 600;
        }
        .event-chip {
            display: block;
            background-color: #c2e7ff;
            color: #001d35;
            border-left: 3px solid #1a73e8;
            border-radius: 4px;
            padding: 3px 6px;
            font-size: 11px;
            font-weight: 500;
            text-decoration: none;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .event-chip:hover {
            background-color: #a8d8ff;
        }
        .panel-header {
            padding: 14px 16px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 15px;
            font-weight: 500;
            color: #202124;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .count-badge {
            background-color: #c2e7ff;
            color: #001d35;
            font-size: 12px;
            font-weight: 600;
            padding: 2px 9px;
            border-radius: 12px;
        }
        .due-list {
            padding: 12px 16px;
            display: flex;
            flex-direction: column;
            gap: 10px;
            max-height: 450px;
            overflow-y: auto;
        }
        .due-item {
            border: 1px solid #dadce0;
            border-radius: 8px;
            padding: 10px 12px;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .due-item:hover {
            border-color: #1a73e8;
            background-color: #f8fbff;
        }
        .due-title {
            font-size: 14px;
            font-weight: 500;
            color: #202124;
            margin-bottom: 4px;
        }
        .due-meta {
            font-size: 12px;
            color: #5f6368;
            display: flex;
            justify-content: space-between;
            gap: 8px;
        }
        .empty-note {
            padding: 22px 16px;
            text-align: center;
            color: #5f6368;
            font-size: 13px;
        }
    </style>
</head>
<body>

<c:set var="headerSubTitle" value="Calendar" scope="request"/>
<jsp:include page="header.jsp"/>

<div class="shell">
    <c:set var="activeNav" value="calendar" scope="request"/>
    <jsp:include page="sidebar.jsp"/>

    <main class="main-content">
        <div class="calendar-toolbar">
            <div class="toolbar-group">
                <button type="button" class="btn-cal" id="prevMonthBtn">&larr; Prev</button>
                <button type="button" class="btn-cal" id="todayBtn">Today</button>
                <button type="button" class="btn-cal" id="nextMonthBtn">Next &rarr;</button>
                <div class="month-title" id="monthYearLabel"></div>
            </div>

            <form action="${pageContext.request.contextPath}/classroom/calendar" method="get" class="toolbar-group">
                <select name="classId" class="filter-select" onchange="this.form.submit()">
                    <option value="">All classes</option>
                    <c:forEach var="cls" items="${classes}">
                        <option value="${cls.id}" ${selectedClassId != null && selectedClassId == cls.id ? 'selected' : ''}>
                            <c:out value="${cls.className}"/>
                        </option>
                    </c:forEach>
                </select>
            </form>
        </div>

        <div class="calendar-layout">
            <div class="calendar-card">
                <div class="weekdays">
                    <div class="weekday">Sun</div>
                    <div class="weekday">Mon</div>
                    <div class="weekday">Tue</div>
                    <div class="weekday">Wed</div>
                    <div class="weekday">Thu</div>
                    <div class="weekday">Fri</div>
                    <div class="weekday">Sat</div>
                </div>
                <div class="days-grid" id="calendarGrid"></div>
            </div>

            <div style="display: flex; flex-direction: column; gap: 16px;">
                <div class="sidebar-panel">
                    <div class="panel-header">
                        <span>Scheduled Deadlines</span>
                        <span class="count-badge">${fn:length(scheduledAssignments)}</span>
                    </div>
                    <c:choose>
                        <c:when test="${empty scheduledAssignments}">
                            <div class="empty-note">No assignments with due dates found.</div>
                        </c:when>
                        <c:otherwise>
                            <div class="due-list">
                                <c:forEach var="a" items="${scheduledAssignments}">
                                    <a href="${pageContext.request.contextPath}/classroom/${a.classId}?tab=classwork"
                                       class="due-item schedule-source"
                                       data-class-id="${a.classId}"
                                       data-title="<c:out value='${a.title}'/>"
                                       data-due="${a.dueDate}">
                                        <div class="due-title"><c:out value="${a.title}"/></div>
                                        <div class="due-meta">
                                            <span>
                                                <c:choose>
                                                    <c:when test="${not empty classNameMap && not empty classNameMap[a.classId]}">
                                                        <c:out value="${classNameMap[a.classId]}"/>
                                                    </c:when>
                                                    <c:otherwise>Class #${a.classId}</c:otherwise>
                                                </c:choose>
                                            </span>
                                            <span>${a.dueDate}</span>
                                        </div>
                                    </a>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <c:if test="${not empty noDueAssignments}">
                    <div class="sidebar-panel">
                        <div class="panel-header">
                            <span>No Due Date</span>
                            <span class="count-badge">${fn:length(noDueAssignments)}</span>
                        </div>
                        <div class="due-list">
                            <c:forEach var="a" items="${noDueAssignments}">
                                <a href="${pageContext.request.contextPath}/classroom/${a.classId}?tab=classwork" class="due-item">
                                    <div class="due-title"><c:out value="${a.title}"/></div>
                                    <div class="due-meta">
                                        <span>
                                            <c:choose>
                                                <c:when test="${not empty classNameMap && not empty classNameMap[a.classId]}">
                                                    <c:out value="${classNameMap[a.classId]}"/>
                                                </c:when>
                                                <c:otherwise>Class #${a.classId}</c:otherwise>
                                            </c:choose>
                                        </span>
                                        <span>${a.totalMarks} pts</span>
                                    </div>
                                </a>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
    </main>
</div>

<script>
    (function () {
        var contextPath = '${pageContext.request.contextPath}';
        var events = [];

        document.querySelectorAll('.schedule-source').forEach(function (el) {
            var cid = el.getAttribute('data-class-id');
            var title = el.getAttribute('data-title') || '';
            var due = el.getAttribute('data-due') || '';
            if (due) {
                events.push({
                    classId: cid,
                    title: title,
                    dueDate: due
                });
            }
        });

        var monthNames = [
            "January", "February", "March", "April", "May", "June",
            "July", "August", "September", "October", "November", "December"
        ];

        var today = new Date();
        var currentYear = today.getFullYear();
        var currentMonth = today.getMonth();

        function pad(n) {
            return n < 10 ? '0' + n : '' + n;
        }

        function renderCalendar(year, month) {
            var label = document.getElementById('monthYearLabel');
            var grid = document.getElementById('calendarGrid');
            if (!label || !grid) return;

            label.textContent = monthNames[month] + ' ' + year;
            grid.innerHTML = '';

            var firstDay = new Date(year, month, 1).getDay();
            var daysInMonth = new Date(year, month + 1, 0).getDate();
            var prevMonthDays = new Date(year, month, 0).getDate();

            for (var i = 0; i < 42; i++) {
                var cell = document.createElement('div');
                cell.className = 'day-cell';

                var cellYear = year;
                var cellMonth = month;
                var dayNumber;

                if (i < firstDay) {
                    dayNumber = prevMonthDays - firstDay + i + 1;
                    cell.classList.add('other-month');
                    cellMonth = month - 1;
                    if (cellMonth < 0) {
                        cellMonth = 11;
                        cellYear--;
                    }
                } else if (i >= firstDay + daysInMonth) {
                    dayNumber = i - (firstDay + daysInMonth) + 1;
                    cell.classList.add('other-month');
                    cellMonth = month + 1;
                    if (cellMonth > 11) {
                        cellMonth = 0;
                        cellYear++;
                    }
                } else {
                    dayNumber = i - firstDay + 1;
                }

                if (cellYear === today.getFullYear() && cellMonth === today.getMonth() && dayNumber === today.getDate()) {
                    cell.classList.add('today');
                }

                var numEl = document.createElement('div');
                numEl.className = 'day-num';
                numEl.textContent = dayNumber;
                cell.appendChild(numEl);

                var datePrefix = cellYear + '-' + pad(cellMonth + 1) + '-' + pad(dayNumber);
                for (var j = 0; j < events.length; j++) {
                    if (events[j].dueDate.indexOf(datePrefix) === 0) {
                        var link = document.createElement('a');
                        link.className = 'event-chip';
                        link.href = contextPath + '/classroom/' + events[j].classId + '?tab=classwork';
                        link.textContent = events[j].title;
                        cell.appendChild(link);
                    }
                }

                grid.appendChild(cell);
            }
        }

        document.getElementById('prevMonthBtn').addEventListener('click', function () {
            currentMonth--;
            if (currentMonth < 0) {
                currentMonth = 11;
                currentYear--;
            }
            renderCalendar(currentYear, currentMonth);
        });

        document.getElementById('nextMonthBtn').addEventListener('click', function () {
            currentMonth++;
            if (currentMonth > 11) {
                currentMonth = 0;
                currentYear++;
            }
            renderCalendar(currentYear, currentMonth);
        });

        document.getElementById('todayBtn').addEventListener('click', function () {
            currentYear = today.getFullYear();
            currentMonth = today.getMonth();
            renderCalendar(currentYear, currentMonth);
        });

        renderCalendar(currentYear, currentMonth);
    })();
</script>
</body>
</html>