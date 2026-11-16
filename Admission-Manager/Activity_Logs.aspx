<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Activity_Logs.aspx.cs" Inherits="EduFlow.Admission_Manager.Activity_Logs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Activity Logs | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .table-card {
            background: rgba(255,255,255,0.85);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            box-shadow: var(--shadow-md);
            overflow: hidden;
        }

        .table-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: var(--spacing-lg) var(--spacing-xl);
            border-bottom: 1px solid var(--border-subtle);
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .table-title {
            font-size: 18px;
            font-weight: 700;
            color: var(--on-surface);
            margin: 0;
        }

        .table-subtitle {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 2px 0 0;
        }

        .table-actions {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
            flex-wrap: wrap;
        }

        .search-box {
            display: flex;
            align-items: center;
            gap: 8px;
            background: var(--surface-container-low);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-full);
            padding: 8px 16px;
            width: 240px;
        }

            .search-box i {
                color: var(--on-surface-variant);
                font-size: 13px;
            }

            .search-box input {
                border: none;
                background: transparent;
                outline: none;
                font-size: 13px;
                flex: 1;
                color: var(--on-surface);
            }

        .filter-select {
            height: 38px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-full);
            padding: 0 16px;
            font-size: 13px;
            background: white;
            color: var(--on-surface);
            cursor: pointer;
            outline: none;
        }

        .log-table {
            width: 100%;
            border-collapse: collapse;
        }

            .log-table th {
                padding: 12px var(--spacing-xl);
                text-align: left;
                font-size: 11px;
                font-weight: 700;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                letter-spacing: 0.07em;
                background: var(--surface-container-low);
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .log-table td {
                padding: 14px var(--spacing-xl);
                border-bottom: 1px solid var(--border-subtle);
                font-size: 13px;
                color: var(--on-surface);
                vertical-align: middle;
            }

            .log-table tbody tr {
                transition: background 0.15s ease;
            }

                .log-table tbody tr:hover {
                    background: var(--surface-container-low);
                }

                .log-table tbody tr:last-child td {
                    border-bottom: none;
                }

        .user-cell {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar-sm {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 11px;
            font-weight: 700;
            flex-shrink: 0;
        }

        .action-badge {
            font-size: 11px;
            font-weight: 600;
            padding: 3px 10px;
            border-radius: var(--radius-md);
        }

            .action-badge.create {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .action-badge.update {
                background: rgba(0, 81, 213, 0.1);
                color: var(--secondary);
            }

            .action-badge.delete {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

            .action-badge.login {
                background: rgba(139, 92, 246, 0.1);
                color: #8B5CF6;
            }

            .action-badge.approve {
                background: rgba(0, 109, 98, 0.1);
                color: var(--tertiary);
            }

        .log-details {
            font-family: 'Inter', sans-serif;
            font-size: 12px;
            color: var(--on-surface-variant);
        }

        .table-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: var(--spacing-md) var(--spacing-xl);
            border-top: 1px solid var(--border-subtle);
            flex-wrap: wrap;
            gap: var(--spacing-sm);
        }

        .table-info {
            font-size: 13px;
            color: var(--on-surface-variant);
        }

        .pagination {
            display: flex;
            gap: 4px;
        }

        .page-btn {
            width: 34px;
            height: 34px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 500;
            color: var(--on-surface-variant);
            cursor: pointer;
            transition: all 0.2s;
        }

            .page-btn:hover, .page-btn.active {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        .timestamp {
            font-size: 12px;
            color: var(--on-surface-variant);
            white-space: nowrap;
        }

        @media (max-width: 768px) {
            .table-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .table-actions {
                width: 100%;
            }

            .search-box {
                width: 100%;
            }

            .log-table {
                min-width: 750px;
            }

            .table-container {
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <main class="main-content" id="mainContent">
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle sidebar" onclick="toggleSidebar()">
                    <i class="fas fa-bars"></i>
                </button>
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search activity logs...">
                </div>
            </div>
            <div class="topbar-right">
                <button class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button>
                <button class="topbar-icon-btn"><i class="fas fa-envelope"></i><span class="badge"></span></button>
                <button class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button>
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4" style="flex-wrap: wrap; gap: var(--spacing-md);">
                <div>
                    <h1 class="headline-md mb-1">Activity Logs</h1>
                    <p class="text-muted" style="font-size: 13px;">Monitor system audit trail, user logins, and administrative actions</p>
                </div>
                <button class="btn btn-secondary" onclick="clearLogs()">
                    <i class="fas fa-trash-alt"></i>Clear Logs
                </button>
            </div>

            <!-- Audit Logs Table Card -->
            <div class="table-card">
                <div class="table-header">
                    <div>
                        <p class="table-title">Audit Trail</p>
                        <p class="table-subtitle">Displaying system events in real-time</p>
                    </div>
                    <div class="table-actions">
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" id="logSearch" placeholder="Search user, IP, action...">
                        </div>
                        <select class="filter-select" id="roleFilter">
                            <option value="">All Roles</option>
                            <option value="admin">Admin</option>
                            <option value="manager">Admission Manager</option>
                            <option value="counselor">Counselor</option>
                        </select>
                        <select class="filter-select" id="actionFilter">
                            <option value="">All Actions</option>
                            <option value="create">Create</option>
                            <option value="update">Update</option>
                            <option value="delete">Delete</option>
                            <option value="login">Login</option>
                            <option value="approve">Approve</option>
                        </select>
                        <button class="btn btn-secondary btn-sm">
                            <i class="fas fa-download"></i>Export Logs
                        </button>
                    </div>
                </div>

                <div class="table-container">
                    <table class="log-table" id="logTable">
                        <thead>
                            <tr>
                                <th>Timestamp</th>
                                <th>User</th>
                                <th>Role</th>
                                <th>Action</th>
                                <th>Module / Entity</th>
                                <th>Description / Details</th>
                                <th>IP Address</th>
                            </tr>
                        </thead>
                        <tbody id="logTableBody">
                            <!-- Logs will be dynamically populated -->
                        </tbody>
                    </table>
                </div>

                <div class="table-footer">
                    <span class="table-info" id="tableInfo">Showing 1–10 of 15 logs</span>
                    <div class="pagination">
                        <button class="page-btn active">1</button>
                        <button class="page-btn">2</button>
                        <button class="page-btn"><i class="fas fa-chevron-right" style="font-size: 11px;"></i></button>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script>
        const logsData = [
            { time: '11 Jul 2026, 05:42 PM', user: 'Admin User', avatar: 'AU', role: 'Admin', action: 'login', module: 'Auth', details: 'User logged in successfully.', ip: '192.168.1.15' },
            { time: '11 Jul 2026, 05:15 PM', user: 'Sarah Patel', avatar: 'SP', role: 'Counselor', action: 'create', module: 'Follow-up', details: 'Added follow-up notes for student Rahul Kumar.', ip: '192.168.1.28' },
            { time: '11 Jul 2026, 04:30 PM', user: 'Admin User', avatar: 'AU', role: 'Admin', action: 'create', module: 'Campaign', details: 'Created campaign "Facebook Awareness Campaign".', ip: '192.168.1.15' },
            { time: '11 Jul 2026, 03:22 PM', user: 'Admission Manager', avatar: 'AM', role: 'Admission Manager', action: 'approve', module: 'Admission', details: 'Approved application APP2026038 for Priya Sharma.', ip: '192.168.1.10' },
            { time: '11 Jul 2026, 02:45 PM', user: 'Sarah Patel', avatar: 'SP', role: 'Counselor', action: 'update', module: 'Inquiry', details: 'Converted inquiry INQ2026042 into Application APP2026043.', ip: '192.168.1.28' },
            { time: '11 Jul 2026, 01:10 PM', user: 'Admission Manager', avatar: 'AM', role: 'Admission Manager', action: 'update', module: 'Verification', details: 'Rejected SSC marksheet for student Amit Verma. Reason: Image blurry.', ip: '192.168.1.10' },
            { time: '11 Jul 2026, 11:35 AM', user: 'Admin User', avatar: 'AU', role: 'Admin', action: 'create', module: 'User', details: 'Added new counselor user "Vikram Kumar".', ip: '192.168.1.15' },
            { time: '11 Jul 2026, 10:12 AM', user: 'Rahul Gupta', avatar: 'RG', role: 'Counselor', action: 'create', module: 'Counseling', details: 'Scheduled offline counseling session for Amit Verma.', ip: '192.168.1.42' },
            { time: '11 Jul 2026, 09:15 AM', user: 'Admin User', avatar: 'AU', role: 'Admin', action: 'update', module: 'Settings', details: 'Updated system email SMTP server configuration.', ip: '192.168.1.15' },
            { time: '10 Jul 2026, 04:50 PM', user: 'Sarah Patel', avatar: 'SP', role: 'Counselor', action: 'create', module: 'Follow-up', details: 'Scheduled follow-up reminder for 12 Jul 2026.', ip: '192.168.1.28' },
            { time: '10 Jul 2026, 03:10 PM', user: 'Admission Manager', avatar: 'AM', role: 'Admission Manager', action: 'create', module: 'Inquiry', details: 'Manually added walk-in inquiry for Rajesh Kumar.', ip: '192.168.1.10' },
            { time: '10 Jul 2026, 02:00 PM', user: 'Admin User', avatar: 'AU', role: 'Admin', action: 'delete', module: 'Inquiry Source', details: 'Deleted inactive inquiry source "Banner Ads".', ip: '192.168.1.15' },
            { time: '10 Jul 2026, 11:20 AM', user: 'Rahul Gupta', avatar: 'RG', role: 'Counselor', action: 'login', module: 'Auth', details: 'User logged in successfully.', ip: '192.168.1.42' },
            { time: '10 Jul 2026, 09:30 AM', user: 'Admin User', avatar: 'AU', role: 'Admin', action: 'update', module: 'Course', details: 'Modified details for course "B.Tech CSE".', ip: '192.168.1.15' },
            { time: '09 Jul 2026, 05:00 PM', user: 'Admission Manager', avatar: 'AM', role: 'Admission Manager', action: 'update', module: 'Assignment', details: 'Assigned inquiry INQ2026040 to counselor Rahul Gupta.', ip: '192.168.1.10' }
        ];

        function renderLogs(data) {
            const tbody = document.getElementById('logTableBody');
            if (!tbody) return;
            tbody.innerHTML = data.map(l => `
        <tr>
            <td class="timestamp">${l.time}</td>
            <td>
                <div class="user-cell">
                    <div class="user-avatar-sm">${l.avatar}</div>
                    <span>${l.user}</span>
                </div>
            </td>
            <td><span class="badge" style="background:var(--surface-container);color:var(--on-surface);font-weight:500;">${l.role}</span></td>
            <td><span class="action-badge ${l.action}">${l.action.toUpperCase()}</span></td>
            <td><strong>${l.module}</strong></td>
            <td class="log-details">${l.details}</td>
            <td style="font-family: monospace; font-size: 12px;">${l.ip}</td>
        </tr>`).join('');
            const info = document.getElementById('tableInfo');
            if (info) info.textContent = `Showing 1–${data.length} of ${data.length} logs`;
        }

        renderLogs(logsData);

        // Search and filter activity logs
        function applyFilters() {
            const searchEl = document.getElementById('logSearch');
            const roleEl = document.getElementById('roleFilter');
            const actionEl = document.getElementById('actionFilter');
            const q = (searchEl && searchEl['value'] ? String(searchEl['value']) : '').toLowerCase();
            const r = (roleEl && roleEl['value'] ? String(roleEl['value']) : '').toLowerCase();
            const a = (actionEl && actionEl['value'] ? String(actionEl['value']) : '').toLowerCase();

            const filtered = logsData.filter(l => {
                const matchQ = !q || l.user.toLowerCase().includes(q) || l.details.toLowerCase().includes(q) || l.ip.includes(q) || l.module.toLowerCase().includes(q);
                const matchR = !r || l.role.toLowerCase() === r;
                const matchA = !a || l.action.toLowerCase() === a;
                return matchQ && matchR && matchA;
            });

            renderLogs(filtered);
        }

        const searchInput = document.getElementById('logSearch');
        if (searchInput) searchInput.addEventListener('input', applyFilters);
        const roleSelect = document.getElementById('roleFilter');
        if (roleSelect) roleSelect.addEventListener('change', applyFilters);
        const actionSelect = document.getElementById('actionFilter');
        if (actionSelect) actionSelect.addEventListener('change', applyFilters);

        function clearLogs() {
            if (confirm('Are you sure you want to clear all activity logs? This action is irreversible.')) {
                logsData.length = 0;
                renderLogs([]);
            }
        }
    </script>
</asp:Content>
