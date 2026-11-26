<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="EduFlow.Admin.UserDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-banner {
            height: 180px;
            background: linear-gradient(135deg,var(--primary),var(--secondary));
            border-radius: var(--radius-xl) var(--radius-xl) 0 0;
            position: relative
        }

        .profile-header-card {
            background: rgba(255,255,255,.9);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-top: none;
            border-radius: 0 0 var(--radius-xl) var(--radius-xl);
            padding: 0 var(--spacing-xl) var(--spacing-xl);
            margin-bottom: var(--spacing-lg)
        }

        .profile-top {
            display: flex;
            gap: var(--spacing-xl);
            align-items: flex-end;
            margin-top: -48px
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg,var(--success),#16a34a);
            border: 5px solid white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            font-weight: 700;
            color: white;
            box-shadow: var(--shadow-lg);
            flex-shrink: 0;
            position: relative
        }

        .profile-online {
            position: absolute;
            bottom: 4px;
            right: 4px;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: var(--success);
            border: 4px solid white
        }

        .profile-info {
            flex: 1;
            padding-bottom: var(--spacing-md)
        }

        .profile-name {
            font-size: 28px;
            font-weight: 700;
            margin: 0 0 4px
        }

        .profile-meta {
            display: flex;
            gap: var(--spacing-lg);
            flex-wrap: wrap;
            margin-bottom: var(--spacing-sm)
        }

        .profile-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            color: var(--on-surface-variant)
        }

            .profile-meta-item i {
                color: var(--primary)
            }

        .profile-actions {
            display: flex;
            gap: var(--spacing-sm);
            flex-shrink: 0;
            padding-bottom: var(--spacing-md)
        }

        .detail-section {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg)
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-lg);
            padding-bottom: var(--spacing-md);
            border-bottom: 2px solid var(--border-subtle)
        }

        .section-title-icon {
            display: flex;
            align-items: center;
            gap: 12px
        }

        .section-icon-circle {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg,rgba(79,70,229,.1),rgba(0,81,213,.1));
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 18px
        }

        .section-title-text h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0
        }

        .section-title-text p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
            gap: var(--spacing-lg)
        }

        .info-item {
            display: flex;
            flex-direction: column;
            gap: 6px
        }

        .info-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em
        }

        .info-value {
            font-size: 15px;
            font-weight: 500;
            color: var(--on-surface)
        }

            .info-value.highlighted {
                color: var(--primary);
                font-weight: 600
            }

        .quick-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(140px,1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg)
        }

        .quick-stat-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            text-align: center
        }

        .quick-stat-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto var(--spacing-sm)
        }

        .quick-stat-value {
            font-size: 24px;
            font-weight: 700;
            margin: 0
        }

        .quick-stat-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em;
            margin-top: 4px
        }

        /* Permission Tags */
        .permission-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px
        }

        .perm-tag {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500
        }

            .perm-tag.granted {
                background: rgba(34,197,94,.1);
                color: var(--success)
            }

            .perm-tag.denied {
                background: rgba(239,68,68,.1);
                color: var(--danger)
            }

        .activity-item {
            display: flex;
            gap: 12px;
            padding: 12px 0;
            border-bottom: 1px solid var(--border-subtle)
        }

            .activity-item:last-child {
                border-bottom: none
            }

        .activity-icon {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            flex-shrink: 0
        }

        .activity-content {
            flex: 1
        }

        .activity-title {
            font-size: 14px;
            font-weight: 500;
            margin: 0
        }

        .activity-time {
            font-size: 12px;
            color: var(--on-surface-variant)
        }

        .chart-container {
            position: relative;
            height: 250px
        }

        .danger-zone {
            background: rgba(239,68,68,.05);
            border: 1px solid rgba(239,68,68,.2);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl)
        }

            .danger-zone h3 {
                color: var(--danger);
                font-size: 18px;
                font-weight: 600;
                margin: 0 0 var(--spacing-md)
            }

        .danger-actions {
            display: flex;
            gap: var(--spacing-md);
            flex-wrap: wrap
        }

        .danger-btn {
            padding: 10px 20px;
            border: 2px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all .2s;
            display: flex;
            align-items: center;
            gap: 8px
        }

            .danger-btn:hover {
                border-color: var(--danger);
                color: var(--danger)
            }

            .danger-btn.delete {
                border-color: var(--danger);
                color: var(--danger)
            }

                .danger-btn.delete:hover {
                    background: var(--danger);
                    color: white
                }

        @media(max-width:768px) {
            .profile-top {
                flex-direction: column;
                align-items: center;
                text-align: center
            }

            .profile-meta {
                justify-content: center
            }

            .profile-actions {
                justify-content: center
            }
        }

        @media (max-width: 768px) {
            .calendar-layout {
                grid-template-columns: 1fr !important;
            }

            .search-box {
                width: 100% !important;
            }

            .filter-group {
                min-width: auto !important;
                width: 100% !important;
            }

            .table-container, .user-table-card, .inquiry-table-card, .counseling-table-card,
            .followup-table-card, .student-table-card, .application-table-card {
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
                flex-direction: column !important;
                gap: 12px !important;
                align-items: flex-start !important;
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
                grid-template-columns: repeat(2, 1fr) !important;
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
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>
            </div>
            <div class="topbar-right">
                <button class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button>
                <button class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button>
            </div>
        </header>

        <div class="content-area">
            <div class="mb-3"><a href="<%= ResolveUrl("~/Admin/Users.aspx") %>"class="btn btn-secondary btn-sm"><i class="fas fa-arrow-left"></i>Back to Users</a></div>

            <!-- Profile Banner -->
            <div class="profile-banner"></div>
            <div class="profile-header-card">
                <div class="profile-top">
                    <div class="profile-avatar"><%= CurrentUser != null ? GetInitials(CurrentUser["name"]) : "U" %><div class="profile-online"></div>
                    </div>
                    <div class="profile-info">
                        <h1 class="profile-name"><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["name"])) : "User" %></h1>
                        <div class="profile-meta">
                            <div class="profile-meta-item"><i class="fas fa-shield-alt"></i><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["role_name"])) : "—" %></div>
                            <div class="profile-meta-item"><i class="fas fa-envelope"></i><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["email"])) : "—" %></div>
                            <div class="profile-meta-item"><i class="fas fa-circle" style="color: var(--success); font-size: 8px"></i><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["status"])) : "Active" %></div>
                        </div>
                    </div>
                    <div class="profile-actions">
                        <button type="button" class="btn btn-primary" onclick="window.location.href='<%= ResolveUrl("~/Admin/EditUser.aspx?id=") + (CurrentUser != null ? CurrentUser["id"] : (object)GetQueryId("id")) %>'"><i class="fas fa-edit"></i>Edit</button>
                    </div>
                </div>
            </div>

            <!-- Quick Stats -->
            <div class="quick-stats">
                <div class="quick-stat-card">
                    <div class="quick-stat-icon" style="background: rgba(79,70,229,.1); color: var(--primary)"><i class="fas fa-users"></i></div>
                    <p class="quick-stat-value" style="color: var(--primary)">45</p>
                    <p class="quick-stat-label">Active Leads</p>
                </div>
                <div class="quick-stat-card">
                    <div class="quick-stat-icon" style="background: rgba(34,197,94,.1); color: var(--success)"><i class="fas fa-calendar-check"></i></div>
                    <p class="quick-stat-value" style="color: var(--success)">68</p>
                    <p class="quick-stat-label">Sessions</p>
                </div>
                <div class="quick-stat-card">
                    <div class="quick-stat-icon" style="background: rgba(0,81,213,.1); color: var(--info)"><i class="fas fa-percentage"></i></div>
                    <p class="quick-stat-value" style="color: var(--info)">72%</p>
                    <p class="quick-stat-label">Conversion</p>
                </div>
                <div class="quick-stat-card">
                    <div class="quick-stat-icon" style="background: rgba(245,158,11,.1); color: var(--warning)"><i class="fas fa-star"></i></div>
                    <p class="quick-stat-value" style="color: var(--warning)">4.8</p>
                    <p class="quick-stat-label">Rating</p>
                </div>
                <div class="quick-stat-card">
                    <div class="quick-stat-icon" style="background: rgba(0,109,98,.1); color: var(--tertiary)"><i class="fas fa-phone"></i></div>
                    <p class="quick-stat-value" style="color: var(--tertiary)">156</p>
                    <p class="quick-stat-label">Follow-ups</p>
                </div>
            </div>

            <div class="row g-3">
                <div class="col-lg-8">
                    <!-- Personal Info -->
                    <div class="detail-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle"><i class="fas fa-user"></i></div>
                                <div class="section-title-text">
                                    <h3>Personal Information</h3>
                                </div>
                            </div>
                        </div>
                        <div class="info-grid">
                            <div class="info-item"><span class="info-label">Full Name</span><span class="info-value"><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["name"])) : "—" %></span></div>
                            <div class="info-item"><span class="info-label">Email</span><span class="info-value highlighted"><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["email"])) : "—" %></span></div>
                            <div class="info-item"><span class="info-label">Phone</span><span class="info-value highlighted"><%= CurrentUser != null && CurrentUser["phone"] != DBNull.Value ? Server.HtmlEncode(Convert.ToString(CurrentUser["phone"])) : "—" %></span></div>
                            <div class="info-item"><span class="info-label">Role</span><span class="info-value"><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["role_name"])) : "—" %></span></div>
                            <div class="info-item"><span class="info-label">Status</span><span class="info-value"><%= CurrentUser != null ? Server.HtmlEncode(Convert.ToString(CurrentUser["status"])) : "—" %></span></div>
                            <div class="info-item"><span class="info-label">Joined</span><span class="info-value"><%= CurrentUser != null ? FormatDate(CurrentUser["created_at"]) : "—" %></span></div>
                            <div class="info-item"><span class="info-label">User ID</span><span class="info-value highlighted">#USR-<%= CurrentUser != null ? CurrentUser["id"] : (object)0 %></span></div>
                        </div>
                    </div>

                    <!-- Permissions -->
                    <div class="detail-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle"><i class="fas fa-key"></i></div>
                                <div class="section-title-text">
                                    <h3>Permissions & Access</h3>
                                    <p>Current role: Senior Counselor</p>
                                </div>
                            </div>
                        </div>
                        <div class="permission-tags">
                            <span class="perm-tag granted"><i class="fas fa-check-circle"></i>Inquiries</span>
                            <span class="perm-tag granted"><i class="fas fa-check-circle"></i>Counseling</span>
                            <span class="perm-tag granted"><i class="fas fa-check-circle"></i>Follow-ups</span>
                            <span class="perm-tag granted"><i class="fas fa-check-circle"></i>Students</span>
                            <span class="perm-tag denied"><i class="fas fa-times-circle"></i>Applications</span>
                            <span class="perm-tag denied"><i class="fas fa-times-circle"></i>Reports</span>
                            <span class="perm-tag denied"><i class="fas fa-times-circle"></i>User Management</span>
                            <span class="perm-tag denied"><i class="fas fa-times-circle"></i>Settings</span>
                        </div>
                    </div>

                    <!-- Performance -->
                    <div class="detail-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle"><i class="fas fa-chart-line"></i></div>
                                <div class="section-title-text">
                                    <h3>Performance</h3>
                                    <p>Monthly counseling activity</p>
                                </div>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="performanceChart"></canvas>
                        </div>
                    </div>

                    <!-- Danger Zone -->
                    <div class="danger-zone">
                        <h3><i class="fas fa-exclamation-triangle"></i>Danger Zone</h3>
                        <p style="font-size: 14px; color: var(--on-surface-variant); margin-bottom: var(--spacing-lg)">These actions are irreversible. Please proceed with caution.</p>
                        <div class="danger-actions">
                            <button class="danger-btn"><i class="fas fa-ban"></i>Suspend Account</button>
                            <button class="danger-btn"><i class="fas fa-user-slash"></i>Deactivate</button>
                            <button class="danger-btn delete"><i class="fas fa-trash"></i>Delete Permanently</button>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <!-- Account Info -->
                    <div class="detail-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle"><i class="fas fa-lock"></i></div>
                                <div class="section-title-text">
                                    <h3>Account</h3>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex flex-column gap-3">
                            <div class="info-item"><span class="info-label">Role</span><span class="info-value"><span style="display: inline-flex; align-items: center; gap: 6px; padding: 4px 12px; background: rgba(34,197,94,.1); color: var(--success); border-radius: var(--radius-full); font-size: 13px; font-weight: 600"><i class="fas fa-headset"></i> Senior Counselor</span></span></div>
                            <div class="info-item"><span class="info-label">Status</span><span class="info-value"><span style="display: inline-flex; align-items: center; gap: 6px; padding: 4px 12px; background: rgba(34,197,94,.1); color: var(--success); border-radius: var(--radius-full); font-size: 13px; font-weight: 600"><i class="fas fa-circle" style="font-size: 8px"></i> Active</span></span></div>
                            <div class="info-item"><span class="info-label">Last Login</span><span class="info-value">Today, 9:15 AM</span></div>
                            <div class="info-item"><span class="info-label">Login IP</span><span class="info-value">192.168.1.45</span></div>
                            <div class="info-item"><span class="info-label">Password Changed</span><span class="info-value">Nov 28, 2024</span></div>
                            <div class="info-item"><span class="info-label">2FA</span><span class="info-value" style="color: var(--success)"><i class="fas fa-check-circle"></i> Enabled</span></div>
                        </div>
                    </div>

                    <!-- Recent Activity -->
                    <div class="detail-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle"><i class="fas fa-history"></i></div>
                                <div class="section-title-text">
                                    <h3>Recent Activity</h3>
                                </div>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon" style="background: rgba(34,197,94,.1); color: var(--success)"><i class="fas fa-phone"></i></div>
                            <div class="activity-content">
                                <p class="activity-title">Called Rajesh Kumar</p>
                                <p class="activity-time">Today, 11:30 AM</p>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon" style="background: rgba(79,70,229,.1); color: var(--primary)"><i class="fas fa-calendar-check"></i></div>
                            <div class="activity-content">
                                <p class="activity-title">Counseling session completed</p>
                                <p class="activity-time">Today, 10:00 AM</p>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon" style="background: rgba(0,81,213,.1); color: var(--info)"><i class="fas fa-sign-in-alt"></i></div>
                            <div class="activity-content">
                                <p class="activity-title">Logged in</p>
                                <p class="activity-time">Today, 9:15 AM</p>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon" style="background: rgba(245,158,11,.1); color: var(--warning)"><i class="fas fa-envelope"></i></div>
                            <div class="activity-content">
                                <p class="activity-title">Sent brochure to Priya</p>
                                <p class="activity-time">Yesterday, 4:30 PM</p>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="activity-icon" style="background: rgba(239,68,68,.1); color: var(--danger)"><i class="fas fa-sign-out-alt"></i></div>
                            <div class="activity-content">
                                <p class="activity-title">Logged out</p>
                                <p class="activity-time">Yesterday, 6:00 PM</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        document.getElementById('sidebarToggle').addEventListener('click', function () { document.getElementById('sidebar').classList.toggle('collapsed'); document.getElementById('mainContent').classList.toggle('sidebar-collapsed') });

        const ctx = document.getElementById('performanceChart').getContext('2d');
        const grad1 = ctx.createLinearGradient(0, 0, 0, 250); grad1.addColorStop(0, 'rgba(79,70,229,.2)'); grad1.addColorStop(1, 'rgba(79,70,229,0)');
        const grad2 = ctx.createLinearGradient(0, 0, 0, 250); grad2.addColorStop(0, 'rgba(34,197,94,.2)'); grad2.addColorStop(1, 'rgba(34,197,94,0)');
        new Chart(ctx, { type: 'line', data: { labels: ['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'], datasets: [{ label: 'Sessions', data: [8, 12, 10, 14, 12, 15], borderColor: '#4f46e5', backgroundColor: grad1, borderWidth: 2, fill: true, tension: .4 }, { label: 'Conversions', data: [5, 8, 7, 10, 9, 11], borderColor: '#22C55E', backgroundColor: grad2, borderWidth: 2, fill: true, tension: .4 }] }, options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'top' } }, scales: { y: { beginAtZero: true, grid: { color: 'rgba(0,0,0,.05)' } }, x: { grid: { display: false } } } } });
    </script>
</asp:Content>
