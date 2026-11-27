<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="Followup_Calendar.aspx.cs" Inherits="EduFlow.Admin.Followup_Calendar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
     Follow-up Calendar | EduFlow CRM
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
.calendar-layout {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: var(--spacing-lg);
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
            flex-wrap: wrap;
            gap: var(--spacing-md);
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

        .current-period {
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
            padding: 6px 14px;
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
        }

        /* Week View */
        .week-view {
            overflow-x: auto;
        }

        .week-grid {
            display: grid;
            grid-template-columns: 80px repeat(7, 1fr);
            min-width: 800px;
        }

        .week-header {
            padding: 12px 8px;
            text-align: center;
            border-bottom: 1px solid var(--border-subtle);
            border-right: 1px solid var(--border-subtle);
            background: var(--surface-container-low);
        }

        .week-header:last-child {
            border-right: none;
        }

        .week-header-day {
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--on-surface-variant);
        }

        .week-header-date {
            font-size: 20px;
            font-weight: 700;
            color: var(--on-surface);
            margin-top: 4px;
        }

        .week-header.today .week-header-date {
            width: 36px;
            height: 36px;
            background: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 4px auto 0;
        }

        .time-label {
            padding: 8px;
            font-size: 11px;
            color: var(--on-surface-variant);
            text-align: right;
            border-right: 1px solid var(--border-subtle);
            border-bottom: 1px solid var(--border-subtle);
            height: 80px;
            display: flex;
            align-items: flex-start;
            justify-content: flex-end;
        }

        .week-cell {
            border-right: 1px solid var(--border-subtle);
            border-bottom: 1px solid var(--border-subtle);
            height: 80px;
            padding: 4px;
            position: relative;
        }

        .week-cell:last-child {
            border-right: none;
        }

        .week-event {
            padding: 4px 8px;
            border-radius: var(--radius-sm);
            font-size: 11px;
            font-weight: 500;
            margin-bottom: 2px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 4px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .week-event:hover {
            opacity: 0.85;
            transform: scale(1.02);
        }

        .week-event.call {
            background: rgba(79, 70, 229, 0.15);
            color: var(--primary);
            border-left: 3px solid var(--primary);
        }

        .week-event.email {
            background: rgba(0, 81, 213, 0.15);
            color: var(--info);
            border-left: 3px solid var(--info);
        }

        .week-event.whatsapp {
            background: rgba(37, 211, 102, 0.15);
            color: #25d366;
            border-left: 3px solid #25d366;
        }

        .week-event.meeting {
            background: rgba(34, 197, 94, 0.15);
            color: var(--success);
            border-left: 3px solid var(--success);
        }

        .week-event.overdue {
            background: rgba(239, 68, 68, 0.15);
            color: var(--danger);
            border-left: 3px solid var(--danger);
        }

        .week-event.completed {
            background: rgba(34, 197, 94, 0.15);
            color: var(--success);
            border-left: 3px solid var(--success);
            text-decoration: line-through;
            opacity: 0.6;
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

        /* Agenda List */
        .agenda-item {
            display: flex;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm) 0;
            border-bottom: 1px solid var(--border-subtle);
            transition: all 0.2s ease;
            cursor: pointer;
        }

        .agenda-item:hover {
            background: var(--surface-container-low);
            margin: 0 calc(var(--spacing-sm) * -1);
            padding-left: var(--spacing-sm);
            padding-right: var(--spacing-sm);
            border-radius: var(--radius-md);
        }

        .agenda-item:last-child {
            border-bottom: none;
        }

        .agenda-time-block {
            width: 56px;
            text-align: center;
            flex-shrink: 0;
        }

        .agenda-time {
            font-size: 13px;
            font-weight: 600;
            color: var(--primary);
        }

        .agenda-type-icon {
            font-size: 10px;
            color: var(--on-surface-variant);
        }

        .agenda-info {
            flex: 1;
            padding-left: var(--spacing-sm);
            border-left: 3px solid var(--primary);
        }

        .agenda-info.overdue {
            border-left-color: var(--danger);
        }

        .agenda-info.completed {
            border-left-color: var(--success);
        }

        .agenda-info.email-type {
            border-left-color: var(--info);
        }

        .agenda-info.whatsapp-type {
            border-left-color: #25d366;
        }

        .agenda-name {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .agenda-detail {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .agenda-actions {
            display: flex;
            gap: 4px;
            align-items: flex-start;
            flex-shrink: 0;
        }

        .agenda-action-btn {
            width: 28px;
            height: 28px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-sm);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            color: var(--on-surface-variant);
            transition: all 0.2s ease;
        }

        .agenda-action-btn:hover {
            background: var(--primary);
            color: white;
            border-color: var(--primary);
        }

        .agenda-action-btn.complete:hover {
            background: var(--success);
            border-color: var(--success);
        }

        /* Summary Stats */
        .daily-summary {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: var(--spacing-sm);
        }

        .summary-stat {
            text-align: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
        }

        .summary-stat-value {
            font-size: 24px;
            font-weight: 700;
            margin: 0;
        }

        .summary-stat-label {
            font-size: 11px;
            font-weight: 500;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-top: 2px;
        }

        /* Type Legend */
        .type-legend {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm);
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
            font-size: 13px;
            color: var(--on-surface-variant);
        }

        .legend-color {
            width: 16px;
            height: 12px;
            border-radius: 2px;
        }

        .legend-color.call { background: rgba(79, 70, 229, 0.15); border-left: 3px solid var(--primary); }
        .legend-color.email { background: rgba(0, 81, 213, 0.15); border-left: 3px solid var(--info); }
        .legend-color.whatsapp { background: rgba(37, 211, 102, 0.15); border-left: 3px solid #25d366; }
        .legend-color.meeting { background: rgba(34, 197, 94, 0.15); border-left: 3px solid var(--success); }
        .legend-color.overdue { background: rgba(239, 68, 68, 0.15); border-left: 3px solid var(--danger); }

        /* FAB */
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
        }

        @media (max-width: 768px) {
            .fab-btn {
                bottom: 16px;
                right: 16px;
                width: 56px;
                height: 56px;
            }
        }
@media (max-width: 768px) {
            .calendar-layout { grid-template-columns: 1fr !important; }
            .search-box { width: 100% !important; }
            .filter-group { min-width: auto !important; width: 100% !important; }
            .table-container, .user-table-card, .inquiry-table-card, .counseling-table-card,
            .followup-table-card, .student-table-card, .application-table-card { overflow-x: auto !important; -webkit-overflow-scrolling: touch; }
            .table, .user-table, .matrix-table { min-width: 550px !important; }
            .matrix-table { min-width: 800px !important; }
            .card-header { flex-wrap: wrap !important; gap: 8px !important; }
            .table-header { flex-direction: column !important; align-items: flex-start !important; }
            .table-actions { width: 100% !important; flex-wrap: wrap !important; }
            .table-footer { flex-direction: column !important; gap: 12px !important; align-items: flex-start !important; }
            .permissions-detail-layout { grid-template-columns: 1fr !important; }
            .role-cards-grid { grid-template-columns: 1fr 1fr !important; }
        }
        @media (max-width: 576px) {
            .filter-row { grid-template-columns: 1fr !important; }
            .role-cards-grid { grid-template-columns: 1fr !important; }
            .quick-action-grid { grid-template-columns: repeat(2, 1fr) !important; }
            .users-grid { grid-template-columns: 1fr !important; }
            .form-actions { flex-direction: column !important; }
            .form-actions .btn { width: 100% !important; justify-content: center !important; }
            .stats-grid-4 { grid-template-columns: 1fr 1fr !important; }
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-left">
                    
                    
                </div>
                <div class="topbar-right">
                    
                    <a href="<%= ResolveUrl("~/Admin/Profile.aspx") %>" class="topbar-icon-btn" title="My Profile"><i class="fas fa-user-circle"></i></a>
                </div>
            </header>

            <div class="content-area">
                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <h1 class="headline-lg mb-1">Follow-up Calendar</h1>
                        <p class="text-muted">Visual overview of all scheduled follow-ups</p>
                    </div>
                  
                </div>

                <div class="calendar-layout">
                    <!-- Calendar -->
                    <div class="calendar-card">
                        <div class="calendar-toolbar">
                            <div class="calendar-nav">
                                <button type="button" class="cal-nav-btn" id="prevWeek"><i class="fas fa-chevron-left"></i></button>
                                <span class="current-period" id="currentPeriod">This Week</span>
                                <button type="button" class="cal-nav-btn" id="nextWeek"><i class="fas fa-chevron-right"></i></button>
                                <button type="button" class="cal-today-btn" id="todayBtn">Today</button>
                            </div>
                            <div class="view-controls">
                                <button type="button" class="view-btn" data-view="day">Day</button>
                                <button type="button" class="view-btn active" data-view="week">Week</button>
                                <button type="button" class="view-btn" data-view="month">Month</button>
                            </div>
                        </div>

                        <div id="dayView" style="display:none; padding: 16px;"></div>
                        <div id="monthView" style="display:none; padding: 16px;"></div>

                        <!-- Week View -->
                        <div class="week-view" id="weekView">
                            <div class="week-grid">
                                <!-- Headers -->
                                <div class="week-header"></div>
                                <div class="week-header"><div class="week-header-day">Sun</div><div class="week-header-date">15</div></div>
                                <div class="week-header today"><div class="week-header-day">Mon</div><div class="week-header-date">16</div></div>
                                <div class="week-header"><div class="week-header-day">Tue</div><div class="week-header-date">17</div></div>
                                <div class="week-header"><div class="week-header-day">Wed</div><div class="week-header-date">18</div></div>
                                <div class="week-header"><div class="week-header-day">Thu</div><div class="week-header-date">19</div></div>
                                <div class="week-header"><div class="week-header-day">Fri</div><div class="week-header-date">20</div></div>
                                <div class="week-header"><div class="week-header-day">Sat</div><div class="week-header-date">21</div></div>

                                <!-- 9 AM -->
                                <div class="time-label">9 AM</div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Rajesh K.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event email"><i class="fas fa-envelope"></i> Amit V.</div></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Karan M.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>

                                <!-- 10 AM -->
                                <div class="time-label">10 AM</div>
                                <div class="week-cell"><div class="week-event overdue"><i class="fas fa-exclamation"></i> Nikhil K.</div></div>
                                <div class="week-cell"><div class="week-event whatsapp"><i class="fab fa-whatsapp"></i> Sneha K.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Divya R.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event meeting"><i class="fas fa-video"></i> Arjun K.</div></div>
                                <div class="week-cell"></div>

                                <!-- 11 AM -->
                                <div class="time-label">11 AM</div>
                                <div class="week-cell"><div class="week-event completed"><i class="fas fa-check"></i> Priya S.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Meena J.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event email"><i class="fas fa-envelope"></i> Suresh K.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>

                                <!-- 12 PM -->
                                <div class="time-label">12 PM</div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>

                                <!-- 1 PM -->
                                <div class="time-label">1 PM</div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>

                                <!-- 2 PM -->
                                <div class="time-label">2 PM</div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Priya S.</div></div>
                                <div class="week-cell"><div class="week-event whatsapp"><i class="fab fa-whatsapp"></i> Arun M.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event meeting"><i class="fas fa-video"></i> New Student</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>

                                <!-- 3 PM -->
                                <div class="time-label">3 PM</div>
                                <div class="week-cell"><div class="week-event overdue"><i class="fas fa-exclamation"></i> Divya R.</div></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Rajesh K.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event email"><i class="fas fa-envelope"></i> Nikhil K.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Sneha K.</div></div>
                                <div class="week-cell"></div>

                                <!-- 4 PM -->
                                <div class="time-label">4 PM</div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event call"><i class="fas fa-phone"></i> Divya R.</div></div>
                                <div class="week-cell"></div>

                                <!-- 5 PM -->
                                <div class="time-label">5 PM</div>
                                <div class="week-cell"></div>
                                <div class="week-cell"><div class="week-event meeting"><i class="fas fa-video"></i> Priya S.</div></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                                <div class="week-cell"></div>
                            </div>
                        </div>
                    </div>

                    <!-- Right Sidebar -->
                    <div class="sidebar-panel">
                        <!-- Today's Summary -->
                        <div class="sidebar-card">
                            <div class="sidebar-card-title">Today's Summary <span class="badge badge-primary">Dec 16</span></div>
                            <div class="daily-summary">
                                <div class="summary-stat">
                                    <p class="summary-stat-value" style="color:var(--primary)">8</p>
                                    <p class="summary-stat-label">Scheduled</p>
                                </div>
                                <div class="summary-stat">
                                    <p class="summary-stat-value" style="color:var(--success)">3</p>
                                    <p class="summary-stat-label">Completed</p>
                                </div>
                                <div class="summary-stat">
                                    <p class="summary-stat-value" style="color:var(--danger)">2</p>
                                    <p class="summary-stat-label">Overdue</p>
                                </div>
                                <div class="summary-stat">
                                    <p class="summary-stat-value" style="color:var(--warning)">3</p>
                                    <p class="summary-stat-label">Remaining</p>
                                </div>
                            </div>
                        </div>

                        <!-- Today's Agenda -->
                        <div class="sidebar-card">
                            <div class="sidebar-card-title">Today's Agenda</div>

                            <div class="agenda-item" >
                                <div class="agenda-time-block">
                                    <div class="agenda-time">9:00</div>
                                    <div class="agenda-type-icon"><i class="fas fa-phone"></i></div>
                                </div>
                                <div class="agenda-info completed">
                                    <p class="agenda-name" style="text-decoration:line-through;opacity:0.6">Rajesh Kumar</p>
                                    <p class="agenda-detail">Call — Application process</p>
                                </div>
                                <div class="agenda-actions">
                                    <span style="font-size:11px;color:var(--success)"><i class="fas fa-check"></i></span>
                                </div>
                            </div>

                            <div class="agenda-item">
                                <div class="agenda-time-block">
                                    <div class="agenda-time">10:00</div>
                                    <div class="agenda-type-icon"><i class="fab fa-whatsapp"></i></div>
                                </div>
                                <div class="agenda-info whatsapp-type">
                                    <p class="agenda-name">Sneha Kapoor</p>
                                    <p class="agenda-detail">WhatsApp — Admission reminder</p>
                                </div>
                                <div class="agenda-actions">
                                    <button class="agenda-action-btn complete" title="Complete"><i class="fas fa-check"></i></button>
                                    <button class="agenda-action-btn" title="Reschedule"><i class="fas fa-redo"></i></button>
                                </div>
                            </div>

                            <div class="agenda-item" >
                                <div class="agenda-time-block">
                                    <div class="agenda-time">2:00</div>
                                    <div class="agenda-type-icon"><i class="fas fa-phone"></i></div>
                                </div>
                                <div class="agenda-info">
                                    <p class="agenda-name">Priya Sharma</p>
                                    <p class="agenda-detail">Call — Confirm counseling</p>
                                </div>
                                <div class="agenda-actions">
                                    <button class="agenda-action-btn complete" title="Complete"><i class="fas fa-check"></i></button>
                                    <button class="agenda-action-btn" title="Call"><i class="fas fa-phone"></i></button>
                                </div>
                            </div>

                            <div class="agenda-item">
                                <div class="agenda-time-block">
                                    <div class="agenda-time">3:00</div>
                                    <div class="agenda-type-icon"><i class="fas fa-phone"></i></div>
                                </div>
                                <div class="agenda-info">
                                    <p class="agenda-name">Rajesh Kumar</p>
                                    <p class="agenda-detail">Call — Document submission</p>
                                </div>
                                <div class="agenda-actions">
                                    <button class="agenda-action-btn complete" title="Complete"><i class="fas fa-check"></i></button>
                                    <button class="agenda-action-btn" title="Call"><i class="fas fa-phone"></i></button>
                                </div>
                            </div>

                            <div class="agenda-item" >
                                <div class="agenda-time-block">
                                    <div class="agenda-time">5:00</div>
                                    <div class="agenda-type-icon"><i class="fas fa-video"></i></div>
                                </div>
                                <div class="agenda-info">
                                    <p class="agenda-name">Priya Sharma</p>
                                    <p class="agenda-detail">Meeting — Campus tour</p>
                                </div>
                                <div class="agenda-actions">
                                    <button class="agenda-action-btn" title="Join"><i class="fas fa-video"></i></button>
                                </div>
                            </div>
                        </div>

                        <!-- Overdue -->
                        <div class="sidebar-card" style="border-left:4px solid var(--danger)">
                            <div class="sidebar-card-title" style="color:var(--danger)"><i class="fas fa-exclamation-triangle"></i> Overdue <span class="badge badge-danger">2</span></div>

                            <div class="agenda-item">
                                <div class="agenda-time-block">
                                    <div class="agenda-time" style="color:var(--danger)">Dec 14</div>
                                    <div class="agenda-type-icon"><i class="fas fa-phone"></i></div>
                                </div>
                                <div class="agenda-info overdue">
                                    <p class="agenda-name">Nikhil Kumar</p>
                                    <p class="agenda-detail">Call — No-show reschedule</p>
                                </div>
                                <div class="agenda-actions">
                                    <button class="agenda-action-btn" title="Call Now"><i class="fas fa-phone"></i></button>
                                </div>
                            </div>

                            <div class="agenda-item">
                                <div class="agenda-time-block">
                                    <div class="agenda-time" style="color:var(--danger)">Dec 15</div>
                                    <div class="agenda-type-icon"><i class="fas fa-envelope"></i></div>
                                </div>
                                <div class="agenda-info overdue">
                                    <p class="agenda-name">Divya Reddy</p>
                                    <p class="agenda-detail">Email — Fee structure</p>
                                </div>
                                <div class="agenda-actions">
                                    <button class="agenda-action-btn" title="Send Now"><i class="fas fa-envelope"></i></button>
                                </div>
                            </div>
                        </div>

                        <!-- Legend -->
                       
                       
                    </div>
                </div>
            </div>
        </main>

        <script>
            const calendarFollowups = <%= FollowupsJson ?? "[]" %>;
            let currentDate = new Date();
            let currentView = 'week';

            function toIsoDate(d) {
                return d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0');
            }

            function renderCalendar() {
                const dayEl = document.getElementById('dayView');
                const weekEl = document.getElementById('weekView');
                const monthEl = document.getElementById('monthView');
                const periodEl = document.getElementById('currentPeriod');
                const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

                dayEl.style.display = 'none';
                weekEl.style.display = 'none';
                monthEl.style.display = 'none';

                if (currentView === 'day') {
                    dayEl.style.display = 'block';
                    const iso = toIsoDate(currentDate);
                    periodEl.textContent = months[currentDate.getMonth()] + ' ' + currentDate.getDate() + ', ' + currentDate.getFullYear();
                    const items = calendarFollowups.filter(f => f.date === iso);
                    if (items.length === 0) {
                        dayEl.innerHTML = '<div class="alert alert-light border text-center my-3">No follow-ups scheduled for this day.</div>';
                    } else {
                        dayEl.innerHTML = items.map(f =>
                            `<div class="agenda-item mb-2">
                                <div class="agenda-time-block"><div class="agenda-time">${f.time}</div></div>
                                <div class="agenda-info"><p class="agenda-name">${f.name}</p><p class="agenda-detail">${f.type} &mdash; ${f.subject || f.status}</p></div>
                                <a class="btn btn-sm btn-outline-primary" href="FollowupDetails.aspx?id=${f.id}">View</a>
                            </div>`
                        ).join('');
                    }
                } else if (currentView === 'month') {
                    monthEl.style.display = 'block';
                    const year = currentDate.getFullYear();
                    const month = currentDate.getMonth();
                    periodEl.textContent = months[month] + ' ' + year;

                    const firstDay = new Date(year, month, 1).getDay();
                    const daysInMonth = new Date(year, month + 1, 0).getDate();
                    let html = '<div style="display:grid;grid-template-columns:repeat(7,1fr);gap:6px;text-align:center;">';
                    ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].forEach(d => {
                        html += `<div style="font-size:11px;font-weight:700;color:var(--on-surface-variant);padding:6px;">${d}</div>`;
                    });
                    for (let i = 0; i < firstDay; i++) html += '<div></div>';
                    for (let d = 1; d <= daysInMonth; d++) {
                        const iso = year + '-' + String(month + 1).padStart(2, '0') + '-' + String(d).padStart(2, '0');
                        const dayItems = calendarFollowups.filter(f => f.date === iso);
                        const isToday = iso === toIsoDate(new Date());
                        html += `<div style="min-height:74px;padding:6px;border:1px solid var(--border-subtle);border-radius:8px;text-align:left;background:${isToday ? 'rgba(79,70,229,0.06)' : 'white'};">
                            <div style="font-size:12px;font-weight:700;margin-bottom:4px;">${d}</div>
                            ${dayItems.slice(0, 2).map(f => `<a href="FollowupDetails.aspx?id=${f.id}" style="display:block;font-size:10px;padding:2px 4px;margin-bottom:2px;border-radius:4px;background:rgba(79,70,229,0.1);color:var(--primary);text-decoration:none;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">${f.name}</a>`).join('')}
                            ${dayItems.length > 2 ? `<div style="font-size:10px;color:var(--on-surface-variant);">+${dayItems.length - 2} more</div>` : ''}
                        </div>`;
                    }
                    html += '</div>';
                    monthEl.innerHTML = html;
                } else {
                    weekEl.style.display = 'block';
                    const start = new Date(currentDate);
                    start.setDate(currentDate.getDate() - currentDate.getDay());
                    const end = new Date(start);
                    end.setDate(start.getDate() + 6);
                    periodEl.textContent = months[start.getMonth()] + ' ' + start.getDate() + ' \u2014 ' + months[end.getMonth()] + ' ' + end.getDate() + ', ' + end.getFullYear();
                }
            }

            document.querySelectorAll('.view-btn').forEach(btn => {
                btn.addEventListener('click', function () {
                    document.querySelectorAll('.view-btn').forEach(b => b.classList.remove('active'));
                    this.classList.add('active');
                    currentView = this.getAttribute('data-view') || 'week';
                    renderCalendar();
                });
            });

            document.getElementById('prevWeek').addEventListener('click', function () {
                if (currentView === 'day') currentDate.setDate(currentDate.getDate() - 1);
                else if (currentView === 'month') currentDate.setMonth(currentDate.getMonth() - 1);
                else currentDate.setDate(currentDate.getDate() - 7);
                renderCalendar();
            });

            document.getElementById('nextWeek').addEventListener('click', function () {
                if (currentView === 'day') currentDate.setDate(currentDate.getDate() + 1);
                else if (currentView === 'month') currentDate.setMonth(currentDate.getMonth() + 1);
                else currentDate.setDate(currentDate.getDate() + 7);
                renderCalendar();
            });

            document.getElementById('todayBtn').addEventListener('click', function () {
                currentDate = new Date();
                renderCalendar();
            });

            renderCalendar();
        </script>
</asp:Content>
