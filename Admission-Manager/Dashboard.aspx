<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduFlow.Admission_Manager.Dashboard" %>
<asp:Content
    ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Dashboard | EduFlow CRM

</asp:Content>
<asp:Content
    ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>
         .application-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-md);
            transition: all 0.3s ease;
        }

        .application-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateX(4px);
        }

        .application-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: var(--spacing-md);
        }

        .application-student {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .application-meta {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: var(--spacing-md);
            padding-top: var(--spacing-md);
            border-top: 1px solid var(--border-subtle);
        }

        .meta-item {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .meta-label {
            font-size: 11px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            font-weight: 600;
            letter-spacing: 0.05em;
        }

        .meta-value {
            font-size: 14px;
            color: var(--on-surface);
            font-weight: 500;
        }

        .progress-container {
            margin-top: var(--spacing-md);
        }

        .progress-label {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            margin-bottom: 8px;
        }

        .progress-bar-custom {
            height: 6px;
            background: var(--border-subtle);
            border-radius: var(--radius-full);
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-full);
            transition: width 0.3s ease;
        }

        .task-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .task-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px;
            border-radius: var(--radius-lg);
            margin-bottom: 8px;
            background: var(--surface-container-low);
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .task-item:hover {
            background: var(--surface-container);
        }

        .task-checkbox {
            width: 20px;
            height: 20px;
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-sm);
            cursor: pointer;
            flex-shrink: 0;
        }

        .task-checkbox.checked {
            background: var(--success);
            border-color: var(--success);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .task-checkbox.checked::after {
            content: '\f00c';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            color: white;
            font-size: 10px;
        }

        .task-content {
            flex: 1;
        }

        .task-title {
            font-size: 14px;
            color: var(--on-surface);
            margin: 0;
        }

        .task-item.completed .task-title {
            text-decoration: line-through;
            color: var(--on-surface-variant);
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


<asp:Content
    ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">

             <main class="main-content" id="mainContent">
            <!-- Topbar -->
            <header class="topbar">
                <div class="topbar-left">
                    
                    <div class="topbar-search">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Search applications, students...">
                    </div>
                </div>
               
            </header>

            <!-- Content Area -->
            <div class="content-area">
                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h1 class="headline-lg mb-1">Admission Management</h1>
                        <p class="text-muted">Manage and process student applications efficiently.</p>
                    </div>
                  
                </div>

                <!-- Stats Cards -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon warning">
                                <i class="fas fa-hourglass-half"></i>
                            </div>
                            <div class="stats-content">
                                <div class="stats-label">Pending Review</div>
                                <div class="stats-value"><asp:Literal ID="litPendingReview" runat="server">0</asp:Literal></div>
                                <div class="stats-change positive">
                                    <i class="fas fa-clock"></i>
                                    <span>Awaiting approval</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon success">
                                <i class="fas fa-check-double"></i>
                            </div>
                            <div class="stats-content">
                                <div class="stats-label">Approved</div>
                                <div class="stats-value"><asp:Literal ID="litApproved" runat="server">0</asp:Literal></div>
                                <div class="stats-change positive">
                                    <i class="fas fa-arrow-up"></i>
                                    <span>Confirmed admissions</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon danger">
                                <i class="fas fa-file-upload"></i>
                            </div>
                            <div class="stats-content">
                                <div class="stats-label">Doc Verification</div>
                                <div class="stats-value"><asp:Literal ID="litDocVerification" runat="server">0</asp:Literal></div>
                                <div class="stats-change negative">
                                    <i class="fas fa-exclamation-triangle"></i>
                                    <span>Requires verification</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon primary">
                                <i class="fas fa-percentage"></i>
                            </div>
                            <div class="stats-content">
                                <div class="stats-label">Conversion Rate</div>
                                <div class="stats-value"><asp:Literal ID="litConversionRate" runat="server">0%</asp:Literal></div>
                                <div class="stats-change positive">
                                    <i class="fas fa-chart-line"></i>
                                    <span>Inquiry to Admission</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Main Content Grid -->
                <div class="row g-3">
                    <div class="col-lg-8">
                        <div class="glass-card">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <div>
                                    <h3 class="card-title">Applications Requiring Action</h3>
                                    <p class="card-subtitle">Review, verify documents, and decide admissions</p>
                                </div>
                                <a href="Application_List.aspx" class="btn btn-sm btn-outline-primary">View All</a>
                            </div>

                            <asp:Repeater ID="rptApplications" runat="server">
                                <ItemTemplate>
                                    <div class="application-card">
                                        <div class="application-header">
                                            <div class="application-student">
                                                <div class="user-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                                <div>
                                                    <h4 style="margin: 0; font-size: 16px; font-weight: 600;"><%# Eval("applicant_name") %></h4>
                                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Application ID: #<%# Eval("application_no") %></p>
                                                </div>
                                            </div>
                                            <span class="badge <%# GetStatusBadgeClass(Eval("status")) %>"><%# Eval("status") %></span>
                                        </div>
                                        <div class="application-meta">
                                            <div class="meta-item">
                                                <span class="meta-label">Course</span>
                                                <span class="meta-value"><%# Eval("course_name") %></span>
                                            </div>
                                            <div class="meta-item">
                                                <span class="meta-label">Applied Date</span>
                                                <span class="meta-value"><%# FormatDate(Eval("application_date")) %></span>
                                            </div>
                                            <div class="meta-item">
                                                <span class="meta-label">Contact</span>
                                                <span class="meta-value"><%# Eval("applicant_phone") %></span>
                                            </div>
                                            <div class="meta-item">
                                                <span class="meta-label">Assigned Counselor</span>
                                                <span class="meta-value"><%# Eval("counselor_name") ?? "Unassigned" %></span>
                                            </div>
                                        </div>
                                        <div class="progress-container">
                                            <div class="progress-label">
                                                <span style="color: var(--on-surface-variant); font-weight: 500;">Status Stage</span>
                                                <span style="color: var(--primary); font-weight: 600;"><%# Eval("status") %></span>
                                            </div>
                                            <div class="progress-bar-custom">
                                                <div class="progress-fill" style='width: <%# GetProgressPercent(Eval("status")) %>;'></div>
                                            </div>
                                        </div>
                                        <div class="d-flex gap-2 mt-3">
                                            <a href='Application-Details.aspx?id=<%# Eval("id") %>' class="btn btn-primary btn-sm">
                                                <i class="fas fa-eye"></i> Review
                                            </a>
                                            <a href='Admission_Approval.aspx?id=<%# Eval("id") %>' class="btn btn-secondary btn-sm">
                                                <i class="fas fa-check"></i> Decision
                                            </a>
                                            <a href='Document_Verification.aspx?id=<%# Eval("id") %>' class="btn btn-secondary btn-sm">
                                                <i class="fas fa-file-check"></i> Verify Docs
                                            </a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>

                            <asp:Panel ID="pnlNoApps" runat="server" Visible="false" CssClass="text-center py-4">
                                <p class="text-muted">No pending applications requiring immediate action.</p>
                            </asp:Panel>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="glass-card">
                            <div class="card-header">
                                <div>
                                    <h3 class="card-title">Today's Action Tasks</h3>
                                    <p class="card-subtitle"><asp:Literal ID="litPendingTasksCount" runat="server">0 tasks remaining</asp:Literal></p>
                                </div>
                            </div>
                            <ul class="task-list">
                                <asp:Repeater ID="rptTasks" runat="server">
                                    <ItemTemplate>
                                        <li class="task-item">
                                            <div class="task-checkbox"></div>
                                            <div class="task-content">
                                                <p class="task-title"><%# Eval("TaskTitle") %></p>
                                                <small class="text-muted"><%# Eval("TaskSubtitle") %></small>
                                            </div>
                                            <a href='<%# Eval("TaskUrl") %>' class="btn btn-sm btn-outline-primary" style="padding: 2px 8px; font-size: 11px;">Go</a>
                                        </li>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </ul>
                        </div>

                        <div class="glass-card mt-3">
                            <div class="card-header">
                                <div>
                                    <h3 class="card-title">Document Status</h3>
                                    <p class="card-subtitle">Verification overview</p>
                                </div>
                            </div>
                            <div>
                                <div class="d-flex justify-content-between align-items-center mb-3 pb-3" style="border-bottom: 1px solid var(--border-subtle);">
                                    <div>
                                        <p style="margin: 0; font-size: 14px; font-weight: 500;">Verified Documents</p>
                                        <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">All documents approved</p>
                                    </div>
                                    <div class="stats-value" style="font-size: 24px; color: var(--success);"><asp:Literal ID="litVerifiedDocs" runat="server">0</asp:Literal></div>
                                </div>
                                <div class="d-flex justify-content-between align-items-center mb-3 pb-3" style="border-bottom: 1px solid var(--border-subtle);">
                                    <div>
                                        <p style="margin: 0; font-size: 14px; font-weight: 500;">Pending Verification</p>
                                        <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Awaiting review</p>
                                    </div>
                                    <div class="stats-value" style="font-size: 24px; color: var(--warning);"><asp:Literal ID="litPendingDocs" runat="server">0</asp:Literal></div>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <p style="margin: 0; font-size: 14px; font-weight: 500;">Incomplete / Rejected</p>
                                        <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Requires reupload</p>
                                    </div>
                                    <div class="stats-value" style="font-size: 24px; color: var(--danger);"><asp:Literal ID="litRejectedDocs" runat="server">0</asp:Literal></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

</asp:Content>