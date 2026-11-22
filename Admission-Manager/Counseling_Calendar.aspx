<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Counseling_Calendar.aspx.cs" Inherits="EduFlow.Admission_Manager.Counseling_Calendar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Counseling & Follow-up Calendar - EduFlow CRM
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .calendar-page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md, 16px);
            margin-bottom: var(--spacing-lg, 24px);
        }

        .calendar-layout {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: var(--spacing-lg, 24px);
        }

        @media (max-width: 992px) {
            .calendar-layout {
                grid-template-columns: 1fr !important;
            }
        }

        /* Calendar Card */
        .calendar-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl, 16px);
            border: 1px solid var(--border-subtle, #e2e8f0);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.04);
            overflow: hidden;
        }

        .calendar-toolbar {
            padding: 16px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border-subtle, #e2e8f0);
            flex-wrap: wrap;
            gap: 12px;
            background: #ffffff;
        }

        .calendar-nav {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .cal-nav-btn {
            width: 36px;
            height: 36px;
            border: 1px solid var(--border-subtle, #e2e8f0);
            background: white;
            border-radius: var(--radius-md, 8px);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            color: #475569;
        }

            .cal-nav-btn:hover {
                background: var(--primary, #4f46e5);
                color: white;
                border-color: var(--primary, #4f46e5);
            }

        .current-month {
            font-size: 19px;
            font-weight: 700;
            color: var(--on-surface, #0f172a);
            min-width: 170px;
            text-align: center;
        }

        .cal-today-btn {
            padding: 6px 16px;
            border: 1px solid var(--border-subtle, #cbd5e1);
            background: white;
            border-radius: 9999px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            color: #334155;
            transition: all 0.2s ease;
        }

            .cal-today-btn:hover {
                background: var(--primary, #4f46e5);
                color: white;
                border-color: var(--primary, #4f46e5);
            }

        .view-controls {
            display: flex;
            background: #f1f5f9;
            border-radius: 9999px;
            padding: 3px;
            gap: 2px;
        }

        .view-btn {
            padding: 6px 16px;
            border: none;
            background: transparent;
            border-radius: 9999px;
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .view-btn.active {
                background: var(--primary, #4f46e5);
                color: white;
                box-shadow: 0 2px 6px rgba(79, 70, 229, 0.3);
            }

        /* Filter Pills */
        .filter-pill-btn {
            padding: 6px 14px;
            border-radius: 9999px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            border: 1px solid transparent;
        }

            .filter-pill-btn.all.active {
                background: #0f172a;
                color: white;
            }

            .filter-pill-btn.all:not(.active) {
                background: #f8fafc;
                border-color: #cbd5e1;
                color: #334155;
            }

            .filter-pill-btn.counseling.active {
                background: #4f46e5;
                color: white;
            }

            .filter-pill-btn.counseling:not(.active) {
                background: #eef2ff;
                border-color: #c7d2fe;
                color: #4338ca;
            }

            .filter-pill-btn.followup.active {
                background: #0284c7;
                color: white;
            }

            .filter-pill-btn.followup:not(.active) {
                background: #f0f9ff;
                border-color: #bae6fd;
                color: #0369a1;
            }

        /* Calendar Grid */
        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            background: #ffffff;
        }

        .cal-day-header {
            padding: 12px 6px;
            text-align: center;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 1px solid var(--border-subtle, #e2e8f0);
            background: #f8fafc;
        }

        .cal-day {
            min-height: 110px;
            padding: 8px 6px;
            border-right: 1px solid #f1f5f9;
            border-bottom: 1px solid #f1f5f9;
            cursor: pointer;
            transition: all 0.2s ease;
            position: relative;
            background: #ffffff;
        }

            .cal-day:nth-child(7n) {
                border-right: none;
            }

            .cal-day:hover {
                background: #f8fafc;
            }

            .cal-day.other-month {
                opacity: 0.45;
                background: #fafafa;
            }

            .cal-day.today {
                background: rgba(79, 70, 229, 0.04);
            }

            .cal-day.selected {
                background: rgba(79, 70, 229, 0.09) !important;
                outline: 2px solid #4f46e5;
                outline-offset: -2px;
            }

        .cal-date {
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .cal-day.today .cal-date-number {
            width: 26px;
            height: 26px;
            background: var(--primary, #4f46e5);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
        }

        /* Event Chips */
        .cal-event {
            padding: 3px 6px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 600;
            margin-bottom: 4px;
            cursor: pointer;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            transition: all 0.15s ease;
            display: flex;
            align-items: center;
            gap: 4px;
            line-height: 1.3;
        }

            .cal-event:hover {
                opacity: 0.88;
                transform: scale(1.02);
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }

            .cal-event.counseling {
                background: #eef2ff;
                color: #4338ca;
                border-left: 3px solid #4f46e5;
            }

            .cal-event.followup {
                background: #f0f9ff;
                color: #0369a1;
                border-left: 3px solid #0284c7;
            }

            .cal-event.completed {
                background: #f0fdf4 !important;
                color: #15803d !important;
                border-left-color: #22c55e !important;
            }

            .cal-event.overdue, .cal-event.cancelled {
                background: #fef2f2 !important;
                color: #b91c1c !important;
                border-left-color: #ef4444 !important;
            }

            .cal-event.pending {
                background: #fffbeb !important;
                color: #b45309 !important;
                border-left-color: #f59e0b !important;
            }

        .cal-more {
            font-size: 11px;
            color: var(--primary, #4f46e5);
            font-weight: 700;
            padding: 2px 4px;
            cursor: pointer;
            border-radius: 4px;
        }

            .cal-more:hover {
                text-decoration: underline;
                background: #eef2ff;
            }

        /* Week View */
        .week-grid-container {
            overflow-x: auto;
            background: white;
        }

        .week-grid {
            display: grid;
            grid-template-columns: 60px repeat(7, 1fr);
            min-width: 700px;
        }

        .week-header {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #e2e8f0;
            background: #f8fafc;
            border-right: 1px solid #f1f5f9;
        }

            .week-header.today {
                background: #eef2ff;
            }

        .week-header-day {
            font-size: 11px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
        }

        .week-header-date {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
        }

        .time-label {
            padding: 12px 6px;
            text-align: right;
            font-size: 11px;
            font-weight: 600;
            color: #94a3b8;
            border-bottom: 1px solid #f1f5f9;
            background: #fafafa;
        }

        .week-cell {
            padding: 6px;
            border-bottom: 1px solid #f1f5f9;
            border-right: 1px solid #f1f5f9;
            min-height: 60px;
        }

        /* Day View */
        .day-view-container {
            padding: 20px;
            background: white;
        }

        .day-event-card {
            border-radius: var(--radius-lg, 12px);
            padding: 14px 16px;
            margin-bottom: 12px;
            border: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: all 0.2s ease;
        }

            .day-event-card:hover {
                transform: translateX(4px);
                box-shadow: 0 4px 12px rgba(0,0,0,0.06);
            }

            .day-event-card.counseling {
                border-left: 4px solid #4f46e5;
                background: #fafbff;
            }

            .day-event-card.followup {
                border-left: 4px solid #0284c7;
                background: #f8fbfe;
            }

        /* Right Sidebar */
        .sidebar-panel {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .sidebar-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl, 16px);
            border: 1px solid var(--border-subtle, #e2e8f0);
            padding: 18px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
        }

        .sidebar-card-title {
            font-size: 15px;
            font-weight: 700;
            color: var(--on-surface, #0f172a);
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        /* Mini Calendar */
        .mini-cal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }

        .mini-cal-title {
            font-size: 14px;
            font-weight: 700;
            color: #0f172a;
        }

        .mini-cal-nav {
            display: flex;
            gap: 4px;
        }

            .mini-cal-nav button {
                width: 26px;
                height: 26px;
                border: 1px solid #e2e8f0;
                background: white;
                cursor: pointer;
                border-radius: 6px;
                color: #64748b;
                display: flex;
                align-items: center;
                justify-content: center;
            }

                .mini-cal-nav button:hover {
                    background: #f1f5f9;
                    color: #0f172a;
                }

        .mini-cal-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 2px;
            text-align: center;
        }

        .mini-cal-day-header {
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            padding: 4px 0;
        }

        .mini-cal-day {
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            margin: 0 auto;
            position: relative;
        }

            .mini-cal-day:hover {
                background: #f1f5f9;
            }

            .mini-cal-day.today {
                background: #4f46e5;
                color: white;
                font-weight: 700;
            }

            .mini-cal-day.selected:not(.today) {
                background: #eef2ff;
                color: #4f46e5;
                font-weight: 700;
                outline: 1px solid #4f46e5;
            }

            .mini-cal-day.has-event::after {
                content: '';
                position: absolute;
                bottom: 2px;
                left: 50%;
                transform: translateX(-50%);
                width: 4px;
                height: 4px;
                background: #4f46e5;
                border-radius: 50%;
            }

            .mini-cal-day.has-event.today::after {
                background: white;
            }

            .mini-cal-day.other {
                color: #cbd5e1;
            }

        /* Agenda Items */
        .agenda-item {
            display: flex;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid #f1f5f9;
            cursor: pointer;
            transition: all 0.15s ease;
        }

            .agenda-item:last-child {
                border-bottom: none;
            }

            .agenda-item:hover {
                background: rgba(241, 245, 249, 0.6);
                border-radius: 8px;
                padding-left: 6px;
                padding-right: 6px;
            }

        .agenda-time-box {
            width: 58px;
            text-align: center;
            flex-shrink: 0;
        }

        .agenda-time {
            font-size: 12px;
            font-weight: 700;
            color: #4f46e5;
        }

        .agenda-mode {
            font-size: 10px;
            color: #64748b;
        }

        .agenda-info {
            flex: 1;
            border-left: 3px solid #4f46e5;
            padding-left: 8px;
        }

            .agenda-info.followup {
                border-left-color: #0284c7;
            }

            .agenda-info.completed {
                border-left-color: #22c55e;
            }

            .agenda-info.overdue {
                border-left-color: #ef4444;
            }

        .agenda-student {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin: 0;
        }

        .agenda-sub {
            font-size: 11px;
            color: #64748b;
            margin: 2px 0 0 0;
        }

        /* Counselor Filter */
        .counselor-filter-list {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .counselor-filter-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 10px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .counselor-filter-item:hover {
                background: #f1f5f9;
            }

            .counselor-filter-item.active {
                background: #eef2ff;
                font-weight: 600;
            }

        .counselor-color {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .counselor-filter-name {
            font-size: 13px;
            color: #1e293b;
            flex: 1;
        }

        .counselor-filter-count {
            font-size: 11px;
            font-weight: 700;
            color: #64748b;
            background: #f1f5f9;
            padding: 2px 7px;
            border-radius: 9999px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <main class="main-content" id="mainContent">
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>
                <div class="topbar-search"><i class="fas fa-search"></i><input type="text" id="tbSearchEvents" placeholder="Search calendar by student or counselor..." onkeyup="handleSearch(this.value)"></div>
            </div>
            <div class="topbar-right">
                <button class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button>
                <button class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button>
            </div>
        </header>

        <div class="content-area">
            <!-- Page Header -->
            <div class="calendar-page-header">
                <div>
                    <h1 class="headline-lg mb-1">Counseling & Follow-up Calendar</h1>
                    <p class="text-muted mb-0">Dynamic interactive schedule of counseling sessions and follow-up appointments</p>
                </div>
                <div class="d-flex gap-2 flex-wrap">
                    <a href="<%= ResolveUrl("~/Admission-Manager/Schedule_Counseling.aspx") %>" class="btn btn-primary">
                        <i class="fas fa-plus me-1"></i> New Counseling Session
                    </a>
                    <a href="<%= ResolveUrl("~/Admission-Manager/Schedule_Followup.aspx") %>" class="btn btn-outline-primary">
                        <i class="fas fa-phone-alt me-1"></i> New Follow-up
                    </a>
                </div>
            </div>

            <!-- Filter Pills Bar -->
            <div class="d-flex align-items-center gap-2 mb-3 flex-wrap">
                <span class="text-muted small fw-semibold me-2"><i class="fas fa-filter me-1"></i>Filter by Type:</span>
                <button type="button" class="filter-pill-btn all active" id="btnFilterAll" onclick="setEventTypeFilter('all')">
                    <i class="fas fa-calendar-check"></i> All Events (<asp:Literal ID="litTotalEvents" runat="server" Text="0" />)
                </button>
                <button type="button" class="filter-pill-btn counseling" id="btnFilterCounseling" onclick="setEventTypeFilter('counseling')">
                    <i class="fas fa-user-tie"></i> Counseling Sessions (<asp:Literal ID="litTotalCounseling" runat="server" Text="0" />)
                </button>
                <button type="button" class="filter-pill-btn followup" id="btnFilterFollowup" onclick="setEventTypeFilter('followup')">
                    <i class="fas fa-phone-alt"></i> Follow-ups (<asp:Literal ID="litTotalFollowups" runat="server" Text="0" />)
                </button>
            </div>

            <div class="calendar-layout">
                <!-- Main Calendar View -->
                <div class="calendar-card">
                    <!-- Calendar Toolbar -->
                    <div class="calendar-toolbar">
                        <div class="calendar-nav">
                            <button type="button" class="cal-nav-btn" id="prevMonth" onclick="prevMonth()"><i class="fas fa-chevron-left"></i></button>
                            <span class="current-month" id="currentMonth"><asp:Literal ID="litCurrentMonth" runat="server" /></span>
                            <button type="button" class="cal-nav-btn" id="nextMonth" onclick="nextMonth()"><i class="fas fa-chevron-right"></i></button>
                            <button type="button" class="cal-today-btn" id="todayBtn" onclick="jumpToToday()">Today</button>
                        </div>
                        <div class="view-controls">
                            <button type="button" class="view-btn active" id="btnViewMonth" onclick="switchView('month')">Month</button>
                            <button type="button" class="view-btn" id="btnViewWeek" onclick="switchView('week')">Week</button>
                            <button type="button" class="view-btn" id="btnViewDay" onclick="switchView('day')">Day</button>
                        </div>
                    </div>

                    <!-- Month View Grid -->
                    <div id="monthViewWrapper">
                        <div class="calendar-grid" id="calendarGrid">
                            <!-- Populated dynamically via JS -->
                        </div>
                    </div>

                    <!-- Week View Grid -->
                    <div id="weekViewWrapper" class="week-grid-container" style="display:none;">
                        <div class="week-grid" id="weekGrid">
                            <!-- Populated dynamically via JS -->
                        </div>
                    </div>

                    <!-- Day View Agenda -->
                    <div id="dayViewWrapper" class="day-view-container" style="display:none;">
                        <div id="dayGrid">
                            <!-- Populated dynamically via JS -->
                        </div>
                    </div>
                </div>

                <!-- Right Sidebar -->
                <div class="sidebar-panel">
                    <!-- Mini Calendar -->
                    <div class="sidebar-card">
                        <div class="mini-cal-header">
                            <span class="mini-cal-title" id="miniCalTitle"><asp:Literal ID="litMiniMonth" runat="server" /></span>
                            <div class="mini-cal-nav">
                                <button type="button" onclick="prevMonth()"><i class="fas fa-chevron-left"></i></button>
                                <button type="button" onclick="nextMonth()"><i class="fas fa-chevron-right"></i></button>
                            </div>
                        </div>
                        <div class="mini-cal-grid" id="miniCalGrid">
                            <!-- Populated dynamically via JS -->
                        </div>
                    </div>

                    <!-- Selected Day's Schedule / Today's Sessions -->
                    <div class="sidebar-card">
                        <div class="sidebar-card-title">
                            <span id="lblSelectedScheduleTitle">Today's Schedule</span>
                            <span class="badge badge-primary" id="badgeSelectedCount"><asp:Literal ID="litTodayCount" runat="server" Text="0" /></span>
                        </div>
                        <div id="selectedDayList">
                            <!-- Populated dynamically via JS when dates are clicked -->
                            <asp:Repeater ID="rptTodaySessions" runat="server">
                                <ItemTemplate>
                                    <div class="agenda-item" onclick="openEventModal(<%# Eval("Id") %>, '<%# Eval("EventType") %>')">
                                        <div class="agenda-time-box">
                                            <div class="agenda-time"><%# Eval("EventTime") %></div>
                                            <div class="agenda-mode"><%# Eval("Mode") %></div>
                                        </div>
                                        <div class="agenda-info <%# Convert.ToString(Eval("EventType")) %> <%# Convert.ToString(Eval("ColorClass")) %>">
                                            <p class="agenda-student"><%# Eval("StudentName") %></p>
                                            <p class="agenda-sub"><%# Eval("CounselorName") %> &bull; <%# Eval("Agenda") %></p>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Counselor Filter -->
                    <div class="sidebar-card">
                        <div class="sidebar-card-title">Filter by Counselor</div>
                        <div class="counselor-filter-list">
                            <div class="counselor-filter-item active" id="counselorFilterAll" onclick="filterByCounselor(0, this)">
                                <div class="counselor-color" style="background:#0f172a"></div>
                                <span class="counselor-filter-name">All Counselors</span>
                                <span class="counselor-filter-count"><asp:Literal ID="litTotalEventsSidebar" runat="server" /></span>
                            </div>
                            <asp:Repeater ID="rptCounselorFilter" runat="server">
                                <ItemTemplate>
                                    <div class="counselor-filter-item" data-counselor-id="<%# Eval("id") %>" onclick="filterByCounselor(<%# Eval("id") %>, this)">
                                        <div class="counselor-color" style="background:#4f46e5"></div>
                                        <span class="counselor-filter-name"><%# Eval("name") %></span>
                                        <span class="counselor-filter-count"><%# Eval("session_count") %></span>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Event Details Modal -->
    <div class="modal fade" id="eventDetailsModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content shadow-lg border-0" style="border-radius:16px;">
                <div class="modal-header border-bottom pb-3">
                    <div class="d-flex align-items-center gap-2">
                        <div id="modalIconContainer" class="p-2 rounded-circle" style="background:#eef2ff;">
                            <i id="modalEventIcon" class="fas fa-calendar-alt text-primary"></i>
                        </div>
                        <div>
                            <h5 class="modal-title fw-bold mb-0" id="modalEventTitle">Event Details</h5>
                            <span class="badge" id="modalTypeBadge" style="font-size:11px;">Counseling</span>
                        </div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="text-muted small fw-semibold">Student / Inquiry</label>
                            <div class="fw-bold" id="modalStudentName">-</div>
                            <div class="small text-muted" id="modalStudentPhone"></div>
                        </div>
                        <div class="col-6">
                            <label class="text-muted small fw-semibold">Assigned Counselor</label>
                            <div class="fw-bold" id="modalCounselorName">-</div>
                        </div>
                        <div class="col-6">
                            <label class="text-muted small fw-semibold">Date & Time</label>
                            <div class="fw-bold text-primary" id="modalDateTime">-</div>
                        </div>
                        <div class="col-6">
                            <label class="text-muted small fw-semibold">Status</label>
                            <div><span class="badge" id="modalStatusBadge">Scheduled</span></div>
                        </div>
                        <div class="col-6">
                            <label class="text-muted small fw-semibold">Mode / Channel</label>
                            <div class="fw-semibold" id="modalMode">-</div>
                        </div>
                        <div class="col-6">
                            <label class="text-muted small fw-semibold">Course / Subject</label>
                            <div class="fw-semibold" id="modalCourse">-</div>
                        </div>
                        <div class="col-12" id="modalLinkRow" style="display:none;">
                            <label class="text-muted small fw-semibold">Meeting Link / Room</label>
                            <div id="modalLinkVal"></div>
                        </div>
                        <div class="col-12">
                            <label class="text-muted small fw-semibold">Agenda / Description</label>
                            <div class="p-2 bg-light rounded small" id="modalAgenda">-</div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-top pt-3">
                    <a id="btnModalViewDetails" href="#" class="btn btn-primary btn-sm">
                        <i class="fas fa-external-link-alt me-1"></i> View Full Record
                    </a>
                    <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Calendar Script Engine -->
    <script>
        var calendarEventsData = <%= EventsJson %>;

        var monthNames = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
        var dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

        var today = new Date();
        var currentYear = today.getFullYear();
        var currentMonth = today.getMonth();
        var selectedDateStr = formatDateStr(today.getFullYear(), today.getMonth(), today.getDate());

        var activeFilterType = 'all'; // 'all', 'counseling', 'followup'
        var activeCounselorId = 0;   // 0 = all
        var activeView = 'month';     // 'month', 'week', 'day'
        var searchQuery = '';

        function formatDateStr(y, m, d) {
            var mm = (m + 1 < 10 ? '0' : '') + (m + 1);
            var dd = (d < 10 ? '0' : '') + d;
            return y + '-' + mm + '-' + dd;
        }

        function getFilteredEvents() {
            return calendarEventsData.filter(function (ev) {
                if (activeFilterType !== 'all' && ev.EventType !== activeFilterType) return false;
                if (activeCounselorId > 0 && ev.CounselorId !== activeCounselorId) return false;
                if (searchQuery && searchQuery.trim() !== '') {
                    var q = searchQuery.toLowerCase().trim();
                    var matchStudent = ev.StudentName && ev.StudentName.toLowerCase().indexOf(q) !== -1;
                    var matchCounselor = ev.CounselorName && ev.CounselorName.toLowerCase().indexOf(q) !== -1;
                    var matchAgenda = ev.Agenda && ev.Agenda.toLowerCase().indexOf(q) !== -1;
                    if (!matchStudent && !matchCounselor && !matchAgenda) return false;
                }
                return true;
            });
        }

        function renderCalendar() {
            var monthTitle = monthNames[currentMonth] + " " + currentYear;
            document.getElementById("currentMonth").innerText = monthTitle;
            document.getElementById("miniCalTitle").innerText = monthTitle;

            if (activeView === 'month') {
                renderMonthView();
            } else if (activeView === 'week') {
                renderWeekView();
            } else if (activeView === 'day') {
                renderDayView();
            }

            renderMiniCal();
            renderSelectedDaySchedule();
        }

        function renderMonthView() {
            var grid = document.getElementById("calendarGrid");
            grid.innerHTML = "";

            // Header days
            for (var h = 0; h < 7; h++) {
                var dh = document.createElement("div");
                dh.className = "cal-day-header";
                dh.innerText = dayNames[h];
                grid.appendChild(dh);
            }

            var firstDayIndex = new Date(currentYear, currentMonth, 1).getDay();
            var daysInMonth = new Date(currentYear, currentMonth + 1, 0).getDate();
            var daysInPrevMonth = new Date(currentYear, currentMonth, 0).getDate();

            var todayStr = formatDateStr(today.getFullYear(), today.getMonth(), today.getDate());
            var filtered = getFilteredEvents();

            // Previous month trailing days
            for (var p = firstDayIndex - 1; p >= 0; p--) {
                var prevDayNum = daysInPrevMonth - p;
                var prevMonthIndex = currentMonth === 0 ? 11 : currentMonth - 1;
                var prevYearNum = currentMonth === 0 ? currentYear - 1 : currentYear;
                var cellDate = formatDateStr(prevYearNum, prevMonthIndex, prevDayNum);

                var cell = createDayCell(cellDate, prevDayNum, true, false, false, []);
                grid.appendChild(cell);
            }

            // Current month days
            for (var d = 1; d <= daysInMonth; d++) {
                var cellDate = formatDateStr(currentYear, currentMonth, d);
                var isToday = (cellDate === todayStr);
                var isSelected = (cellDate === selectedDateStr);

                var dayEvents = filtered.filter(function (ev) { return ev.EventDate === cellDate; });
                var cell = createDayCell(cellDate, d, false, isToday, isSelected, dayEvents);
                grid.appendChild(cell);
            }

            // Next month leading days to complete grid
            var totalCells = firstDayIndex + daysInMonth;
            var remainingCells = (7 - (totalCells % 7)) % 7;
            if (totalCells + remainingCells < 35) remainingCells += 7;

            for (var n = 1; n <= remainingCells; n++) {
                var nextMonthIndex = currentMonth === 11 ? 0 : currentMonth + 1;
                var nextYearNum = currentMonth === 11 ? currentYear + 1 : currentYear;
                var cellDate = formatDateStr(nextYearNum, nextMonthIndex, n);

                var cell = createDayCell(cellDate, n, true, false, false, []);
                grid.appendChild(cell);
            }
        }

        function createDayCell(dateStr, dayNum, isOtherMonth, isToday, isSelected, events) {
            var cell = document.createElement("div");
            cell.className = "cal-day" + (isOtherMonth ? " other-month" : "") + (isToday ? " today" : "") + (isSelected ? " selected" : "");
            cell.onclick = function () { selectDate(dateStr); };

            var dateHeader = document.createElement("div");
            dateHeader.className = "cal-date";

            var dateNumSpan = document.createElement("span");
            dateNumSpan.className = "cal-date-number";
            dateNumSpan.innerText = dayNum;
            dateHeader.appendChild(dateNumSpan);

            if (events.length > 0) {
                var badge = document.createElement("span");
                badge.className = "badge bg-light text-dark";
                badge.style.fontSize = "10px";
                badge.innerText = events.length;
                dateHeader.appendChild(badge);
            }
            cell.appendChild(dateHeader);

            // Render up to 3 event chips
            var maxDisplay = 3;
            var displayEvents = events.slice(0, maxDisplay);

            displayEvents.forEach(function (ev) {
                var chip = document.createElement("div");
                chip.className = "cal-event " + ev.EventType + " " + ev.ColorClass;
                chip.title = ev.EventTypeLabel + ": " + ev.StudentName + " (" + ev.EventTime + ")";
                chip.onclick = function (e) {
                    e.stopPropagation();
                    openEventModal(ev.Id, ev.EventType);
                };

                var iconClass = ev.EventType === 'counseling' ? 'fa-user-tie' : 'fa-phone-alt';
                chip.innerHTML = '<i class="fas ' + iconClass + ' me-1"></i><span>' + ev.EventTime + ' ' + escapeHtml(ev.StudentName) + '</span>';
                cell.appendChild(chip);
            });

            if (events.length > maxDisplay) {
                var more = document.createElement("div");
                more.className = "cal-more";
                more.innerText = "+" + (events.length - maxDisplay) + " more";
                more.onclick = function (e) {
                    e.stopPropagation();
                    selectDate(dateStr);
                };
                cell.appendChild(more);
            }

            return cell;
        }

        function renderMiniCal() {
            var grid = document.getElementById("miniCalGrid");
            grid.innerHTML = "";

            var headers = ["S", "M", "T", "W", "T", "F", "S"];
            headers.forEach(function (h) {
                var dh = document.createElement("div");
                dh.className = "mini-cal-day-header";
                dh.innerText = h;
                grid.appendChild(dh);
            });

            var firstDayIndex = new Date(currentYear, currentMonth, 1).getDay();
            var daysInMonth = new Date(currentYear, currentMonth + 1, 0).getDate();
            var daysInPrevMonth = new Date(currentYear, currentMonth, 0).getDate();
            var todayStr = formatDateStr(today.getFullYear(), today.getMonth(), today.getDate());
            var filtered = getFilteredEvents();

            for (var p = firstDayIndex - 1; p >= 0; p--) {
                var dayNum = daysInPrevMonth - p;
                var el = document.createElement("div");
                el.className = "mini-cal-day other";
                el.innerText = dayNum;
                grid.appendChild(el);
            }

            for (var d = 1; d <= daysInMonth; d++) {
                var cellDate = formatDateStr(currentYear, currentMonth, d);
                var isToday = (cellDate === todayStr);
                var isSelected = (cellDate === selectedDateStr);
                var hasEvents = filtered.some(function (ev) { return ev.EventDate === cellDate; });

                var el = document.createElement("div");
                el.className = "mini-cal-day" + (isToday ? " today" : "") + (isSelected ? " selected" : "") + (hasEvents ? " has-event" : "");
                el.innerText = d;
                (function (dt) {
                    el.onclick = function () { selectDate(dt); };
                })(cellDate);
                grid.appendChild(el);
            }
        }

        function renderSelectedDaySchedule() {
            var listEl = document.getElementById("selectedDayList");
            var filtered = getFilteredEvents().filter(function (ev) { return ev.EventDate === selectedDateStr; });

            document.getElementById("lblSelectedScheduleTitle").innerText = "Schedule for " + formatDateReadable(selectedDateStr);
            document.getElementById("badgeSelectedCount").innerText = filtered.length;

            if (filtered.length === 0) {
                listEl.innerHTML = '<div class="text-center py-4 text-muted"><i class="far fa-calendar-times fs-2 mb-2"></i><p class="mb-1 small">No appointments scheduled for this date.</p><a href="<%= ResolveUrl("~/Admission-Manager/Schedule_Counseling.aspx") %>" class="btn btn-sm btn-outline-primary mt-1"><i class="fas fa-plus me-1"></i>Schedule Now</a></div>';
                return;
            }

            var html = "";
            filtered.forEach(function (ev) {
                html += '<div class="agenda-item" onclick="openEventModal(' + ev.Id + ', \'' + ev.EventType + '\')">';
                html += '  <div class="agenda-time-box">';
                html += '    <div class="agenda-time">' + ev.EventTime + '</div>';
                html += '    <div class="agenda-mode">' + escapeHtml(ev.Mode) + '</div>';
                html += '  </div>';
                html += '  <div class="agenda-info ' + ev.EventType + ' ' + ev.ColorClass + '">';
                html += '    <div class="d-flex align-items-center justify-content-between">';
                html += '      <p class="agenda-student">' + escapeHtml(ev.StudentName) + '</p>';
                html += '      <span class="badge ' + (ev.EventType === 'counseling' ? 'badge-primary' : 'badge-info') + '" style="font-size:10px;">' + ev.EventTypeLabel + '</span>';
                html += '    </div>';
                html += '    <p class="agenda-sub">' + escapeHtml(ev.CounselorName) + ' &bull; ' + escapeHtml(ev.Agenda) + '</p>';
                html += '    <div class="small mt-1 text-muted"><i class="fas fa-circle" style="font-size:7px;"></i> ' + ev.Status + '</div>';
                html += '  </div>';
                html += '</div>';
            });
            listEl.innerHTML = html;
        }

        function renderWeekView() {
            var weekGrid = document.getElementById("weekGrid");
            weekGrid.innerHTML = "";

            var selDate = parseDateStr(selectedDateStr);
            var dayOfWeek = selDate.getDay();
            var weekStart = new Date(selDate.getFullYear(), selDate.getMonth(), selDate.getDate() - dayOfWeek);

            var weekDates = [];
            // Time col header
            var corner = document.createElement("div");
            corner.className = "week-header";
            corner.innerText = "Time";
            weekGrid.appendChild(corner);

            var todayStr = formatDateStr(today.getFullYear(), today.getMonth(), today.getDate());

            for (var w = 0; w < 7; w++) {
                var dObj = new Date(weekStart.getFullYear(), weekStart.getMonth(), weekStart.getDate() + w);
                var dStr = formatDateStr(dObj.getFullYear(), dObj.getMonth(), dObj.getDate());
                weekDates.push(dStr);

                var wh = document.createElement("div");
                wh.className = "week-header" + (dStr === todayStr ? " today" : "");
                wh.innerHTML = '<div class="week-header-day">' + dayNames[w] + '</div><div class="week-header-date">' + dObj.getDate() + '</div>';
                weekGrid.appendChild(wh);
            }

            var hours = ["09:00 AM", "10:00 AM", "11:00 AM", "12:00 PM", "01:00 PM", "02:00 PM", "03:00 PM", "04:00 PM", "05:00 PM"];
            var filtered = getFilteredEvents();

            hours.forEach(function (hr) {
                var hrLabel = document.createElement("div");
                hrLabel.className = "time-label";
                hrLabel.innerText = hr.replace(":00", "");
                weekGrid.appendChild(hrLabel);

                weekDates.forEach(function (dStr) {
                    var cell = document.createElement("div");
                    cell.className = "week-cell";

                    var matchingEvents = filtered.filter(function (ev) {
                        return ev.EventDate === dStr && ev.EventTime.indexOf(hr.substring(0, 2)) !== -1;
                    });

                    matchingEvents.forEach(function (ev) {
                        var card = document.createElement("div");
                        card.className = "cal-event " + ev.EventType + " " + ev.ColorClass;
                        card.innerHTML = '<i class="fas ' + (ev.EventType === 'counseling' ? 'fa-user-tie' : 'fa-phone-alt') + ' me-1"></i>' + escapeHtml(ev.StudentName);
                        card.onclick = function () { openEventModal(ev.Id, ev.EventType); };
                        cell.appendChild(card);
                    });

                    weekGrid.appendChild(cell);
                });
            });
        }

        function renderDayView() {
            var dayGrid = document.getElementById("dayGrid");
            dayGrid.innerHTML = "";

            var filtered = getFilteredEvents().filter(function (ev) { return ev.EventDate === selectedDateStr; });

            var header = document.createElement("div");
            header.className = "d-flex justify-content-between align-items-center mb-4 pb-2 border-bottom";
            header.innerHTML = '<h4 class="mb-0 fw-bold">' + formatDateReadable(selectedDateStr) + '</h4><span class="badge badge-primary">' + filtered.length + ' Appointments</span>';
            dayGrid.appendChild(header);

            if (filtered.length === 0) {
                dayGrid.innerHTML += '<div class="text-center py-5 text-muted"><i class="far fa-calendar-times fs-1 mb-3"></i><h5>No events for this day</h5><p class="small">Use the schedule button to add counseling or follow-ups.</p></div>';
                return;
            }

            filtered.forEach(function (ev) {
                var card = document.createElement("div");
                card.className = "day-event-card " + ev.EventType;
                card.onclick = function () { openEventModal(ev.Id, ev.EventType); };

                var left = '<div class="d-flex align-items-center gap-3">';
                left += '  <div class="text-center" style="min-width:65px;">';
                left += '    <div class="fw-bold fs-6 text-primary">' + ev.EventTime + '</div>';
                left += '    <div class="badge bg-light text-dark">' + ev.Mode + '</div>';
                left += '  </div>';
                left += '  <div>';
                left += '    <h6 class="mb-1 fw-bold">' + escapeHtml(ev.StudentName) + ' <span class="badge ' + (ev.EventType === 'counseling' ? 'badge-primary' : 'badge-info') + ' ms-2">' + ev.EventTypeLabel + '</span></h6>';
                left += '    <p class="mb-0 text-muted small"><i class="fas fa-user-circle me-1"></i>Counselor: <strong>' + escapeHtml(ev.CounselorName) + '</strong> &bull; ' + escapeHtml(ev.CourseName) + '</p>';
                left += '    <p class="mb-0 text-muted small mt-1"><i class="fas fa-info-circle me-1"></i>' + escapeHtml(ev.Agenda) + '</p>';
                left += '  </div>';
                left += '</div>';

                var right = '<div class="text-end">';
                right += '  <span class="badge ' + (ev.Status === 'Completed' ? 'badge-success' : (ev.Status === 'Pending' ? 'badge-warning' : 'badge-primary')) + ' mb-2">' + ev.Status + '</span><br>';
                right += '  <a href="' + ev.DetailsUrl + '" class="btn btn-sm btn-outline-primary" onclick="event.stopPropagation();">Details <i class="fas fa-arrow-right ms-1"></i></a>';
                right += '</div>';

                card.innerHTML = left + right;
                dayGrid.appendChild(card);
            });
        }

        function selectDate(dateStr) {
            selectedDateStr = dateStr;
            var dt = parseDateStr(dateStr);
            currentMonth = dt.getMonth();
            currentYear = dt.getFullYear();
            renderCalendar();
        }

        function prevMonth() {
            currentMonth--;
            if (currentMonth < 0) {
                currentMonth = 11;
                currentYear--;
            }
            renderCalendar();
        }

        function nextMonth() {
            currentMonth++;
            if (currentMonth > 11) {
                currentMonth = 0;
                currentYear++;
            }
            renderCalendar();
        }

        function jumpToToday() {
            currentMonth = today.getMonth();
            currentYear = today.getFullYear();
            selectedDateStr = formatDateStr(today.getFullYear(), today.getMonth(), today.getDate());
            renderCalendar();
        }

        function switchView(viewName) {
            activeView = viewName;
            document.querySelectorAll(".view-btn").forEach(function (btn) { btn.classList.remove("active"); });

            if (viewName === 'month') {
                document.getElementById("btnViewMonth").classList.add("active");
                document.getElementById("monthViewWrapper").style.display = "block";
                document.getElementById("weekViewWrapper").style.display = "none";
                document.getElementById("dayViewWrapper").style.display = "none";
            } else if (viewName === 'week') {
                document.getElementById("btnViewWeek").classList.add("active");
                document.getElementById("monthViewWrapper").style.display = "none";
                document.getElementById("weekViewWrapper").style.display = "block";
                document.getElementById("dayViewWrapper").style.display = "none";
            } else if (viewName === 'day') {
                document.getElementById("btnViewDay").classList.add("active");
                document.getElementById("monthViewWrapper").style.display = "none";
                document.getElementById("weekViewWrapper").style.display = "none";
                document.getElementById("dayViewWrapper").style.display = "block";
            }
            renderCalendar();
        }

        function setEventTypeFilter(filterType) {
            activeFilterType = filterType;
            document.querySelectorAll(".filter-pill-btn").forEach(function (btn) { btn.classList.remove("active"); });

            if (filterType === 'all') document.getElementById("btnFilterAll").classList.add("active");
            if (filterType === 'counseling') document.getElementById("btnFilterCounseling").classList.add("active");
            if (filterType === 'followup') document.getElementById("btnFilterFollowup").classList.add("active");

            renderCalendar();
        }

        function filterByCounselor(cId, elem) {
            activeCounselorId = parseInt(cId, 10);
            document.querySelectorAll(".counselor-filter-item").forEach(function (item) { item.classList.remove("active"); });
            if (elem) elem.classList.add("active");
            renderCalendar();
        }

        function handleSearch(val) {
            searchQuery = val;
            renderCalendar();
        }

        function openEventModal(eventId, eventType) {
            var ev = calendarEventsData.find(function (e) { return e.Id === eventId && e.EventType === eventType; });
            if (!ev) return;

            document.getElementById("modalEventTitle").innerText = ev.EventTypeLabel + " (" + ev.EventNo + ")";
            document.getElementById("modalTypeBadge").innerText = ev.EventTypeLabel;
            document.getElementById("modalTypeBadge").className = "badge " + (ev.EventType === 'counseling' ? "badge-primary" : "badge-info");

            var icon = document.getElementById("modalEventIcon");
            icon.className = "fas " + (ev.EventType === 'counseling' ? "fa-user-tie text-primary" : "fa-phone-alt text-info");

            document.getElementById("modalStudentName").innerText = ev.StudentName || "Student";
            document.getElementById("modalStudentPhone").innerText = ev.StudentPhone ? ("Phone: " + ev.StudentPhone) : "";
            document.getElementById("modalCounselorName").innerText = ev.CounselorName || "Assigned Counselor";
            document.getElementById("modalDateTime").innerText = formatDateReadable(ev.EventDate) + " at " + ev.EventTime;

            var stBadge = document.getElementById("modalStatusBadge");
            stBadge.innerText = ev.Status;
            stBadge.className = "badge " + (ev.Status === 'Completed' ? "badge-success" : (ev.Status === 'Pending' ? "badge-warning" : "badge-primary"));

            document.getElementById("modalMode").innerText = ev.Mode || "In-Person";
            document.getElementById("modalCourse").innerText = ev.CourseName || "General";

            var linkRow = document.getElementById("modalLinkRow");
            if (ev.MeetingLink && ev.MeetingLink.trim() !== '') {
                linkRow.style.display = "block";
                var linkVal = document.getElementById("modalLinkVal");
                if (ev.MeetingLink.indexOf("http") === 0) {
                    linkVal.innerHTML = '<a href="' + ev.MeetingLink + '" target="_blank" class="text-primary">' + escapeHtml(ev.MeetingLink) + ' <i class="fas fa-external-link-alt small"></i></a>';
                } else {
                    linkVal.innerText = ev.MeetingLink;
                }
            } else {
                linkRow.style.display = "none";
            }

            document.getElementById("modalAgenda").innerText = ev.Agenda || "No additional agenda notes.";
            document.getElementById("btnModalViewDetails").href = ev.DetailsUrl;

            var modalEl = document.getElementById('eventDetailsModal');
            var modal = new bootstrap.Modal(modalEl);
            modal.show();
        }

        function parseDateStr(str) {
            var parts = str.split("-");
            return new Date(parseInt(parts[0], 10), parseInt(parts[1], 10) - 1, parseInt(parts[2], 10));
        }

        function formatDateReadable(str) {
            var dt = parseDateStr(str);
            return dt.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' });
        }

        function escapeHtml(text) {
            if (!text) return "";
            return text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#039;");
        }

        // Initialize on page load
        document.addEventListener("DOMContentLoaded", function () {
            renderCalendar();
        });
    </script>
</asp:Content>
