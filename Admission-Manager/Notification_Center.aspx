<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Notification_Center.aspx.cs" Inherits="EduFlow.Admission_Manager.Notification_Center" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Notification Center | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
.notification-layout{max-width:900px;margin:0 auto}

        /* Header */
        .notif-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:var(--spacing-lg);flex-wrap:wrap;gap:var(--spacing-md)}
        .notif-header-left h1{font-size:28px;font-weight:700;margin:0 0 4px}
        .notif-header-left p{font-size:14px;color:var(--on-surface-variant);margin:0}
        .notif-header-right{display:flex;gap:var(--spacing-sm)}

        /* Stats Strip */
        .notif-stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:var(--spacing-md);margin-bottom:var(--spacing-lg)}
        .notif-stat{background:rgba(255,255,255,.8);backdrop-filter:blur(12px);border-radius:var(--radius-xl);border:1px solid var(--border-subtle);padding:var(--spacing-md);text-align:center}
        .notif-stat-value{font-size:24px;font-weight:700;margin:0}
        .notif-stat-label{font-size:11px;color:var(--on-surface-variant);text-transform:uppercase;letter-spacing:.05em;margin-top:2px}

        /* Tabs */
        .notif-tabs{display:flex;background:rgba(255,255,255,.8);backdrop-filter:blur(12px);border-radius:var(--radius-xl);border:1px solid var(--border-subtle);padding:8px;gap:4px;margin-bottom:var(--spacing-lg);overflow-x:auto}
        .notif-tab{padding:10px 20px;border:none;background:transparent;border-radius:var(--radius-lg);font-size:14px;font-weight:500;color:var(--on-surface-variant);cursor:pointer;white-space:nowrap;transition:all .2s;display:flex;align-items:center;gap:8px}
        .notif-tab:hover{background:var(--surface-container)}
        .notif-tab.active{background:var(--primary);color:white}
        .notif-tab-count{display:inline-flex;min-width:22px;height:22px;padding:0 6px;border-radius:var(--radius-full);font-size:11px;font-weight:600;align-items:center;justify-content:center;background:rgba(255,255,255,.2)}
        .notif-tab:not(.active) .notif-tab-count{background:var(--surface-container-high);color:var(--on-surface-variant)}

        /* Notification List */
        .notif-list{display:flex;flex-direction:column;gap:var(--spacing-sm)}

        .notif-card{background:rgba(255,255,255,.8);backdrop-filter:blur(12px);border-radius:var(--radius-xl);border:1px solid var(--border-subtle);padding:var(--spacing-lg);display:flex;gap:var(--spacing-md);transition:all .3s;cursor:pointer;position:relative}
        .notif-card:hover{box-shadow:var(--shadow-md);transform:translateX(4px)}
        .notif-card.unread{border-left:4px solid var(--primary);background:rgba(79,70,229,.03)}
        .notif-card.unread::after{content:'';position:absolute;top:var(--spacing-lg);right:var(--spacing-lg);width:10px;height:10px;border-radius:50%;background:var(--primary)}

        .notif-icon{width:48px;height:48px;border-radius:var(--radius-full);display:flex;align-items:center;justify-content:center;font-size:20px;flex-shrink:0}
        .notif-icon.inquiry{background:rgba(79,70,229,.1);color:var(--primary)}
        .notif-icon.application{background:rgba(34,197,94,.1);color:var(--success)}
        .notif-icon.followup{background:rgba(245,158,11,.1);color:var(--warning)}
        .notif-icon.counseling{background:rgba(0,81,213,.1);color:var(--info)}
        .notif-icon.system{background:rgba(119,117,135,.1);color:var(--outline)}
        .notif-icon.alert{background:rgba(239,68,68,.1);color:var(--danger)}
        .notif-icon.payment{background:rgba(0,109,98,.1);color:var(--tertiary)}

        .notif-content{flex:1}
        .notif-title{font-size:15px;font-weight:600;color:var(--on-surface);margin:0 0 4px}
        .notif-card.unread .notif-title{font-weight:700}
        .notif-desc{font-size:13px;color:var(--on-surface-variant);margin:0 0 8px;line-height:1.5}
        .notif-meta{display:flex;gap:var(--spacing-md);align-items:center;flex-wrap:wrap}
        .notif-time{font-size:12px;color:var(--on-surface-variant);display:flex;align-items:center;gap:4px}
        .notif-time i{font-size:12px}
        .notif-tag{padding:2px 10px;border-radius:var(--radius-full);font-size:11px;font-weight:600}
        .notif-tag.inquiry{background:rgba(79,70,229,.1);color:var(--primary)}
        .notif-tag.application{background:rgba(34,197,94,.1);color:var(--success)}
        .notif-tag.followup{background:rgba(245,158,11,.1);color:var(--warning)}
        .notif-tag.counseling{background:rgba(0,81,213,.1);color:var(--info)}
        .notif-tag.system{background:rgba(119,117,135,.1);color:var(--outline)}
        .notif-tag.alert{background:rgba(239,68,68,.1);color:var(--danger)}
        .notif-tag.payment{background:rgba(0,109,98,.1);color:var(--tertiary)}

        .notif-actions{display:flex;flex-direction:column;gap:4px;flex-shrink:0;align-items:center;justify-content:center}
        .notif-action-btn{width:32px;height:32px;border:none;background:transparent;color:var(--on-surface-variant);cursor:pointer;border-radius:var(--radius-md);display:flex;align-items:center;justify-content:center;transition:all .2s}
        .notif-action-btn:hover{background:var(--surface-container);color:var(--primary)}
        .notif-action-btn.delete:hover{color:var(--danger)}

        /* Date Separator */
        .date-separator{display:flex;align-items:center;gap:var(--spacing-md);margin:var(--spacing-md) 0}
        .date-separator::before,.date-separator::after{content:'';flex:1;height:1px;background:var(--border-subtle)}
        .date-separator-text{font-size:12px;font-weight:600;color:var(--on-surface-variant);text-transform:uppercase;letter-spacing:.05em;white-space:nowrap}

        /* Empty State */
        .empty-state{text-align:center;padding:var(--spacing-2xl);color:var(--on-surface-variant)}
        .empty-state i{font-size:80px;color:var(--outline-variant);margin-bottom:var(--spacing-md)}
        .empty-state h3{font-size:18px;font-weight:600;margin:0 0 8px}
        .empty-state p{font-size:14px;margin:0}

        @media(max-width:768px){.notif-card{flex-direction:column}.notif-actions{flex-direction:row;justify-content:flex-start}}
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
<form id="formNotifCenter" runat="server">
<main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-left">
                    <button type="button" class="sidebar-toggle" id="sidebarToggle" onclick="toggleSidebar()"><i class="fas fa-bars"></i></button>
                </div>
                <div class="topbar-right">
                    <button type="button" class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button>
                    <button type="button" class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button>
                </div>
            </header>

            <div class="content-area">
                <div class="notification-layout">
                    <!-- Header -->
                    <div class="notif-header">
                        <div class="notif-header-left"><h1><i class="fas fa-bell" style="color:var(--primary);margin-right:8px"></i>Notifications</h1><p>Stay updated with all activities and alerts</p></div>
                        <div class="notif-header-right">
                            <button type="button" class="btn btn-secondary" onclick="markAllRead()"><i class="fas fa-check-double"></i> Mark All Read</button>
                        </div>
                    </div>

                    <!-- Stats -->
                    <div class="notif-stats">
                        <div class="notif-stat"><p class="notif-stat-value" style="color:var(--primary)"><asp:Literal ID="litTotalNotifCount" runat="server">0</asp:Literal></p><p class="notif-stat-label">Total</p></div>
                        <div class="notif-stat"><p class="notif-stat-value" style="color:var(--danger)"><asp:Literal ID="litUnreadNotifCount" runat="server">0</asp:Literal></p><p class="notif-stat-label">Unread</p></div>
                        <div class="notif-stat"><p class="notif-stat-value" style="color:var(--success)"><asp:Literal ID="litReadNotifCount" runat="server">0</asp:Literal></p><p class="notif-stat-label">Read</p></div>
                        <div class="notif-stat"><p class="notif-stat-value" style="color:var(--warning)"><asp:Literal ID="litActionNeededCount" runat="server">0</asp:Literal></p><p class="notif-stat-label">Action Needed</p></div>
                    </div>

                    <!-- Tabs -->
                    <div class="notif-tabs">
                        <a href="Notification_Center.aspx" class="notif-tab active"><i class="fas fa-inbox"></i> All</a>
                        <a href="Notification_Center.aspx?filter=unread" class="notif-tab"><i class="fas fa-circle" style="font-size:8px;color:var(--primary)"></i> Unread</a>
                        <a href="Notification_Center.aspx?filter=inquiry" class="notif-tab"><i class="fas fa-clipboard-list"></i> Inquiries</a>
                        <a href="Notification_Center.aspx?filter=application" class="notif-tab"><i class="fas fa-file-alt"></i> Applications</a>
                        <a href="Notification_Center.aspx?filter=counseling" class="notif-tab"><i class="fas fa-calendar"></i> Counseling</a>
                        <a href="Notification_Center.aspx?filter=system" class="notif-tab"><i class="fas fa-cog"></i> System</a>
                    </div>

                    <!-- Notification List -->
                    <div class="notif-list">
                        <asp:Repeater ID="rptNotificationList" runat="server">
                            <ItemTemplate>
                                <div class='<%# "notif-card " + (Convert.ToBoolean(Eval("IsUnread")) ? "unread" : "") %>'>
                                    <div class='<%# "notif-icon " + Eval("CategoryClass") %>'><i class='<%# Eval("IconClass") %>'></i></div>
                                    <div class="notif-content">
                                        <p class="notif-title"><%# Eval("Title") %></p>
                                        <p class="notif-desc"><%# Eval("Description") %></p>
                                        <div class="notif-meta">
                                            <span class="notif-time"><i class="far fa-clock"></i> <%# Eval("TimeAgo") %></span>
                                            <span class='<%# "notif-tag " + Eval("CategoryClass") %>'><%# Eval("Tag") %></span>
                                        </div>
                                    </div>
                                    <div class="notif-actions">
                                        <button type="button" class="notif-action-btn" title="Mark as Read"><i class="fas fa-check"></i></button>
                                        <button type="button" class="notif-action-btn delete" title="Dismiss"><i class="fas fa-trash"></i></button>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </main>
