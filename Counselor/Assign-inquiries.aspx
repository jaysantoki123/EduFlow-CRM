<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Assign-inquiries.aspx.cs" Inherits="EduFlow.Counselor.Assign_inquiries" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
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
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-md);
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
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

        .inquiry-table-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .table-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .table-actions {
            display: flex;
            gap: var(--spacing-sm);
            align-items: center;
        }

        .search-box {
            position: relative;
            width: 300px;
        }

            .search-box input {
                width: 100%;
                height: 40px;
                padding: 0 16px 0 40px;
                border: 1px solid var(--border-subtle);
                border-radius: var(--radius-full);
                font-size: 14px;
                background: white;
            }

            .search-box i {
                position: absolute;
                left: 16px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--on-surface-variant);
            }

        .inquiry-table {
            width: 100%;
            border-collapse: collapse;
        }

            .inquiry-table thead {
                background: var(--surface-container-low);
            }

            .inquiry-table th {
                padding: 16px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                letter-spacing: 0.05em;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .inquiry-table td {
                padding: 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                color: var(--on-surface);
            }

            .inquiry-table tbody tr {
                transition: all 0.2s ease;
            }

                .inquiry-table tbody tr:hover {
                    background: var(--surface-container-low);
                }

        .inquiry-id {
            font-weight: 600;
            color: var(--primary);
            cursor: pointer;
        }

            .inquiry-id:hover {
                text-decoration: underline;
            }

        .student-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .student-avatar {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 13px;
            flex-shrink: 0;
        }

        .student-details {
            display: flex;
            flex-direction: column;
        }

        .student-name {
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .student-contact {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 500;
            gap: 6px;
        }

            .status-badge i {
                font-size: 8px;
            }

            .status-badge.new {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
            }

            .status-badge.contacted {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

            .status-badge.qualified {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .status-badge.converted {
                background: rgba(0, 109, 98, 0.1);
                color: var(--tertiary);
            }

            .status-badge.lost {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

        .priority-indicator {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 6px;
        }

            .priority-indicator.high {
                background: var(--danger);
            }

            .priority-indicator.medium {
                background: var(--warning);
            }

            .priority-indicator.low {
                background: var(--success);
            }

        .action-btn {
            width: 34px;
            height: 34px;
            border: 1px solid var(--border-subtle);
            background: white;
            color: var(--on-surface-variant);
            cursor: pointer;
            border-radius: var(--radius-md);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            margin-right: 4px;
        }

            .action-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            .action-btn.timeline-btn:hover {
                background: var(--info);
                color: white;
                border-color: var(--info);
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

        .checkbox-cell {
            width: 40px;
            padding: 16px 16px 16px 24px;
        }

        .custom-checkbox {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: var(--primary);
        }
    </style>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <main class="main-content" id="mainContent">
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-left">
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search inquiries...">
                </div>
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">Assigned Inquiries</h1>

                </div>

            </div>

            <form id="form1" runat="server">
            <!-- Inquiry Statistics Overview -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-inbox"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Assigned Inquiries</div>
                            <div class="stats-value"><asp:Literal ID="litTotalAssigned" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-user-check"></i><span>Assigned to you</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon info"><i class="fas fa-star"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">New / Contacted</div>
                            <div class="stats-value"><asp:Literal ID="litNewInquiries" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-clock"></i><span>Active leads</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-hourglass-half"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Qualified</div>
                            <div class="stats-value"><asp:Literal ID="litQualifiedInquiries" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-check"></i><span>Ready for counseling</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-check-circle"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Converted</div>
                            <div class="stats-value"><asp:Literal ID="litConvertedInquiries" runat="server" Text="0" /></div>
                            <div class="stats-change positive"><i class="fas fa-chart-line"></i><span>Admissions</span></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Filters Section -->
            <div class="filter-section">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3 class="headline-sm mb-0">Search &amp; Filter Assigned Inquiries</h3>
                    <asp:Button ID="btnResetFilters" runat="server" CssClass="btn btn-sm btn-secondary" Text="Reset Filters" OnClick="btnResetFilters_Click" />
                </div>
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Status</label>
                        <asp:DropDownList ID="ddlFilterStatus" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="">All Status</asp:ListItem>
                            <asp:ListItem Value="New">New</asp:ListItem>
                            <asp:ListItem Value="Contacted">Contacted</asp:ListItem>
                            <asp:ListItem Value="Qualified">Qualified</asp:ListItem>
                            <asp:ListItem Value="Converted">Converted</asp:ListItem>
                            <asp:ListItem Value="Lost">Lost</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course Interest</label>
                        <asp:DropDownList ID="ddlFilterCourse" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed" />
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Priority</label>
                        <asp:DropDownList ID="ddlFilterPriority" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="">All Priorities</asp:ListItem>
                            <asp:ListItem Value="High">High</asp:ListItem>
                            <asp:ListItem Value="Medium">Medium</asp:ListItem>
                            <asp:ListItem Value="Low">Low</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Search</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-input" placeholder="Search name, email, phone..." AutoPostBack="true" OnTextChanged="Filter_Changed" />
                    </div>
                </div>
            </div>

            <!-- Inquiry Table Card -->
            <div class="inquiry-table-card">
                <div class="table-header">
                    <div>
                        <h4 class="headline-sm mb-0">Inquiries Assigned by Admission Manager</h4>
                    </div>
                </div>

                <div style="overflow-x: auto;">
                    <table class="inquiry-table">
                        <thead>
                            <tr>
                                <th>Inquiry ID</th>
                                <th>Student Details</th>
                                <th>Course Interest</th>
                                <th>Source</th>
                                <th>Status</th>
                                <th>Priority</th>
                                <th>Assigned Counselor</th>
                                <th>Inquiry Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="inquiryTableBody">
                            <asp:Repeater ID="rptInquiries" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><a class="inquiry-id" href='Inquiry-Details.aspx?id=<%# Eval("id") %>'>#<%# Eval("inquiry_no") %></a></td>
                                        <td>
                                            <div class="student-info">
                                                <div class="student-avatar"><%# GetInitials(Eval("full_name")) %></div>
                                                <div class="student-details">
                                                    <p class="student-name"><%# Eval("full_name") %></p>
                                                    <p class="student-contact"><%# Eval("phone") %> | <%# Eval("email") %></p>
                                                </div>
                                            </div>
                                        </td>
                                        <td><%# Eval("course_name") %></td>
                                        <td><%# Eval("inquiry_source") %></td>
                                        <td><span class='status-badge <%# Convert.ToString(Eval("status")).ToLowerInvariant() %>'><i class="fas fa-circle"></i><%# Eval("status") %></span></td>
                                        <td><span class='priority-indicator <%# Convert.ToString(Eval("priority")).ToLowerInvariant() %>'></span><%# Eval("priority") %></td>
                                        <td><%# Eval("counselor_name") %></td>
                                        <td><%# FormatDate(Eval("created_at")) %></td>
                                        <td>
                                            <div class="d-inline-flex gap-1">
                                                <a class="action-btn" title="View &amp; Update Inquiry" href='Inquiry-Details.aspx?id=<%# Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                <a class="action-btn" title="Counseling Session" href='Counseling.aspx?inquiry_id=<%# Eval("id") %>'><i class="fas fa-user-tie"></i></a>
                                                <a class="action-btn" title="Schedule Follow-up" href='Followups.aspx?inquiry_id=<%# Eval("id") %>'><i class="fas fa-clock"></i></a>
                                                <a class="action-btn" title="Convert to Application" href='Convert_Application.aspx?inquiry_id=<%# Eval("id") %>'><i class="fas fa-file-export text-success"></i></a>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                    <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="p-4 text-center text-muted">
                        No inquiries assigned to you match the selected filters.
                    </asp:Panel>
                </div>

                <div class="pagination">
                    <div class="pagination-info"><asp:Literal ID="litCountInfo" runat="server" Text="Showing 0 inquiries" /></div>
                </div>
            </div>
            </form>
        </div>
    </main>
    <script>
        var sidebarToggle = document.getElementById('sidebarToggle');
        if (sidebarToggle) {
            sidebarToggle.addEventListener('click', function () {
                var sb = document.getElementById('sidebar');
                var mc = document.getElementById('mainContent');
                if (sb) sb.classList.toggle('collapsed');
                if (mc) mc.classList.toggle('sidebar-collapsed');
            });
        }
    </script>
</asp:Content>
