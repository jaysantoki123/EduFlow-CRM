<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="Students.aspx.cs" Inherits="EduFlow.Admin.Students" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Student list - EduFlow CRM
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
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="form1" runat="server">
    <asp:HiddenField ID="hfStudentId" runat="server" ClientIDMode="Static" />
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" id="topbarStudentSearch" placeholder="Search students, roll no, ID...">
                </div>
            </div>
            <div class="topbar-right">
                
                <a href="<%= ResolveUrl("~/Admin/Profile.aspx") %>" class="topbar-icon-btn" title="My Profile"><i class="fas fa-user-circle"></i></a>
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
                        <button type="button" class="view-toggle-btn active" id="tableViewBtn"><i class="fas fa-list"></i>Table View</button>
                        <button type="button" class="view-toggle-btn" id="gridViewBtn"><i class="fas fa-th-large"></i>Grid View</button>
                    </div>
                </div>
            </div>

            <!-- Stats Overview -->
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-user-graduate"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Total Students</div>
                            <asp:Label ID="lblTotalStudents" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-user"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Active Students</div>
                            <asp:Label ID="lblActiveStudents" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-user-clock"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Graduated / Inactive</div>
                            <asp:Label ID="lblOtherStudents" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
                
            </div>

            <!-- Search & Filters Bar -->
            <div class="filter-bar">
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Search Students</label>
                        <input type="text" class="filter-input" id="studentSearchInput" placeholder="Search by name, roll no, STU-ID or phone...">
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course</label>
                        <select class="filter-select" id="courseFilter">
                            <option value="all">All Courses</option>
                            <option value="btech">B.Tech CSE</option>
                            <option value="mba">MBA Finance</option>
                            <option value="bca">BCA</option>
                            <option value="bsc">B.Sc Physics</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Batch Year</label>
                        <select class="filter-select" id="batchFilter">
                            <option value="all">All Batches</option>
                            <option value="2024">2024 - 2028</option>
                            <option value="2023">2023 - 2027</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Status</label>
                        <select class="filter-select" id="statusFilter">
                            <option value="all">All Status</option>
                            <option value="active">Active</option>
                            <option value="inactive">Inactive</option>
                            <option value="alumni">Alumni</option>
                            <option value="graduated">Graduated</option>
                            <option value="withdrawn">Withdrawn</option>
                        </select>
                    </div>
                    <button type="button" class="btn btn-secondary" style="height: 40px" onclick="resetFilters(event)"><i class="fas fa-redo me-1"></i>Reset</button>
                </div>
            </div>

            <!-- 1. Table View (Primary) -->
            <div class="table-view active" id="tableView">
                <div class="student-table-card">
                    <div style="overflow-x: auto">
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
                                <asp:Repeater ID="rptStudents" runat="server">
                                    <ItemTemplate>
                                        <tr data-name='<%#: Eval("first_name") + " " + Eval("last_name") %>'
                                            data-id='<%#: Eval("student_no") %>'
                                            data-roll='<%#: Eval("application_no") %>'
                                            data-course='<%#: Eval("course_name") %>'
                                            data-batch='<%#: Eval("batch_name") %>'
                                            data-phone='<%#: Eval("phone") %>'
                                            data-email='<%#: Eval("email") %>'
                                            data-status='<%#: Eval("status") %>'>
                                            <td>
                                                <div class="table-student">
                                                    <div class="table-avatar"><%#: GetInitials(Eval("first_name") + " " + Eval("last_name")) %></div>
                                                    <div>
                                                        <div class="fw-semibold"><%#: Eval("first_name") %> <%#: Eval("last_name") %></div>
                                                        <div class="text-muted small"><%#: string.IsNullOrEmpty(Convert.ToString(Eval("batch_name"))) ? "—" : Eval("batch_name") %></div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><span class="text-primary fw-bold"><%#: Eval("student_no") %></span></td>
                                            <td><span class="badge bg-light text-dark border"><%#: string.IsNullOrEmpty(Convert.ToString(Eval("application_no"))) ? "—" : Eval("application_no") %></span></td>
                                            <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("course_name"))) ? "—" : Eval("course_name") %></td>
                                            <td>
                                                <div><%#: Eval("phone") %></div>
                                                <div class="text-muted small"><%#: Eval("email") %></div>
                                            </td>
                                            <td><%#: FormatDate(Eval("admission_date")) %></td>
                                            <td><span class='status-badge <%# Convert.ToString(Eval("status")).ToLowerInvariant() %>'><i class="fas fa-circle" style="font-size: 8px"></i><%#: Eval("status") %></span></td>
                                            <td style="white-space: nowrap;">
                                                <div class="d-flex align-items-center gap-1">
                                                    <a class="btn btn-sm btn-outline-secondary" title="View Student Details" href='<%# ResolveUrl("~/Admin/StudentDetails.aspx?id=") + Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                    <button type="button" class="btn btn-sm btn-outline-secondary" title="Update Status"
                                                            data-id='<%# Eval("id") %>' data-status='<%# Eval("status") %>'
                                                            onclick="openEditStudentModal(this.getAttribute('data-id'), this.getAttribute('data-status'))">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                    <button type="button" class="btn btn-sm btn-outline-danger" title="Delete Student"
                                                            data-id='<%# Eval("id") %>' data-name='<%#: Eval("first_name") + " " + Eval("last_name") %>'
                                                            onclick="openDeleteStudentModal(this.getAttribute('data-id'), this.getAttribute('data-name'))">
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
                    <div class="table-footer">
                        <div class="pagination-info">Total: <strong><asp:Label ID="lblShowingTotal" runat="server" Text="0" /></strong> students</div>
                        <div class="pagination-controls">
                            <button class="page-btn" disabled><i class="fas fa-chevron-left"></i></button>
                            <button class="page-btn active">1</button>
                            <button class="page-btn">2</button>
                            <button class="page-btn">3</button>
                            <button class="page-btn"><i class="fas fa-chevron-right"></i></button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 2. Grid View -->
            <div class="students-grid" id="gridView">
                <asp:Repeater ID="rptStudentsGrid" runat="server">
                    <ItemTemplate>
                        <div class="student-card"
                             data-name='<%#: Eval("first_name") + " " + Eval("last_name") %>'
                             data-id='<%#: Eval("student_no") %>'
                             data-roll='<%#: Eval("application_no") %>'
                             data-course='<%#: Eval("course_name") %>'
                             data-batch='<%#: Eval("batch_name") %>'
                             data-phone='<%#: Eval("phone") %>'
                             data-email='<%#: Eval("email") %>'
                             data-status='<%#: Eval("status") %>'>
                            <div class="student-card-banner">
                                <div class="student-card-avatar"><%#: GetInitials(Eval("first_name") + " " + Eval("last_name")) %></div>
                            </div>
                            <div class="student-card-body">
                                <p class="student-card-name"><%#: Eval("first_name") %> <%#: Eval("last_name") %></p>
                                <p class="student-card-id"><%#: Eval("student_no") %></p>
                                <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i><%#: string.IsNullOrEmpty(Convert.ToString(Eval("course_name"))) ? "General" : Eval("course_name") %> • <%#: string.IsNullOrEmpty(Convert.ToString(Eval("batch_name"))) ? "—" : Eval("batch_name") %></p>
                                <div class="d-flex justify-content-between text-muted small border-top pt-2">
                                    <span class="text-truncate" style="max-width: 160px;" title='<%#: Eval("email") %>'><i class="far fa-envelope me-1"></i><%#: Eval("email") %></span>
                                    <span class='status-badge <%# Convert.ToString(Eval("status")).ToLowerInvariant() %>'><%#: Eval("status") %></span>
                                </div>
                            </div>
                            <div class="student-card-footer">
                                <a class="btn btn-sm btn-outline-primary" title="View Student Details" href='<%# ResolveUrl("~/Admin/StudentDetails.aspx?id=") + Eval("id") %>'><i class="fas fa-eye me-1"></i>Details</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

        </div>
    </main>


    <div class="modal fade" id="admissionHistoryModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content" style="border-radius: var(--radius-xl)">
                <div class="modal-header border-bottom">
                    <div>
                        <h5 class="modal-title fw-bold" id="modalStudentTitle"><i class="fas fa-history text-primary me-2"></i>Admission History & Lifecycle</h5>
                        <p class="text-muted small mb-0" id="modalStudentSub">Student ID: STU-2024-0347</p>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <!-- Vertical Admission Timeline -->
                    <div class="timeline" style="position: relative; padding-left: 30px; border-left: 2px solid var(--primary-light)">
                        <div class="timeline-item mb-4" style="position: relative">
                            <div style="position: absolute; left: -41px; top: 0; width: 24px; height: 24px; border-radius: 50%; background: var(--success); color: white; display: flex; align-items: center; justify-content: center; font-size: 11px"><i class="fas fa-check"></i></div>
                            <div class="fw-bold text-dark">Step 6: Enrolled & Student ID Generated</div>
                            <div class="text-muted small">Dec 14, 2024 • Tuition fee deposit verified (₹4.1L paid) • STU-2024-0347 generated</div>
                        </div>
                        <div class="timeline-item mb-4" style="position: relative">
                            <div style="position: absolute; left: -41px; top: 0; width: 24px; height: 24px; border-radius: 50%; background: var(--primary); color: white; display: flex; align-items: center; justify-content: center; font-size: 11px"><i class="fas fa-check"></i></div>
                            <div class="fw-bold text-dark">Step 5: Admission Offer Letter Approved</div>
                            <div class="text-muted small">Dec 10, 2024 • Approved by Admission Manager</div>
                        </div>
                        <div class="timeline-item mb-4" style="position: relative">
                            <div style="position: absolute; left: -41px; top: 0; width: 24px; height: 24px; border-radius: 50%; background: var(--info); color: white; display: flex; align-items: center; justify-content: center; font-size: 11px"><i class="fas fa-check"></i></div>
                            <div class="fw-bold text-dark">Step 4: Documents Verified</div>
                            <div class="text-muted small">Dec 8, 2024 • Marksheets & ID verified by Counselor Sarah Patel</div>
                        </div>
                        <div class="timeline-item mb-4" style="position: relative">
                            <div style="position: absolute; left: -41px; top: 0; width: 24px; height: 24px; border-radius: 50%; background: var(--warning); color: white; display: flex; align-items: center; justify-content: center; font-size: 11px"><i class="fas fa-check"></i></div>
                            <div class="fw-bold text-dark">Step 3: Counseling Completed</div>
                            <div class="text-muted small">Dec 5, 2024 • Completed 1-on-1 counseling session</div>
                        </div>
                        <div class="timeline-item" style="position: relative">
                            <div style="position: absolute; left: -41px; top: 0; width: 24px; height: 24px; border-radius: 50%; background: var(--secondary); color: white; display: flex; align-items: center; justify-content: center; font-size: 11px"><i class="fas fa-check"></i></div>
                            <div class="fw-bold text-dark">Step 1: Inquiry Submitted</div>
                            <div class="text-muted small">Dec 1, 2024 • Web Portal Inquiry #INQ-2024-0891</div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-top">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" onclick="window.location.href='<%= ResolveUrl("~/Admin/StudentDetails.aspx") %>'"><i class="fas fa-external-link-alt me-1"></i>View Full Details</button>
                </div>
            </div>
        </div>
    </div>


    <script>
        // Sidebar Toggle
        document.getElementById('sidebarToggle')?.addEventListener('click', function () {
            document.getElementById('sidebar').classList.toggle('collapsed');
            document.getElementById('mainContent').classList.toggle('sidebar-collapsed');
        });

        // View Toggles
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

        </div>
    </main>

    <!-- Add Student Modal -->
    <div class="modal fade" id="addStudentModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-user-graduate me-2"></i>Add New Student</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">First Name *</label>
                            <asp:TextBox ID="txtStuFirstName" runat="server" CssClass="form-control" placeholder="First name" />
                            <asp:RequiredFieldValidator ID="rfvStuFirst" runat="server" ControlToValidate="txtStuFirstName" ErrorMessage="First name is required." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Last Name *</label>
                            <asp:TextBox ID="txtStuLastName" runat="server" CssClass="form-control" placeholder="Last name" />
                            <asp:RequiredFieldValidator ID="rfvStuLast" runat="server" ControlToValidate="txtStuLastName" ErrorMessage="Last name is required." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                    </div>
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Email *</label>
                            <asp:TextBox ID="txtStuEmail" runat="server" CssClass="form-control" placeholder="student@example.com" />
                            <asp:RequiredFieldValidator ID="rfvStuEmail" runat="server" ControlToValidate="txtStuEmail" ErrorMessage="Email is required." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                            <asp:RegularExpressionValidator ID="revStuEmail" runat="server" ControlToValidate="txtStuEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email address." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Phone *</label>
                            <asp:TextBox ID="txtStuPhone" runat="server" CssClass="form-control" placeholder="+91 98765 00000" />
                            <asp:RequiredFieldValidator ID="rfvStuPhone" runat="server" ControlToValidate="txtStuPhone" ErrorMessage="Phone number is required." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                    </div>
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Course *</label>
                            <asp:DropDownList ID="ddlStuCourse" runat="server" CssClass="form-select" />
                            <asp:RequiredFieldValidator ID="rfvStuCourse" runat="server" ControlToValidate="ddlStuCourse" InitialValue="0" ErrorMessage="Please select a course." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Batch Name *</label>
                            <asp:TextBox ID="txtStuBatch" runat="server" CssClass="form-control" placeholder="e.g. 2026-CSE-A" />
                            <asp:RequiredFieldValidator ID="rfvStuBatch" runat="server" ControlToValidate="txtStuBatch" ErrorMessage="Batch name is required." ValidationGroup="AddStudent" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveStudent" runat="server" CssClass="btn btn-primary" Text="Enroll Student" ValidationGroup="AddStudent" CausesValidation="true" OnClick="btnSaveStudent_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Edit Student Status Modal -->
    <div class="modal fade" id="editStudentModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-edit me-2"></i>Update Student Status</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <label class="form-label small fw-semibold">Status</label>
                    <asp:DropDownList ID="ddlEditStuStatus" runat="server" CssClass="form-select" ClientIDMode="Static">
                        <asp:ListItem Text="Active" Value="Active" />
                        <asp:ListItem Text="Inactive" Value="Inactive" />
                        <asp:ListItem Text="Graduated" Value="Graduated" />
                        <asp:ListItem Text="Withdrawn" Value="Withdrawn" />
                    </asp:DropDownList>
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnUpdateStudent" runat="server" CssClass="btn btn-primary" Text="Update" OnClick="btnUpdateStudent_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Delete Student Modal -->
    <div class="modal fade" id="deleteStudentModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-danger text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-trash me-2"></i>Delete Student</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    Are you sure you want to delete <strong id="deleteStuName"></strong>?
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:LinkButton ID="btnDeleteStudent" runat="server" CssClass="btn btn-danger" OnClick="btnDeleteStudent_Click">Delete</asp:LinkButton>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openEditStudentModal(id, status) {
            document.getElementById('hfStudentId').value = id;
            document.getElementById('ddlEditStuStatus').value = status;
            new bootstrap.Modal(document.getElementById('editStudentModal')).show();
        }
        function openDeleteStudentModal(id, name) {
            document.getElementById('hfStudentId').value = id;
            document.getElementById('deleteStuName').textContent = name;
            new bootstrap.Modal(document.getElementById('deleteStudentModal')).show();
        }

        function applyStudentFilters() {
            var searchVal = (document.getElementById('studentSearchInput')?.value || '').toLowerCase().trim();
            var courseVal = (document.getElementById('courseFilter')?.value || 'all').toLowerCase().trim();
            var batchVal = (document.getElementById('batchFilter')?.value || 'all').toLowerCase().trim();
            var statusVal = (document.getElementById('statusFilter')?.value || 'all').toLowerCase().trim();

            var visibleCount = 0;

            // Filter Table View
            var rows = document.querySelectorAll('#studentTable tbody tr');
            rows.forEach(function (row) {
                if (row.id === 'noResultsRow') return;

                var name = (row.getAttribute('data-name') || '').toLowerCase();
                var id = (row.getAttribute('data-id') || '').toLowerCase();
                var roll = (row.getAttribute('data-roll') || '').toLowerCase();
                var course = (row.getAttribute('data-course') || '').toLowerCase();
                var batch = (row.getAttribute('data-batch') || '').toLowerCase();
                var phone = (row.getAttribute('data-phone') || '').toLowerCase();
                var email = (row.getAttribute('data-email') || '').toLowerCase();
                var status = (row.getAttribute('data-status') || '').toLowerCase();
                var text = (row.innerText || '').toLowerCase();

                var matchSearch = !searchVal ||
                    name.indexOf(searchVal) !== -1 ||
                    id.indexOf(searchVal) !== -1 ||
                    roll.indexOf(searchVal) !== -1 ||
                    course.indexOf(searchVal) !== -1 ||
                    batch.indexOf(searchVal) !== -1 ||
                    phone.indexOf(searchVal) !== -1 ||
                    email.indexOf(searchVal) !== -1 ||
                    text.indexOf(searchVal) !== -1;

                var matchCourse = (courseVal === 'all') || (course.indexOf(courseVal) !== -1);
                var matchBatch = (batchVal === 'all') || (batch.indexOf(batchVal) !== -1);
                var matchStatus = (statusVal === 'all') || (status === statusVal);

                var isVisible = matchSearch && matchCourse && matchBatch && matchStatus;
                row.style.display = isVisible ? '' : 'none';

                if (isVisible) visibleCount++;
            });

            // No-results message for Table
            var tbody = document.querySelector('#studentTable tbody');
            var noRow = document.getElementById('noResultsRow');
            if (visibleCount === 0 && rows.length > 0) {
                if (!noRow && tbody) {
                    noRow = document.createElement('tr');
                    noRow.id = 'noResultsRow';
                    noRow.innerHTML = '<td colspan="8" class="text-center py-4 text-muted"><i class="fas fa-search me-2"></i>No students found matching your criteria.</td>';
                    tbody.appendChild(noRow);
                } else if (noRow) {
                    noRow.style.display = '';
                }
            } else if (noRow) {
                noRow.style.display = 'none';
            }

            // Filter Grid View
            var cards = document.querySelectorAll('#gridView .student-card');
            var gridVisibleCount = 0;
            cards.forEach(function (card) {
                if (card.id === 'noResultsGrid') return;

                var name = (card.getAttribute('data-name') || '').toLowerCase();
                var id = (card.getAttribute('data-id') || '').toLowerCase();
                var roll = (card.getAttribute('data-roll') || '').toLowerCase();
                var course = (card.getAttribute('data-course') || '').toLowerCase();
                var batch = (card.getAttribute('data-batch') || '').toLowerCase();
                var phone = (card.getAttribute('data-phone') || '').toLowerCase();
                var email = (card.getAttribute('data-email') || '').toLowerCase();
                var status = (card.getAttribute('data-status') || '').toLowerCase();
                var text = (card.innerText || '').toLowerCase();

                var matchSearch = !searchVal ||
                    name.indexOf(searchVal) !== -1 ||
                    id.indexOf(searchVal) !== -1 ||
                    roll.indexOf(searchVal) !== -1 ||
                    course.indexOf(searchVal) !== -1 ||
                    batch.indexOf(searchVal) !== -1 ||
                    phone.indexOf(searchVal) !== -1 ||
                    email.indexOf(searchVal) !== -1 ||
                    text.indexOf(searchVal) !== -1;

                var matchCourse = (courseVal === 'all') || (course.indexOf(courseVal) !== -1);
                var matchBatch = (batchVal === 'all') || (batch.indexOf(batchVal) !== -1);
                var matchStatus = (statusVal === 'all') || (status === statusVal);

                var isVisible = matchSearch && matchCourse && matchBatch && matchStatus;
                card.style.display = isVisible ? '' : 'none';
                if (isVisible) gridVisibleCount++;
            });

            var grid = document.getElementById('gridView');
            var noGrid = document.getElementById('noResultsGrid');
            if (gridVisibleCount === 0 && cards.length > 0) {
                if (!noGrid && grid) {
                    noGrid = document.createElement('div');
                    noGrid.id = 'noResultsGrid';
                    noGrid.className = 'w-100 text-center py-5 text-muted col-12';
                    noGrid.innerHTML = '<i class="fas fa-search me-2"></i>No students found matching your criteria.';
                    grid.appendChild(noGrid);
                } else if (noGrid) {
                    noGrid.style.display = '';
                }
            } else if (noGrid) {
                noGrid.style.display = 'none';
            }

            // Update Total Label
            var lbl = document.getElementById('<%= lblShowingTotal.ClientID %>');
            if (lbl) {
                lbl.textContent = visibleCount;
            }
        }

        function initFilterDropdowns() {
            var courseSet = new Set();
            var batchSet = new Set();

            document.querySelectorAll('#studentTable tbody tr').forEach(function (row) {
                var c = row.getAttribute('data-course');
                if (c && c.trim() && c.trim() !== '—') courseSet.add(c.trim());

                var b = row.getAttribute('data-batch');
                if (b && b.trim() && b.trim() !== '—') batchSet.add(b.trim());
            });

            var courseSelect = document.getElementById('courseFilter');
            if (courseSelect) {
                var currentVal = courseSelect.value;
                courseSelect.innerHTML = '<option value="all">All Courses</option>';
                Array.from(courseSet).sort().forEach(function (c) {
                    var opt = document.createElement('option');
                    opt.value = c.toLowerCase();
                    opt.textContent = c;
                    courseSelect.appendChild(opt);
                });
                if (currentVal && currentVal !== 'all') courseSelect.value = currentVal;
            }

            var batchSelect = document.getElementById('batchFilter');
            if (batchSelect) {
                var currentBatch = batchSelect.value;
                batchSelect.innerHTML = '<option value="all">All Batches</option>';
                Array.from(batchSet).sort().forEach(function (b) {
                    var opt = document.createElement('option');
                    opt.value = b.toLowerCase();
                    opt.textContent = b;
                    batchSelect.appendChild(opt);
                });
                if (currentBatch && currentBatch !== 'all') batchSelect.value = currentBatch;
            }
        }

        function resetFilters(e) {
            if (e) {
                e.preventDefault();
                e.stopPropagation();
            }
            var searchInput = document.getElementById('studentSearchInput');
            if (searchInput) searchInput.value = '';

            var topSearch = document.getElementById('topbarStudentSearch');
            if (topSearch) topSearch.value = '';

            var courseSelect = document.getElementById('courseFilter');
            if (courseSelect) courseSelect.value = 'all';

            var batchSelect = document.getElementById('batchFilter');
            if (batchSelect) batchSelect.value = 'all';

            var statusSelect = document.getElementById('statusFilter');
            if (statusSelect) statusSelect.value = 'all';

            document.querySelectorAll('.stats-card').forEach(function (c) { c.style.outline = 'none'; });

            applyStudentFilters();
            return false;
        }

        window.addEventListener('DOMContentLoaded', function () {
            initFilterDropdowns();

            var searchInput = document.getElementById('studentSearchInput');
            if (searchInput) {
                searchInput.addEventListener('input', function () {
                    var topS = document.getElementById('topbarStudentSearch');
                    if (topS) topS.value = searchInput.value;
                    applyStudentFilters();
                });
                searchInput.addEventListener('keyup', applyStudentFilters);
                searchInput.addEventListener('keypress', function (e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        applyStudentFilters();
                    }
                });
            }

            var topSearch = document.getElementById('topbarStudentSearch');
            if (topSearch) {
                topSearch.addEventListener('input', function () {
                    var s = document.getElementById('studentSearchInput');
                    if (s) s.value = topSearch.value;
                    applyStudentFilters();
                });
                topSearch.addEventListener('keyup', function () {
                    var s = document.getElementById('studentSearchInput');
                    if (s) s.value = topSearch.value;
                    applyStudentFilters();
                });
                topSearch.addEventListener('keypress', function (e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        applyStudentFilters();
                    }
                });
            }

            var courseFilter = document.getElementById('courseFilter');
            if (courseFilter) courseFilter.addEventListener('change', applyStudentFilters);

            var batchFilter = document.getElementById('batchFilter');
            if (batchFilter) batchFilter.addEventListener('change', applyStudentFilters);

            var statusFilter = document.getElementById('statusFilter');
            if (statusFilter) statusFilter.addEventListener('change', applyStudentFilters);

            document.querySelectorAll('.stats-card').forEach(function (card, idx) {
                card.style.cursor = 'pointer';
                card.addEventListener('click', function () {
                    document.querySelectorAll('.stats-card').forEach(function (c) { c.style.outline = 'none'; });
                    card.style.outline = '2px solid var(--primary)';
                    var statusSelect = document.getElementById('statusFilter');
                    if (statusSelect) {
                        if (idx === 0) statusSelect.value = 'all';
                        else if (idx === 1) statusSelect.value = 'active';
                        else if (idx === 2) statusSelect.value = 'inactive';
                    }
                    applyStudentFilters();
                });
            });
        });
    </script>
    </form>
</asp:Content>
