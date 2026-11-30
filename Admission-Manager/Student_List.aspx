<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Student_List.aspx.cs" Inherits="EduFlow.Admission_Manager.Student_list" %>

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

        /* Filter & Search Bar */
        .filter-bar {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .filter-row {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr auto;
            gap: var(--spacing-md);
            align-items: flex-end;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .filter-label {
            font-size: 11px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
        }

        .filter-select, .filter-input {
            height: 40px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 0 12px;
            font-size: 13px;
            background: white;
        }

            .filter-select:focus, .filter-input:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        /* Grid View */
        .students-grid {
            display: none;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: var(--spacing-lg);
        }

            .students-grid.active {
                display: grid;
            }

        .student-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            transition: all 0.3s ease;
        }

            .student-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
            }

        .student-card-banner {
            height: 70px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            position: relative;
        }

        .student-card-avatar {
            width: 64px;
            height: 64px;
            border-radius: var(--radius-full);
            background: white;
            border: 3px solid white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: 700;
            color: var(--primary);
            position: absolute;
            bottom: -32px;
            left: var(--spacing-lg);
            box-shadow: var(--shadow-md);
        }

        .student-card-body {
            padding: 40px var(--spacing-lg) var(--spacing-lg);
        }

        .student-card-name {
            font-size: 16px;
            font-weight: 700;
            color: var(--on-surface);
            margin: 0 0 2px;
        }

        .student-card-id {
            font-size: 12px;
            color: var(--primary);
            font-weight: 600;
            margin: 0 0 8px;
        }

        .student-card-footer {
            padding: 12px var(--spacing-lg);
            background: var(--surface-container-low);
            border-top: 1px solid var(--border-subtle);
            display: flex;
            gap: 8px;
        }

        /* Table View */
        .table-view {
            display: none;
        }

            .table-view.active {
                display: block;
            }

        .student-table-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .student-table {
            width: 100%;
            border-collapse: collapse;
        }

            .student-table thead {
                background: var(--surface-container-low);
            }

            .student-table th {
                padding: 14px 16px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .student-table td {
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                vertical-align: middle;
            }

        .table-student {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .table-avatar {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 13px;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 600;
        }

            .status-badge.active {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .status-badge.alumni {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

            .status-badge.suspended {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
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
        }

            .action-btn-sm:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        .table-footer {
            padding: var(--spacing-md) var(--spacing-lg);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border-subtle);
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
<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">
    <form id="formStudentList" runat="server">
            <main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-left">
                    <button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>
                    <div class="topbar-search"><i class="fas fa-search"></i><input type="text" id="globalStudentSearch" placeholder="Search student name, ID, roll number..."></div>
                </div>
                <div class="topbar-right">
                    <button class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button>
                    <button class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button>
                </div>
            </header>

            <div class="content-area">
                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <h1 class="headline-lg mb-1">Student Management</h1>
                        <p class="text-muted mb-0">Manage enrolled student profiles, academic records, and admission lifecycles</p>
                    </div>
                    <div class="d-flex gap-2 align-items-center flex-wrap">
                        <div class="view-toggle">
                            <button type="button" class="view-toggle-btn active" id="tableViewBtn"><i class="fas fa-list"></i> Table View</button>
                            <button type="button" class="view-toggle-btn" id="gridViewBtn"><i class="fas fa-th-large"></i> Grid View</button>
                        </div>
                        
                    </div>
                </div>

                <!-- Stats Overview -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon primary"><i class="fas fa-user-graduate"></i></div>
                            <div class="stats-content"><div class="stats-label">Total Enrolled</div><div class="stats-value"><asp:Literal ID="litTotalEnrolled" runat="server" Text="0" /></div></div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon success"><i class="fas fa-user-check"></i></div>
                            <div class="stats-content"><div class="stats-label">Active Students</div><div class="stats-value"><asp:Literal ID="litActiveStudents" runat="server" Text="0" /></div></div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon warning"><i class="fas fa-user-clock"></i></div>
                            <div class="stats-content"><div class="stats-label">New Batch 2026</div><div class="stats-value"><asp:Literal ID="litNewBatch" runat="server" Text="0" /></div></div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon info"><i class="fas fa-award"></i></div>
                            <div class="stats-content"><div class="stats-label">Alumni</div><div class="stats-value"><asp:Literal ID="litAlumni" runat="server" Text="0" /></div></div>
                        </div>
                    </div>
                </div>

                <!-- Search & Filters Bar -->
                <div class="filter-bar">
                    <div class="filter-row">
                        <div class="filter-group">
                            <label class="filter-label">Search Students</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-input" placeholder="Search by name, roll no, student-ID..." AutoPostBack="true" OnTextChanged="FilterChanged" />
                        </div>
                        <div class="filter-group">
                            <label class="filter-label">Course</label>
                            <asp:DropDownList ID="ddlCourseFilter" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                                <asp:ListItem Value="">All Courses</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="filter-group">
                            <label class="filter-label">Status</label>
                            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                                <asp:ListItem Value="">All Status</asp:ListItem>
                                <asp:ListItem Value="Active">Active</asp:ListItem>
                                <asp:ListItem Value="Alumni">Alumni</asp:ListItem>
                                <asp:ListItem Value="Suspended">Suspended</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="filter-group">
                            <asp:Button ID="btnReset" runat="server" CssClass="btn btn-secondary" style="height:40px" Text="Reset" OnClick="btnReset_Click" />
                        </div>
                    </div>
                </div>

                <!-- 1. Table View (Primary) -->
                <div class="table-view active" id="tableView">
                    <div class="student-table-card">
                        <div style="overflow-x:auto">
                            <table class="student-table" id="studentTable">
                                <thead>
                                    <tr>
                                        <th>Student Name</th>
                                        <th>Student ID</th>
                                        <th>Roll Number</th>
                                        <th>Enrolled Course</th>
                                        <th>Contact / Email</th>
                                        <th>Admission Date</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptStudentsTable" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <div class="table-student">
                                                        <div class="table-avatar"><%# GetInitials(Convert.ToString(Eval("full_name"))) %></div>
                                                        <div>
                                                            <div class="fw-semibold"><%# Eval("full_name") %></div>
                                                            <div class="text-muted small">Batch: <%# Eval("batch_name") %></div>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td><span class="text-primary fw-bold"><%# Eval("student_no") %></span></td>
                                                <td><span class="badge bg-light text-dark border"><%# Eval("id") %></span></td>
                                                <td><%# Eval("course_name") %></td>
                                                <td><div><%# Eval("phone") %></div><div class="text-muted small"><%# Eval("email") %></div></td>
                                                <td><%# FormatDate(Eval("admission_date")) %></td>
                                                <td><span class="status-badge active"><i class="fas fa-circle" style="font-size:8px"></i> <%# Eval("status") %></span></td>
                                                <td>
                                                    <div class="d-flex gap-1">
                                                        <a class="btn btn-sm btn-outline-primary" title="View Student Details" href='<%# ResolveUrl("~/Admission-Manager/Student-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye me-1"></i> Details</a>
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

                <!-- 2. Grid View -->
                <div class="students-grid" id="gridView">
                    <asp:Repeater ID="rptStudentsGrid" runat="server">
                        <ItemTemplate>
                            <div class="student-card">
                                <div class="student-card-banner">
                                    <div class="student-card-avatar"><%# GetInitials(Convert.ToString(Eval("full_name"))) %></div>
                                </div>
                                <div class="student-card-body">
                                    <p class="student-card-name"><%# Eval("full_name") %></p>
                                    <p class="student-card-id"><%# Eval("student_no") %></p>
                                    <p class="text-muted small mb-3"><i class="fas fa-book me-1"></i><%# Eval("course_name") %> &bull; Batch: <%# Eval("batch_name") %></p>
                                    <div class="d-flex justify-content-between text-muted small border-top pt-2">
                                        <span><i class="far fa-envelope me-1"></i><%# Eval("email") %></span>
                                        <span class="badge bg-success-subtle text-success"><%# Eval("status") %></span>
                                    </div>
                                </div>
                                <div class="student-card-footer">
                                    <a class="btn btn-sm btn-primary w-50" href='<%# ResolveUrl("~/Admission-Manager/Student-Details.aspx?id=" + Eval("id")) %>'><i class="fas fa-eye me-1"></i> Details</a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

            </div>
        </main>
        <script>
            const tableViewBtn = document.getElementById('tableViewBtn');
            const gridViewBtn = document.getElementById('gridViewBtn');
            const tableView = document.getElementById('tableView');
            const gridView = document.getElementById('gridView');

            tableViewBtn.addEventListener('click', function () {
                tableViewBtn.classList.add('active');
                gridViewBtn.classList.remove('active');
                tableView.classList.add('active');
                gridView.classList.remove('active');
            });

            gridViewBtn.addEventListener('click', function () {
                gridViewBtn.classList.add('active');
                tableViewBtn.classList.remove('active');
                gridView.classList.add('active');
                tableView.classList.remove('active');
            });
        </script>
    </form>
</asp:Content>
