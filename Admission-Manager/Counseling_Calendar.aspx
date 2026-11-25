<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Counseling_Calendar.aspx.cs" Inherits="EduFlow.Admission_Manager.Counseling_Calendar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    COunseling Calendar - EduFLow CRM
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .calendar-page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .calendar-layout {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: var(--spacing-lg);
        }

        @media (max-width: 768px) {
            .calendar-layout {
                grid-template-columns: 1fr !important;
            }

            .calendar-toolbar {
                flex-wrap: wrap;
                gap: 8px;
            }

            .view-controls {
                order: 3;
                width: 100%;
                justify-content: center;
            }
        }

        /* Calendar Card */
        .calendar-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .calendar-toolbar {
            padding: var(--spacing-lg);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border-subtle);
        }

        .calendar-nav {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
        }

        .cal-nav-btn {
            width: 36px;
            height: 36px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }

            .cal-nav-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        .current-month {
            font-size: 20px;
            font-weight: 700;
            color: var(--on-surface);
        }

        .cal-today-btn {
            padding: 6px 16px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .cal-today-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        .view-controls {
            display: flex;
            background: var(--surface-container);
            border-radius: var(--radius-full);
            padding: 3px;
            gap: 2px;
        }

        .view-btn {
            padding: 6px 16px;
            border: none;
            background: transparent;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500;
            color: var(--on-surface-variant);
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .view-btn.active {
                background: var(--primary);
                color: white;
                box-shadow: 0 2px 6px rgba(79, 70, 229, 0.3);
            }

        /* Calendar Grid */
        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
        }

        .cal-day-header {
            padding: 12px;
            text-align: center;
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 1px solid var(--border-subtle);
            background: var(--surface-container-low);
        }

        .cal-day {
            min-height: 120px;
            padding: 8px;
            border-right: 1px solid var(--border-subtle);
            border-bottom: 1px solid var(--border-subtle);
            cursor: pointer;
            transition: all 0.2s ease;
            position: relative;
        }

            .cal-day:nth-child(7n) {
                border-right: none;
            }

            .cal-day:hover {
                background: var(--surface-container-low);
            }

            .cal-day.other-month {
                opacity: 0.4;
                background: var(--surface-container-low);
            }

            .cal-day.today {
                background: rgba(79, 70, 229, 0.05);
            }

            .cal-day.selected {
                background: rgba(79, 70, 229, 0.1);
            }

        .cal-date {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
            margin-bottom: 6px;
        }

        .cal-day.today .cal-date {
            width: 28px;
            height: 28px;
            background: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
        }

        .cal-event {
            padding: 3px 8px;
            border-radius: var(--radius-sm);
            font-size: 11px;
            font-weight: 500;
            margin-bottom: 3px;
            cursor: pointer;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            transition: all 0.2s ease;
        }

            .cal-event:hover {
                opacity: 0.8;
                transform: scale(1.02);
            }

            .cal-event.scheduled {
                background: rgba(79, 70, 229, 0.15);
                color: var(--primary);
                border-left: 3px solid var(--primary);
            }

            .cal-event.completed {
                background: rgba(34, 197, 94, 0.15);
                color: var(--success);
                border-left: 3px solid var(--success);
            }

            .cal-event.cancelled {
                background: rgba(239, 68, 68, 0.15);
                color: var(--danger);
                border-left: 3px solid var(--danger);
            }

            .cal-event.ongoing {
                background: rgba(245, 158, 11, 0.15);
                color: var(--warning);
                border-left: 3px solid var(--warning);
            }

        .cal-more {
            font-size: 11px;
            color: var(--primary);
            font-weight: 600;
            padding: 2px 8px;
            cursor: pointer;
        }

            .cal-more:hover {
                text-decoration: underline;
            }

        /* Right Sidebar */
        .sidebar-panel {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-lg);
        }

        .sidebar-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
        }

        .sidebar-card-title {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: var(--spacing-md);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        /* Mini Calendar */
        .mini-calendar {
            width: 100%;
        }

        .mini-cal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-md);
        }

        .mini-cal-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
        }

        .mini-cal-nav {
            display: flex;
            gap: 4px;
        }

            .mini-cal-nav button {
                width: 28px;
                height: 28px;
                border: none;
                background: transparent;
                cursor: pointer;
                border-radius: var(--radius-sm);
                color: var(--on-surface-variant);
                transition: all 0.2s ease;
            }

                .mini-cal-nav button:hover {
                    background: var(--surface-container);
                    color: var(--primary);
                }

        .mini-cal-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 2px;
            text-align: center;
        }

        .mini-cal-day-header {
            font-size: 11px;
            font-weight: 600;
            color: var(--on-surface-variant);
            padding: 6px 0;
        }

        .mini-cal-day {
            width: 32px;
            height: 32px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: var(--radius-sm);
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s ease;
            margin: 0 auto;
        }

            .mini-cal-day:hover {
                background: var(--surface-container);
            }

            .mini-cal-day.today {
                background: var(--primary);
                color: white;
                font-weight: 600;
            }

            .mini-cal-day.has-event {
                position: relative;
            }

                .mini-cal-day.has-event::after {
                    content: '';
                    position: absolute;
                    bottom: 2px;
                    left: 50%;
                    transform: translateX(-50%);
                    width: 4px;
                    height: 4px;
                    background: var(--primary);
                    border-radius: 50%;
                }

                .mini-cal-day.has-event.today::after {
                    background: white;
                }

            .mini-cal-day.other {
                color: var(--outline-variant);
            }

        /* Upcoming Sessions */
        .upcoming-item {
            display: flex;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm) 0;
            border-bottom: 1px solid var(--border-subtle);
        }

            .upcoming-item:last-child {
                border-bottom: none;
            }

        .upcoming-time-block {
            width: 56px;
            text-align: center;
            flex-shrink: 0;
        }

        .upcoming-time {
            font-size: 13px;
            font-weight: 600;
            color: var(--primary);
        }

        .upcoming-duration {
            font-size: 10px;
            color: var(--on-surface-variant);
        }

        .upcoming-info {
            flex: 1;
            padding-left: var(--spacing-sm);
            border-left: 3px solid var(--primary);
        }

            .upcoming-info.completed {
                border-left-color: var(--success);
            }

            .upcoming-info.cancelled {
                border-left-color: var(--danger);
            }

        .upcoming-name {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .upcoming-course {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .upcoming-mode {
            font-size: 11px;
            color: var(--on-surface-variant);
            display: flex;
            align-items: center;
            gap: 4px;
            margin-top: 4px;
        }

        /* Counselor Filter */
        .counselor-filter-list {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm);
        }

        .counselor-filter-item {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm);
            border-radius: var(--radius-lg);
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .counselor-filter-item:hover {
                background: var(--surface-container-low);
            }

            .counselor-filter-item.active {
                background: rgba(79, 70, 229, 0.1);
            }

        .counselor-color {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .counselor-filter-name {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
            flex: 1;
        }

        .counselor-filter-count {
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            background: var(--surface-container);
            padding: 2px 8px;
            border-radius: var(--radius-full);
        }

        /* Add Event FAB */
        .fab-btn {
            position: fixed;
            bottom: 32px;
            right: 32px;
            width: 64px;
            height: 64px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: white;
            border: none;
            border-radius: 50%;
            font-size: 24px;
            box-shadow: 0 8px 16px rgba(79, 70, 229, 0.3);
            cursor: pointer;
            transition: all 0.3s ease;
            z-index: 100;
        }

            .fab-btn:hover {
                transform: scale(1.1);
                box-shadow: 0 12px 24px rgba(79, 70, 229, 0.4);
            }

        @media (max-width: 1024px) {
            .calendar-layout {
                grid-template-columns: 1fr;
            }

            @media (max-width: 768px) {
                .calendar-layout {
                    grid-template-columns: 1fr !important;
                }

                .calendar-toolbar {
                    flex-wrap: wrap;
                    gap: 8px;
                }

                .view-controls {
                    order: 3;
                    width: 100%;
                    justify-content: center;
                }
            }

            .cal-day {
                min-height: 80px;
            }

            .cal-event {
                font-size: 10px;
                padding: 2px 4px;
            }
        }

        @media (max-width: 768px) {
            .cal-day {
                min-height: 60px;
                padding: 4px;
            }

            .cal-date {
                font-size: 12px;
            }

            .cal-event {
                display: none;
            }

            .cal-day.has-events::after {
                content: '';
                position: absolute;
                bottom: 4px;
                left: 50%;
                transform: translateX(-50%);
                width: 6px;
                height: 6px;
                background: var(--primary);
                border-radius: 50%;
            }

            .fab-btn {
                bottom: 16px;
                right: 16px;
                width: 56px;
                height: 56px;
            }
        }

        @media (max-width: 768px) {
            .calendar-layout {
                grid-template-columns: 1fr !important;
            }

            .calendar-toolbar {
                flex-wrap: wrap;
                gap: 8px;
            }

            .view-controls {
                order: 3;
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .calendar-layout {
                grid-template-columns: 1fr !important;
            }

            .search-box {
                width: 100% !important;
            }

            .filter-group {
                min-width: auto !important;
                width: 100% !important;
            }

            .table-container, .user-table-card, .inquiry-table-card, .counseling-table-card,
            .followup-table-card, .student-table-card, .application-table-card {
                overflow-x: auto !important;
                -webkit-overflow-scrolling: touch;
            }

            .table, .user-table, .matrix-table {
                min-width: 550px !important;
            }

            .matrix-table {
                min-width: 800px !important;
            }

            .card-header {
                flex-wrap: wrap !important;
                gap: 8px !important;
            }

            .table-header {
                flex-direction: column !important;
                align-items: flex-start !important;
            }

            .table-actions {
                width: 100% !important;
                flex-wrap: wrap !important;
            }

            .table-footer {
                flex-direction: column !important;
                gap: 12px !important;
                align-items: flex-start !important;
            }

            .permissions-detail-layout {
                grid-template-columns: 1fr !important;
            }

            .role-cards-grid {
                grid-template-columns: 1fr 1fr !important;
            }
        }

        @media (max-width: 576px) {
            .filter-row {
                grid-template-columns: 1fr !important;
            }

            .role-cards-grid {
                grid-template-columns: 1fr !important;
            }

            .quick-action-grid {
                grid-template-columns: repeat(2, 1fr) !important;
            }

            .users-grid {
                grid-template-columns: 1fr !important;
            }

            .form-actions {
                flex-direction: column !important;
            }

                .form-actions .btn {
                    width: 100% !important;
                    justify-content: center !important;
                }

            .stats-grid-4 {
                grid-template-columns: 1fr 1fr !important;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-left">
                    <button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>
                    <div class="topbar-search"><i class="fas fa-search"></i><input type="text" placeholder="Search sessions..."></div>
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
                        <h1 class="headline-lg mb-1">Counselor Calendar</h1>
                        <p class="text-muted">Manage and view all counseling appointments</p>
                    </div>
                    <a href="<%= ResolveUrl("~/Admission-Manager/Schedule_Counseling.aspx") %>" class="btn btn-primary">
                        <i class="fas fa-plus"></i> New Session
                    </a>
                </div>

                <div class="calendar-layout">
                    <!-- Calendar -->
                    <div class="calendar-card">
                        <div class="calendar-toolbar">
                            <div class="calendar-nav">
                                <button class="cal-nav-btn" id="prevMonth"><i class="fas fa-chevron-left"></i></button>
                                <span class="current-month" id="currentMonth">December 2024</span>
                                <button class="cal-nav-btn" id="nextMonth"><i class="fas fa-chevron-right"></i></button>
                                <button class="cal-today-btn" id="todayBtn">Today</button>
                            </div>
                            <div class="view-controls">
                                <button class="view-btn active" data-view="month">Month</button>
                                <button class="view-btn" data-view="week">Week</button>
                                <button class="view-btn" data-view="day">Day</button>
                            </div>
                        </div>

                        <div class="calendar-grid" id="calendarGrid">
                            <!-- Day Headers -->
                            <div class="cal-day-header">Sun</div>
                            <div class="cal-day-header">Mon</div>
                            <div class="cal-day-header">Tue</div>
                            <div class="cal-day-header">Wed</div>
                            <div class="cal-day-header">Thu</div>
                            <div class="cal-day-header">Fri</div>
                            <div class="cal-day-header">Sat</div>

                            <!-- Week 1 -->
                            <div class="cal-day other-month"><div class="cal-date">1</div></div>
                            <div class="cal-day"><div class="cal-date">2</div><div class="cal-event scheduled">10:00 Rajesh K.</div></div>
                            <div class="cal-day"><div class="cal-date">3</div></div>
                            <div class="cal-day"><div class="cal-date">4</div><div class="cal-event completed">2:00 Priya S.</div></div>
                            <div class="cal-day"><div class="cal-date">5</div><div class="cal-event scheduled">9:00 Amit V.</div><div class="cal-event scheduled">3:00 Sneha K.</div></div>
                            <div class="cal-day"><div class="cal-date">6</div></div>
                            <div class="cal-day"><div class="cal-date">7</div></div>

                            <!-- Week 2 -->
                            <div class="cal-day"><div class="cal-date">8</div></div>
                            <div class="cal-day"><div class="cal-date">9</div><div class="cal-event completed">11:00 Karan M.</div></div>
                            <div class="cal-day"><div class="cal-date">10</div><div class="cal-event cancelled">10:00 Divya R.</div></div>
                            <div class="cal-day"><div class="cal-date">11</div></div>
                            <div class="cal-day"><div class="cal-date">12</div><div class="cal-event completed">10:00 Nikhil K.</div><div class="cal-event completed">2:00 Suresh K.</div></div>
                            <div class="cal-day"><div class="cal-date">13</div><div class="cal-event completed">2:00 Priya S.</div></div>
                            <div class="cal-day"><div class="cal-date">14</div><div class="cal-event cancelled">3:00 Sneha K.</div></div>

                            <!-- Week 3 -->
                            <div class="cal-day"><div class="cal-date">15</div><div class="cal-event completed">11:00 Amit V.</div></div>
                            <div class="cal-day today selected has-events"><div class="cal-date">16</div><div class="cal-event ongoing">2:00 Priya S.</div><div class="cal-event scheduled">4:00 Rajesh K.</div></div>
                            <div class="cal-day"><div class="cal-date">17</div></div>
                            <div class="cal-day"><div class="cal-date">18</div><div class="cal-event scheduled">10:00 Rajesh K.</div><div class="cal-event scheduled">2:00 Karan M.</div><div class="cal-more">+1 more</div></div>
                            <div class="cal-day"><div class="cal-date">19</div><div class="cal-event scheduled">9:00 Karan M.</div></div>
                            <div class="cal-day"><div class="cal-date">20</div><div class="cal-event scheduled">4:00 Divya R.</div></div>
                            <div class="cal-day"><div class="cal-date">21</div></div>

                            <!-- Week 4 -->
                            <div class="cal-day"><div class="cal-date">22</div></div>
                            <div class="cal-day"><div class="cal-date">23</div><div class="cal-event scheduled">10:00 New Student</div></div>
                            <div class="cal-day"><div class="cal-date">24</div></div>
                            <div class="cal-day"><div class="cal-date">25</div></div>
                            <div class="cal-day"><div class="cal-date">26</div></div>
                            <div class="cal-day"><div class="cal-date">27</div><div class="cal-event scheduled">11:00 Sneha K.</div></div>
                            <div class="cal-day"><div class="cal-date">28</div></div>

                            <!-- Week 5 -->
                            <div class="cal-day"><div class="cal-date">29</div></div>
                            <div class="cal-day"><div class="cal-date">30</div><div class="cal-event scheduled">10:00 Amit V.</div></div>
                            <div class="cal-day"><div class="cal-date">31</div></div>
                            <div class="cal-day other-month"><div class="cal-date">1</div></div>
                            <div class="cal-day other-month"><div class="cal-date">2</div></div>
                            <div class="cal-day other-month"><div class="cal-date">3</div></div>
                            <div class="cal-day other-month"><div class="cal-date">4</div></div>
                        </div>
                    </div>

                    <!-- Right Sidebar -->
                    <div class="sidebar-panel">
                        <!-- Mini Calendar -->
                        <div class="sidebar-card">
                            <div class="mini-cal-header">
                                <span class="mini-cal-title">December 2024</span>
                                <div class="mini-cal-nav">
                                    <button><i class="fas fa-chevron-left"></i></button>
                                    <button><i class="fas fa-chevron-right"></i></button>
                                </div>
                            </div>
                            <div class="mini-cal-grid">
                                <div class="mini-cal-day-header">S</div>
                                <div class="mini-cal-day-header">M</div>
                                <div class="mini-cal-day-header">T</div>
                                <div class="mini-cal-day-header">W</div>
                                <div class="mini-cal-day-header">T</div>
                                <div class="mini-cal-day-header">F</div>
                                <div class="mini-cal-day-header">S</div>
                                <div class="mini-cal-day other">1</div>
                                <div class="mini-cal-day has-event">2</div>
                                <div class="mini-cal-day">3</div>
                                <div class="mini-cal-day has-event">4</div>
                                <div class="mini-cal-day has-event">5</div>
                                <div class="mini-cal-day">6</div>
                                <div class="mini-cal-day">7</div>
                                <div class="mini-cal-day">8</div>
                                <div class="mini-cal-day has-event">9</div>
                                <div class="mini-cal-day has-event">10</div>
                                <div class="mini-cal-day">11</div>
                                <div class="mini-cal-day has-event">12</div>
                                <div class="mini-cal-day has-event">13</div>
                                <div class="mini-cal-day has-event">14</div>
                                <div class="mini-cal-day has-event">15</div>
                                <div class="mini-cal-day today has-event">16</div>
                                <div class="mini-cal-day">17</div>
                                <div class="mini-cal-day has-event">18</div>
                                <div class="mini-cal-day has-event">19</div>
                                <div class="mini-cal-day has-event">20</div>
                                <div class="mini-cal-day">21</div>
                                <div class="mini-cal-day">22</div>
                                <div class="mini-cal-day has-event">23</div>
                                <div class="mini-cal-day">24</div>
                                <div class="mini-cal-day">25</div>
                                <div class="mini-cal-day">26</div>
                                <div class="mini-cal-day has-event">27</div>
                                <div class="mini-cal-day">28</div>
                                <div class="mini-cal-day">29</div>
                                <div class="mini-cal-day has-event">30</div>
                                <div class="mini-cal-day">31</div>
                            </div>
                        </div>

                        <!-- Today's Sessions -->
                        <div class="sidebar-card">
                            <div class="sidebar-card-title">
                                Today's Sessions
                                <span class="badge badge-primary">3</span>
                            </div>

                            <div class="upcoming-item">
                                <div class="upcoming-time-block">
                                    <div class="upcoming-time">10:00</div>
                                    <div class="upcoming-duration">60 min</div>
                                </div>
                                <div class="upcoming-info completed">
                                    <p class="upcoming-name">Amit Verma</p>
                                    <p class="upcoming-course">BCA — Follow-up</p>
                                    <div class="upcoming-mode"><i class="fas fa-check-circle" style="color:var(--success)"></i> Completed</div>
                                </div>
                            </div>

                            <div class="upcoming-item">
                                <div class="upcoming-time-block">
                                    <div class="upcoming-time">2:00</div>
                                    <div class="upcoming-duration">60 min</div>
                                </div>
                                <div class="upcoming-info">
                                    <p class="upcoming-name">Priya Sharma</p>
                                    <p class="upcoming-course">MBA — Career Guidance</p>
                                    <div class="upcoming-mode"><i class="fas fa-circle" style="color:var(--warning);font-size:8px"></i> Ongoing</div>
                                </div>
                            </div>

                            <div class="upcoming-item">
                                <div class="upcoming-time-block">
                                    <div class="upcoming-time">4:00</div>
                                    <div class="upcoming-duration">45 min</div>
                                </div>
                                <div class="upcoming-info">
                                    <p class="upcoming-name">Rajesh Kumar</p>
                                    <p class="upcoming-course">B.Tech CSE — Admission</p>
                                    <div class="upcoming-mode"><i class="fas fa-video"></i> Online - Zoom</div>
                                </div>
                            </div>
                        </div>

                        <!-- Counselor Filter -->
                        <div class="sidebar-card">
                            <div class="sidebar-card-title">Counselors</div>

                            <div class="counselor-filter-list">
                                <div class="counselor-filter-item active">
                                    <div class="counselor-color" style="background:var(--primary)"></div>
                                    <span class="counselor-filter-name">Sarah Patel</span>
                                    <span class="counselor-filter-count">8</span>
                                </div>
                                <div class="counselor-filter-item active">
                                    <div class="counselor-color" style="background:var(--success)"></div>
                                    <span class="counselor-filter-name">Rahul Gupta</span>
                                    <span class="counselor-filter-count">5</span>
                                </div>
                                <div class="counselor-filter-item active">
                                    <div class="counselor-color" style="background:var(--warning)"></div>
                                    <span class="counselor-filter-name">Meera Patil</span>
                                    <span class="counselor-filter-count">6</span>
                                </div>
                                <div class="counselor-filter-item active">
                                    <div class="counselor-color" style="background:var(--danger)"></div>
                                    <span class="counselor-filter-name">Vikram Kumar</span>
                                    <span class="counselor-filter-count">4</span>
                                </div>
                            </div>
                        </div>

                      
                    </div>
                </div>
            </div>
        </main>

</asp:Content>
