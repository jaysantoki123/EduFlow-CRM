<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inquiry_List.aspx.cs" Inherits="EduFlow.Admission_Manager.inquiry_list" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Inquiry Monitoring & Analytics - EduFlow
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
            Admission-Manager /Inquiry-Timeline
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
            min-width: 1100px;
        }

            .inquiry-table thead {
                background: var(--surface-container-low);
            }

            .inquiry-table th {
                padding: 14px 16px;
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
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                color: var(--on-surface);
                vertical-align: middle;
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

        .actions-cell {
            white-space: nowrap;
            text-align: right;
            width: 250px;
            min-width: 250px;
        }

        .action-buttons-group {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            white-space: nowrap;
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
            text-decoration: none;
            flex-shrink: 0;
            box-sizing: border-box;
        }

            .action-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
                text-decoration: none;
            }

            .action-btn.delete-btn:hover {
                background: var(--danger);
                color: white;
                border-color: var(--danger);
            }

            .action-btn.delete-btn:hover i {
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
    <form id="formInquiryList" runat="server">
    <main class="main-content" id="mainContent">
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
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">Inquiry Monitoring & Analytics</h1>

                </div>

            </div>

            <!-- Inquiry Statistics Overview (4 Cards) -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-inbox"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Total Inquiries</div>
                            <div class="stats-value"><asp:Literal ID="litTotalInquiries" runat="server">0</asp:Literal></div>
                            <div class="stats-change positive"><i class="fas fa-chart-bar"></i><span>All recorded</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon info"><i class="fas fa-star"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">New Inquiries</div>
                            <div class="stats-value"><asp:Literal ID="litNewToday" runat="server">0</asp:Literal></div>
                            <div class="stats-change positive"><i class="fas fa-clock"></i><span>Awaiting contact</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-hourglass-half"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Counseling Pending</div>
                            <div class="stats-value"><asp:Literal ID="litCounselingPending" runat="server">0</asp:Literal></div>
                            <div class="stats-change negative"><i class="fas fa-user-clock"></i><span>Requires action</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-check-circle"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Converted Admissions</div>
                            <div class="stats-value"><asp:Literal ID="litConverted" runat="server">0</asp:Literal></div>
                            <div class="stats-change positive"><i class="fas fa-chart-line"></i><span>Applications filed</span></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Filters Section -->
            <div class="filter-section">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3 class="headline-sm mb-0">Search & Filter Inquiries</h3>
                    <asp:LinkButton ID="btnReset" runat="server" CssClass="btn btn-sm btn-secondary" OnClick="btnReset_Click">
                        <i class="fas fa-redo"></i> Reset Filters
                    </asp:LinkButton>
                </div>
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="" Text="All Status" Selected="True"></asp:ListItem>
                            <asp:ListItem Value="New" Text="New"></asp:ListItem>
                            <asp:ListItem Value="Contacted" Text="Contacted"></asp:ListItem>
                            <asp:ListItem Value="Qualified" Text="Qualified"></asp:ListItem>
                            <asp:ListItem Value="Pending" Text="Pending"></asp:ListItem>
                            <asp:ListItem Value="Converted" Text="Converted"></asp:ListItem>
                            <asp:ListItem Value="Lost" Text="Lost"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course Interest</label>
                        <asp:DropDownList ID="ddlCourse" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Source</label>
                        <asp:DropDownList ID="ddlSource" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="" Text="All Sources" Selected="True"></asp:ListItem>
                            <asp:ListItem Value="Website" Text="Website"></asp:ListItem>
                            <asp:ListItem Value="Referral" Text="Referral"></asp:ListItem>
                            <asp:ListItem Value="Social Media" Text="Social Media"></asp:ListItem>
                            <asp:ListItem Value="Walk-in" Text="Walk-in"></asp:ListItem>
                            <asp:ListItem Value="Education Fair" Text="Education Fair"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Search Keyword</label>
                        <asp:TextBox ID="txtKeyword" runat="server" CssClass="filter-input" placeholder="Search name, email, phone..." AutoPostBack="true" OnTextChanged="Filter_Changed"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Inquiry Table Card (Initial Table View) -->
            <div class="inquiry-table-card">
                <div class="table-header">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <asp:TextBox ID="txtTableSearch" runat="server" placeholder="Quick search..." AutoPostBack="true" OnTextChanged="Filter_Changed"></asp:TextBox>
                    </div>

                    <div class="table-actions">
                        <a href="<%= ResolveUrl("~/Admission-Manager/Add_Inquiry.aspx") %>" class="btn btn-primary"><i class="fas fa-add"></i>Add Inquiry</a>
                    </div>
                </div>

                <div style="overflow-x: auto;">
                    <table class="inquiry-table">
                        <thead>
                            <tr>
                                <th style="width: 130px; white-space: nowrap;">Inquiry ID</th>
                                <th style="min-width: 220px;">Student Details</th>
                                <th style="min-width: 170px;">Course Interest</th>
                                <th style="white-space: nowrap;">Source</th>
                                <th style="white-space: nowrap;">Status</th>
                                <th style="white-space: nowrap;">Priority</th>
                                <th style="min-width: 150px;">Assigned Counselor</th>
                                <th style="white-space: nowrap;">Inquiry Date</th>
                                <th class="actions-col" style="min-width: 250px; width: 250px; text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="inquiryTableBody">
                            <asp:Repeater ID="rptInquiries" runat="server" OnItemCommand="rptInquiries_ItemCommand">
                                <ItemTemplate>
                                    <tr>
                                        <td style="white-space: nowrap;"><a class="inquiry-id" href='Inquiry-Details.aspx?id=<%# Eval("id") %>'>#<%# Eval("inquiry_no") %></a></td>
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
                                        <td style="white-space: nowrap;"><%# Eval("inquiry_source") %></td>
                                        <td style="white-space: nowrap;"><span class='status-badge <%# GetStatusBadgeClass(Eval("status")) %>'><i class="fas fa-circle"></i><%# Eval("status") %></span></td>
                                        <td style="white-space: nowrap;"><span class='priority-indicator <%# GetPriorityClass(Eval("priority")) %>'></span><%# Eval("priority") %></td>
                                        <td><%# Eval("counselor_name") ?? "Unassigned" %></td>
                                        <td style="white-space: nowrap;"><%# FormatDate(Eval("created_at")) %></td>
                                        <td class="actions-cell">
                                            <div class="action-buttons-group">
                                                <a class="action-btn" title="View Details" href='Inquiry-Details.aspx?id=<%# Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                <a class="action-btn" title="Edit Inquiry" href='Edit_Inquiry.aspx?id=<%# Eval("id") %>'><i class="fas fa-edit"></i></a>
                                                <a class="action-btn" title="Assign Counselor" href='Assign_Counselor.aspx?type=inquiry&id=<%# Eval("id") %>&return=list'><i class="fas fa-user-check"></i></a>
                                                <a class="action-btn" title="Timeline" href='Inquiry-Timeline.aspx?id=<%# Eval("id") %>'><i class="fas fa-history"></i></a>
                                                <a class="action-btn" title="Convert to Application" href='Add_Application.aspx?inquiry_id=<%# Eval("id") %>'><i class="fas fa-file-export"></i></a>
                                                <asp:LinkButton ID="btnDeleteInquiry" runat="server" CssClass="action-btn delete-btn" title="Delete Inquiry"
                                                    CommandName="DeleteInquiry" CommandArgument='<%# Eval("id") %>'
                                                    OnClientClick="return confirm('Are you sure you want to delete this inquiry?');">
                                                    <i class="fas fa-trash text-danger"></i>
                                                </asp:LinkButton>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>

                    <asp:Panel ID="pnlNoInquiries" runat="server" Visible="false" CssClass="p-4 text-center">
                        <p class="text-muted">No inquiries found matching the specified filters.</p>
                    </asp:Panel>
                </div>

                <div class="pagination">
                    <div class="pagination-info">
                        <asp:Literal ID="litRecordCount" runat="server">Showing inquiries</asp:Literal>
                    </div>
                </div>
            </div>
        </div>


        <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog  modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Modal title</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        Are You sure you want to delete this inquiry? This action cannot be undone.
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Delete</button>
                    </div>
                </div>
            </div>
        </div>


    </main>
    </form>
</asp:Content>
