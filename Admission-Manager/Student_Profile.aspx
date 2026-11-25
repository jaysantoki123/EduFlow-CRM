<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Student_Profile.aspx.cs" Inherits="EduFlow.Admission_Manager.Student_Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Student Profile | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
.profile-banner {
            height: 200px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-xl) var(--radius-xl) 0 0;
            position: relative;
        }

        .profile-banner-overlay {
            position: absolute;
            inset: 0;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='80' height='80'%3E%3Ccircle cx='40' cy='40' r='20' fill='none' stroke='rgba(255,255,255,0.05)' stroke-width='2'/%3E%3C/svg%3E");
        }

        .profile-header-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-top: none;
            border-radius: 0 0 var(--radius-xl) var(--radius-xl);
            padding: 0 var(--spacing-xl) var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            position: relative;
        }

        .profile-avatar-section {
            display: flex;
            gap: var(--spacing-xl);
            align-items: flex-end;
            margin-top: -48px;
        }

        .profile-avatar-wrapper {
            flex-shrink: 0;
        }

        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: 6px solid white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            font-weight: 700;
            color: white;
            box-shadow: var(--shadow-lg);
            position: relative;
        }

        .profile-status-badge {
            position: absolute;
            bottom: 4px;
            right: 4px;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: var(--success);
            border: 4px solid white;
        }

        .profile-info {
            flex: 1;
            padding-bottom: var(--spacing-md);
        }

        .profile-name {
            font-size: 28px;
            font-weight: 700;
            color: var(--on-surface);
            margin: 0 0 4px 0;
        }

        .profile-meta {
            display: flex;
            gap: var(--spacing-lg);
            flex-wrap: wrap;
            margin-bottom: var(--spacing-sm);
        }

        .profile-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            color: var(--on-surface-variant);
        }

        .profile-meta-item i { color: var(--primary); }

        .profile-actions {
            display: flex;
            gap: var(--spacing-sm);
            flex-shrink: 0;
            padding-bottom: var(--spacing-md);
        }

        /* Quick Stats */
        .quick-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .quick-stat-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            text-align: center;
            transition: all 0.3s ease;
        }

        .quick-stat-card:hover { transform: translateY(-4px); box-shadow: var(--shadow-md); }

        .quick-stat-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto var(--spacing-sm);
        }

        .quick-stat-value { font-size: 24px; font-weight: 700; margin: 0; }
        .quick-stat-label { font-size: 12px; color: var(--on-surface-variant); text-transform: uppercase; letter-spacing: 0.05em; margin-top: 4px; }

        /* Tabs */
        .profile-tabs {
            display: flex;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: 8px;
            gap: 4px;
            margin-bottom: var(--spacing-lg);
            overflow-x: auto;
        }

        .profile-tab {
            padding: 10px 20px;
            border: none;
            background: transparent;
            border-radius: var(--radius-lg);
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface-variant);
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .profile-tab:hover { background: var(--surface-container); }
        .profile-tab.active { background: var(--primary); color: white; }

        /* Section */
        .detail-section {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-lg);
            padding-bottom: var(--spacing-md);
            border-bottom: 2px solid var(--border-subtle);
        }

        .section-title-icon { display: flex; align-items: center; gap: 12px; }
        .section-icon-circle { width: 40px; height: 40px; background: linear-gradient(135deg, rgba(79,70,229,0.1), rgba(0,81,213,0.1)); border-radius: var(--radius-full); display: flex; align-items: center; justify-content: center; color: var(--primary); font-size: 18px; }
        .section-title-text h3 { font-size: 18px; font-weight: 600; margin: 0; }
        .section-title-text p { font-size: 12px; color: var(--on-surface-variant); margin: 0; }

        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: var(--spacing-lg); }
        .info-item { display: flex; flex-direction: column; gap: 6px; }
        .info-label { font-size: 12px; font-weight: 600; color: var(--on-surface-variant); text-transform: uppercase; letter-spacing: 0.05em; }
        .info-value { font-size: 15px; font-weight: 500; color: var(--on-surface); }
        .info-value.highlighted { color: var(--primary); font-weight: 600; }

        .chart-container { position: relative; height: 250px; }

        /* Activity Item */
        .activity-item {
            display: flex;
            gap: 12px;
            padding: 12px 0;
            border-bottom: 1px solid var(--border-subtle);
        }
        .activity-item:last-child { border-bottom: none; }

        .activity-icon {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            flex-shrink: 0;
        }

        .activity-content { flex: 1; }
        .activity-title { font-size: 14px; font-weight: 500; color: var(--on-surface); margin: 0; }
        .activity-time { font-size: 12px; color: var(--on-surface-variant); }

        @media (max-width: 768px) {
            .profile-avatar-section { flex-direction: column; align-items: center; text-align: center; }
            .profile-info { text-align: center; }
            .profile-meta { justify-content: center; }
            .profile-actions { justify-content: center; }
            .profile-avatar { width: 96px; height: 96px; font-size: 36px; margin-top: -48px; }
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

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
<main class="main-content" id="mainContent">
            <header class="topbar"><div class="topbar-left"><button class="sidebar-toggle" id="sidebarToggle" onclick="toggleSidebar()"><i class="fas fa-bars"></i></button></div><div class="topbar-right"><button class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button><button class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button></div></header>

            <div class="content-area">
                <div class="mb-3"><a href="<%= ResolveUrl("~/Admission-Manager/Student_List.aspx") %>" class="btn btn-secondary btn-sm"><i class="fas fa-arrow-left"></i> Back to Students</a></div>

                <!-- Profile Banner + Header -->
                <div class="profile-banner"><div class="profile-banner-overlay"></div></div>
                <div class="profile-header-card">
                    <div class="profile-avatar-section">
                        <div class="profile-avatar-wrapper"><div class="profile-avatar">PS<div class="profile-status-badge"></div></div></div>
                        <div class="profile-info">
                            <h1 class="profile-name">Priya Sharma</h1>
                            <div class="profile-meta">
                                <div class="profile-meta-item"><i class="fas fa-id-badge"></i> STU-2024-0347</div>
                                <div class="profile-meta-item"><i class="fas fa-book"></i> MBA Finance</div>
                                <div class="profile-meta-item"><i class="fas fa-calendar"></i> Batch 2024-2025</div>
                                <div class="profile-meta-item"><i class="fas fa-envelope"></i> priya.sharma@email.com</div>
                                <div class="profile-meta-item"><i class="fas fa-phone"></i> +91 98765 43211</div>
                            </div>
                        </div>
                        <div class="profile-actions">
                            <button class="btn btn-primary"><i class="fas fa-envelope"></i> Email</button>
                            <button class="btn btn-secondary"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-secondary" onclick="window.location.href="<%= ResolveUrl("~/Admission-Manager/Student-Details.aspx") %>""><i class="fas fa-eye"></i> Full Details</button>
                        </div>
                    </div>
                </div>

                <!-- Quick Stats -->
                <div class="quick-stats">
                    <div class="quick-stat-card"><div class="quick-stat-icon" style="background:rgba(79,70,229,0.1);color:var(--primary)"><i class="fas fa-percentage"></i></div><p class="quick-stat-value" style="color:var(--primary)">82%</p><p class="quick-stat-label">Overall Marks</p></div>
                    <div class="quick-stat-card"><div class="quick-stat-icon" style="background:rgba(34,197,94,0.1);color:var(--success)"><i class="fas fa-calendar-check"></i></div><p class="quick-stat-value" style="color:var(--success)">92%</p><p class="quick-stat-label">Attendance</p></div>
                    <div class="quick-stat-card"><div class="quick-stat-icon" style="background:rgba(0,81,213,0.1);color:var(--info)"><i class="fas fa-rupee-sign"></i></div><p class="quick-stat-value" style="color:var(--info)">₹4.1L</p><p class="quick-stat-label">Fee Paid</p></div>
                    <div class="quick-stat-card"><div class="quick-stat-icon" style="background:rgba(245,158,11,0.1);color:var(--warning)"><i class="fas fa-trophy"></i></div><p class="quick-stat-value" style="color:var(--warning)">12</p><p class="quick-stat-label">Rank</p></div>
                    <div class="quick-stat-card"><div class="quick-stat-icon" style="background:rgba(0,109,98,0.1);color:var(--tertiary)"><i class="fas fa-clock"></i></div><p class="quick-stat-value" style="color:var(--tertiary)">Sem 2</p><p class="quick-stat-label">Current</p></div>
                </div>

                <!-- Profile Tabs -->
                <div class="profile-tabs">
                    <button class="profile-tab active"><i class="fas fa-info-circle"></i> Overview</button>
                    <button class="profile-tab"><i class="fas fa-graduation-cap"></i> Academics</button>
                    <button class="profile-tab"><i class="fas fa-rupee-sign"></i> Fees</button>
                    <button class="profile-tab"><i class="fas fa-file-alt"></i> Documents</button>
                    <button class="profile-tab"><i class="fas fa-history"></i> Activity</button>
                </div>

                <div class="row g-3">
                    <div class="col-lg-8">
                        <!-- Personal Info -->
                        <div class="detail-section">
                            <div class="section-header"><div class="section-title-icon"><div class="section-icon-circle"><i class="fas fa-user"></i></div><div class="section-title-text"><h3>Personal Information</h3></div></div></div>
                            <div class="info-grid">
                                <div class="info-item"><span class="info-label">Full Name</span><span class="info-value">Priya Sharma</span></div>
                                <div class="info-item"><span class="info-label">Date of Birth</span><span class="info-value">Aug 22, 1999</span></div>
                                <div class="info-item"><span class="info-label">Gender</span><span class="info-value">Female</span></div>
                                <div class="info-item"><span class="info-label">Email</span><span class="info-value highlighted">priya.sharma@email.com</span></div>
                                <div class="info-item"><span class="info-label">Phone</span><span class="info-value highlighted">+91 98765 43211</span></div>
                                <div class="info-item"><span class="info-label">Address</span><span class="info-value">456 Park Avenue, Mumbai — 400002</span></div>
                                <div class="info-item"><span class="info-label">Guardian</span><span class="info-value">Mr. Ramesh Sharma (Father)</span></div>
                                <div class="info-item"><span class="info-label">Guardian Phone</span><span class="info-value">+91 98765 00100</span></div>
                            </div>
                        </div>

                        <!-- Academic Performance -->
                        <div class="detail-section">
                            <div class="section-header"><div class="section-title-icon"><div class="section-icon-circle"><i class="fas fa-chart-line"></i></div><div class="section-title-text"><h3>Academic Performance</h3><p>Semester-wise progress</p></div></div></div>
                            <div class="chart-container"><canvas id="performanceChart"></canvas></div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Admission Info -->
                        <div class="detail-section">
                            <div class="section-header"><div class="section-title-icon"><div class="section-icon-circle"><i class="fas fa-file-alt"></i></div><div class="section-title-text"><h3>Admission</h3></div></div></div>
                            <div class="d-flex flex-column gap-3">
                                <div class="info-item"><span class="info-label">Application ID</span><span class="info-value highlighted">#APP-2024-0090</span></div>
                                <div class="info-item"><span class="info-label">Enrolled On</span><span class="info-value">Jan 15, 2024</span></div>
                                <div class="info-item"><span class="info-label">Category</span><span class="info-value">General Merit</span></div>
                                <div class="info-item"><span class="info-label">Scholarship</span><span class="info-value" style="color:var(--success)">Merit — 20% Waiver</span></div>
                                <div class="info-item"><span class="info-label">Counselor</span><span class="info-value">Rahul Gupta</span></div>
                            </div>
                        </div>

                        <!-- Recent Activity -->
                        <div class="detail-section">
                            <div class="section-header"><div class="section-title-icon"><div class="section-icon-circle"><i class="fas fa-history"></i></div><div class="section-title-text"><h3>Recent Activity</h3></div></div></div>
                            <div class="activity-item"><div class="activity-icon" style="background:rgba(34,197,94,0.1);color:var(--success)"><i class="fas fa-rupee-sign"></i></div><div class="activity-content"><p class="activity-title">Semester 2 fee paid</p><p class="activity-time">Dec 10, 2024</p></div></div>
                            <div class="activity-item"><div class="activity-icon" style="background:rgba(79,70,229,0.1);color:var(--primary)"><i class="fas fa-graduation-cap"></i></div><div class="activity-content"><p class="activity-title">Sem 1 results declared — 82%</p><p class="activity-time">Nov 28, 2024</p></div></div>
                            <div class="activity-item"><div class="activity-icon" style="background:rgba(245,158,11,0.1);color:var(--warning)"><i class="fas fa-award"></i></div><div class="activity-content"><p class="activity-title">Awarded Merit Certificate</p><p class="activity-time">Nov 15, 2024</p></div></div>
                            <div class="activity-item"><div class="activity-icon" style="background:rgba(0,81,213,0.1);color:var(--info)"><i class="fas fa-book"></i></div><div class="activity-content"><p class="activity-title">Library card activated</p><p class="activity-time">Feb 1, 2024</p></div></div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
document.getElementById('sidebarToggle').addEventListener('click', function() { document.getElementById('sidebar').classList.toggle('collapsed'); document.getElementById('mainContent').classList.toggle('sidebar-collapsed'); });
        document.querySelectorAll('.profile-tab').forEach(tab => { tab.addEventListener('click', function() { document.querySelectorAll('.profile-tab').forEach(t => t.classList.remove('active')); this.classList.add('active'); }); });

        const ctx = document.getElementById('performanceChart').getContext('2d');
        const grad = ctx.createLinearGradient(0, 0, 0, 250);
        grad.addColorStop(0, 'rgba(79,70,229,0.2)');
        grad.addColorStop(1, 'rgba(79,70,229,0)');
        new Chart(ctx, {
            type: 'bar',
            data: { labels: ['Sem 1', 'Sem 2 (Ongoing)'], datasets: [{ label: 'Percentage', data: [82, 0], backgroundColor: ['#4f46e5', '#e2e8f0'], borderRadius: 8, borderSkipped: false }] },
            options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, max: 100, grid: { color: 'rgba(0,0,0,0.05)' } }, x: { grid: { display: false } } } }
        });
    </script>
</asp:Content>
