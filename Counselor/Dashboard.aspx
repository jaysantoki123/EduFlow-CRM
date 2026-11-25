<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduFlow.Counselor.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .calendar-container {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
        }

        .calendar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-lg);
        }

        .calendar-nav {
            display: flex;
            gap: 8px;
        }

            .calendar-nav button {
                width: 32px;
                height: 32px;
                border: none;
                background: var(--surface-container);
                border-radius: var(--radius-md);
                cursor: pointer;
                transition: all 0.2s ease;
            }

                .calendar-nav button:hover {
                    background: var(--primary);
                    color: white;
                }

        .appointment-card {
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.05) 0%, rgba(0, 81, 213, 0.05) 100%);
            border-left: 4px solid var(--primary);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-md);
            transition: all 0.2s ease;
        }

            .appointment-card:hover {
                transform: translateX(4px);
                box-shadow: var(--shadow-md);
            }

        .appointment-time {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: var(--primary);
            color: white;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .appointment-student {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 8px 0 4px 0;
        }

        .appointment-details {
            font-size: 13px;
            color: var(--on-surface-variant);
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .lead-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-sm);
            transition: all 0.2s ease;
        }

            .lead-card:hover {
                box-shadow: var(--shadow-md);
            }

        .lead-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
        }

        .lead-priority {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            flex-shrink: 0;
        }

            .lead-priority.high {
                background: var(--danger);
            }

            .lead-priority.medium {
                background: var(--warning);
            }

            .lead-priority.low {
                background: var(--success);
            }

        .performance-metric {
            text-align: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
        }

        .metric-value {
            font-size: 32px;
            font-weight: 700;
            color: var(--primary);
            margin: 8px 0 4px 0;
        }

        .metric-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            font-weight: 500;
        }

        .metric-change {
            font-size: 11px;
            margin-top: 4px;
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
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search leads, students...">
                </div>
            </div>
            <div class="topbar-right">
                <button class="topbar-icon-btn">
                    <i class="fas fa-bell"></i>
                    <span class="badge"></span>
                </button>
                <button class="topbar-icon-btn">
                    <i class="fas fa-envelope"></i>
                    <span class="badge"></span>
                </button>
                <button class="topbar-icon-btn">
                    <i class="fas fa-user-circle"></i>
                </button>
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1">Good Morning, Counselor!</h1>
                    <p class="text-muted">You have 5 counseling sessions today and 12 follow-ups pending.</p>
                </div>
            </div>

            <!-- Performance Metrics -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Today's Sessions</div>
                        <div class="metric-value">5</div>
                        <div class="metric-change text-success">
                            <i class="fas fa-arrow-up"></i>2 more than yesterday
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">This Month</div>
                        <div class="metric-value">45</div>
                        <div class="metric-change text-success">
                            <i class="fas fa-arrow-up"></i>15% increase
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Conversion Rate</div>
                        <div class="metric-value">72%</div>
                        <div class="metric-change text-success">
                            <i class="fas fa-arrow-up"></i>Above target
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="performance-metric">
                        <div class="metric-label">Active Leads</div>
                        <div class="metric-value">18</div>
                        <div class="metric-change text-muted">
                            <i class="fas fa-minus"></i>No change
                        </div>
                    </div>
                </div>
            </div>

            <!-- Main Content Grid -->
            <div class="row g-3">
                <div class="col-lg-8">
                    <!-- Today's Schedule -->
                    <div class="glass-card mb-3">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">Today's Schedule</h3>
                                <p class="card-subtitle">December 16, 2024</p>
                            </div>
                          
                        </div>

                        <div class="appointment-card">
                            <span class="appointment-time">
                                <i class="fas fa-clock"></i>10:00 AM - 11:00 AM
                            </span>
                            <p class="appointment-student">Neha Patel</p>
                            <div class="appointment-details">
                                <span><i class="fas fa-book"></i>B.Tech CSE</span>
                                <span><i class="fas fa-phone"></i>+91 98765 43210</span>
                                <span><i class="fas fa-video"></i>Online</span>
                            </div>
                            <div class="mt-2">
                                <button class="btn btn-sm btn-primary">Join Meeting</button>
                                <button class="btn btn-sm btn-secondary">Reschedule</button>
                            </div>
                        </div>

                        <div class="appointment-card" style="border-left-color: var(--success);">
                            <span class="appointment-time" style="background: var(--success);">
                                <i class="fas fa-clock"></i>02:00 PM - 03:00 PM
                            </span>
                            <p class="appointment-student">Vikram Singh</p>
                            <div class="appointment-details">
                                <span><i class="fas fa-book"></i>MBA Finance</span>
                                <span><i class="fas fa-phone"></i>+91 98765 43211</span>
                                <span><i class="fas fa-map-marker-alt"></i>Office</span>
                            </div>
                            <div class="mt-2">
                                <a class="btn btn-sm btn-secondary" href="<%= ResolveUrl("~/Counselor/Application_Details.aspx") %>">View Details</a>
                            </div>
                        </div>

                        <div class="appointment-card" style="border-left-color: var(--warning);">
                            <span class="appointment-time" style="background: var(--warning);">
                                <i class="fas fa-clock"></i>04:00 PM - 05:00 PM
                            </span>
                            <p class="appointment-student">Anjali Sharma</p>
                            <div class="appointment-details">
                                <span><i class="fas fa-book"></i>BCA</span>
                                <span><i class="fas fa-phone"></i>+91 98765 43212</span>
                                <span><i class="fas fa-video"></i>Online</span>
                            </div>
                            <div class="mt-2">
                                <button class="btn btn-sm btn-primary">Join Meeting</button>
                                <button class="btn btn-sm btn-secondary">View Details</button>
                            </div>
                        </div>
                    </div>

                    <!-- Follow-ups -->
                    <div class="glass-card">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">Pending Follow-ups</h3>
                                <p class="card-subtitle">12 leads require follow-up</p>
                            </div>
                            <a href="<%: ResolveUrl("~/Counselor/Followups") %>" class="btn btn-sm btn-secondary">View All</a>
                        </div>
                        <div class="table-container">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>Name</th>
                                        <th>Course Interest</th>
                                        <th>Last Contact</th>
                                        <th>Priority</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="user-avatar">RP</div>
                                                <span>Rajesh Patel</span>
                                            </div>
                                        </td>
                                        <td>B.Tech ME</td>
                                        <td>2 days ago</td>
                                        <td><span class="badge badge-danger">High</span></td>
                                        <td>
                                           
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="user-avatar">SK</div>
                                                <span>Sneha Kapoor</span>
                                            </div>
                                        </td>
                                        <td>MBA Marketing</td>
                                        <td>1 day ago</td>
                                        <td><span class="badge badge-warning">Medium</span></td>
                                        <td>
                                            
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="user-avatar">AM</div>
                                                <span>Amit Mehta</span>
                                            </div>
                                        </td>
                                        <td>B.Sc Physics</td>
                                        <td>3 hours ago</td>
                                        <td><span class="badge badge-success">Low</span></td>
                                        <td>
                                           
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <!-- Hot Leads -->
                    <div class="glass-card mb-3">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">Hot Leads</h3>
                                <p class="card-subtitle">Highly interested prospects</p>
                            </div>
                        </div>

                        <div class="lead-card">
                            <div class="lead-header">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="lead-priority high"></div>
                                    <div>
                                        <p style="margin: 0; font-weight: 600; font-size: 14px;">Karan Malhotra</p>
                                        <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">B.Tech CSE</p>
                                    </div>
                                </div>
                                <span class="badge badge-danger">Hot</span>
                            </div>
                            <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0 0 8px 0;">
                                <i class="fas fa-phone"></i>+91 98765 43220
                            </p>
                            <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0;">
                                Last contact: 2 hours ago
                            </p>
                            
                        </div>

                        <div class="lead-card">
                            <div class="lead-header">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="lead-priority high"></div>
                                    <div>
                                        <p style="margin: 0; font-weight: 600; font-size: 14px;">Divya Reddy</p>
                                        <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">MBA Finance</p>
                                    </div>
                                </div>
                                <span class="badge badge-danger">Hot</span>
                            </div>
                            <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0 0 8px 0;">
                                <i class="fas fa-phone"></i>+91 98765 43221
                            </p>
                            <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0;">
                                Last contact: 5 hours ago
                            </p>
                            
                        </div>

                        <div class="lead-card">
                            <div class="lead-header">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="lead-priority medium"></div>
                                    <div>
                                        <p style="margin: 0; font-weight: 600; font-size: 14px;">Suresh Kumar</p>
                                        <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">BCA</p>
                                    </div>
                                </div>
                                <span class="badge badge-warning">Warm</span>
                            </div>
                            <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0 0 8px 0;">
                                <i class="fas fa-phone"></i>+91 98765 43222
                            </p>
                            <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0;">
                                Last contact: 1 day ago
                            </p>
                            <button class="btn btn-sm btn-secondary w-100 mt-2">
                                <i class="fas fa-envelope"></i>Send Email
                            </button>
                        </div>
                    </div>

                    <!-- Quick Stats -->
                    <div class="glass-card">
                        <div class="card-header">
                            <div>
                                <h3 class="card-title">This Week</h3>
                                <p class="card-subtitle">Your performance summary</p>
                            </div>
                        </div>
                        <div>
                            <div class="d-flex justify-content-between align-items-center mb-3 pb-3" style="border-bottom: 1px solid var(--border-subtle);">
                                <div>
                                    <p style="margin: 0; font-size: 14px; font-weight: 500;">Calls Made</p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Total outbound calls</p>
                                </div>
                                <div class="stats-value" style="font-size: 24px; color: var(--primary);">84</div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mb-3 pb-3" style="border-bottom: 1px solid var(--border-subtle);">
                                <div>
                                    <p style="margin: 0; font-size: 14px; font-weight: 500;">Conversions</p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Leads to admissions</p>
                                </div>
                                <div class="stats-value" style="font-size: 24px; color: var(--success);">12</div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <p style="margin: 0; font-size: 14px; font-weight: 500;">Avg. Session</p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Per counseling session</p>
                                </div>
                                <div class="stats-value" style="font-size: 24px; color: var(--info);">45m</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>


    <script>
// Sidebar Toggle
const sidebarToggle = document.getElementById('sidebarToggle');
const sidebar = document.getElementById('sidebar');
const mainContent = document.getElementById('mainContent');

sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('collapsed');
    mainContent.classList.toggle('sidebar-collapsed');
});
    </script>
</asp:Content>
