<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="Counseling.aspx.cs" Inherits="EduFlow.Admin.Counseling" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Counseling List  - EduFlow CRM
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


        #cardView,
        #tableView,
        #perfView {
            display: none;
        }

            #cardView.active {
                display: grid;
            }

            #tableView.active,
            #perfView.active {
                display: block;
            }
    </style>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="form1" runat="server">
    <asp:HiddenField ID="hfSessionId" runat="server" ClientIDMode="Static" />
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
                        <h1 class="headline-lg mb-1">Counseling Monitoring</h1>
                        <p class="text-muted mb-0">Monitor all student counseling sessions, counselor ratings, and appointment schedules</p>
                    </div>
                    <div class="d-flex gap-2 align-items-center flex-wrap">
                        <div class="view-toggle">
                            <button type="button" class="view-toggle-btn" id="cardViewBtn"><i class="fas fa-th-large"></i> Cards</button>
                            <button type="button" class="view-toggle-btn active" id="tableViewBtn"><i class="fas fa-list"></i> Table</button>
                        </div>
                    </div>
                </div>

                <!-- Stats Overview -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon primary"><i class="fas fa-calendar-check"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Total Sessions</div>
                                <asp:Label ID="lblTotalSessions" runat="server" CssClass="stats-value" Text="0" />
                                <div class="stats-change positive"><i class="fas fa-database"></i> Live from database</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon success"><i class="fas fa-check-double"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Completed Sessions</div>
                                <asp:Label ID="lblCompletedSessions" runat="server" CssClass="stats-value" Text="0" />
                                <div class="stats-change positive"><i class="fas fa-chart-line"></i> Completed</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon warning"><i class="fas fa-clock"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Scheduled Sessions</div>
                                <asp:Label ID="lblScheduledSessions" runat="server" CssClass="stats-value" Text="0" />
                                <div class="stats-change positive"><i class="fas fa-calendar"></i> Upcoming</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon info"><i class="fas fa-user-friends"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Active Counselors</div>
                                <asp:Label ID="lblActiveCounselors" runat="server" CssClass="stats-value" Text="0" />
                                <div class="stats-change positive"><i class="fas fa-check-circle"></i> Active</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Session Filters Tabs -->
                <div class="tabs-nav" id="sessionsTabs">
                    <button class="tab-btn active" data-tab="all">All Sessions <span class="tab-count">148</span></button>
                    <button class="tab-btn" data-tab="scheduled">Scheduled <span class="tab-count">18</span></button>
                    <button class="tab-btn" data-tab="ongoing">Ongoing <span class="tab-count">3</span></button>
                    <button class="tab-btn" data-tab="completed">Completed <span class="tab-count">124</span></button>
                    <button class="tab-btn" data-tab="rescheduled">Rescheduled <span class="tab-count">5</span></button>
                </div>

                <!-- 1. Card View -->
                <div class="sessions-grid" id="cardView">
                    <!-- Session Card 1 -->
                    <div class="session-card">
                        <div class="session-card-stripe scheduled"></div>
                        <div class="session-card-body">
                            <div class="session-top">
                                <span class="session-id">#COU-2024-0045</span>
                                <span class="session-status scheduled"><i class="fas fa-circle" style="font-size:8px"></i> Scheduled</span>
                            </div>
                            <div class="session-student">
                                <div class="session-avatar">RK</div>
                                <div>
                                    <p class="session-student-name">Rajesh Kumar</p>
                                    <p class="session-student-course">B.Tech Computer Science</p>
                                </div>
                            </div>
                            <div class="session-details-row">
                                <div class="session-detail"><i class="far fa-calendar"></i><span>Dec 18, 2024</span></div>
                                <div class="session-detail"><i class="far fa-clock"></i><span>10:00 AM - 11:00 AM</span></div>
                                <div class="session-detail"><i class="fas fa-video"></i><span>Online (Zoom)</span></div>
                                <div class="session-detail"><i class="fas fa-tag"></i><span>First Counseling</span></div>
                            </div>
                            <div class="session-counselor">
                                <div class="counselor-avatar-sm">SP</div>
                                <div>
                                    <p class="counselor-name-sm">Sarah Patel</p>
                                    <p class="counselor-role-sm">Senior Counselor</p>
                                </div>
                            </div>
                        </div>
                        <div class="session-card-footer">
                            <a class="btn btn-sm btn-primary w-100" href="<%= ResolveUrl("~/Admin/CounselingDetails.aspx") %>"><i class="fas fa-eye me-1"></i> View Session Details</a>
                        </div>
                    </div>

                    <!-- Session Card 2 -->
                    <div class="session-card">
                        <div class="session-card-stripe ongoing"></div>
                        <div class="session-card-body">
                            <div class="session-top">
                                <span class="session-id">#COU-2024-0044</span>
                                <span class="session-status ongoing"><i class="fas fa-circle" style="font-size:8px"></i> Ongoing</span>
                            </div>
                            <div class="session-student">
                                <div class="session-avatar">PS</div>
                                <div>
                                    <p class="session-student-name">Priya Sharma</p>
                                    <p class="session-student-course">MBA Finance</p>
                                </div>
                            </div>
                            <div class="session-details-row">
                                <div class="session-detail"><i class="far fa-calendar"></i><span>Dec 16, 2024</span></div>
                                <div class="session-detail"><i class="far fa-clock"></i><span>2:00 PM - 3:00 PM</span></div>
                                <div class="session-detail"><i class="fas fa-building"></i><span>Office - Room 205</span></div>
                                <div class="session-detail"><i class="fas fa-tag"></i><span>Career Guidance</span></div>
                            </div>
                            <div class="session-counselor">
                                <div class="counselor-avatar-sm">RG</div>
                                <div>
                                    <p class="counselor-name-sm">Rahul Gupta</p>
                                    <p class="counselor-role-sm">Counselor</p>
                                </div>
                            </div>
                        </div>
                        <div class="session-card-footer">
                           <a class="btn btn-sm btn-primary w-100" href="<%= ResolveUrl("~/Admin/CounselingDetails.aspx") %>"><i class="fas fa-eye me-1"></i> View Session Details</a>
                        </div>
                    </div>

                    <!-- Session Card 3 -->
                    <div class="session-card">
                        <div class="session-card-stripe completed"></div>
                        <div class="session-card-body">
                            <div class="session-top">
                                <span class="session-id">#COU-2024-0043</span>
                                <span class="session-status completed"><i class="fas fa-circle" style="font-size:8px"></i> Completed</span>
                            </div>
                            <div class="session-student">
                                <div class="session-avatar">AV</div>
                                <div>
                                    <p class="session-student-name">Amit Verma</p>
                                    <p class="session-student-course">BCA</p>
                                </div>
                            </div>
                            <div class="session-details-row">
                                <div class="session-detail"><i class="far fa-calendar"></i><span>Dec 15, 2024</span></div>
                                <div class="session-detail"><i class="far fa-clock"></i><span>11:00 AM - 12:00 PM</span></div>
                                <div class="session-detail"><i class="fas fa-video"></i><span>Online (Meet)</span></div>
                                <div class="session-detail"><i class="fas fa-tag"></i><span>Follow-up</span></div>
                            </div>
                            <div class="session-counselor">
                                <div class="counselor-avatar-sm">MP</div>
                                <div>
                                    <p class="counselor-name-sm">Meera Patil</p>
                                    <p class="counselor-role-sm">Senior Counselor</p>
                                </div>
                            </div>
                        </div>
                        <div class="session-card-footer">
                           <a class="btn btn-sm btn-primary w-100" href="<%= ResolveUrl("~/Admin/CounselingDetails.aspx") %>"><i class="fas fa-eye me-1"></i> View Session Details</a>
                        </div>
                    </div>
                </div>

                <!-- 2. Table View -->
                <div class="table-view active" id="tableView">
                    <div class="sessions-table-card">
                        <div style="overflow-x:auto;">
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
                                    <asp:Repeater ID="rptCounseling" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td><span style="color:var(--primary);font-weight:600;cursor:pointer"><%#: string.IsNullOrEmpty(Convert.ToString(Eval("session_no"))) ? "#COU-" + Eval("id") : Eval("session_no") %></span></td>
                                                <td><div class="d-flex align-items-center gap-2"><div class="session-avatar" style="width:32px;height:32px;font-size:12px"><%#: GetInitials(Eval("student_name")) %></div><span><%#: string.IsNullOrWhiteSpace(Convert.ToString(Eval("student_name"))) ? "—" : Eval("student_name") %></span></div></td>
                                                <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("counselor_name"))) ? "—" : Eval("counselor_name") %></td>
                                                <td><%#: FormatDate(Eval("session_date")) %> <%#: Eval("session_time") %></td>
                                                <td><%#: Eval("mode") %></td>
                                                <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("agenda"))) ? "—" : Eval("agenda") %></td>
                                                <td><span class='session-status <%# Convert.ToString(Eval("status")).ToLowerInvariant().Replace(" ", "") %>'><i class="fas fa-circle" style="font-size:8px"></i> <%#: Eval("status") %></span></td>
                                                <td style="white-space: nowrap;">
                                                    <div class="d-flex align-items-center gap-1">
                                                        <a class="btn btn-sm btn-outline-secondary" title="View Details" href='<%# ResolveUrl("~/Admin/CounselingDetails.aspx?id=") + Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                        <button type="button" class="btn btn-sm btn-outline-secondary" title="Update Status"
                                                                data-id='<%# Eval("id") %>' data-status='<%# Eval("status") %>'
                                                                onclick="openEditSessionModal(this.getAttribute('data-id'), this.getAttribute('data-status'))">
                                                            <i class="fas fa-edit"></i>
                                                        </button>
                                                        <button type="button" class="btn btn-sm btn-outline-danger" title="Delete Session"
                                                                data-id='<%# Eval("id") %>'
                                                                onclick="openDeleteSessionModal(this.getAttribute('data-id'))">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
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

               

            </div>
        </main>

        <!-- Schedule Session Modal -->
        <div class="modal fade" id="addSessionModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content rounded-4 border-0 shadow-lg">
                    <div class="modal-header bg-primary text-white rounded-top-4">
                        <h5 class="modal-title fw-bold"><i class="fas fa-calendar-plus me-2"></i>Schedule Counseling Session</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="mb-2">
                            <label class="form-label small fw-semibold">Inquiry / Student *</label>
                            <asp:DropDownList ID="ddlSessInquiry" runat="server" CssClass="form-select" />
                        </div>
                        <div class="mb-2">
                            <label class="form-label small fw-semibold">Counselor *</label>
                            <asp:DropDownList ID="ddlSessCounselor" runat="server" CssClass="form-select" />
                        </div>
                        <div class="row g-2 mb-2">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">Date *</label>
                                <asp:TextBox ID="txtSessDate" runat="server" CssClass="form-control" TextMode="Date" />
                                <asp:RequiredFieldValidator ID="rfvSessDate" runat="server" ControlToValidate="txtSessDate" ErrorMessage="Session date is required." ValidationGroup="AddSession" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">Time *</label>
                                <asp:TextBox ID="txtSessTime" runat="server" CssClass="form-control" TextMode="Time" />
                                <asp:RequiredFieldValidator ID="rfvSessTime" runat="server" ControlToValidate="txtSessTime" ErrorMessage="Session time is required." ValidationGroup="AddSession" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                            </div>
                        </div>
                        <div class="mb-2">
                            <label class="form-label small fw-semibold">Mode</label>
                            <asp:DropDownList ID="ddlSessMode" runat="server" CssClass="form-select">
                                <asp:ListItem Text="In Person" Value="In Person" />
                                <asp:ListItem Text="Online" Value="Online" />
                                <asp:ListItem Text="Zoom" Value="Zoom" />
                                <asp:ListItem Text="Phone" Value="Phone" />
                            </asp:DropDownList>
                        </div>
                        <div class="mb-2">
                            <label class="form-label small fw-semibold">Agenda *</label>
                            <asp:TextBox ID="txtSessAgenda" runat="server" CssClass="form-control" placeholder="Session agenda..." />
                            <asp:RequiredFieldValidator ID="rfvSessAgenda" runat="server" ControlToValidate="txtSessAgenda" ErrorMessage="Agenda is required." ValidationGroup="AddSession" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                    </div>
                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnSaveSession" runat="server" CssClass="btn btn-primary" Text="Schedule" ValidationGroup="AddSession" CausesValidation="true" OnClick="btnSaveSession_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Edit Session Status Modal -->
        <div class="modal fade" id="editSessionModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content rounded-4 border-0 shadow-lg">
                    <div class="modal-header bg-primary text-white rounded-top-4">
                        <h5 class="modal-title fw-bold"><i class="fas fa-edit me-2"></i>Update Session Status</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <label class="form-label small fw-semibold">Status</label>
                        <asp:DropDownList ID="ddlEditSessStatus" runat="server" CssClass="form-select" ClientIDMode="Static">
                            <asp:ListItem Text="Scheduled" Value="Scheduled" />
                            <asp:ListItem Text="Completed" Value="Completed" />
                            <asp:ListItem Text="Cancelled" Value="Cancelled" />
                            <asp:ListItem Text="No Show" Value="No Show" />
                        </asp:DropDownList>
                    </div>
                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnUpdateSession" runat="server" CssClass="btn btn-primary" Text="Update" OnClick="btnUpdateSession_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Delete Session Modal -->
        <div class="modal fade" id="deleteSessionModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content rounded-4 border-0 shadow-lg">
                    <div class="modal-header bg-danger text-white rounded-top-4">
                        <h5 class="modal-title fw-bold"><i class="fas fa-trash me-2"></i>Delete Session</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">Are you sure you want to delete this counseling session?</div>
                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:LinkButton ID="btnDeleteSession" runat="server" CssClass="btn btn-danger" OnClick="btnDeleteSession_Click">Delete</asp:LinkButton>
                    </div>
                </div>
            </div>
        </div>

     <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function openEditSessionModal(id, status) {
        document.getElementById('hfSessionId').value = id;
        document.getElementById('ddlEditSessStatus').value = status;
        new bootstrap.Modal(document.getElementById('editSessionModal')).show();
    }
    function openDeleteSessionModal(id) {
        document.getElementById('hfSessionId').value = id;
        new bootstrap.Modal(document.getElementById('deleteSessionModal')).show();
    }
    // Sidebar Toggle
    document.getElementById('sidebarToggle')?.addEventListener('click', function () {
        document.getElementById('sidebar').classList.toggle('collapsed');
        document.getElementById('mainContent').classList.toggle('sidebar-collapsed');
    });

    // View Toggles (Cards / Table / Performance)
    const cardViewBtn = document.getElementById('cardViewBtn');
    const tableViewBtn = document.getElementById('tableViewBtn');


    const cardView = document.getElementById('cardView');
    const tableView = document.getElementById('tableView');

    const sessionsTabs = document.getElementById('sessionsTabs');

    cardViewBtn.addEventListener('click', function () {
        [cardViewBtn, tableViewBtn].forEach(b => b.classList.remove('active'));
        cardViewBtn.classList.add('active');
        cardView.classList.add('active');
        tableView.classList.remove('active');

        sessionsTabs.style.display = 'flex';
    });

    tableViewBtn.addEventListener('click', function () {
        [cardViewBtn, tableViewBtn].forEach(b => b.classList.remove('active'));
        tableViewBtn.classList.add('active');
        tableView.classList.add('active');
        cardView.classList.remove('active');

        sessionsTabs.style.display = 'flex';
    });



    // Tab Navigation Filtering
    function filterCounselingRows(statusFilter) {
        document.querySelectorAll('#tableView tbody tr').forEach(function (row) {
            var badge = row.querySelector('.session-status');
            var st = badge ? badge.textContent.trim().toLowerCase() : '';
            if (statusFilter === 'all' || st === statusFilter) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    document.querySelectorAll('.tab-btn').forEach(tab => {
        tab.addEventListener('click', function () {
            document.querySelectorAll('.tab-btn').forEach(t => t.classList.remove('active'));
            this.classList.add('active');
            filterCounselingRows((this.getAttribute('data-tab') || 'all').toLowerCase());
        });
    });

    document.querySelectorAll('.stats-card').forEach(function (card, idx) {
        card.style.cursor = 'pointer';
        card.addEventListener('click', function () {
            document.getElementById('tableViewBtn').click();
            document.querySelectorAll('.stats-card').forEach(function (c) { c.style.outline = 'none'; });
            card.style.outline = '2px solid var(--primary)';
            if (idx === 0 || idx === 3) filterCounselingRows('all');
            else if (idx === 1) filterCounselingRows('completed');
            else if (idx === 2) filterCounselingRows('scheduled');
        });
    });
</script>
</form>
</asp:Content>
