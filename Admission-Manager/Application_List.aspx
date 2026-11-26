<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Application_List.aspx.cs" Inherits="EduFlow.Admission_Manager.Application_List" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* View Toggles */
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
                box-shadow: 0 2px 8px rgba(79,70,229,0.3);
            }

        /* Pipeline View */
        .pipeline-container {
            display: none;
            gap: var(--spacing-md);
            overflow-x: auto;
            padding-bottom: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

            .pipeline-container.active {
                display: flex;
            }

        .pipeline-stage {
            min-width: 270px;
            flex-shrink: 0;
            background: rgba(255,255,255,0.6);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            display: flex;
            flex-direction: column;
            max-height: calc(100vh - 320px);
        }

        .pipeline-header {
            padding: var(--spacing-md) var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .pipeline-title {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .pipeline-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
        }

            .pipeline-dot.submitted {
                background: var(--primary);
            }

            .pipeline-dot.review {
                background: var(--warning);
            }

            .pipeline-dot.verified {
                background: var(--info);
            }

            .pipeline-dot.approved {
                background: var(--success);
            }

            .pipeline-dot.rejected {
                background: var(--danger);
            }

            .pipeline-dot.enrolled {
                background: var(--tertiary);
            }

        .pipeline-count {
            background: var(--surface-container);
            padding: 2px 10px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 600;
        }

        .pipeline-body {
            flex: 1;
            overflow-y: auto;
            padding: var(--spacing-sm);
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm);
        }

        /* Application Mini Card */
        .app-mini-card {
            background: white;
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-md);
            cursor: pointer;
            transition: all 0.3s ease;
        }

            .app-mini-card:hover {
                box-shadow: var(--shadow-md);
                transform: translateY(-2px);
            }

        .app-mini-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-sm);
        }

        .app-mini-id {
            font-size: 11px;
            font-weight: 600;
            color: var(--primary);
        }

        .app-mini-date {
            font-size: 11px;
            color: var(--on-surface-variant);
        }

        .app-mini-student {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: var(--spacing-sm);
        }

        .app-mini-avatar {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 12px;
        }

        .app-mini-name {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .app-mini-course {
            font-size: 11px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        /* Table View */
        .table-view {
            display: none;
        }

            .table-view.active {
                display: block;
            }

        .app-table-card {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .app-table {
            width: 100%;
            border-collapse: collapse;
        }

            .app-table thead {
                background: var(--surface-container-low);
            }

            .app-table th {
                padding: 14px 16px;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .app-table td {
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                vertical-align: middle;
            }

        .status-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 600;
        }

            .status-chip.submitted {
                background: rgba(79,70,229,0.1);
                color: var(--primary);
            }

            .status-chip.review {
                background: rgba(245,158,11,0.1);
                color: var(--warning);
            }

            .status-chip.verified {
                background: rgba(0,81,213,0.1);
                color: var(--info);
            }

            .status-chip.approved {
                background: rgba(34,197,94,0.1);
                color: var(--success);
            }

            .status-chip.rejected {
                background: rgba(239,68,68,0.1);
                color: var(--danger);
            }

            .status-chip.enrolled {
                background: rgba(0,109,98,0.1);
                color: var(--tertiary);
            }

        .progress-bar-table {
            width: 100px;
            height: 6px;
            background: var(--border-subtle);
            border-radius: 3px;
            overflow: hidden;
            display: inline-block;
            vertical-align: middle;
            margin-right: 8px;
        }

        .progress-fill-table {
            height: 100%;
            border-radius: 3px;
        }

        .app-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1000px;
        }

            .app-table td {
                vertical-align: middle;
            }

        .action-btn-sm {
            width: 32px;
            height: 32px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            text-decoration: none;
            transition: all 0.2s ease;
        }

            .action-btn-sm:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
                text-decoration: none;
            }

            .action-btn-sm.text-danger:hover {
                background: var(--danger);
                color: white !important;
                border-color: var(--danger);
            }

            .action-btn-sm.text-danger:hover i {
                color: white !important;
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
    <form id="formAppList" runat="server">
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
               
                <div class="topbar-search d-flex align-items-center">
                    <i class="fas fa-search me-2"></i>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search applications..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" CssClass="form-control form-control-sm border-0 bg-transparent text-white" />
                </div>
            </div>
            
        </header>

        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">Application Monitoring</h1>
                    <p class="text-muted mb-0">Track all admission applications, document verification statuses, and approval metrics</p>
                </div>
                <div class="d-flex gap-2 align-items-center flex-wrap">
                    <div class="view-toggle">
                        <button type="button" class="view-toggle-btn active" id="pipelineViewBtn"><i class="fas fa-columns"></i>Grid View</button>
                        <button type="button" class="view-toggle-btn" id="tableViewBtn"><i class="fas fa-list"></i>Table View</button>
                    </div>
                    <a class="btn btn-outline-secondary" href="<%= ResolveUrl("~/Admission-Manager/Add_Application.aspx") %>">
                        <i class="fas fa-add"></i>Add New Application
                    </a>
                </div>
            </div>

            <!-- Admission Statistics Overview -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-file-import"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Total Applications</div>
                            <div class="stats-value"><asp:Literal ID="litTotalApps" runat="server" Text="0" /></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-hourglass-half"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Under Review</div>
                            <div class="stats-value"><asp:Literal ID="litUnderReview" runat="server" Text="0" /></div>
                        </div>
                    </div>
                </div>
               
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-check-circle"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Approved</div>
                            <div class="stats-value"><asp:Literal ID="litApproved" runat="server" Text="0" /></div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon" style="background: rgba(0,109,98,0.1); color: var(--tertiary)"><i class="fas fa-user-graduate"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Enrolled</div>
                            <div class="stats-value"><asp:Literal ID="litEnrolled" runat="server" Text="0" /></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 1. Pipeline View (Status Stages) -->
            <div class="pipeline-container active" id="pipelineView">
                <!-- Stage 1: Submitted -->
                <div class="pipeline-stage">
                    <div class="pipeline-header">
                        <div class="pipeline-title">
                            <div class="pipeline-dot submitted"></div>
                            <h3>Submitted</h3>
                        </div>
                        <span class="pipeline-count"><asp:Literal ID="litCountSubmitted" runat="server" Text="0" /></span>
                    </div>
                    <div class="pipeline-body">
                        <asp:Repeater ID="rptStageSubmitted" runat="server">
                            <ItemTemplate>
                                <a href='Application-Details.aspx?id=<%# Eval("id") %>'>
                                    <div class="app-mini-card">
                                        <div class="app-mini-top"><span class="app-mini-id">#<%# Eval("application_no") %></span><span class="app-mini-date"><%# Eval("application_date", "{0:MMM dd}") %></span></div>
                                        <div class="app-mini-student">
                                            <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                            <div>
                                                <p class="app-mini-name"><%# Eval("applicant_name") %></p>
                                                <p class="app-mini-course"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-2 border-top"><span class="text-muted small"><i class="fas fa-file me-1"></i><%# Eval("verified_docs") %>/<%# Eval("total_docs") %> docs</span><span class="badge bg-primary-subtle text-primary"><%# Eval("status") %></span></div>
                                    </div>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- Stage 2: Under Review -->
                <div class="pipeline-stage">
                    <div class="pipeline-header">
                        <div class="pipeline-title">
                            <div class="pipeline-dot review"></div>
                            <h3>Under Review</h3>
                        </div>
                        <span class="pipeline-count"><asp:Literal ID="litCountReview" runat="server" Text="0" /></span>
                    </div>
                    <div class="pipeline-body">
                        <asp:Repeater ID="rptStageReview" runat="server">
                            <ItemTemplate>
                                <a href='Application-Details.aspx?id=<%# Eval("id") %>'>
                                    <div class="app-mini-card">
                                        <div class="app-mini-top"><span class="app-mini-id">#<%# Eval("application_no") %></span><span class="app-mini-date"><%# Eval("application_date", "{0:MMM dd}") %></span></div>
                                        <div class="app-mini-student">
                                            <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                            <div>
                                                <p class="app-mini-name"><%# Eval("applicant_name") %></p>
                                                <p class="app-mini-course"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-2 border-top"><span class="text-muted small"><i class="fas fa-file me-1"></i><%# Eval("verified_docs") %>/<%# Eval("total_docs") %> docs</span><span class="badge bg-warning-subtle text-dark"><%# Eval("status") %></span></div>
                                    </div>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- Stage 3: Doc Verified -->
                <div class="pipeline-stage">
                    <div class="pipeline-header">
                        <div class="pipeline-title">
                            <div class="pipeline-dot verified"></div>
                            <h3>Doc Verified</h3>
                        </div>
                        <span class="pipeline-count"><asp:Literal ID="litCountVerified" runat="server" Text="0" /></span>
                    </div>
                    <div class="pipeline-body">
                        <asp:Repeater ID="rptStageVerified" runat="server">
                            <ItemTemplate>
                                <a href='Application-Details.aspx?id=<%# Eval("id") %>'>
                                    <div class="app-mini-card">
                                        <div class="app-mini-top"><span class="app-mini-id">#<%# Eval("application_no") %></span><span class="app-mini-date"><%# Eval("application_date", "{0:MMM dd}") %></span></div>
                                        <div class="app-mini-student">
                                            <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                            <div>
                                                <p class="app-mini-name"><%# Eval("applicant_name") %></p>
                                                <p class="app-mini-course"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-2 border-top"><span class="text-muted small"><i class="fas fa-file-check me-1"></i><%# Eval("verified_docs") %>/<%# Eval("total_docs") %> docs</span><span class="badge bg-info-subtle text-info"><%# Eval("status") %></span></div>
                                    </div>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- Stage 4: Approved -->
                <div class="pipeline-stage">
                    <div class="pipeline-header">
                        <div class="pipeline-title">
                            <div class="pipeline-dot approved"></div>
                            <h3>Approved</h3>
                        </div>
                        <span class="pipeline-count"><asp:Literal ID="litCountApproved" runat="server" Text="0" /></span>
                    </div>
                    <div class="pipeline-body">
                        <asp:Repeater ID="rptStageApproved" runat="server">
                            <ItemTemplate>
                                <a href='Application-Details.aspx?id=<%# Eval("id") %>'>
                                    <div class="app-mini-card">
                                        <div class="app-mini-top"><span class="app-mini-id">#<%# Eval("application_no") %></span><span class="app-mini-date"><%# Eval("application_date", "{0:MMM dd}") %></span></div>
                                        <div class="app-mini-student">
                                            <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                            <div>
                                                <p class="app-mini-name"><%# Eval("applicant_name") %></p>
                                                <p class="app-mini-course"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-2 border-top"><span class="text-success small fw-semibold"><i class="fas fa-check-circle me-1"></i>Approved</span><span class="badge bg-success-subtle text-success"><%# Eval("status") %></span></div>
                                    </div>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- Stage 5: Enrolled -->
                <div class="pipeline-stage">
                    <div class="pipeline-header">
                        <div class="pipeline-title">
                            <div class="pipeline-dot enrolled"></div>
                            <h3>Enrolled</h3>
                        </div>
                        <span class="pipeline-count"><asp:Literal ID="litCountEnrolled" runat="server" Text="0" /></span>
                    </div>
                    <div class="pipeline-body">
                        <asp:Repeater ID="rptStageEnrolled" runat="server">
                            <ItemTemplate>
                                <a href='Application-Details.aspx?id=<%# Eval("id") %>'>
                                    <div class="app-mini-card">
                                        <div class="app-mini-top"><span class="app-mini-id">#<%# Eval("application_no") %></span><span class="app-mini-date"><%# Eval("application_date", "{0:MMM dd}") %></span></div>
                                        <div class="app-mini-student">
                                            <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                            <div>
                                                <p class="app-mini-name"><%# Eval("applicant_name") %></p>
                                                <p class="app-mini-course"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-2 border-top"><span class="text-tertiary small fw-semibold"><i class="fas fa-user-graduate me-1"></i>Enrolled</span><span class="badge bg-success text-white"><%# Eval("status") %></span></div>
                                    </div>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- Stage 6: Rejected -->
                <div class="pipeline-stage">
                    <div class="pipeline-header">
                        <div class="pipeline-title">
                            <div class="pipeline-dot rejected"></div>
                            <h3>Rejected</h3>
                        </div>
                        <span class="pipeline-count"><asp:Literal ID="litCountRejected" runat="server" Text="0" /></span>
                    </div>
                    <div class="pipeline-body">
                        <asp:Repeater ID="rptStageRejected" runat="server">
                            <ItemTemplate>
                                <a href='Application-Details.aspx?id=<%# Eval("id") %>'>
                                    <div class="app-mini-card">
                                        <div class="app-mini-top"><span class="app-mini-id">#<%# Eval("application_no") %></span><span class="app-mini-date"><%# Eval("application_date", "{0:MMM dd}") %></span></div>
                                        <div class="app-mini-student">
                                            <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                            <div>
                                                <p class="app-mini-name"><%# Eval("applicant_name") %></p>
                                                <p class="app-mini-course"><%# Eval("course_name") %></p>
                                            </div>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-2 border-top"><span class="text-danger small"><i class="fas fa-times-circle me-1"></i>Rejected</span><span class="badge bg-danger text-white"><%# Eval("status") %></span></div>
                                    </div>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <!-- 2. Table View -->
            <div class="table-view" id="tableView">
                <div class="app-table-card">
                    <div style="overflow-x: auto">
                        <table class="app-table">
                            <thead>
                                <tr>
                                    <th style="width: 130px; white-space: nowrap;">App ID</th>
                                    <th>Student Name</th>
                                    <th>Applied Course</th>
                                    <th style="white-space: nowrap;">Applied Date</th>
                                    <th style="white-space: nowrap;">Documents</th>
                                    <th style="width: 120px;">Progress</th>
                                    <th style="white-space: nowrap;">Status</th>
                                    <th class="text-end" style="min-width: 190px; width: 190px; text-align: right;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptApplicationsTable" runat="server" OnItemCommand="rptApplicationsTable_ItemCommand">
                                    <ItemTemplate>
                                        <tr>
                                            <td style="white-space: nowrap;"><a style="color: var(--primary); font-weight: 600; cursor: pointer" href='Application-Details.aspx?id=<%# Eval("id") %>'>#<%# Eval("application_no") %></a></td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div class="app-mini-avatar"><%# GetInitials(Eval("applicant_name")) %></div>
                                                    <span style="font-weight: 600"><%# Eval("applicant_name") %></span>
                                                </div>
                                            </td>
                                            <td><%# Eval("course_name") %></td>
                                            <td style="white-space: nowrap;"><%# Eval("application_date", "{0:MMM dd, yyyy}") %></td>
                                            <td style="white-space: nowrap;"><%# Eval("verified_docs") %>/<%# Eval("total_docs") %> docs</td>
                                            <td>
                                                <div class="progress-bar-table">
                                                    <div class="progress-fill-table" style='width: <%# GetProgressPercent(Eval("status")) %>%; background: <%# GetProgressColor(Eval("status")) %>'></div>
                                                </div>
                                                <%# GetProgressPercent(Eval("status")) %>%
                                            </td>
                                            <td style="white-space: nowrap;"><span class='status-chip <%# GetStatusChipClass(Eval("status")) %>'><i class="fas fa-circle" style="font-size: 8px"></i> <%# Eval("status") %></span></td>
                                            <td class="text-end" style="white-space: nowrap; width: 190px; min-width: 190px;">
                                                <div class="d-inline-flex align-items-center justify-content-end gap-1">
                                                    <a class="action-btn-sm" title="View Details" href='Application-Details.aspx?id=<%# Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                    <a class="action-btn-sm" title="Review / Approve" href='Admission_Approval.aspx?id=<%# Eval("id") %>'><i class="fas fa-check-double"></i></a>
                                                    <a class="action-btn-sm" title="Verify Documents" href='Document_Verification.aspx?id=<%# Eval("id") %>'><i class="fas fa-file-check"></i></a>
                                                    <a class="action-btn-sm" title="Admission Letter" href='Admission_Letter.aspx?id=<%# Eval("id") %>'><i class="fas fa-file-signature"></i></a>
                                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteApp" CommandArgument='<%# Eval("id") %>' OnClientClick="return confirm('Are you sure you want to delete this application?');" CssClass="action-btn-sm text-danger" ToolTip="Delete Application"><i class="fas fa-trash"></i></asp:LinkButton>
                                                </div>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        <%# (rptApplicationsTable.Items.Count == 0) ? "<tr><td colspan='8' class='text-center py-4 text-muted'>No applications found.</td></tr>" : "" %>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                    <div class="pagination">
                        <div class="pagination-info"><asp:Literal ID="litTableInfo" runat="server" Text="Showing records" /></div>
                    </div>
                </div>
            </div>

        </div>
    </main>

    <script>
        // Sidebar Toggle
        document.getElementById('sidebarToggle').addEventListener('click', function () {
            document.getElementById('sidebar').classList.toggle('collapsed');
            document.getElementById('mainContent').classList.toggle('sidebar-collapsed');
        });

        // View Toggles
        document.getElementById('pipelineViewBtn').addEventListener('click', function () {
            this.classList.add('active');
            document.getElementById('tableViewBtn').classList.remove('active');
            document.getElementById('pipelineView').classList.add('active');
            document.getElementById('tableView').classList.remove('active');
        });

        document.getElementById('tableViewBtn').addEventListener('click', function () {
            this.classList.add('active');
            document.getElementById('pipelineViewBtn').classList.remove('active');
            document.getElementById('tableView').classList.add('active');
            document.getElementById('pipelineView').classList.remove('active');
        });
    </script>
    </form>
</asp:Content>
