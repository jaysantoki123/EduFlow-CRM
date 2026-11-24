<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Followup_List.aspx.cs" Inherits="EduFlow.Admission_Manager.Followup_list" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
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

            /* Filter Tabs Bar */
            .status-tabs {
                display: flex;
                gap: 8px;
                margin-bottom: var(--spacing-lg);
                border-bottom: 1px solid var(--border-subtle);
                padding-bottom: 8px;
                overflow-x: auto;
            }

            .status-tab-btn {
                padding: 8px 16px;
                border: none;
                background: transparent;
                border-radius: var(--radius-md);
                font-size: 14px;
                font-weight: 600;
                color: var(--on-surface-variant);
                cursor: pointer;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s;
            }

                .status-tab-btn.active {
                    background: rgba(79, 70, 229, 0.1);
                    color: var(--primary);
                }

            .status-badge-count {
                padding: 2px 8px;
                border-radius: var(--radius-full);
                font-size: 11px;
            }

            /* Kanban Board */
            .kanban-board {
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                gap: var(--spacing-md);
                margin-bottom: var(--spacing-lg);
                    
            }

                .kanban-board.hidden {
                    display: none;
                }

            .kanban-column {
                background: rgba(255, 255, 255, 0.6);
                backdrop-filter: blur(12px);
                border-radius: var(--radius-xl);
                border: 1px solid var(--border-subtle);
                display: flex;
                flex-direction: column;
            }

            .kanban-header {
                padding: var(--spacing-md) var(--spacing-lg);
                border-bottom: 1px solid var(--border-subtle);
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .kanban-title {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .kanban-dot {
                width: 10px;
                height: 10px;
                border-radius: 50%;
            }

                .kanban-dot.overdue {
                    background: var(--danger);
                }

                .kanban-dot.today {
                    background: var(--warning);
                }

                .kanban-dot.upcoming {
                    background: var(--primary);
                }

                .kanban-dot.completed {
                    background: var(--success);
                }

            .kanban-count {
                background: var(--surface-container);
                padding: 2px 10px;
                border-radius: var(--radius-full);
                font-size: 12px;
                font-weight: 600;
            }

            .kanban-body {
                padding: var(--spacing-md);
                display: flex;
                flex-direction: column;
                gap: var(--spacing-sm);
            }

            /* Follow-up Card */
            .followup-card {
                background: white;
                border-radius: var(--radius-lg);
                border: 1px solid var(--border-subtle);
                padding: var(--spacing-md);
                transition: all 0.2s ease;
            }

                .followup-card.overdue {
                    border-left: 4px solid var(--danger);
                }

                .followup-card.today {
                    border-left: 4px solid var(--warning);
                }

                .followup-card.upcoming {
                    border-left: 4px solid var(--primary);
                }

                .followup-card.completed {
                    border-left: 4px solid var(--success);
                }

            .followup-card-top {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 8px;
            }

            .followup-type-badge {
                display: inline-flex;
                align-items: center;
                gap: 4px;
                padding: 3px 10px;
                border-radius: var(--radius-full);
                font-size: 11px;
                font-weight: 600;
            }

                .followup-type-badge.call {
                    background: rgba(79, 70, 229, 0.1);
                    color: var(--primary);
                }

                .followup-type-badge.email {
                    background: rgba(0, 81, 213, 0.1);
                    color: var(--info);
                }

                .followup-type-badge.whatsapp {
                    background: rgba(34, 197, 94, 0.1);
                    color: var(--success);
                }

            .followup-student-name {
                font-size: 14px;
                font-weight: 600;
                margin: 0;
            }

            .followup-student-course {
                font-size: 12px;
                color: var(--on-surface-variant);
                margin: 0 0 8px;
            }

            .followup-note {
                font-size: 12px;
                color: var(--on-surface-variant);
                background: var(--surface-container-low);
                padding: 8px;
                border-radius: var(--radius-md);
                margin-bottom: 8px;
            }

            /* List & Counselor Activity Views */
            .list-view-container {
                display: none;
            }

                .list-view-container.active {
                    display: block;
                }

            .counselor-activity-container {
                display: none;
            }

                .counselor-activity-container.active {
                    display: block;
                }

            .followup-table-card {
                background: rgba(255, 255, 255, 0.8);
                backdrop-filter: blur(12px);
                border-radius: var(--radius-xl);
                border: 1px solid var(--border-subtle);
                overflow: hidden;
            }

            .followup-table {
                width: 100%;
                border-collapse: collapse;
            }

                .followup-table th {
                    padding: 14px 16px;
                    background: var(--surface-container-low);
                    font-size: 12px;
                    font-weight: 600;
                    text-transform: uppercase;
                    color: var(--on-surface-variant);
                    border-bottom: 1px solid var(--border-subtle);
                }

                .followup-table td {
                    padding: 14px 16px;
                    border-bottom: 1px solid var(--border-subtle);
                    font-size: 14px;
                }

            .pagination {
                padding: var(--spacing-lg);
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-top: 1px solid var(--border-subtle);
            }

            .pagination-info {
                font-size: 14px;
                color: var(--on-surface-variant);
            }

            .pagination-controls {
                display: flex;
                gap: 8px;
            }

            .page-btn {
                width: 36px;
                height: 36px;
                border: 1px solid var(--border-subtle);
                background: white;
                color: var(--on-surface);
                border-radius: var(--radius-md);
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                transition: all 0.2s ease;
            }

                .page-btn:hover {
                    border-color: var(--primary);
                    color: var(--primary);
                }

                .page-btn.active {
                    background: var(--primary);
                    color: white;
                    border-color: var(--primary);
                }

            .pagination {
                padding: var(--spacing-lg);
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-top: 1px solid var(--border-subtle);
            }

            .pagination-info {
                font-size: 14px;
                color: var(--on-surface-variant);
            }

            .pagination-controls {
                display: flex;
                gap: 8px;
            }

            .page-btn {
                width: 36px;
                height: 36px;
                border: 1px solid var(--border-subtle);
                background: white;
                color: var(--on-surface);
                border-radius: var(--radius-md);
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                transition: all 0.2s ease;
            }

            .page-btn:hover {
                border-color: var(--primary);
                color: var(--primary);
            }

                .page-btn.active {
                    background: var(--primary);
                    color: white;
                    border-color: var(--primary);
                }
        </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="formFollowupList" runat="server">
            <main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-left">
                   
                    <div class="topbar-search"><i class="fas fa-search"></i><input type="text" placeholder="Search follow-ups..."></div>
                </div>
               
            </header>

            <div class="content-area">
                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <h1 class="headline-lg mb-1">Follow-up Monitoring & Oversight</h1>
                        <p class="text-muted mb-0">Monitor all pending & completed follow-ups and track counselor activity timelines</p>
                    </div>
                    <div class="d-flex gap-2 align-items-center flex-wrap">
                        <div class="view-toggle">
                            <button type="button" class="view-toggle-btn active" id="kanbanViewBtn"><i class="fas fa-columns"></i> Board</button>
                            <button type="button" class="view-toggle-btn" id="listViewBtn"><i class="fas fa-list"></i> Table List</button>
                            <button type="button" class="view-toggle-btn" id="counselorActivityBtn"><i class="fas fa-user-clock"></i> Counselor Activities</button>
                        </div>
                        <a href="<%= ResolveUrl("~/Admission-Manager/Followup_Calendar.aspx") %>" class="btn btn-outline-primary">
                            <i class="far fa-calendar-alt me-1"></i> Follow-up Calendar
                        </a>
                    </div>
                </div>

                <!-- Stats Overview -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon primary"><i class="fas fa-tasks"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Total Follow-ups</div>
                                <div class="stats-value"><asp:Literal ID="litTotalFollowups" runat="server" Text="0" /></div>
                                <div class="stats-change positive"><i class="fas fa-arrow-up"></i> Across all counselors</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon warning"><i class="fas fa-hourglass-half"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Pending / Due Today</div>
                                <div class="stats-value"><asp:Literal ID="litPendingFollowups" runat="server" Text="0" /></div>
                                <div class="stats-change positive"><i class="fas fa-clock"></i> Scheduled action</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon danger"><i class="fas fa-exclamation-triangle"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Overdue Follow-ups</div>
                                <div class="stats-value"><asp:Literal ID="litOverdueFollowups" runat="server" Text="0" /></div>
                                <div class="stats-change negative"><i class="fas fa-exclamation-circle"></i> Needs immediate action</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon success"><i class="fas fa-check-circle"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Completed Follow-ups</div>
                                <div class="stats-value"><asp:Literal ID="litCompletedFollowups" runat="server" Text="0" /></div>
                                <div class="stats-change positive"><i class="fas fa-chart-line"></i> Response logged</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Status Filter Tabs -->
                <div class="status-tabs d-flex justify-content-between" id="statusFilterTabs">
                    <button type="button" class="status-tab-btn active" data-filter="all">
                        <i class="fas fa-layer-group"></i> All Follow-ups <span class="status-badge-count bg-secondary text-white"><asp:Literal ID="litCountAll" runat="server" Text="0" /></span>
                    </button>
                    <button type="button" class="status-tab-btn" data-filter="pending">
                        <i class="fas fa-clock text-warning"></i> Pending Follow-ups <span class="status-badge-count bg-warning text-dark"><asp:Literal ID="litCountPending" runat="server" Text="0" /></span>
                    </button>
                    <button type="button" class="status-tab-btn" data-filter="overdue">
                        <i class="fas fa-exclamation-triangle text-danger"></i> Overdue <span class="status-badge-count bg-danger text-white"><asp:Literal ID="litCountOverdue" runat="server" Text="0" /></span>
                    </button>
                    <button type="button" class="status-tab-btn" data-filter="completed">
                        <i class="fas fa-check-circle text-success"></i> Completed Follow-ups <span class="status-badge-count bg-success text-white"><asp:Literal ID="litCountCompleted" runat="server" Text="0" /></span>
                    </button>
                    <a href="<%= ResolveUrl("~/Admission-Manager/Add_Followup.aspx") %>" class="btn btn-primary float-end"><i class="fas fa-plus"></i> Add Follow-up</a>
                </div>

                <!-- 1. Board / Kanban View -->
                <div class="kanban-board" id="kanbanView">
                    <!-- Overdue Column -->
                    <div class="kanban-column" data-col="overdue">
                        <div class="kanban-header">
                            <div class="kanban-title"><div class="kanban-dot overdue"></div><h3>Overdue</h3></div>
                            <span class="kanban-count"><asp:Literal ID="litKanbanOverdueCount" runat="server" Text="0" /></span>
                        </div>
                        <div class="kanban-body">
                            <asp:Repeater ID="rptKanbanOverdue" runat="server">
                                <ItemTemplate>
                                    <div class="followup-card overdue">
                                        <div class="followup-card-top">
                                            <span class="followup-type-badge call"><i class="fas fa-phone"></i> <%# Eval("followup_type") %></span>
                                            <span class="badge bg-danger-subtle text-danger">Overdue</span>
                                        </div>
                                        <p class="followup-student-name"><%# Eval("contact_name") %></p>
                                        <p class="followup-student-course"><%# Eval("subject") %> &bull; <%# Eval("counselor_name") %></p>
                                        <div class="followup-note"><%# Eval("description") %></div>
                                        <div class="d-flex justify-content-between align-items-center mt-2">
                                            <span class="text-muted small"><i class="far fa-clock me-1"></i><%# FormatDate(Eval("followup_date")) %></span>
                                            <div class="d-flex gap-1">
                                                <a class="btn btn-sm btn-outline-primary" href='<%# ResolveUrl("~/Admission-Manager/Followup-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye"></i> Details</a>
                                                <a class="btn btn-sm btn-primary" title="Assign Counselor" href='<%# ResolveUrl("~/Admission-Manager/Assign_Counselor.aspx?type=followup&id=" + Eval("id") + "&return=list") %>'><i class="fas fa-user-check"></i> Assign</a>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Due Today Column -->
                    <div class="kanban-column" data-col="today">
                        <div class="kanban-header">
                            <div class="kanban-title"><div class="kanban-dot today"></div><h3>Due Today</h3></div>
                            <span class="kanban-count"><asp:Literal ID="litKanbanTodayCount" runat="server" Text="0" /></span>
                        </div>
                        <div class="kanban-body">
                            <asp:Repeater ID="rptKanbanToday" runat="server">
                                <ItemTemplate>
                                    <div class="followup-card today">
                                        <div class="followup-card-top">
                                            <span class="followup-type-badge call"><i class="fas fa-phone"></i> <%# Eval("followup_type") %></span>
                                            <span class="badge bg-warning-subtle text-warning">Due Today</span>
                                        </div>
                                        <p class="followup-student-name"><%# Eval("contact_name") %></p>
                                        <p class="followup-student-course"><%# Eval("subject") %> &bull; <%# Eval("counselor_name") %></p>
                                        <div class="followup-note"><%# Eval("description") %></div>
                                        <div class="d-flex justify-content-between align-items-center mt-2">
                                            <span class="text-muted small"><i class="far fa-clock me-1"></i>Today</span>
                                            <div class="d-flex gap-1">
                                                <a class="btn btn-sm btn-outline-primary" href='<%# ResolveUrl("~/Admission-Manager/Followup-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye"></i> Details</a>
                                                <a class="btn btn-sm btn-primary" title="Assign Counselor" href='<%# ResolveUrl("~/Admission-Manager/Assign_Counselor.aspx?type=followup&id=" + Eval("id") + "&return=list") %>'><i class="fas fa-user-check"></i> Assign</a>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Upcoming Column -->
                    <div class="kanban-column" data-col="upcoming">
                        <div class="kanban-header">
                            <div class="kanban-title"><div class="kanban-dot upcoming"></div><h3>Upcoming</h3></div>
                            <span class="kanban-count"><asp:Literal ID="litKanbanUpcomingCount" runat="server" Text="0" /></span>
                        </div>
                        <div class="kanban-body">
                            <asp:Repeater ID="rptKanbanUpcoming" runat="server">
                                <ItemTemplate>
                                    <div class="followup-card upcoming">
                                        <div class="followup-card-top">
                                            <span class="followup-type-badge whatsapp"><i class="fab fa-whatsapp"></i> <%# Eval("followup_type") %></span>
                                            <span class="badge bg-primary-subtle text-primary"><%# FormatDate(Eval("followup_date")) %></span>
                                        </div>
                                        <p class="followup-student-name"><%# Eval("contact_name") %></p>
                                        <p class="followup-student-course"><%# Eval("subject") %> &bull; <%# Eval("counselor_name") %></p>
                                        <div class="followup-note"><%# Eval("description") %></div>
                                        <div class="d-flex justify-content-between align-items-center mt-2">
                                            <span class="text-muted small"><i class="far fa-calendar me-1"></i><%# FormatDate(Eval("followup_date")) %></span>
                                            <div class="d-flex gap-1">
                                                <a class="btn btn-sm btn-outline-primary" href='<%# ResolveUrl("~/Admission-Manager/Followup-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye"></i> Details</a>
                                                <a class="btn btn-sm btn-primary" title="Assign Counselor" href='<%# ResolveUrl("~/Admission-Manager/Assign_Counselor.aspx?type=followup&id=" + Eval("id") + "&return=list") %>'><i class="fas fa-user-check"></i> Assign</a>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Completed Column -->
                    <div class="kanban-column" data-col="completed">
                        <div class="kanban-header">
                            <div class="kanban-title"><div class="kanban-dot completed"></div><h3>Completed</h3></div>
                            <span class="kanban-count"><asp:Literal ID="litKanbanCompletedCount" runat="server" Text="0" /></span>
                        </div>
                        <div class="kanban-body">
                            <asp:Repeater ID="rptKanbanCompleted" runat="server">
                                <ItemTemplate>
                                    <div class="followup-card completed">
                                        <div class="followup-card-top">
                                            <span class="followup-type-badge email"><i class="fas fa-envelope"></i> <%# Eval("followup_type") %></span>
                                            <span class="badge bg-success-subtle text-success">Completed</span>
                                        </div>
                                        <p class="followup-student-name"><%# Eval("contact_name") %></p>
                                        <p class="followup-student-course"><%# Eval("subject") %> &bull; <%# Eval("counselor_name") %></p>
                                        <div class="followup-note"><%# Eval("description") %></div>
                                        <div class="d-flex justify-content-between align-items-center mt-2">
                                            <span class="text-success small fw-semibold"><i class="fas fa-check me-1"></i><%# FormatDate(Eval("followup_date")) %></span>
                                            <div class="d-flex gap-1">
                                                <a class="btn btn-sm btn-outline-primary" href='<%# ResolveUrl("~/Admission-Manager/Followup-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye"></i> Details</a>
                                                <a class="btn btn-sm btn-primary" title="Assign Counselor" href='<%# ResolveUrl("~/Admission-Manager/Assign_Counselor.aspx?type=followup&id=" + Eval("id") + "&return=list") %>'><i class="fas fa-user-check"></i> Assign</a>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>

                <!-- 2. Table List View -->
                <div class="list-view-container" id="listView">
                    <div class="followup-table-card">
                        <div style="overflow-x:auto;">
                            <table class="followup-table">
                                <thead>
                                    <tr>
                                        <th>Student Name</th>
                                        <th>Contact Type</th>
                                        <th>Course Interest</th>
                                        <th>Due Date & Time</th>
                                        <th>Priority</th>
                                        <th>Assigned Counselor</th>
                                        <th>Status</th>
                                        <th>Logged Notes</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptFollowupsTable" runat="server">
                                        <ItemTemplate>
                                            <tr data-status="<%# Convert.ToString(Eval("status")).ToLower() %>">
                                                <td><div class="fw-semibold"><%# Eval("contact_name") %></div><span class="text-muted small"><%# Eval("contact_phone") %></span></td>
                                                <td><span class="followup-type-badge call"><i class="fas fa-phone"></i> <%# Eval("followup_type") %></span></td>
                                                <td><%# Eval("subject") %></td>
                                                <td><span class="fw-semibold"><%# FormatDate(Eval("followup_date")) %></span></td>
                                                <td><span class="badge bg-danger"><%# Eval("priority") %></span></td>
                                                <td><%# Eval("counselor_name") %></td>
                                                <td><span class="badge bg-primary-subtle text-primary border border-primary-subtle"><%# Eval("status") %></span></td>
                                                <td><%# Eval("description") %></td>
                                                <td style="white-space: nowrap;">
                                                    <div class="d-inline-flex align-items-center gap-1">
                                                        <a class="btn btn-sm btn-outline-primary" href='<%# ResolveUrl("~/Admission-Manager/Followup-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye"></i> Details</a>
                                                        <a class="btn btn-sm btn-primary" title="Assign Counselor" href='<%# ResolveUrl("~/Admission-Manager/Assign_Counselor.aspx?type=followup&id=" + Eval("id") + "&return=list") %>'><i class="fas fa-user-check"></i> Assign</a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- 3. Monitor Counselor Activities View -->
                <div class="counselor-activity-container" id="counselorActivityView">
                    <div class="followup-table-card">
                        <div class="p-3 border-bottom d-flex justify-content-between align-items-center">
                            <div>
                                <h3 class="headline-sm mb-1"><i class="fas fa-user-clock text-primary me-2"></i>Counselor Activity Tracker</h3>
                                <p class="text-muted mb-0">Track counselor follow-up workload, completion SLA, and activity logs</p>
                            </div>
                            <button class="btn btn-sm btn-outline-secondary" onclick="alert('Exporting activity logs...');"><i class="fas fa-download me-1"></i> Export Logs</button>
                        </div>
                        <div style="overflow-x:auto;">
                            <table class="followup-table">
                                <thead>
                                    <tr>
                                        <th>Counselor</th>
                                        <th>Role</th>
                                        <th>Pending Follow-ups</th>
                                        <th>Completed Today</th>
                                        <th>Overdue Count</th>
                                        <th>SLA On-Time Rate</th>
                                        <th>Activity Status</th>
                                        <th>Last Active</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptCounselorActivities" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td><div class="d-flex align-items-center gap-2"><div class="counselor-avatar-sm" style="width:32px;height:32px;border-radius:50%;background:var(--primary);color:white;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:11px"><%# GetInitials(Convert.ToString(Eval("name"))) %></div><span class="fw-semibold"><%# Eval("name") %></span></div></td>
                                                <td><%# Eval("role") %></td>
                                                <td><span class="badge bg-warning-subtle text-dark fw-bold"><%# Eval("pending_count") %> Pending</span></td>
                                                <td><strong class="text-success"><%# Eval("completed_count") %> Done</strong></td>
                                                <td><span class="badge bg-danger"><%# Eval("overdue_count") %> Overdue</span></td>
                                                <td><strong class="text-primary">95%</strong></td>
                                                <td><span class="badge bg-success">Active</span></td>
                                                <td>Recently</td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </div>
        </main>
        <script>
            const kanbanViewBtn = document.getElementById('kanbanViewBtn');
            const listViewBtn = document.getElementById('listViewBtn');
            const counselorActivityBtn = document.getElementById('counselorActivityBtn');
            const kanbanView = document.getElementById('kanbanView');
            const listView = document.getElementById('listView');
            const counselorActivityView = document.getElementById('counselorActivityView');
            const statusFilterTabs = document.getElementById('statusFilterTabs');

            function showFollowupView(view) {
                kanbanViewBtn.classList.toggle('active', view === 'kanban');
                listViewBtn.classList.toggle('active', view === 'list');
                counselorActivityBtn.classList.toggle('active', view === 'activity');
                kanbanView.classList.toggle('hidden', view !== 'kanban');
                listView.classList.toggle('active', view === 'list');
                counselorActivityView.classList.toggle('active', view === 'activity');
                statusFilterTabs.style.display = view === 'activity' ? 'none' : 'flex';
            }

            kanbanViewBtn.addEventListener('click', function () { showFollowupView('kanban'); });
            listViewBtn.addEventListener('click', function () { showFollowupView('list'); });
            counselorActivityBtn.addEventListener('click', function () { showFollowupView('activity'); });
        </script>
    </form>
</asp:Content>
