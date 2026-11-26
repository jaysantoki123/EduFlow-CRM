<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="EduFlow.Admin.Users" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Users
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .role-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(200px,1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .role-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 2px solid var(--border-subtle);
            padding: var(--spacing-lg);
            cursor: pointer;
            transition: all .3s;
            text-align: center;
        }

        .role-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-lg);
        }

        .role-card.active {
            border-color: var(--primary);
            background: rgba(79,70,229,.05);
        }

        .role-icon {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin: 0 auto var(--spacing-sm);
        }

        .role-icon.admin {
            background: linear-gradient(135deg,rgba(79,70,229,.1),rgba(79,70,229,.2));
            color: var(--primary);
        }

        .role-icon.manager {
            background: linear-gradient(135deg,rgba(0,81,213,.1),rgba(0,81,213,.2));
            color: var(--info);
        }

        .role-icon.counselor {
            background: linear-gradient(135deg,rgba(34,197,94,.1),rgba(34,197,94,.2));
            color: var(--success);
        }

        .role-icon.staff {
            background: linear-gradient(135deg,rgba(245,158,11,.1),rgba(245,158,11,.2));
            color: var(--warning);
        }

        .role-icon.viewer {
            background: linear-gradient(135deg,rgba(119,117,135,.1),rgba(119,117,135,.2));
            color: var(--outline);
        }

        .role-count {
            font-size: 28px;
            font-weight: 700;
            margin: 0;
        }

        .role-label {
            font-size: 13px;
            color: var(--on-surface-variant);
            font-weight: 500;
            margin: 4px 0 0;
        }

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
            padding: var(--spacing-md) var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
            display: flex;
            gap: var(--spacing-md);
            align-items: flex-end;
            flex-wrap: wrap;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 4px;
            min-width: 180px;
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

        .users-grid {
            display: none;
            grid-template-columns: repeat(auto-fill,minmax(300px,1fr));
            gap: var(--spacing-lg);
        }

        .user-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            transition: all .3s;
            cursor: pointer;
        }

        .user-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-lg);
        }

        .user-card-top {
            padding: var(--spacing-lg);
            display: flex;
            gap: var(--spacing-md);
            align-items: flex-start;
        }

        .user-avatar-lg {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            font-weight: 700;
            color: white;
            flex-shrink: 0;
            position: relative;
        }

        .user-avatar-lg.admin {
            background: linear-gradient(135deg,var(--primary),var(--primary-dark));
        }

        .user-avatar-lg.manager {
            background: linear-gradient(135deg,var(--info),#0041a8);
        }

        .user-avatar-lg.counselor {
            background: linear-gradient(135deg,var(--success),#16a34a);
        }

        .user-avatar-lg.staff {
            background: linear-gradient(135deg,var(--warning),#d97706);
        }

        .user-online-dot {
            position: absolute;
            bottom: 2px;
            right: 2px;
            width: 14px;
            height: 14px;
            border-radius: 50%;
            border: 3px solid white;
        }

        .user-online-dot.online {
            background: var(--success);
        }

        .user-online-dot.offline {
            background: var(--outline-variant);
        }

        .user-card-info {
            flex: 1;
            min-width: 0;
        }

        .user-card-name {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 2px;
        }

        .user-card-email {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0 0 8px;
            overflow-wrap: anywhere;
        }

        .user-role-badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 3px 12px;
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 600;
        }

        .user-role-badge.admin {
            background: rgba(79,70,229,.1);
            color: var(--primary);
        }

        .user-role-badge.manager {
            background: rgba(0,81,213,.1);
            color: var(--info);
        }

        .user-role-badge.counselor {
            background: rgba(34,197,94,.1);
            color: var(--success);
        }

        .user-role-badge.staff {
            background: rgba(245,158,11,.1);
            color: var(--warning);
        }

        .user-card-menu {
            position: relative;
        }

        .menu-btn {
            width: 32px;
            height: 32px;
            border: none;
            background: transparent;
            color: var(--on-surface-variant);
            cursor: pointer;
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all .2s;
        }

        .menu-btn:hover {
            background: var(--surface-container);
            color: var(--primary);
        }

        .dropdown-menu-custom {
            display: none;
            position: absolute;
            right: 0;
            top: 100%;
            background: white;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-subtle);
            min-width: 180px;
            z-index: 10;
            padding: 6px;
        }

        .dropdown-menu-custom.show {
            display: block;
        }

        .dropdown-item-custom {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 14px;
            border-radius: var(--radius-md);
            font-size: 14px;
            color: var(--on-surface);
            cursor: pointer;
            transition: all .2s;
            border: none;
            background: none;
            width: 100%;
            text-decoration: none;
        }

        .dropdown-item-custom:hover {
            background: var(--surface-container-low);
        }

        .dropdown-item-custom.danger {
            color: var(--danger);
        }

        .dropdown-item-custom.danger:hover {
            background: rgba(239,68,68,.05);
        }

        .dropdown-item-custom i {
            width: 18px;
            text-align: center;
        }

        .user-card-stats {
            display: grid;
            grid-template-columns: repeat(3,1fr);
            border-top: 1px solid var(--border-subtle);
        }

        .card-stat {
            padding: var(--spacing-md);
            text-align: center;
            border-right: 1px solid var(--border-subtle);
        }

        .card-stat:last-child {
            border-right: none;
        }

        .card-stat-value {
            font-size: 16px;
            font-weight: 700;
            color: var(--on-surface);
        }

        .card-stat-label {
            font-size: 10px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em;
        }

        .user-card-meta {
            padding: 0 var(--spacing-lg) var(--spacing-md);
            display: flex;
            gap: var(--spacing-md);
            flex-wrap: wrap;
        }

        .user-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 12px;
            color: var(--on-surface-variant);
        }

        .user-meta-item i {
            color: var(--primary);
            width: 14px;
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

        .user-table-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .user-table {
            width: 100%;
            border-collapse: collapse;
        }

        .user-table thead {
            background: var(--surface-container-low);
        }

        .user-table th {
            padding: 14px 16px;
            text-align: left;
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em;
            border-bottom: 1px solid var(--border-subtle);
            white-space: nowrap;
        }

        .user-table td {
            padding: 14px 16px;
            border-bottom: 1px solid var(--border-subtle);
            font-size: 14px;
            vertical-align: middle;
        }

        .user-table tbody tr {
            transition: all .2s;
        }

        .user-table tbody tr:hover {
            background: var(--surface-container-low);
        }

        .user-table tbody tr:last-child td {
            border-bottom: none;
        }

        .table-user {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .table-avatar {
            width: 40px;
            height: 40px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
            flex-shrink: 0;
            color: white;
        }

        .table-name {
            font-weight: 600;
            color: var(--on-surface);
        }

        .table-email {
            font-size: 12px;
            color: var(--on-surface-variant);
        }

        .status-dot {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 13px;
        }

        .status-dot::before {
            content: '';
            width: 8px;
            height: 8px;
            border-radius: 50%;
        }

        .status-dot.active::before {
            background: var(--success);
        }

        .status-dot.inactive::before {
            background: var(--danger);
        }

        .status-dot.suspended::before {
            background: var(--warning);
        }

        .action-btn-sm {
            width: 32px;
            height: 32px;
            border: none;
            background: transparent;
            color: var(--on-surface-variant);
            cursor: pointer;
            border-radius: var(--radius-md);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all .2s;
            text-decoration: none;
        }

        .action-btn-sm:hover {
            background: var(--surface-container);
            color: var(--primary);
        }

        .action-btn-sm.delete:hover {
            color: var(--danger);
        }

        .table-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: var(--spacing-lg);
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
            border-radius: var(--radius-md);
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all .2s;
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

        .modal-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(15,23,42,.4);
            z-index: 2000;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }

        .modal-overlay.show {
            display: flex;
        }

        .modal-card {
            background: white;
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            max-width: 480px;
            width: 100%;
            box-shadow: var(--shadow-xl);
            text-align: center;
            animation: slideUp .3s;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-icon {
            width: 80px;
            height: 80px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            margin: 0 auto var(--spacing-lg);
        }

        .modal-icon.danger {
            background: rgba(239,68,68,.1);
            color: var(--danger);
        }

        .modal-title {
            font-size: 20px;
            font-weight: 700;
            margin: 0 0 8px;
        }

        .modal-text {
            font-size: 14px;
            color: var(--on-surface-variant);
            margin: 0 0 var(--spacing-xl);
            line-height: 1.6;
        }

        .modal-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: center;
        }

        @media (max-width: 768px) {
            .users-grid {
                grid-template-columns: 1fr;
            }

            .filter-bar {
                flex-direction: column;
            }

            .filter-group {
                min-width: auto;
                width: 100%;
            }

            .role-cards {
                grid-template-columns: repeat(2,1fr);
            }

            .calendar-layout {
                grid-template-columns: 1fr !important;
            }

            .search-box {
                width: 100% !important;
            }

            .table-container, .user-table-card, .inquiry-table-card,
            .counseling-table-card, .followup-table-card, .student-table-card,
            .application-table-card {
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
                flex-direction: column;
                gap: 12px;
                align-items: flex-start;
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
                grid-template-columns: repeat(2,1fr) !important;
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

    <form id="form1" runat="server">

    <main class="main-content" id="mainContent">

        <header class="topbar">
            <div class="topbar-left">
                <button type="button" class="sidebar-toggle" id="sidebarToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search users..." />
                </div>
            </div>

            <div class="topbar-right">
                <button type="button" class="topbar-icon-btn">
                    <i class="fas fa-bell"></i><span class="badge"></span>
                </button>
                <button type="button" class="topbar-icon-btn">
                    <i class="fas fa-user-circle"></i>
                </button>
            </div>
        </header>

        <div class="content-area">

            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">User Management</h1>
                    <p class="text-muted">Manage team members, roles, and permissions</p>
                </div>

                <div class="d-flex gap-2 align-items-center">
                    <div class="view-toggle">
                        <button type="button" class="view-toggle-btn active" id="gridViewBtn">
                            <i class="fas fa-th-large"></i>Grid
                        </button>
                        <button type="button" class="view-toggle-btn" id="tableViewBtn">
                            <i class="fas fa-list"></i>Table
                        </button>
                    </div>

                    <a href="<%= ResolveUrl("~/Admin/AddUsers.aspx") %>" class="btn btn-primary">
                        <i class="fas fa-user-plus"></i>Add User
                    </a>
                </div>
            </div>

            <!-- Role Cards -->
            <div class="role-cards">

                <div class="role-card active" data-role="all">
                    <div class="role-icon admin"><i class="fas fa-users"></i></div>
                    <p class="role-count"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></p>
                    <p class="role-label">All Users</p>
                </div>

                <div class="role-card" data-role="admin">
                    <div class="role-icon admin"><i class="fas fa-shield-alt"></i></div>
                    <p class="role-count"><asp:Label ID="lblAdminCount" runat="server" Text="0" /></p>
                    <p class="role-label">Administrators</p>
                </div>

                <div class="role-card" data-role="manager">
                    <div class="role-icon manager"><i class="fas fa-user-tie"></i></div>
                    <p class="role-count"><asp:Label ID="lblManagerCount" runat="server" Text="0" /></p>
                    <p class="role-label">Managers</p>
                </div>

                <div class="role-card" data-role="counselor">
                    <div class="role-icon counselor"><i class="fas fa-headset"></i></div>
                    <p class="role-count"><asp:Label ID="lblCounselorCount" runat="server" Text="0" /></p>
                    <p class="role-label">Counselors</p>
                </div>

                <div class="role-card" data-role="staff">
                    <div class="role-icon staff"><i class="fas fa-user"></i></div>
                    <p class="role-count"><asp:Label ID="lblOtherCount" runat="server" Text="0" /></p>
                    <p class="role-label">Other Staff</p>
                </div>

            </div>

            <!-- Filters -->
            <div class="filter-bar">

                <div class="filter-group">
                    <label class="filter-label">Status</label>
                    <select class="filter-select" id="statusFilter">
                        <option value="">All Status</option>
                        <option value="active">Active</option>
                        <option value="inactive">Inactive</option>
                        <option value="suspended">Suspended</option>
                    </select>
                </div>

                <div class="filter-group">
                    <label class="filter-label">Department</label>
                    <select class="filter-select" id="departmentFilter">
                        <option value="">All Departments</option>
                        <option value="Admissions">Admissions</option>
                        <option value="Counseling">Counseling</option>
                        <option value="Academics">Academics</option>
                        <option value="Admin">Admin</option>
                    </select>
                </div>

                <div class="filter-group" style="flex:1">
                    <label class="filter-label">Search</label>
                    <input type="text" class="filter-input" id="userSearch"
                           placeholder="Name, email, phone..." />
                </div>

                <button type="button" class="btn btn-sm btn-secondary"
                        style="height:40px" id="resetFilters">
                    <i class="fas fa-redo"></i>Reset
                </button>

            </div>

            <!-- Grid View -->
            <div class="users-grid grid-view active" id="gridView">

                <asp:Repeater ID="rptUsersGrid" runat="server">
                    <ItemTemplate>

                        <div class="user-card"
                             data-role='<%# GetRoleCssClass(Eval("role_id")) %>'
                             data-status='<%# GetStatusCssClass(Eval("status")) %>'
                             data-name='<%#: Eval("name") %>'
                             data-email='<%#: Eval("email") %>'
                             data-phone='<%#: Eval("phone") %>'
                             data-details-url='<%# ResolveUrl("~/Admin/UserDetails.aspx?id=") + Eval("id") %>'
                             onclick="window.location.href=this.getAttribute('data-details-url')">

                            <div class="user-card-top">

                                <div class='user-avatar-lg <%# GetRoleCssClass(Eval("role_id")) %>'>
                                    <%#: GetInitials(Eval("name")) %>
                                    <div class='user-online-dot <%# GetStatusCssClass(Eval("status")) == "active" ? "online" : "offline" %>'></div>
                                </div>

                                <div class="user-card-info">
                                    <p class="user-card-name"><%#: Eval("name") %></p>
                                    <p class="user-card-email"><%#: Eval("email") %></p>

                                    <span class='user-role-badge <%# GetRoleCssClass(Eval("role_id")) %>'>
                                        <i class='<%# GetRoleIcon(Eval("role_id")) %>'></i>
                                        <%#: GetRoleName(Eval("role_id")) %>
                                    </span>
                                </div>

                                <div class="user-card-menu">
                                    <button type="button" class="menu-btn"
                                            onclick="event.stopPropagation();toggleMenu(this)">
                                        <i class="fas fa-ellipsis-v"></i>
                                    </button>

                                    <div class="dropdown-menu-custom">
                                        <a class="dropdown-item-custom"
                                           href='<%# ResolveUrl("~/Admin/UserDetails.aspx?id=") + Eval("id") %>'
                                           onclick="event.stopPropagation()">
                                            <i class="fas fa-eye"></i>View Details
                                        </a>

                                        <a class="dropdown-item-custom"
                                           href='<%# ResolveUrl("~/Admin/EditUser.aspx?id=") + Eval("id") %>'
                                           onclick="event.stopPropagation()">
                                            <i class="fas fa-edit"></i>Edit User
                                        </a>

                                        <button type="button" class="dropdown-item-custom danger"
                                                data-userid='<%# Eval("id") %>'
                                                data-username='<%#: Eval("name") %>'
                                                onclick="event.stopPropagation();openDeleteModal(this.getAttribute('data-userid'), this.getAttribute('data-username'))">
                                            <i class="fas fa-trash"></i>Delete
                                        </button>
                                    </div>
                                </div>

                            </div>

                            <div class="user-card-meta">
                                <div class="user-meta-item">
                                    <i class="fas fa-phone"></i>
                                    <%#: string.IsNullOrEmpty(Convert.ToString(Eval("phone"))) ? "—" : Eval("phone") %>
                                </div>

                                <div class="user-meta-item">
                                    <i class="fas fa-calendar"></i>
                                    Joined <%#: FormatDate(Eval("created_at")) %>
                                </div>
                            </div>

                            <div class="user-card-stats">
                                <div class="card-stat">
                                    <div class="card-stat-value"><%# Eval("lead_count") %></div>
                                    <div class="card-stat-label">Leads</div>
                                </div>

                                <div class="card-stat">
                                    <div class="card-stat-value"><%# Eval("session_count") %></div>
                                    <div class="card-stat-label">Sessions</div>
                                </div>

                                <div class="card-stat">
                                    <div class="card-stat-value"><%#: GetAccessLevel(Eval("role_id")) %></div>
                                    <div class="card-stat-label">Access</div>
                                </div>
                            </div>

                        </div>

                    </ItemTemplate>

                    <FooterTemplate>
                        <asp:PlaceHolder ID="phGridEmpty" runat="server"
                            Visible='<%# rptUsersGrid.Items.Count == 0 %>'>
                            <div class="alert alert-info w-100">
                                No users found in the database.
                            </div>
                        </asp:PlaceHolder>
                    </FooterTemplate>

                </asp:Repeater>

            </div>

            <!-- Table View -->
            <div class="table-view" id="tableView">

                <div class="user-table-card">

                    <div style="overflow-x:auto">

                        <table class="user-table">

                            <thead>
                                <tr>
                                    <th>User</th>
                                    <th>Role</th>
                                    <th>Department</th>
                                    <th>Phone</th>
                                    <th>Status</th>
                                    <th>Joined Date</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <asp:Repeater ID="rptUsersTable" runat="server">
                                    <ItemTemplate>

                                        <tr data-role='<%# GetRoleCssClass(Eval("role_id")) %>'
                                            data-status='<%# GetStatusCssClass(Eval("status")) %>'
                                            data-name='<%#: Eval("name") %>'
                                            data-email='<%#: Eval("email") %>'
                                            data-phone='<%#: Eval("phone") %>'>

                                            <td>
                                                <div class="table-user">

                                                    <div class='table-avatar <%# GetRoleCssClass(Eval("role_id")) %>'
                                                         style="background:linear-gradient(135deg,var(--primary),var(--primary-dark))">
                                                        <%#: GetInitials(Eval("name")) %>
                                                    </div>

                                                    <div>
                                                        <div class="table-name"><%#: Eval("name") %></div>
                                                        <div class="table-email"><%#: Eval("email") %></div>
                                                    </div>

                                                </div>
                                            </td>

                                            <td>
                                                <span class='user-role-badge <%# GetRoleCssClass(Eval("role_id")) %>'>
                                                    <i class='<%# GetRoleIcon(Eval("role_id")) %>'></i>
                                                    <%#: GetRoleName(Eval("role_id")) %>
                                                </span>
                                            </td>

                                            <td>—</td>

                                            <td>
                                                <%#: string.IsNullOrEmpty(Convert.ToString(Eval("phone"))) ? "—" : Eval("phone") %>
                                            </td>

                                            <td>
                                                <span class='status-dot <%# GetStatusCssClass(Eval("status")) %>'>
                                                    <%#: GetStatusName(Eval("status")) %>
                                                </span>
                                            </td>

                                            <td><%#: FormatDate(Eval("created_at")) %></td>

                                            <td>
                                                <a class="action-btn-sm"
                                                   href='<%# ResolveUrl("~/Admin/UserDetails.aspx?id=") + Eval("id") %>'
                                                   title="View Details">
                                                    <i class="fas fa-eye"></i>
                                                </a>

                                                <a class="action-btn-sm"
                                                   href='<%# ResolveUrl("~/Admin/EditUser.aspx?id=") + Eval("id") %>'
                                                   title="Edit User">
                                                    <i class="fas fa-edit"></i>
                                                </a>

                                                <button type="button" class="action-btn-sm delete"
                                                        data-userid='<%# Eval("id") %>'
                                                        data-username='<%#: Eval("name") %>'
                                                        onclick="openDeleteModal(this.getAttribute('data-userid'), this.getAttribute('data-username'))"
                                                        title="Delete User">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </td>

                                        </tr>

                                    </ItemTemplate>
                                </asp:Repeater>

                            </tbody>

                        </table>

                    </div>

                    <div class="table-footer">
                        <div class="pagination-info">
                            Total users: <strong><asp:Label ID="lblTableTotal" runat="server" Text="0" /></strong>
                        </div>

                        <div class="pagination-controls">
                            <button type="button" class="page-btn active">1</button>
                        </div>
                    </div>

                </div>

            </div>

        </div>

    </main>

    <!-- Add User Modal -->
    <div class="modal fade" id="addUserModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white rounded-top-4">
                    <h5 class="modal-title fw-bold">
                        <i class="fas fa-user-plus me-2"></i>Add New User
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-form-body">
                    <div class="modal-body p-4">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Full Name *</label>
                            <input type="text" class="form-control" placeholder="e.g. Vikram Sharma" required />
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Email Address *</label>
                                <input type="email" class="form-control" placeholder="user@institution.edu" required />
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Phone Number *</label>
                                <input type="tel" class="form-control" placeholder="+91 98765 00000" required />
                            </div>
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Role *</label>
                                <select class="form-select" required>
                                    <option value="admin">Administrator</option>
                                    <option value="manager">Admission Manager</option>
                                    <option value="counselor" selected>Counselor</option>
                                    <option value="staff">Staff</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Department *</label>
                                <select class="form-select" required>
                                    <option value="Admissions">Admissions</option>
                                    <option value="Counseling" selected>Counseling</option>
                                    <option value="Academics">Academics</option>
                                    <option value="Admin">Admin</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Initial Password *</label>
                            <input type="password" class="form-control" value="Password@123" required />
                        </div>
                    </div>

                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-primary" onclick="alert('Please use the Add User page to create a user.');">
                            <i class="fas fa-check-circle me-1"></i>Create User
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Edit User Modal -->
    <div class="modal fade" id="editUserModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white rounded-top-4">
                    <h5 class="modal-title fw-bold">
                        <i class="fas fa-user-edit me-2"></i>Edit User
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-form-body">
                    <div class="modal-body p-4">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Full Name</label>
                            <input type="text" class="form-control" id="editNameInput" required />
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Email Address</label>
                                <input type="email" class="form-control" id="editEmailInput" required />
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Phone Number</label>
                                <input type="tel" class="form-control" id="editPhoneInput" required />
                            </div>
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Role</label>
                                <select class="form-select" id="editRoleSelect">
                                    <option value="admin">Administrator</option>
                                    <option value="manager">Admission Manager</option>
                                    <option value="counselor">Counselor</option>
                                    <option value="staff">Staff</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Department</label>
                                <select class="form-select" id="editDeptSelect">
                                    <option value="Admissions">Admissions</option>
                                    <option value="Counseling">Counseling</option>
                                    <option value="Academics">Academics</option>
                                    <option value="Admin">Admin</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-primary" onclick="alert('Please use the Edit User page to update a user.');">
                            <i class="fas fa-save me-1"></i>Save Changes
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Assign Role Modal -->
    <div class="modal fade" id="assignRoleModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-info text-white rounded-top-4">
                    <h5 class="modal-title fw-bold">
                        <i class="fas fa-user-tag me-2"></i>Assign Role for
                        <span id="assignRoleUserName"></span>
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-form-body">
                    <div class="modal-body p-4">
                        <label class="form-label fw-semibold mb-3">Select System Access Role</label>

                        <div class="d-flex flex-column gap-2 mb-3">
                            <label class="border p-3 rounded-3 d-flex align-items-center gap-3 cursor-pointer">
                                <input type="radio" name="assignedRole" value="admin" class="form-check-input" />
                                <div>
                                    <strong class="d-block text-primary">
                                        <i class="fas fa-shield-alt me-1"></i>Administrator
                                    </strong>
                                    <span class="text-muted small">Full system settings, user management, and global reports</span>
                                </div>
                            </label>

                            <label class="border p-3 rounded-3 d-flex align-items-center gap-3 cursor-pointer">
                                <input type="radio" name="assignedRole" value="manager" class="form-check-input" />
                                <div>
                                    <strong class="d-block text-info">
                                        <i class="fas fa-user-tie me-1"></i>Admission Manager
                                    </strong>
                                    <span class="text-muted small">Approve applications, assign counselors, manage document verification</span>
                                </div>
                            </label>

                            <label class="border p-3 rounded-3 d-flex align-items-center gap-3 cursor-pointer">
                                <input type="radio" name="assignedRole" value="counselor" class="form-check-input" />
                                <div>
                                    <strong class="d-block text-success">
                                        <i class="fas fa-headset me-1"></i>Counselor
                                    </strong>
                                    <span class="text-muted small">View assigned students, log counseling sessions and follow-ups</span>
                                </div>
                            </label>
                        </div>
                    </div>

                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-info text-white" onclick="alert('Role assignment requires a database update.');">
                            <i class="fas fa-check me-1"></i>Update Role
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Reset Password Modal -->
    <div class="modal fade" id="resetPasswordModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-warning text-dark rounded-top-4">
                    <h5 class="modal-title fw-bold">
                        <i class="fas fa-key me-2"></i>Reset Password for
                        <span id="resetPasswordUserName"></span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-form-body">
                    <div class="modal-body p-4">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">New Password</label>
                            <div class="input-group">
                                <input type="text" class="form-control" id="newPassInput"
                                       value="EduPass#2024" required />
                                <button class="btn btn-outline-secondary" type="button"
                                        onclick="setFormValue('newPassInput', 'Pass#' + Math.floor(1000 + Math.random() * 9000));">
                                    Generate
                                </button>
                            </div>
                        </div>

                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" id="sendEmailNotice" checked />
                            <label class="form-check-label small" for="sendEmailNotice">
                                Send email notification with login instructions
                            </label>
                        </div>
                    </div>

                    <div class="modal-footer border-0 bg-light rounded-bottom-4">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-warning text-dark" onclick="alert('Password reset requires a database update.');">
                            <i class="fas fa-lock me-1"></i>Reset Password
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Delete User Modal -->
    <div class="modal-overlay" id="deleteModal">
        <asp:HiddenField ID="hfDeleteUserId" runat="server" ClientIDMode="Static" />
        <div class="modal-card">
            <div class="modal-icon danger">
                <i class="fas fa-user-slash"></i>
            </div>

            <h3 class="modal-title">Delete User</h3>

            <p class="modal-text">
                Are you sure you want to delete
                <strong id="deleteUserName"></strong>?
                This will revoke all access and remove associated data permanently.
            </p>

            <div class="modal-actions">
                <button type="button" class="btn btn-secondary" onclick="closeDeleteModal()">
                    <i class="fas fa-times"></i>Cancel
                </button>

                <asp:LinkButton ID="btnConfirmDelete"
                                runat="server"
                                CssClass="btn btn-danger"
                                CausesValidation="false"
                                OnClick="DeleteUser_Click"
                                Style="background:linear-gradient(180deg,var(--danger),#dc2626);box-shadow:0 4px 6px rgba(239,68,68,.3)">
                    <i class="fas fa-trash"></i>Delete User
                </asp:LinkButton>
            </div>
        </div>
    </div>

    <script>
        // Typed DOM helpers: prevent TypeScript from treating getElementById()
        // results as a generic HTMLElement (which has no .value property).
        function getFormValue(id) {
            const element = document.getElementById(id);
            if (element instanceof HTMLInputElement ||
                element instanceof HTMLSelectElement ||
                element instanceof HTMLTextAreaElement) {
                return element.value;
            }
            return "";
        }

        function setFormValue(id, value) {
            const element = document.getElementById(id);
            if (element instanceof HTMLInputElement ||
                element instanceof HTMLSelectElement ||
                element instanceof HTMLTextAreaElement) {
                element.value = value == null ? "" : String(value);
            }
        }

        // Toggle Grid / Table view
        document.getElementById('gridViewBtn').addEventListener('click', function () {
            this.classList.add('active');
            document.getElementById('tableViewBtn').classList.remove('active');
            document.getElementById('gridView').classList.add('active');
            document.getElementById('tableView').classList.remove('active');
        });

        document.getElementById('tableViewBtn').addEventListener('click', function () {
            this.classList.add('active');
            document.getElementById('gridViewBtn').classList.remove('active');
            document.getElementById('tableView').classList.add('active');
            document.getElementById('gridView').classList.remove('active');
        });

        // Role filtering
        let selectedRole = "all";

        document.querySelectorAll('.role-card').forEach(card => {
            card.addEventListener('click', function () {
                document.querySelectorAll('.role-card').forEach(c => c.classList.remove('active'));
                this.classList.add('active');

                selectedRole = this.getAttribute('data-role');
                applyUserFilters();
            });
        });

        // Dropdown menu
        function toggleMenu(btn) {
            document.querySelectorAll('.dropdown-menu-custom').forEach(m => m.classList.remove('show'));
            btn.nextElementSibling.classList.toggle('show');
        }

        document.addEventListener('click', function () {
            document.querySelectorAll('.dropdown-menu-custom').forEach(m => m.classList.remove('show'));
        });

        document.querySelectorAll('.user-card-menu').forEach(menu => {
            menu.addEventListener('click', function (e) {
                e.stopPropagation();
            });
        });

        // Search and filters
        function applyUserFilters() {
            const searchValue = getFormValue('userSearch').toLowerCase();
            const statusValue = getFormValue('statusFilter').toLowerCase();
            const departmentValue = getFormValue('departmentFilter').toLowerCase();

            document.querySelectorAll('#gridView .user-card').forEach(card => {
                const role = card.getAttribute('data-role');
                const status = card.getAttribute('data-status');
                const name = (card.getAttribute('data-name') || '').toLowerCase();
                const email = (card.getAttribute('data-email') || '').toLowerCase();
                const phone = (card.getAttribute('data-phone') || '').toLowerCase();

                const matchesRole = selectedRole === 'all' || role === selectedRole;
                const matchesStatus = statusValue === '' || status === statusValue;
                const matchesSearch = name.includes(searchValue) ||
                                      email.includes(searchValue) ||
                                      phone.includes(searchValue);

                card.style.display = matchesRole && matchesStatus && matchesSearch ? '' : 'none';
            });

            document.querySelectorAll('#tableView tbody tr').forEach(row => {
                const role = row.getAttribute('data-role');
                const status = row.getAttribute('data-status');
                const name = (row.getAttribute('data-name') || '').toLowerCase();
                const email = (row.getAttribute('data-email') || '').toLowerCase();
                const phone = (row.getAttribute('data-phone') || '').toLowerCase();

                const matchesRole = selectedRole === 'all' || role === selectedRole;
                const matchesStatus = statusValue === '' || status === statusValue;
                const matchesSearch = name.includes(searchValue) ||
                                      email.includes(searchValue) ||
                                      phone.includes(searchValue);

                row.style.display = matchesRole && matchesStatus && matchesSearch ? '' : 'none';
            });
        }

        document.getElementById('userSearch').addEventListener('input', applyUserFilters);
        document.getElementById('statusFilter').addEventListener('change', applyUserFilters);
        document.getElementById('departmentFilter').addEventListener('change', applyUserFilters);

        document.getElementById('resetFilters').addEventListener('click', function () {
            setFormValue('userSearch', '');
            setFormValue('statusFilter', '');
            setFormValue('departmentFilter', '');

            selectedRole = 'all';

            document.querySelectorAll('.role-card').forEach(c => c.classList.remove('active'));
            document.querySelector('.role-card[data-role="all"]').classList.add('active');

            applyUserFilters();
        });

        // Modal functions
        function openEditModal(name, email, phone, role, dept) {
            setFormValue('editNameInput', name);
            setFormValue('editEmailInput', email);
            setFormValue('editPhoneInput', phone);
            setFormValue('editRoleSelect', role);
            setFormValue('editDeptSelect', dept);

            new bootstrap.Modal(document.getElementById('editUserModal')).show();
        }

        function openAssignRoleModal(name, currentRole) {
            document.getElementById('assignRoleUserName').textContent = name;

            const radios = document.querySelectorAll('input[name="assignedRole"]');

            radios.forEach(r => {
                if (r.value === currentRole) {
                    r.checked = true;
                }
            });

            new bootstrap.Modal(document.getElementById('assignRoleModal')).show();
        }

        function openResetPasswordModal(name) {
            document.getElementById('resetPasswordUserName').textContent = name;
            new bootstrap.Modal(document.getElementById('resetPasswordModal')).show();
        }

        // Delete modal
        function openDeleteModal(id, name) {
            document.getElementById('hfDeleteUserId').value = id;
            document.getElementById('deleteUserName').textContent = name;
            document.getElementById('deleteModal').classList.add('show');
        }

        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.remove('show');
        }

        document.getElementById('deleteModal').addEventListener('click', function (e) {
            if (e.target === this) {
                closeDeleteModal();
            }
        });
    </script>

    </form>

</asp:Content>