</form>

    <script type="text/javascript">
        var sidebarToggle = document.getElementById('sidebarToggle');
        if (sidebarToggle) {
            sidebarToggle.addEventListener('click', function () {
                var sb = document.getElementById('sidebar');
                var mc = document.getElementById('mainContent');
                if (sb) sb.classList.toggle('collapsed');
                if (mc) mc.classList.toggle('sidebar-collapsed');
            });
        }

        // Tab switching
        document.querySelectorAll('.notif-tab').forEach(function (tab) {
            tab.addEventListener('click', function (e) {
                document.querySelectorAll('.notif-tab').forEach(function (t) { t.classList.remove('active'); });
                var target = e.currentTarget;
                if (target) target.classList.add('active');
            });
        });

        // Mark all read
        function markAllRead() {
            document.querySelectorAll('.notif-card.unread').forEach(function (card) {
                card.classList.remove('unread');
            });
            alert('All notifications marked as read');
        }

        // Individual mark as read
        document.querySelectorAll('.notif-action-btn:not(.delete)').forEach(function (btn) {
            btn.addEventListener('click', function (e) {
                e.stopPropagation();
                var el = e.currentTarget;
                if (el) {
                    var card = el.closest('.notif-card');
                    if (card) card.classList.remove('unread');
                }
            });
        });

        // Delete
        document.querySelectorAll('.notif-action-btn.delete').forEach(function (btn) {
            btn.addEventListener('click', function (e) {
                e.stopPropagation();
                var el = e.currentTarget;
                if (el) {
                    var card = el.closest('.notif-card');
                    if (card) {
                        card.style.opacity = '0';
                        card.style.transform = 'translateX(100px)';
                        setTimeout(function () { card.remove(); }, 300);
                    }
                }
            });
        });
    </script>
</asp:Content>
