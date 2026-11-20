<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduFlow.Counselor.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .calendar-container {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
        }

        .calendar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-lg);
        }

        .calendar-nav {
            display: flex;
            gap: 8px;
        }

            .calendar-nav button {
                width: 32px;
                height: 32px;
                border: none;
                background: var(--surface-container);
                border-radius: var(--radius-md);
                cursor: pointer;
                transition: all 0.2s ease;
            }

                .calendar-nav button:hover {
                    background: var(--primary);
                    color: white;
                }

        .appointment-card {
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.05) 0%, rgba(0, 81, 213, 0.05) 100%);
            border-left: 4px solid var(--primary);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-md);
            transition: all 0.2s ease;
        }

            .appointment-card:hover {
                transform: translateX(4px);
                box-shadow: var(--shadow-md);
            }

        .appointment-time {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: var(--primary);
            color: white;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .appointment-student {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 8px 0 4px 0;
        }

        .appointment-details {
            font-size: 13px;
            color: var(--on-surface-variant);
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .lead-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-sm);
            transition: all 0.2s ease;
        }

            .lead-card:hover {
                box-shadow: var(--shadow-md);
            }

        .lead-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
        }

        .lead-priority {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            flex-shrink: 0;
        }

            .lead-priority.high {
                background: var(--danger);
            }

            .lead-priority.medium {
                background: var(--warning);
            }

            .lead-priority.low {
                background: var(--success);
            }

        .performance-metric {
            text-align: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
        }

        .metric-value {
            font-size: 32px;
            font-weight: 700;
            color: var(--primary);
            margin: 8px 0 4px 0;
        }

        .metric-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            font-weight: 500;
        }

        .metric-change {
            font-size: 11px;
            margin-top: 4px;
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
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search leads, students...">
                </div>
            </div>
            <div class="topbar-right">
                <button class="topbar-icon-btn">
                    <i class="fas fa-bell"></i>
                    <span class="badge"></span>
                </button>
                <button class="topbar-icon-btn">
                    <i class="fas fa-envelope"></i>
                    <span class="badge"></span>
                </button>
                <button class="topbar-icon-btn">
                    <i class="fas fa-user-circle"></i>
                </button>
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1">Welcome, <asp:Literal ID="litCounselorName" runat="server" Text="Counselor" />!</h1>
                    <p class="text-muted"><asp:Literal ID="litDashboardSummary" runat="server" Text="Loading your counseling workload..." /></p>
                </div>
            </div>

            <!-- Performance Metrics -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Scheduled Sessions</div>
                        <div class="metric-value"><asp:Literal ID="litScheduledSessions" runat="server" Text="0" /></div>
                        <div class="metric-change text-success">
                            <i class="fas fa-calendar-check"></i> Assigned to you
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Assigned Inquiries</div>
                        <div class="metric-value"><asp:Literal ID="litAssignedInquiries" runat="server" Text="0" /></div>
                        <div class="metric-change text-success">
                            <i class="fas fa-users"></i> Active pipeline
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Conversion Rate</div>
                        <div class="metric-value"><asp:Literal ID="litConversionRate" runat="server" Text="0%" /></div>
                        <div class="metric-change text-success">
                            <i class="fas fa-chart-line"></i> Inquiries converted
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Pending Follow-ups</div>
                        <div class="metric-value"><asp:Literal ID="litPendingFollowups" runat="server" Text="0" /></div>
                        <div class="metric-change text-muted">
                            <i class="fas fa-phone-alt"></i> Action required
                        </div>
                    </div>
                </div>
            </div>

            <!-- Main Content Grid -->
            <div class="row g-3">
                <div class="col-lg-8">
                    <!-- Today's / Upcoming Schedule -->
                    <div class="glass-card mb-3">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">Upcoming Counseling Schedule</h3>
                                <p class="card-subtitle"><asp:Literal ID="litTodayDate" runat="server" /></p>
                            </div>
                            <a href="<%= ResolveUrl("~/Counselor/Counseling.aspx") %>" class="btn btn-sm btn-secondary">View All</a>
                        </div>

                        <asp:Repeater ID="rptUpcomingSessions" runat="server">
                            <ItemTemplate>
                                <div class="appointment-card">
                                    <span class="appointment-time">
                                        <i class="fas fa-clock"></i> <%# FormatDate(Eval("session_date")) %> • <%# Eval("session_time") %>
                                    </span>
                                    <p class="appointment-student"><%# Eval("student_name") %></p>
                                    <div class="appointment-details">
                                        <span><i class="fas fa-book"></i> <%# Eval("course_name") %></span>
                                        <span><i class="fas fa-phone"></i> <%# Eval("student_phone") %></span>
                                        <span><i class="fas fa-video"></i> <%# Eval("mode") %></span>
                                    </div>
                                    <div class="mt-2">
                                        <a class="btn btn-sm btn-primary" href='<%# ResolveUrl("~/Counselor/Counseling_Details.aspx?id=" + Eval("id")) %>'>View Session</a>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:Panel ID="pnlNoSessions" runat="server" Visible="false" CssClass="p-3 text-muted text-center">
                            No scheduled counseling sessions assigned.
                        </asp:Panel>
                    </div>

                    <!-- Follow-ups -->
                    <div class="glass-card">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">Pending Follow-ups</h3>
                                <p class="card-subtitle"><asp:Literal ID="litFollowupCountText" runat="server" Text="0 leads require follow-up" /></p>
                            </div>
                            <a href="<%= ResolveUrl("~/Counselor/Followups.aspx") %>" class="btn btn-sm btn-secondary">View All</a>
                        </div>
                        <div class="table-container">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>Name</th>
                                        <th>Course Interest</th>
                                        <th>Scheduled Date</th>
                                        <th>Priority</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptPendingFollowups" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center gap-2">
                                                        <div class="user-avatar"><%# GetInitials(Eval("contact_name")) %></div>
                                                        <span><%# Eval("contact_name") %></span>
                                                    </div>
                                                </td>
                                                <td><%# Eval("course_name") %></td>
                                                <td><%# FormatDate(Eval("followup_date")) %></td>
                                                <td><span class='badge <%# string.Equals(Convert.ToString(Eval("priority")), "High", StringComparison.OrdinalIgnoreCase) ? "badge-danger" : (string.Equals(Convert.ToString(Eval("priority")), "Medium", StringComparison.OrdinalIgnoreCase) ? "badge-warning" : "badge-success") %>'><%# Eval("priority") %></span></td>
                                                <td>
                                                    <a href="<%= ResolveUrl("~/Counselor/Followups.aspx") %>" class="btn btn-sm btn-outline-primary">Manage</a>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                            <asp:Panel ID="pnlNoFollowups" runat="server" Visible="false" CssClass="p-3 text-muted text-center">
                                No pending follow-ups assigned.
                            </asp:Panel>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <!-- Hot Leads -->
                    <div class="glass-card mb-3">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">High Priority Inquiries</h3>
                                <p class="card-subtitle">Assigned by Admission Manager</p>
                            </div>
                            <a href="<%= ResolveUrl("~/Counselor/Assign-inquiries.aspx") %>" class="btn btn-sm btn-secondary">All</a>
                        </div>

                        <asp:Repeater ID="rptHotLeads" runat="server">
                            <ItemTemplate>
                                <div class="lead-card">
                                    <div class="lead-header">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="lead-priority high"></div>
                                            <div>
                                                <p style="margin: 0; font-weight: 600; font-size: 14px;"><%# Eval("full_name") %></p>
                                                <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <span class="badge badge-danger"><%# Eval("priority") %></span>
                                    </div>
                                    <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0 0 8px 0;">
                                        <i class="fas fa-phone"></i> <%# Eval("phone") %>
                                    </p>
                                    <a class="btn btn-sm btn-secondary w-100 mt-1" href='<%# ResolveUrl("~/Counselor/Inquiry-Details.aspx?id=" + Eval("id")) %>'>
                                        <i class="fas fa-eye"></i> View Inquiry
                                    </a>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:Panel ID="pnlNoHotLeads" runat="server" Visible="false" CssClass="p-3 text-muted text-center">
                            No high priority inquiries assigned.
                        </asp:Panel>
                    </div>

                    <!-- Quick Stats -->
                    <div class="glass-card">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">Summary</h3>
                                <p class="card-subtitle">Your live performance</p>
                            </div>
                        </div>
                        <div>
                            <div class="d-flex justify-content-between align-items-center mb-3 pb-3" style="border-bottom: 1px solid var(--border-subtle);">
                                <div>
                                    <p style="margin: 0; font-size: 14px; font-weight: 500;">Assigned Applications</p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Active applications</p>
                                </div>
                                <div class="stats-value" style="font-size: 24px; color: var(--primary);"><asp:Literal ID="litTotalApplications" runat="server" Text="0" /></div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mb-3 pb-3" style="border-bottom: 1px solid var(--border-subtle);">
                                <div>
                                    <p style="margin: 0; font-size: 14px; font-weight: 500;">Conversions</p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Leads to admissions</p>
                                </div>
                                <div class="stats-value" style="font-size: 24px; color: var(--success);"><asp:Literal ID="litConversionsCount" runat="server" Text="0" /></div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <p style="margin: 0; font-size: 14px; font-weight: 500;">Completed Sessions</p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Total counseling done</p>
                                </div>
                                <div class="stats-value" style="font-size: 24px; color: var(--info);"><asp:Literal ID="litCompletedSessions" runat="server" Text="0" /></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>


    <script>
        var sidebarToggle = document.getElementById('sidebarToggle');
        var sidebar = document.getElementById('sidebar');
        var mainContent = document.getElementById('mainContent');

        if (sidebarToggle) {
            sidebarToggle.addEventListener('click', function () {
                if (sidebar) sidebar.classList.toggle('collapsed');
                if (mainContent) mainContent.classList.toggle('sidebar-collapsed');
            });
        }
    </script>
</asp:Content>
