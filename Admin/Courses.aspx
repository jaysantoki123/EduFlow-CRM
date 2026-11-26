<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="EduFlow.Admin.Courses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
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
            transition: all .2s;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .view-toggle-btn.active {
                background: var(--primary);
                color: white;
                box-shadow: 0 2px 8px rgba(79,70,229,.3);
            }

        .filter-bar {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .filter-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: var(--spacing-md);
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
            letter-spacing: .05em;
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
                box-shadow: 0 0 0 3px rgba(79,70,229,.1);
            }

        /* Course Grid */
        .course-grid {
            display: none;
            grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
            gap: var(--spacing-lg);
        }

        .course-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            transition: all .3s;
        }

            .course-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
            }

        .course-card-banner {
            height: 100px;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
        }

            .course-card-banner.engineering {
                background: linear-gradient(135deg,#4f46e5,#0051d5);
            }

            .course-card-banner.management {
                background: linear-gradient(135deg,#0051d5,#006d62);
            }

            .course-card-banner.computer {
                background: linear-gradient(135deg,#6366f1,#8b5cf6);
            }

        .course-banner-icon {
            font-size: 42px;
            color: rgba(255,255,255,.18);
            position: absolute;
            right: 20px;
            bottom: 10px;
        }

        .course-banner-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: rgba(255,255,255,.25);
            backdrop-filter: blur(10px);
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 600;
            color: white;
        }

        .course-card-body {
            padding: var(--spacing-lg);
        }

        .course-card-name {
            font-size: 17px;
            font-weight: 700;
            color: var(--on-surface);
            margin: 0 0 2px;
        }

        .course-card-code {
            font-size: 12px;
            color: var(--primary);
            font-weight: 600;
            margin: 0 0 8px;
        }

        .course-status {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 600;
        }

            .course-status.active {
                background: rgba(34,197,94,.1);
                color: var(--success);
            }

            .course-status.inactive {
                background: rgba(239,68,68,.1);
                color: var(--danger);
            }

        .table-view {
            display: none;
        }

            .table-view.active {
                display: block;
            }

        .grid-view.active {
            display: grid;
        }

        .course-table-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .course-table {
            width: 100%;
            border-collapse: collapse;
        }

            .course-table thead {
                background: var(--surface-container-low);
            }

            .course-table th {
                padding: 14px 16px;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .course-table td {
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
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
        }

            .action-btn-sm:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            .action-btn-sm.delete:hover {
                background: var(--danger);
                color: white;
                border-color: var(--danger);
            }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="form1" runat="server">
    <asp:HiddenField ID="hfDeleteCourseId" runat="server" ClientIDMode="Static" />
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" id="courseSearchInput" placeholder="Search course name or code...">
                </div>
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
                    <h1 class="headline-lg mb-1">Course Management</h1>
                    <p class="text-muted mb-0">Manage academic programs, course codes, tuition fees, and status activation</p>
                </div>
                <div class="d-flex gap-2 align-items-center flex-wrap">
                    <div class="view-toggle">
                        <button type="button" class="view-toggle-btn active" id="gridViewBtn"><i class="fas fa-th-large"></i>Grid View</button>
                        <button type="button" class="view-toggle-btn" id="tableViewBtn"><i class="fas fa-list"></i>Table View</button>
                    </div>
                    <a class="btn btn-primary" href="<%= ResolveUrl("~/Admin/AddCourse.aspx") %>">
                        <i class="fas fa-plus me-1"></i>Add Course
                    </a>
                </div>
            </div>

            <a href="Courses.aspx">Courses.aspx</a>
            <!-- Stats Overview -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-book-open"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Total Courses</div>
                            <asp:Label ID="lblTotalCourses" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-check-circle"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Active Programs</div>
                            <asp:Label ID="lblActiveCourses" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-pause-circle"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Inactive Programs</div>
                            <asp:Label ID="lblInactiveCourses" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon info"><i class="fas fa-user-graduate"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Enrolled Students</div>
                            <asp:Label ID="lblEnrolledStudents" runat="server" CssClass="stats-value" Text="0" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- 1. Grid View (Cards with Actions) -->
            <div class="course-grid grid-view active" id="gridView">
                <asp:Repeater ID="rptCoursesGrid" runat="server">
                    <ItemTemplate>
                        <div class="course-card">
                            <div class="course-card-banner engineering">
                                <i class="fas fa-book-open course-banner-icon"></i>
                                <span class="course-banner-badge"><%#: Eval("course_code") %></span>
                            </div>
                            <div class="course-card-body">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h3 class="course-card-name"><%#: Eval("course_name") %></h3>
                                        <p class="course-card-code"><%#: Eval("course_code") %></p>
                                    </div>
                                    <span class='course-status <%# Convert.ToString(Eval("status")).ToLowerInvariant() %>'>
                                        <i class="fas fa-circle" style="font-size: 6px"></i><%#: Eval("status") %>
                                    </span>
                                </div>
                                <div class="row g-2 text-muted small my-2">
                                    <div class="col-6"><i class="far fa-clock text-primary me-1"></i><%#: string.IsNullOrEmpty(Convert.ToString(Eval("duration"))) ? "—" : Eval("duration") %></div>
                                    <div class="col-6"><i class="fas fa-clipboard-list text-primary me-1"></i><%# Eval("inquiry_count") %> Inquiries</div>
                                    <div class="col-6"><i class="fas fa-users text-primary me-1"></i><%# Eval("student_count") %> Enrolled</div>
                                </div>
                            </div>
                            <div class="p-3 bg-light border-top d-flex justify-content-between align-items-center">
                                <a class="btn btn-sm btn-outline-secondary" href='<%# ResolveUrl("~/Admin/CourseDetails.aspx?id=") + Eval("id") %>'><i class="fas fa-eye me-1"></i>Details</a>
                                <div class="d-flex gap-1">
                                    <a class="btn btn-sm btn-outline-primary" title="Edit Course" href='<%# ResolveUrl("~/Admin/EditCourse.aspx?id=") + Eval("id") %>'><i class="fas fa-edit me-1"></i>Edit</a>
                                    <button type="button" class="btn btn-sm btn-outline-danger" title="Delete Course"
                                            data-id='<%# Eval("id") %>' data-name='<%#: Eval("course_name") %>'
                                            onclick="openDeleteCourseModal(this.getAttribute('data-id'), this.getAttribute('data-name'))">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- 2. Table View -->
            <div class="table-view" id="tableView">
                <div class="course-table-card">
                    <div style="overflow-x: auto">
                        <table class="course-table" id="courseTable">
                            <thead>
                                <tr>
                                    <th>Course Name</th>
                                    <th>Code</th>
                                    <th>Duration</th>
                                    <th>Inquiries</th>
                                    <th>Students</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptCoursesTable" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td><strong class="text-dark"><%#: Eval("course_name") %></strong></td>
                                            <td><span class="text-primary fw-bold"><%#: Eval("course_code") %></span></td>
                                            <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("duration"))) ? "—" : Eval("duration") %></td>
                                            <td><%# Eval("inquiry_count") %></td>
                                            <td><%# Eval("student_count") %></td>
                                            <td><span class='course-status <%# Convert.ToString(Eval("status")).ToLowerInvariant() %>'><i class="fas fa-circle" style="font-size: 6px"></i><%#: Eval("status") %></span></td>
                                            <td>
                                                <div class="d-flex gap-1">
                                                    <a class="btn btn-sm btn-outline-secondary" title="View Course" href='<%# ResolveUrl("~/Admin/CourseDetails.aspx?id=") + Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                    <a class="btn btn-sm btn-outline-primary" title="Edit Course" href='<%# ResolveUrl("~/Admin/EditCourse.aspx?id=") + Eval("id") %>'><i class="fas fa-edit me-1"></i>Edit</a>
                                                    <button type="button" class="btn btn-sm btn-outline-danger" title="Delete Course"
                                                            data-id='<%# Eval("id") %>' data-name='<%#: Eval("course_name") %>'
                                                            onclick="openDeleteCourseModal(this.getAttribute('data-id'), this.getAttribute('data-name'))">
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

    <!-- Delete Course Modal -->
    <div class="modal fade" id="deleteCourseModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-danger text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-trash me-2"></i>Delete Course</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    Are you sure you want to delete <strong id="deleteCourseName"></strong>?
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:LinkButton ID="btnConfirmDeleteCourse" runat="server" CssClass="btn btn-danger" OnClick="btnConfirmDeleteCourse_Click">
                        <i class="fas fa-trash me-1"></i>Delete Course
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openDeleteCourseModal(id, name) {
            document.getElementById('hfDeleteCourseId').value = id;
            document.getElementById('deleteCourseName').textContent = name;
            new bootstrap.Modal(document.getElementById('deleteCourseModal')).show();
        }
        // Sidebar
        document.getElementById('sidebarToggle').addEventListener('click', function () {
            document.getElementById('sidebar').classList.toggle('collapsed');
            document.getElementById('mainContent').classList.toggle('sidebar-collapsed');
        });

        // View Toggles
        const gridViewBtn = document.getElementById('gridViewBtn');
        const tableViewBtn = document.getElementById('tableViewBtn');
        const gridView = document.getElementById('gridView');
        const tableView = document.getElementById('tableView');

        gridViewBtn.addEventListener('click', function () {
            gridViewBtn.classList.add('active');
            tableViewBtn.classList.remove('active');
            gridView.classList.add('active');
            tableView.classList.remove('active');
        });

        tableViewBtn.addEventListener('click', function () {
            tableViewBtn.classList.add('active');
            gridViewBtn.classList.remove('active');
            tableView.classList.add('active');
            gridView.classList.remove('active');
        });

        // Add / Edit Modal Functions
        let isEditMode = false;
        function openAddCourseModal() {
            isEditMode = false;
            document.getElementById('courseModalTitle').innerHTML = `<i class="fas fa-book-open text-primary me-2"></i>Add New Course`;
            document.getElementById('courseForm').reset();
            document.getElementById('courseSubmitBtn').innerHTML = `<i class="fas fa-plus me-1"></i> Create Course`;
            const modal = new bootstrap.Modal(document.getElementById('courseModal'));
            modal.show();
        }

        function openEditCourseModal(id, code, name, dept, level, duration, fee, seats) {
            isEditMode = true;
            document.getElementById('courseModalTitle').innerHTML = `<i class="fas fa-edit text-primary me-2"></i>Edit Course - ${name}`;
            document.getElementById('modalCourseCode').value = code;
            document.getElementById('modalCourseName').value = name;
            document.getElementById('modalCourseDept').value = dept;
            document.getElementById('modalCourseLevel').value = level;
            document.getElementById('modalCourseDuration').value = duration;
            document.getElementById('modalCourseFee').value = fee;
            document.getElementById('modalCourseSeats').value = seats;
            document.getElementById('courseSubmitBtn').innerHTML = `<i class="fas fa-save me-1"></i> Update Course`;
            const modal = new bootstrap.Modal(document.getElementById('courseModal'));
            modal.show();
        }

        function saveCourse(e) {
            e.preventDefault();
            const name = document.getElementById('modalCourseName').value;
            alert(isEditMode ? `Course "${name}" updated successfully!` : `New Course "${name}" added successfully!`);
            bootstrap.Modal.getInstance(document.getElementById('courseModal')).hide();
        }

        // Delete Modal Functions
        let targetDeleteName = '';
        function openDeleteModal(name) {
            targetDeleteName = name;
            document.getElementById('deleteCourseName').innerText = name;
            const modal = new bootstrap.Modal(document.getElementById('deleteCourseModal'));
            modal.show();
        }

        function confirmCourseDelete() {
            alert(`Course "${targetDeleteName}" has been deleted.`);
            bootstrap.Modal.getInstance(document.getElementById('deleteCourseModal')).hide();
        }

        // Activate/Deactivate Toggle
        function toggleCourseStatus(id, name, checkbox) {
            const statusBadge = document.getElementById(`cardStatus-${id}`);
            if (checkbox.checked) {
                if (statusBadge) statusBadge.className = 'course-status active';
                if (statusBadge) statusBadge.innerHTML = `<i class="fas fa-circle" style="font-size:6px"></i> Active`;
                alert(`Course "${name}" activated!`);
            } else {
                if (statusBadge) statusBadge.className = 'course-status inactive';
                if (statusBadge) statusBadge.innerHTML = `<i class="fas fa-circle" style="font-size:6px"></i> Inactive`;
                alert(`Course "${name}" deactivated!`);
            }
        }

        document.querySelectorAll('.stats-card').forEach(function (card, idx) {
            card.style.cursor = 'pointer';
            card.addEventListener('click', function () {
                document.querySelectorAll('.stats-card').forEach(function (c) { c.style.outline = 'none'; });
                card.style.outline = '2px solid var(--primary)';
                document.querySelectorAll('#gridView .course-card, #courseTable tbody tr').forEach(function (item) {
                    var badge = item.querySelector('.course-status');
                    var st = badge ? badge.textContent.trim().toLowerCase() : '';
                    if (idx === 0 || idx === 3) item.style.display = '';
                    else if (idx === 1) item.style.display = (st === 'active') ? '' : 'none';
                    else if (idx === 2) item.style.display = (st !== 'active') ? '' : 'none';
                });
            });
        });
    </script>
    </form>
</asp:Content>
