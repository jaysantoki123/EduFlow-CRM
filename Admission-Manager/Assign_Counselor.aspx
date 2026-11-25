<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Assign_Counselor.aspx.cs" Inherits="EduFlow.Admission_Manager.Assign_Counselor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
     <style>
        .assign-container {
            max-width: 900px;
            margin: 0 auto;
        }

        .inquiry-summary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-xl);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
            color: white;
        }

        .summary-content {
            display: flex;
            align-items: center;
            gap: var(--spacing-lg);
        }

        .summary-avatar {
            width: 64px;
            height: 64px;
            border-radius: var(--radius-full);
            background: rgba(255, 255, 255, 0.2);
            border: 3px solid rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: 700;
            flex-shrink: 0;
        }

        .summary-details {
            flex: 1;
        }

        .summary-name {
            font-size: 24px;
            font-weight: 700;
            margin: 0 0 8px 0;
        }

        .summary-meta {
            display: flex;
            gap: var(--spacing-lg);
            flex-wrap: wrap;
            font-size: 13px;
            opacity: 0.9;
        }

        .summary-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .assign-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
        }

        .assign-header {
            margin-bottom: var(--spacing-lg);
            padding-bottom: var(--spacing-md);
            border-bottom: 2px solid var(--border-subtle);
        }

        .assign-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 4px 0;
        }

        .assign-subtitle {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .search-box {
            position: relative;
            margin-bottom: var(--spacing-lg);
        }

        .search-box input {
            width: 100%;
            height: 48px;
            padding: 0 16px 0 48px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            font-size: 14px;
            background: white;
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--on-surface-variant);
            font-size: 18px;
        }

        .filter-tabs {
            display: flex;
            gap: var(--spacing-sm);
            margin-bottom: var(--spacing-lg);
            overflow-x: auto;
            padding-bottom: 8px;
        }

        .filter-tab {
            padding: 8px 16px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500;
            color: var(--on-surface);
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.2s ease;
        }

        .filter-tab:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .filter-tab.active {
            background: var(--primary);
            color: white;
            border-color: var(--primary);
        }

        .counselor-list {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-md);
        }

        .counselor-card {
            background: var(--surface-container-low);
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-xl);
            padding: var(--spacing-lg);
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
        }

        .counselor-card:hover {
            border-color: var(--primary);
            box-shadow: var(--shadow-md);
            transform: translateY(-2px);
        }

        .counselor-card.selected {
            border-color: var(--primary);
            background: rgba(79, 70, 229, 0.05);
        }

        .counselor-card.selected::after {
            content: '\f00c';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute;
            top: var(--spacing-md);
            right: var(--spacing-md);
            width: 32px;
            height: 32px;
            background: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
        }

        .counselor-header {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-md);
        }

        .counselor-avatar {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 20px;
            font-weight: 700;
            flex-shrink: 0;
        }

        .counselor-info {
            flex: 1;
        }

        .counselor-name {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 4px 0;
        }

        .counselor-role {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .counselor-availability {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            background: rgba(34, 197, 94, 0.1);
            color: var(--success);
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 500;
        }

        .counselor-availability.busy {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning);
        }

        .counselor-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
            gap: var(--spacing-md);
            padding-top: var(--spacing-md);
            border-top: 1px solid var(--border-subtle);
        }

        .stat-item {
            text-align: center;
        }

        .stat-value {
            font-size: 20px;
            font-weight: 700;
            color: var(--primary);
            display: block;
        }

        .stat-label {
            font-size: 11px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .counselor-tags {
            display: flex;
            gap: 6px;
            flex-wrap: wrap;
            margin-top: var(--spacing-sm);
        }

        .counselor-tag {
            padding: 4px 10px;
            background: rgba(79, 70, 229, 0.1);
            color: var(--primary);
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 500;
        }

        .assign-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-lg);
        }

        .empty-state {
            text-align: center;
            padding: var(--spacing-2xl);
            color: var(--on-surface-variant);
        }

        .empty-state i {
            font-size: 64px;
            color: var(--outline-variant);
            margin-bottom: var(--spacing-md);
        }

        @media (max-width: 768px) {
            .summary-content {
                flex-direction: column;
                text-align: center;
            }

            .summary-meta {
                flex-direction: column;
                gap: var(--spacing-sm);
            }

            .counselor-stats {
                grid-template-columns: repeat(2, 1fr);
            }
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
            <!-- Topbar -->
            <header class="topbar">
                 <div class="topbar-search">
     <i class="fas fa-search"></i>
     <input type="text" placeholder="Search applications, students...">
 </div>
            </header>

            <!-- Content Area -->
            <div class="content-area">
                <div class="assign-container">
                    <!-- Back Button -->
                    <div class="mb-3">
                        <a href="<%= ResolveUrl("~/Admission-Manager/Inquiry-Details.aspx") %>" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left"></i>
                            Back to Details
                        </a>
                    </div>

                    <!-- Inquiry Summary -->
                    <div class="inquiry-summary">
                        <div class="summary-content">
                            <div class="summary-avatar">RK</div>
                            <div class="summary-details">
                                <h2 class="summary-name">Assign Counselor to Rajesh Kumar</h2>
                                <div class="summary-meta">
                                    <div class="summary-meta-item">
                                        <i class="fas fa-hashtag"></i>
                                        <span>INQ-2024-001</span>
                                    </div>
                                    <div class="summary-meta-item">
                                        <i class="fas fa-book"></i>
                                        <span>B.Tech CSE</span>
                                    </div>
                                    <div class="summary-meta-item">
                                        <i class="fas fa-exclamation-circle"></i>
                                        <span>High Priority</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Assignment Card -->
                    <div class="assign-card">
                        <div class="assign-header">
                            <h3 class="assign-title">Select Counselor</h3>
                            <p class="assign-subtitle">Choose the best counselor based on availability and expertise</p>
                        </div>

                        <!-- Search Box -->
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" placeholder="Search counselors by name or expertise..." id="counselorSearch">
                        </div>

                        <!-- Filter Tabs -->
                        <div class="filter-tabs">
                            <button class="filter-tab active" data-filter="all">All Counselors</button>
                            <button class="filter-tab" data-filter="available">Available</button>
                            <button class="filter-tab" data-filter="experienced">Most Experienced</button>
                            <button class="filter-tab" data-filter="highest-rated">Highest Rated</button>
                        </div>

                        <!-- Counselor List -->
                        <div class="counselor-list" id="counselorList">
                            <div class="counselor-card" data-counselor-id="1">
                                <div class="counselor-header">
                                    <div class="counselor-avatar">SP</div>
                                    <div class="counselor-info">
                                        <h4 class="counselor-name">Sarah Patel</h4>
                                        <p class="counselor-role">Senior Counselor • 5 years experience</p>
                                    </div>
                                    <span class="counselor-availability">
                                        <i class="fas fa-circle"></i> Available
                                    </span>
                                </div>

                                <div class="counselor-tags">
                                    <span class="counselor-tag">Engineering</span>
                                    <span class="counselor-tag">Technology</span>
                                    <span class="counselor-tag">Career Guidance</span>
                                </div>

                                <div class="counselor-stats">
                                    <div class="stat-item">
                                        <span class="stat-value">45</span>
                                        <span class="stat-label">Conversions</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">72%</span>
                                        <span class="stat-label">Success Rate</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">18</span>
                                        <span class="stat-label">Active Leads</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">4.8</span>
                                        <span class="stat-label">Rating</span>
                                    </div>
                                </div>
                            </div>

                            <div class="counselor-card" data-counselor-id="2">
                                <div class="counselor-header">
                                    <div class="counselor-avatar">RG</div>
                                    <div class="counselor-info">
                                        <h4 class="counselor-name">Rahul Gupta</h4>
                                        <p class="counselor-role">Counselor • 3 years experience</p>
                                    </div>
                                    <span class="counselor-availability">
                                        <i class="fas fa-circle"></i> Available
                                    </span>
                                </div>

                                <div class="counselor-tags">
                                    <span class="counselor-tag">Business</span>
                                    <span class="counselor-tag">Management</span>
                                    <span class="counselor-tag">MBA</span>
                                </div>

                                <div class="counselor-stats">
                                    <div class="stat-item">
                                        <span class="stat-value">38</span>
                                        <span class="stat-label">Conversions</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">68%</span>
                                        <span class="stat-label">Success Rate</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">22</span>
                                        <span class="stat-label">Active Leads</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">4.6</span>
                                        <span class="stat-label">Rating</span>
                                    </div>
                                </div>
                            </div>

                            <div class="counselor-card" data-counselor-id="3">
                                <div class="counselor-header">
                                    <div class="counselor-avatar">MP</div>
                                    <div class="counselor-info">
                                        <h4 class="counselor-name">Meera Patil</h4>
                                        <p class="counselor-role">Senior Counselor • 4 years experience</p>
                                    </div>
                                    <span class="counselor-availability busy">
                                        <i class="fas fa-circle"></i> Busy
                                    </span>
                                </div>

                                <div class="counselor-tags">
                                    <span class="counselor-tag">Science</span>
                                    <span class="counselor-tag">Research</span>
                                    <span class="counselor-tag">Scholarships</span>
                                </div>

                                <div class="counselor-stats">
                                    <div class="stat-item">
                                        <span class="stat-value">32</span>
                                        <span class="stat-label">Conversions</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">70%</span>
                                        <span class="stat-label">Success Rate</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">28</span>
                                        <span class="stat-label">Active Leads</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">4.7</span>
                                        <span class="stat-label">Rating</span>
                                    </div>
                                </div>
                            </div>

                            <div class="counselor-card" data-counselor-id="4">
                                <div class="counselor-header">
                                    <div class="counselor-avatar">VK</div>
                                    <div class="counselor-info">
                                        <h4 class="counselor-name">Vikram Kumar</h4>
                                        <p class="counselor-role">Counselor • 2 years experience</p>
                                    </div>
                                    <span class="counselor-availability">
                                        <i class="fas fa-circle"></i> Available
                                    </span>
                                </div>

                                <div class="counselor-tags">
                                    <span class="counselor-tag">Arts</span>
                                    <span class="counselor-tag">Humanities</span>
                                    <span class="counselor-tag">Design</span>
                                </div>

                                <div class="counselor-stats">
                                    <div class="stat-item">
                                        <span class="stat-value">28</span>
                                        <span class="stat-label">Conversions</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">65%</span>
                                        <span class="stat-label">Success Rate</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">15</span>
                                        <span class="stat-label">Active Leads</span>
                                    </div>
                                    <div class="stat-item">
                                        <span class="stat-value">4.5</span>
                                        <span class="stat-label">Rating</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Actions -->
                        <div class="assign-actions">
                            <a href="<%= ResolveUrl("~/Admission-Manager/Inquiry-Details.aspx") %>" class="btn btn-secondary">
                                <i class="fas fa-times"></i> Cancel
                            </a>
                            <button class="btn btn-primary" id="assignButton" disabled>
                                <i class="fas fa-check"></i> Assign Counselor
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </main>
</asp:Content>
