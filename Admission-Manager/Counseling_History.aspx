<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Counseling_History.aspx.cs" Inherits="EduFlow.Admission_Manager.Counseling_History" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Counseling History | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* History Header */
        .history-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            color: white;
        }

        .history-header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .history-header-left {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
        }

        .history-icon {
            width: 64px;
            height: 64px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: var(--radius-xl);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
        }

        .history-header h1 {
            font-size: 28px;
            font-weight: 700;
            margin: 0 0 4px 0;
        }

        .history-header p {
            font-size: 14px;
            opacity: 0.9;
            margin: 0;
        }

        .header-btn {
            background: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            padding: 10px 20px;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

            .header-btn:hover {
                background: rgba(255, 255, 255, 0.3);
            }

        /* Filters */
        .filter-section {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .filter-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: var(--spacing-md);
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .filter-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .filter-select,
        .filter-input {
            height: 40px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 0 12px;
            font-size: 14px;
            background: white;
            transition: all 0.2s ease;
        }

            .filter-select:focus,
            .filter-input:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        /* History Timeline */
        .history-timeline {
            position: relative;
        }

        .month-section {
            margin-bottom: var(--spacing-xl);
        }

        .month-header {
            position: sticky;
            top: var(--topbar-height);
            z-index: 10;
            background: var(--background-main);
            padding: var(--spacing-sm) 0 var(--spacing-md) 0;
        }

        .month-label {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            padding: 8px 20px;
            border-radius: var(--radius-full);
            font-size: 14px;
            font-weight: 600;
        }

        .month-count {
            background: rgba(255, 255, 255, 0.3);
            padding: 2px 10px;
            border-radius: var(--radius-full);
            font-size: 12px;
        }

        /* History Card */
        .history-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            margin-bottom: var(--spacing-md);
            overflow: hidden;
            transition: all 0.3s ease;
        }

            .history-card:hover {
                box-shadow: var(--shadow-lg);
                transform: translateY(-2px);
            }

        .history-card-inner {
            display: grid;
            grid-template-columns: 100px 1fr auto;
            min-height: 120px;
        }

        .history-date-column {
            background: var(--surface-container-low);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: var(--spacing-md);
            border-right: 1px solid var(--border-subtle);
            text-align: center;
        }

        .history-day {
            font-size: 32px;
            font-weight: 700;
            color: var(--primary);
            line-height: 1;
        }

        .history-month-year {
            font-size: 11px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-top: 4px;
        }

        .history-weekday {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin-top: 2px;
        }

        .history-card-content {
            padding: var(--spacing-lg);
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .history-card-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: var(--spacing-sm);
        }

        .history-session-id {
            font-size: 12px;
            font-weight: 600;
            color: var(--primary);
        }

        .history-status {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 600;
        }

            .history-status.completed {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .history-status.cancelled {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

            .history-status.rescheduled {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

            .history-status.no-show {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

        .history-student-row {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
            margin-bottom: var(--spacing-sm);
        }

        .history-avatar {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 13px;
            flex-shrink: 0;
        }

        .history-student-name {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .history-student-course {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .history-meta {
            display: flex;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .history-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 13px;
            color: var(--on-surface-variant);
        }

            .history-meta-item i {
                color: var(--primary);
                width: 14px;
                font-size: 13px;
            }

        .history-card-actions {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            gap: var(--spacing-sm);
            padding: var(--spacing-lg);
            border-left: 1px solid var(--border-subtle);
        }

        .history-action-btn {
            width: 40px;
            height: 40px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            cursor: pointer;
            color: var(--on-surface-variant);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }

            .history-action-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        /* Expanded Content */
        .history-card-expanded {
            display: none;
            padding: 0 var(--spacing-lg) var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin: 0 var(--spacing-lg);
        }

            .history-card-expanded.show {
                display: block;
            }

        .expanded-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: var(--spacing-lg);
            padding-top: var(--spacing-lg);
        }

        .expanded-item-label {
            font-size: 11px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 4px;
        }

        .expanded-item-value {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
        }

        .rating-display {
            display: flex;
            gap: 4px;
        }

            .rating-display i {
                font-size: 16px;
            }

                .rating-display i.filled {
                    color: var(--warning);
                }

                .rating-display i.empty {
                    color: var(--border-subtle);
                }

        .outcome-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 600;
        }

            .outcome-badge.positive {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .outcome-badge.neutral {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

            .outcome-badge.negative {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

            .outcome-badge.followup {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

        /* Summary Stats */
        .summary-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: var(--spacing-md);
        }

        .summary-stat {
            text-align: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
        }

        .summary-stat-value {
            font-size: 28px;
            font-weight: 700;
            margin: 0;
        }

        .summary-stat-label {
            font-size: 11px;
            font-weight: 500;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-top: 4px;
        }

        .chart-container {
            position: relative;
            height: 250px;
        }

        @media (max-width: 768px) {
            .history-card-inner {
                grid-template-columns: 1fr;
            }

            .history-date-column {
                flex-direction: row;
                gap: var(--spacing-md);
                border-right: none;
                border-bottom: 1px solid var(--border-subtle);
            }

            .history-card-actions {
                flex-direction: row;
                border-left: none;
                border-top: 1px solid var(--border-subtle);
            }

            .filter-row {
                grid-template-columns: 1fr;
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

            .table-container,
            .user-table-card,
            .inquiry-table-card,
            .counseling-table-card,
            .followup-table-card,
            .student-table-card,
            .application-table-card {
                overflow-x: auto !important;
                -webkit-overflow-scrolling: touch;
            }

            .table,
            .user-table,
            .matrix-table {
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
<form id="formCounselingHistory" runat="server">
<main class="main-content" id="mainContent">
            <header class="topbar">
             <div class="topbar-search">
    <i class="fas fa-search"></i>
    <input type="text" placeholder="Search applications, students...">
</div>
            </header>

            <div class="content-area">
                <!-- History Header -->
                <div class="history-header">
                    <div class="history-header-content">
                        <div class="history-header-left">
                            <div class="history-icon"><i class="fas fa-history"></i></div>
                            <div>
                                <h1>Counseling History</h1>
                                <p>Complete record of all past counseling sessions</p>
                            </div>
                        </div>
                        <div class="d-flex gap-2">
                            <button class="header-btn"><i class="fas fa-download"></i> Export</button>
                            <button class="header-btn"><i class="fas fa-print"></i> Print</button>
                        </div>
                    </div>
                </div>

                <!-- Summary Stats -->
                <div class="summary-card">
                    <div class="summary-grid">
                        <div class="summary-stat">
                            <p class="summary-stat-value" style="color: var(--primary)"><asp:Literal ID="litTotalSessions" runat="server" Text="0" /></p>
                            <p class="summary-stat-label">Total Sessions</p>
                        </div>
                        <div class="summary-stat">
                            <p class="summary-stat-value" style="color: var(--success)"><asp:Literal ID="litCompletedSessions" runat="server" Text="0" /></p>
                            <p class="summary-stat-label">Completed</p>
                        </div>
                        <div class="summary-stat">
                            <p class="summary-stat-value" style="color: var(--danger)"><asp:Literal ID="litCancelledSessions" runat="server" Text="0" /></p>
                            <p class="summary-stat-label">Cancelled</p>
                        </div>
                        <div class="summary-stat">
                            <p class="summary-stat-value" style="color: var(--warning)"><asp:Literal ID="litNoShowSessions" runat="server" Text="0" /></p>
                            <p class="summary-stat-label">No-Show</p>
                        </div>
                        <div class="summary-stat">
                            <p class="summary-stat-value" style="color: var(--info)"><asp:Literal ID="litSuccessRate" runat="server" Text="0%" /></p>
                            <p class="summary-stat-label">Success Rate</p>
                        </div>
                        <div class="summary-stat">
                            <p class="summary-stat-value" style="color: var(--tertiary)"><asp:Literal ID="litAvgRating" runat="server" Text="4.8" /></p>
                            <p class="summary-stat-label">Avg Rating</p>
                        </div>
                    </div>
                </div>

                <div class="row g-3">
                    <div class="col-lg-8">
                        <!-- Filters -->
                        <div class="filter-section">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h3 style="font-size:16px;font-weight:600;margin:0">Filters</h3>
                                <button class="btn btn-sm btn-secondary" id="resetFilters"><i class="fas fa-redo"></i>
                                    Reset</button>
                            </div>
                            <div class="filter-row">
                                <div class="filter-group">
                                    <label class="filter-label">Counselor</label>
                                    <select class="filter-select" id="filterCounselor">
                                        <option value="">All Counselors</option>
                                        <option>Sarah Patel</option>
                                        <option>Rahul Gupta</option>
                                        <option>Meera Patil</option>
                                        <option>Vikram Kumar</option>
                                    </select>
                                </div>
                                <div class="filter-group">
                                    <label class="filter-label">Status</label>
                                    <select class="filter-select" id="filterStatus">
                                        <option value="">All Status</option>
                                        <option>Completed</option>
                                        <option>Cancelled</option>
                                        <option>Rescheduled</option>
                                        <option>No-Show</option>
                                    </select>
                                </div>
                                <div class="filter-group">
                                    <label class="filter-label">Outcome</label>
                                    <select class="filter-select" id="filterOutcome">
                                        <option value="">All Outcomes</option>
                                        <option>Positive</option>
                                        <option>Neutral</option>
                                        <option>Negative</option>
                                        <option>Follow-up Required</option>
                                    </select>
                                </div>
                                <div class="filter-group">
                                    <label class="filter-label">Date From</label>
                                    <input type="date" class="filter-input" id="filterDateFrom">
                                </div>
                                <div class="filter-group">
                                    <label class="filter-label">Date To</label>
                                    <input type="date" class="filter-input" id="filterDateTo">
                                </div>
                            </div>
                        </div>

                        <!-- History Timeline -->
                        <div class="history-timeline">
                            <asp:Repeater ID="rptHistoryCards" runat="server">
                                <ItemTemplate>
                                    <div class="history-card">
                                        <div class="history-card-inner">
                                            <div class="history-date-column">
                                                <div class="history-day"><%# Eval("session_date") != DBNull.Value ? Convert.ToDateTime(Eval("session_date")).ToString("dd") : "" %></div>
                                                <div class="history-month-year"><%# Eval("session_date") != DBNull.Value ? Convert.ToDateTime(Eval("session_date")).ToString("MMM yyyy") : "" %></div>
                                                <div class="history-weekday"><%# Eval("session_date") != DBNull.Value ? Convert.ToDateTime(Eval("session_date")).ToString("dddd") : "" %></div>
                                            </div>
                                            <div class="history-card-content">
                                                <div class="history-card-top">
                                                    <span class="history-session-id">#<%# Eval("session_no") %></span>
                                                    <span class="history-status <%# Convert.ToString(Eval("status")).ToLower() %>">
                                                        <i class="fas fa-check-circle"></i> <%# Eval("status") %>
                                                    </span>
                                                </div>
                                                <div class="history-student-row">
                                                    <div class="history-avatar"><%# GetInitials(Convert.ToString(Eval("student_name"))) %></div>
                                                    <div>
                                                        <p class="history-student-name"><%# Eval("student_name") %></p>
                                                        <p class="history-student-course"><%# Eval("agenda") %></p>
                                                    </div>
                                                </div>
                                                <div class="history-meta">
                                                    <div class="history-meta-item"><i class="far fa-clock"></i> <%# Eval("session_time") != DBNull.Value ? DateTime.Today.Add((TimeSpan)Eval("session_time")).ToString("hh:mm tt") : "10:00 AM" %></div>
                                                    <div class="history-meta-item"><i class="fas fa-video"></i> <%# Eval("mode") %></div>
                                                    <div class="history-meta-item"><i class="fas fa-user-tie"></i> <%# Eval("counselor_name") %></div>
                                                </div>
                                            </div>
                                            <div class="history-card-actions">
                                                <a class="history-action-btn" title="View Details" href='<%# ResolveUrl("~/Admission-Manager/Counseling-Details.aspx?id=" + Eval("id")) %>'>
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Performance Chart -->
                        <div class="summary-card">
                            <h3 style="font-size:16px;font-weight:600;margin-bottom:var(--spacing-md)">Monthly Trend
                            </h3>
                            <div class="chart-container">
                                <canvas id="historyChart"></canvas>
                            </div>
                        </div>

                        <!-- Outcome Distribution -->
                        <div class="summary-card">
                            <h3 style="font-size:16px;font-weight:600;margin-bottom:var(--spacing-md)">Outcome
                                Distribution</h3>
                            <div class="chart-container" style="height:200px">
                                <canvas id="outcomeChart"></canvas>
                            </div>
                        </div>

                        <!-- Top Counselors -->
                        <div class="summary-card">
                            <h3 style="font-size:16px;font-weight:600;margin-bottom:var(--spacing-md)">Top Counselors
                            </h3>
                            <div class="d-flex flex-column gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="history-avatar">SP</div>
                                    <div style="flex:1">
                                        <p style="margin:0;font-size:14px;font-weight:600">Sarah Patel</p>
                                        <p style="margin:0;font-size:12px;color:var(--on-surface-variant)">68 sessions •
                                            4.8 rating</p>
                                    </div>
                                    <span class="badge badge-success">Top</span>
                                </div>
                                <div class="d-flex align-items-center gap-3">
                                    <div class="history-avatar">RG</div>
                                    <div style="flex:1">
                                        <p style="margin:0;font-size:14px;font-weight:600">Rahul Gupta</p>
                                        <p style="margin:0;font-size:12px;color:var(--on-surface-variant)">55 sessions •
                                            4.6 rating</p>
                                    </div>
                                </div>
                                <div class="d-flex align-items-center gap-3">
                                    <div class="history-avatar">MP</div>
                                    <div style="flex:1">
                                        <p style="margin:0;font-size:14px;font-weight:600">Meera Patil</p>
                                        <p style="margin:0;font-size:12px;color:var(--on-surface-variant)">48 sessions •
                                            4.7 rating</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
   // Monthly Trend Chart
        const ctx1 = document.getElementById('historyChart').getContext('2d');
        const gradient = ctx1.createLinearGradient(0, 0, 0, 250);
        gradient.addColorStop(0, 'rgba(79, 70, 229, 0.2)');
        gradient.addColorStop(1, 'rgba(79, 70, 229, 0)');

        new Chart(ctx1, {
            type: 'line',
            data: {
                labels: ['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                datasets: [{
                    label: 'Sessions',
                    data: [18, 22, 28, 24, 32, 26],
                    borderColor: '#4f46e5',
                    backgroundColor: gradient,
                    borderWidth: 2,
                    fill: true,
                    tension: 0.4,
                    pointRadius: 4,
                    pointBackgroundColor: '#4f46e5'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: { legend: { display: false } },
                scales: {
                    y: { beginAtZero: true, grid: { color: 'rgba(0,0,0,0.05)' } },
                    x: { grid: { display: false } }
                }
            }
        });

        // Outcome Chart
        const ctx2 = document.getElementById('outcomeChart').getContext('2d');
        new Chart(ctx2, {
            type: 'doughnut',
            data: {
                labels: ['Positive', 'Neutral', 'Negative', 'Follow-up'],
                datasets: [{
                    data: [58, 22, 8, 12],
                    backgroundColor: ['#22C55E', '#F59E0B', '#EF4444', '#0051d5'],
                    borderWidth: 0,
                    borderRadius: 5,
                    spacing: 3
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '65%',
                plugins: {
                    legend: { position: 'bottom', labels: { padding: 16, usePointStyle: true, pointStyle: 'circle' } }
                }
            }
        });

        // Mobile);
    </script>
</form>
</asp:Content>
