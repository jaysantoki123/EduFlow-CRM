<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Counseling_List.aspx.cs" Inherits="EduFlow.Admission_Manager.Counseling_list" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Counseling List - EduFlow
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* View Toggle */
        .view-toggle {
            display: flex;
            background: var(--surface-container);
            border-radius: var(--radius-full);
            padding: 4px;
            gap: 4px;
        }

        .view-toggle-btn {
            padding: 8px 16px;
            border: none;
            background: transparent;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500;
            color: var(--on-surface-variant);
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .view-toggle-btn.active {
                background: var(--primary);
                color: white;
                box-shadow: 0 2px 8px rgba(79, 70, 229, 0.3);
            }

        /* Tabs Navigation */
        .tabs-nav {
            display: flex;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: 8px;
            gap: 4px;
            margin-bottom: var(--spacing-lg);
            overflow-x: auto;
        }

        .tab-btn {
            padding: 10px 20px;
            border: none;
            background: transparent;
            border-radius: var(--radius-lg);
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface-variant);
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.2s ease;
            position: relative;
        }

            .tab-btn:hover {
                background: var(--surface-container);
            }

            .tab-btn.active {
                background: var(--primary);
                color: white;
            }

        .tab-count {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 22px;
            height: 22px;
            padding: 0 6px;
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 600;
            margin-left: 8px;
        }

        .tab-btn .tab-count {
            background: rgba(255, 255, 255, 0.2);
            color: inherit;
        }

        .tab-btn:not(.active) .tab-count {
            background: var(--surface-container-high);
            color: var(--on-surface-variant);
        }

        /* Sessions Grid */
        .sessions-grid {
            display: none;
            grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
            gap: var(--spacing-lg);
        }

            .sessions-grid.active {
                display: grid;
            }

        .session-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            transition: all 0.3s ease;
        }

            .session-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
            }

        .session-card-stripe {
            height: 4px;
        }

            .session-card-stripe.scheduled {
                background: linear-gradient(90deg, var(--primary) 0%, var(--secondary) 100%);
            }

            .session-card-stripe.completed {
                background: linear-gradient(90deg, var(--success) 0%, #16a34a 100%);
            }

            .session-card-stripe.cancelled {
                background: linear-gradient(90deg, var(--danger) 0%, #dc2626 100%);
            }

            .session-card-stripe.ongoing {
                background: linear-gradient(90deg, var(--warning) 0%, #d97706 100%);
            }

            .session-card-stripe.rescheduled {
                background: linear-gradient(90deg, var(--info) 0%, #0041a8 100%);
            }

        .session-card-body {
            padding: var(--spacing-lg);
        }

        .session-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }

        .session-id {
            font-size: 13px;
            font-weight: 700;
            color: var(--primary);
        }

        .session-status {
            font-size: 12px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: var(--radius-full);
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

            .session-status.scheduled {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
            }

            .session-status.completed {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .session-status.ongoing {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

            .session-status.cancelled {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

            .session-status.rescheduled {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

        .session-student {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 16px;
        }

        .session-avatar {
            width: 44px;
            height: 44px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 700;
            font-size: 15px;
        }

        .session-student-name {
            font-size: 16px;
            font-weight: 700;
            color: var(--on-surface);
            margin: 0 0 2px;
        }

        .session-student-course {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .session-details-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            background: var(--surface-container-low);
            padding: 12px;
            border-radius: var(--radius-lg);
            margin-bottom: 16px;
        }

        .session-detail {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            color: var(--on-surface-variant);
        }

            .session-detail i {
                color: var(--primary);
                width: 14px;
            }

        .session-counselor {
            display: flex;
            align-items: center;
            gap: 10px;
            padding-top: 12px;
            border-top: 1px solid var(--border-subtle);
        }

        .counselor-avatar-sm {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--primary);
            color: white;
            font-size: 11px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .counselor-name-sm {
            font-size: 13px;
            font-weight: 600;
            margin: 0;
            color: var(--on-surface);
        }

        .counselor-role-sm {
            font-size: 11px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .session-card-footer {
            padding: 12px var(--spacing-lg);
            background: var(--surface-container-low);
            border-top: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            gap: 8px;
        }

        /* Performance Section */
        .performance-section {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            margin-top: var(--spacing-lg);
            display: none;
        }

            .performance-section.active {
                display: block;
            }

        .performance-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-view {
            display: none;
        }

            .table-view.active {
                display: block;
            }

        .sessions-table-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .sessions-table {
            width: 100%;
            border-collapse: collapse;
        }

            .sessions-table th {
                padding: 14px 16px;
                background: var(--surface-container-low);
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                color: var(--on-surface-variant);
                border-bottom: 1px solid var(--border-subtle);
            }

            .sessions-table td {
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
            }

        .table-footer {
            padding: var(--spacing-md) var(--spacing-lg);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .action-btn {
            width: 32px;
            height: 32px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

            .action-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="formCounseling" runat="server">
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-search d-flex align-items-center">
                <i class="fas fa-search me-2"></i>
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search sessions, students..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" CssClass="form-control form-control-sm border-0 bg-transparent text-white" />
            </div>
        </header>

        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">Counseling Monitoring</h1>
                    <p class="text-muted mb-0">Monitor all student counseling sessions, counselor ratings, and appointment schedules</p>
                </div>
                <div class="d-flex gap-2 align-items-center flex-wrap">
                    <div class="view-toggle">
                        <button type="button" class="view-toggle-btn active" id="cardViewBtn"><i class="fas fa-th-large"></i>Cards</button>
                        <button type="button" class="view-toggle-btn" id="tableViewBtn"><i class="fas fa-list"></i>Table</button>
                    </div>
                    <a href="<%= ResolveUrl("~/Admission-Manager/Schedule_Counseling.aspx") %>" class="btn btn-outline-secondary">
                        <i class="fas fa-plus me-1"></i>Schedule Session
                    </a>
                    <a href="<%= ResolveUrl("~/Admission-Manager/Counseling_Calendar.aspx") %>" class="btn btn-primary">
                        <i class="far fa-calendar-alt me-1"></i>Counseling Calendar
                    </a>
                </div>
            </div>

            <!-- Stats Overview -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-calendar-check"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Today's Sessions</div>
                            <div class="stats-value"><asp:Literal ID="litTodaySessions" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-arrow-up"></i>Active pipeline</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-check"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Completed Sessions</div>
                            <div class="stats-value"><asp:Literal ID="litCompletedSessions" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-chart-line"></i>Total completed</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-hourglass-half"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Scheduled Sessions</div>
                            <div class="stats-value"><asp:Literal ID="litScheduledSessions" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-clock"></i>Upcoming appointments</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon info"><i class="fas fa-user-friends"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Active Counselors</div>
                            <div class="stats-value"><asp:Literal ID="litActiveCounselors" runat="server" Text="0" /> Counselors</div>
                            <div class="stats-change positive"><i class="fas fa-check-circle"></i>Capacity available</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Session Filters Tabs -->
            <div class="tabs-nav" id="sessionsTabs">
                <button class="tab-btn active" data-tab="all">All Sessions <span class="tab-count"><asp:Literal ID="litCountAll" runat="server" Text="0" /></span></button>
                <button class="tab-btn" data-tab="scheduled">Scheduled <span class="tab-count"><asp:Literal ID="litCountScheduled" runat="server" Text="0" /></span></button>
                <button class="tab-btn" data-tab="completed">Completed <span class="tab-count"><asp:Literal ID="litCountCompleted" runat="server" Text="0" /></span></button>
            </div>

            <!-- 1. Card View -->
            <div class="sessions-grid active" id="cardView">
                <asp:Repeater ID="rptSessionCards" runat="server">
                    <ItemTemplate>
                        <div class="session-card">
                            <div class='session-card-stripe <%# Convert.ToString(Eval("status")).ToLower() %>'></div>
                            <div class="session-card-body">
                                <div class="session-top">
                                    <span class="session-id">#<%# Eval("session_no") %></span>
                                    <span class='session-status <%# Convert.ToString(Eval("status")).ToLower() %>'><i class="fas fa-circle" style="font-size: 8px"></i><%# Eval("status") %></span>
                                </div>
                                <div class="session-student">
                                    <div class="session-avatar"><%# GetInitials(Eval("student_name")) %></div>
                                    <div>
                                        <p class="session-student-name"><%# Eval("student_name") %></p>
                                        <p class="session-student-course"><%# Eval("agenda") %></p>
                                    </div>
                                </div>
                                <div class="session-details-row">
                                    <div class="session-detail"><i class="far fa-calendar"></i><span><%# FormatDate(Eval("session_date")) %></span></div>
                                    <div class="session-detail"><i class="far fa-clock"></i><span><%# Eval("session_time") %></span></div>
                                    <div class="session-detail"><i class="fas fa-video"></i><span><%# Eval("mode") %></span></div>
                                    <div class="session-detail"><i class="fas fa-tag"></i><span><%# Eval("status") %></span></div>
                                </div>
                                <div class="session-counselor">
                                    <div class="counselor-avatar-sm"><%# GetInitials(Eval("counselor_name")) %></div>
                                    <div>
                                        <p class="counselor-name-sm"><%# Eval("counselor_name") %></p>
                                        <p class="counselor-role-sm">Counselor</p>
                                    </div>
                                </div>
                            </div>
                            <div class="session-card-footer">
                                <a class="btn btn-sm btn-primary w-100" href='Counseling-Details.aspx?id=<%# Eval("id") %>'><i class="fas fa-eye me-1"></i>View Session Details</a>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        <%# (rptSessionCards.Items.Count == 0) ? "<div class='text-muted p-4'>No counseling sessions scheduled.</div>" : "" %>
                    </FooterTemplate>
                </asp:Repeater>
            </div>

            <!-- 2. Table View -->
            <div class="table-view" id="tableView">
                <div class="sessions-table-card">
                    <div style="overflow-x: auto;">
                        <table class="sessions-table">
                            <thead>
                                <tr>
                                    <th>Session ID</th>
                                    <th>Student Name</th>
                                    <th>Counselor</th>
                                    <th>Date & Time</th>
                                    <th>Mode</th>
                                    <th>Session Type</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptSessionsTable" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td><a href='Counseling-Details.aspx?id=<%# Eval("id") %>' style="color: var(--primary); font-weight: 600; cursor: pointer">#<%# Eval("session_no") %></a></td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div class="session-avatar" style="width: 32px; height: 32px; font-size: 12px"><%# GetInitials(Eval("student_name")) %></div>
                                                    <span><%# Eval("student_name") %></span>
                                                </div>
                                            </td>
                                            <td><%# Eval("counselor_name") %></td>
                                            <td><%# FormatDate(Eval("session_date")) %> • <%# Eval("session_time") %></td>
                                            <td><%# Eval("mode") %></td>
                                            <td><%# Eval("agenda") %></td>
                                            <td><span class='session-status <%# Convert.ToString(Eval("status")).ToLower() %>'><i class="fas fa-circle" style="font-size: 8px"></i><%# Eval("status") %></span></td>
                                            <td style="white-space: nowrap;">
                                                <div class="d-inline-flex align-items-center gap-1">
                                                    <a class="action-btn" title="View Details" href='Counseling-Details.aspx?id=<%# Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                    <a class="action-btn" title="Assign Counselor" href='Assign_Counselor.aspx?type=counseling&id=<%# Eval("id") %>&return=list'><i class="fas fa-user-check"></i></a>
                                                </div>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        <%# (rptSessionsTable.Items.Count == 0) ? "<tr><td colspan='8' class='text-center py-4 text-muted'>No counseling sessions found.</td></tr>" : "" %>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>



        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>

        // View Toggles (Cards / Table / Performance)
        const cardViewBtn = document.getElementById('cardViewBtn');
        const tableViewBtn = document.getElementById('tableViewBtn');
        

        const cardView = document.getElementById('cardView');
        const tableView = document.getElementById('tableView');
        
        const sessionsTabs = document.getElementById('sessionsTabs');

        cardViewBtn.addEventListener('click', function() {
            [cardViewBtn, tableViewBtn].forEach(b => b.classList.remove('active'));
            cardViewBtn.classList.add('active');
            cardView.classList.add('active');
            tableView.classList.remove('active');
           
            sessionsTabs.style.display = 'flex';
        });

        tableViewBtn.addEventListener('click', function() {
            [cardViewBtn, tableViewBtn].forEach(b => b.classList.remove('active'));
            tableViewBtn.classList.add('active');
            tableView.classList.add('active');
            cardView.classList.remove('active');
       
            sessionsTabs.style.display = 'flex';
        });

       

        // Tab Navigation Filtering
        document.querySelectorAll('.tab-btn').forEach(tab => {
            tab.addEventListener('click', function() {
                document.querySelectorAll('.tab-btn').forEach(t => t.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
    </form>
</asp:Content>
