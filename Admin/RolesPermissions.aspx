<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="RolesPermissions.aspx.cs" Inherits="EduFlow.Admin.RolesPermissions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Role Cards */
        .role-cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .role-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 2px solid var(--border-subtle);
            overflow: hidden;
            transition: all 0.3s ease;
            cursor: pointer;
        }

            .role-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
            }

            .role-card.active {
                border-color: var(--primary);
            }

        .role-card-stripe {
            height: 6px;
        }

            .role-card-stripe.admin {
                background: linear-gradient(90deg, var(--primary), var(--primary-dark));
            }

            .role-card-stripe.manager {
                background: linear-gradient(90deg, var(--info), #0041a8);
            }

            .role-card-stripe.counselor {
                background: linear-gradient(90deg, var(--success), #16a34a);
            }

            .role-card-stripe.staff {
                background: linear-gradient(90deg, var(--warning), #d97706);
            }

            .role-card-stripe.viewer {
                background: linear-gradient(90deg, var(--outline), #555);
            }

        .role-card-body {
            padding: var(--spacing-lg);
        }

        .role-card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: var(--spacing-md);
        }

        .role-icon-box {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
        }

            .role-icon-box.admin {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
            }

            .role-icon-box.manager {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

            .role-icon-box.counselor {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .role-icon-box.staff {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

            .role-icon-box.viewer {
                background: rgba(119, 117, 135, 0.1);
                color: var(--outline);
            }

        .role-card-actions {
            display: flex;
            gap: 4px;
        }

        .role-action-btn {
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
            transition: all 0.2s;
        }

            .role-action-btn:hover {
                background: var(--surface-container);
                color: var(--primary);
            }

            .role-action-btn.delete:hover {
                color: var(--danger);
            }

        .role-card-name {
            font-size: 18px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 4px;
        }

        .role-card-desc {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0 0 var(--spacing-md);
            line-height: 1.5;
        }

        .role-card-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: var(--spacing-md);
            border-top: 1px solid var(--border-subtle);
        }

        .role-user-count {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
        }

        .role-user-avatars {
            display: flex;
        }

        .role-user-mini {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            border: 2px solid white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            font-weight: 600;
            color: white;
            margin-left: -8px;
        }

            .role-user-mini:first-child {
                margin-left: 0;
            }

            .role-user-mini.admin {
                background: var(--primary);
            }

            .role-user-mini.manager {
                background: var(--info);
            }

            .role-user-mini.counselor {
                background: var(--success);
            }

            .role-user-mini.staff {
                background: var(--warning);
            }

            .role-user-mini.more {
                background: var(--surface-container-high);
                color: var(--on-surface-variant);
            }

        .permission-count-badge {
            padding: 3px 10px;
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 600;
        }

            .permission-count-badge.full {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .permission-count-badge.partial {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

            .permission-count-badge.limited {
                background: rgba(119, 117, 135, 0.1);
                color: var(--outline);
            }

        /* Permission Matrix */
        .matrix-section {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            margin-bottom: var(--spacing-lg);
        }

        .matrix-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .matrix-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .matrix-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.1), rgba(0, 81, 213, 0.1));
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 18px;
        }

        .matrix-title h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0;
        }

        .matrix-title p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .matrix-table-wrapper {
            overflow-x: auto;
        }

        .matrix-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 900px;
        }

            .matrix-table thead {
                background: var(--surface-container-low);
            }

            .matrix-table th {
                padding: 14px 16px;
                text-align: center;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                letter-spacing: 0.05em;
                border-bottom: 2px solid var(--border-subtle);
                white-space: nowrap;
            }

                .matrix-table th:first-child {
                    text-align: left;
                    min-width: 280px;
                    position: sticky;
                    left: 0;
                    background: var(--surface-container-low);
                    z-index: 2;
                }

            .matrix-table td {
                padding: 12px 16px;
                border-bottom: 1px solid var(--border-subtle);
                text-align: center;
                vertical-align: middle;
            }

                .matrix-table td:first-child {
                    text-align: left;
                    position: sticky;
                    left: 0;
                    background: white;
                    z-index: 1;
                }

            .matrix-table tbody tr:hover td {
                background: var(--surface-container-low);
            }

                .matrix-table tbody tr:hover td:first-child {
                    background: var(--surface-container-low);
                }

            .matrix-table tbody tr:last-child td {
                border-bottom: none;
            }

        /* Module Group Header */
        .module-group-row td {
            background: var(--surface-container-low) !important;
            padding: 10px 16px;
            font-size: 13px;
            font-weight: 700;
            color: var(--primary);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .module-name {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .module-icon {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-md);
            background: rgba(79, 70, 229, 0.08);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            flex-shrink: 0;
        }

        .module-label {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
        }

        .module-sub {
            font-size: 11px;
            color: var(--on-surface-variant);
        }

        /* Permission Checkboxes */
        .perm-check {
            width: 22px;
            height: 22px;
            border-radius: var(--radius-sm);
            cursor: pointer;
            accent-color: var(--primary);
        }

        .perm-badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 28px;
            height: 28px;
            border-radius: var(--radius-md);
            font-size: 13px;
        }

            .perm-badge.granted {
                background: rgba(34, 197, 94, 0.15);
                color: var(--success);
            }

            .perm-badge.denied {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

        /* Role Header Columns */
        .role-col-header {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 4px;
        }

        .role-col-icon {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            color: white;
        }

            .role-col-icon.admin {
                background: var(--primary);
            }

            .role-col-icon.manager {
                background: var(--info);
            }

            .role-col-icon.counselor {
                background: var(--success);
            }

            .role-col-icon.staff {
                background: var(--warning);
            }

            .role-col-icon.viewer {
                background: var(--outline);
            }

        .role-col-name {
            font-size: 11px;
            font-weight: 600;
        }

        /* Create Role Modal */
        .modal-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.5);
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
            max-width: 600px;
            width: 100%;
            box-shadow: var(--shadow-xl);
            animation: slideUp 0.3s ease;
            max-height: 90vh;
            overflow-y: auto;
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

        .modal-header {
            padding: var(--spacing-xl) var(--spacing-xl) var(--spacing-md);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            .modal-header h2 {
                font-size: 20px;
                font-weight: 700;
                margin: 0;
            }

        .modal-close {
            width: 36px;
            height: 36px;
            border: none;
            background: var(--surface-container);
            border-radius: var(--radius-full);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }

            .modal-close:hover {
                background: var(--danger);
                color: white;
            }

        .modal-body {
            padding: 0 var(--spacing-xl) var(--spacing-xl);
        }

        .form-group {
            margin-bottom: var(--spacing-lg);
        }

        .form-label {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: 8px;
            display: block;
        }

            .form-label.required::after {
                content: '*';
                color: var(--danger);
                margin-left: 4px;
            }

        .form-control, .form-select {
            height: 48px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 12px 16px;
            font-size: 14px;
            background: white;
            width: 100%;
        }

            .form-control:focus, .form-select:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        textarea.form-control {
            height: 80px;
            resize: vertical;
        }

        /* Color Picker */
        .color-picker-row {
            display: flex;
            gap: var(--spacing-sm);
            flex-wrap: wrap;
        }

        .color-option {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            cursor: pointer;
            border: 3px solid transparent;
            transition: all 0.2s;
        }

            .color-option:hover {
                transform: scale(1.1);
            }

            .color-option.selected {
                border-color: var(--on-surface);
                box-shadow: 0 0 0 2px white, 0 0 0 4px var(--on-surface);
            }

        /* Permission Checklist in Modal */
        .modal-permissions {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm);
            max-height: 300px;
            overflow-y: auto;
            padding-right: var(--spacing-sm);
        }

        .modal-perm-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: var(--spacing-sm) var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
        }

        .modal-perm-info {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
        }

        .modal-perm-icon {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-md);
            background: rgba(79, 70, 229, 0.08);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
        }

        .modal-perm-name {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
            margin: 0;
        }

        .perm-toggle-group {
            display: flex;
            gap: 4px;
        }

        .perm-toggle-btn {
            padding: 4px 10px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            font-size: 11px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }

            .perm-toggle-btn:hover {
                border-color: var(--primary);
            }

            .perm-toggle-btn.active.view {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
                border-color: var(--info);
            }

            .perm-toggle-btn.active.create {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
                border-color: var(--success);
            }

            .perm-toggle-btn.active.edit {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
                border-color: var(--warning);
            }

            .perm-toggle-btn.active.delete {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
                border-color: var(--danger);
            }

            .perm-toggle-btn.active.full {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
                border-color: var(--primary);
            }

        .modal-footer {
            padding: var(--spacing-md) var(--spacing-xl) var(--spacing-xl);
            display: flex;
            justify-content: flex-end;
            gap: var(--spacing-md);
        }

        /* Delete Modal */
        .delete-modal-card {
            background: white;
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            max-width: 480px;
            width: 100%;
            text-align: center;
            animation: slideUp 0.3s;
        }

        .delete-icon {
            width: 80px;
            height: 80px;
            border-radius: var(--radius-full);
            background: rgba(239, 68, 68, 0.1);
            color: var(--danger);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            margin: 0 auto var(--spacing-lg);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .role-cards-grid {
                grid-template-columns: 1fr;
            }

            .modal-card {
                max-height: 95vh;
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
    <form id="form1" runat="server">
        <asp:HiddenField ID="hfEditRoleId" runat="server" ClientIDMode="Static" Value="0" />
        <asp:HiddenField ID="hfDeleteRoleId" runat="server" ClientIDMode="Static" Value="0" />
        <asp:HiddenField ID="matrixData" runat="server" ClientIDMode="Static" Value="" />
        <asp:HiddenField ID="selectedRoleColor" runat="server" ClientIDMode="Static" Value="primary" />
        <asp:HiddenField ID="permissionData" runat="server" ClientIDMode="Static" Value="" />
        <asp:HiddenField ID="roleMode" runat="server" ClientIDMode="Static" Value="create" />
        <asp:Button ID="btnSaveMatrix" runat="server" ClientIDMode="Static" Style="display: none;" OnClick="btnSaveMatrix_Click" />

        <main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-left">
                </div>
                <div class="topbar-right">
                    <a href="<%= ResolveUrl("~/Admin/Profile.aspx") %>" class="topbar-icon-btn" title="My Profile"><i class="fas fa-user-circle"></i></a>
                </div>
            </header>

            <div class="content-area">
                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <h1 class="headline-lg mb-1">Roles & Permissions</h1>
                        <p class="text-muted">Define access levels, add custom roles, and manage permissions dynamically.</p>
                    </div>
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-primary" onclick="openCreateRoleModal('create')">
                            <i class="fas fa-plus"></i> Add New Role
                        </button>
                    </div>
                </div>

                <!-- Dynamic Role Cards -->
                <div class="role-cards-grid" id="rolesGrid">
                    <asp:Repeater ID="rptRoleCards" runat="server">
                        <ItemTemplate>
                            <div class='<%# "role-card role-card-" + Eval("id") + (Container.ItemIndex == 0 ? " active" : "") %>'
                                 data-role-id='<%# Eval("id") %>'
                                 data-role-name='<%# HttpUtility.HtmlAttributeEncode(Eval("role_name").ToString()) %>'
                                 data-role-desc='<%# HttpUtility.HtmlAttributeEncode(Eval("description").ToString()) %>'
                                 data-role-color='<%# Eval("color") %>'
                                 data-role-system='<%# Eval("is_system") %>'
                                 onclick="selectRoleCard(<%# Eval("id") %>)">
                                <div class='<%# "role-card-stripe " + Eval("color") %>'></div>
                                <div class="role-card-body">
                                    <div class="role-card-header">
                                        <div class='<%# "role-icon-box " + Eval("color") %>'>
                                            <i class='<%# GetRoleIcon(Eval("color"), Eval("role_name")) %>'></i>
                                        </div>
                                        <div class="role-card-actions">
                                            <button type="button" class="role-action-btn" title="Edit" 
                                                    onclick="event.stopPropagation(); editRoleFromCard(<%# Eval("id") %>);">
                                                <i class="fas fa-edit"></i>
                                            </button>
                                            <%# Convert.ToInt32(Eval("is_system")) == 0 ? 
                                                "<button type=\"button\" class=\"role-action-btn delete\" title=\"Delete\" onclick=\"event.stopPropagation(); deleteRoleFromCard(" + Eval("id") + ", '" + HttpUtility.JavaScriptStringEncode(Eval("role_name").ToString()) + "');\"><i class=\"fas fa-trash\"></i></button>" : "" %>
                                        </div>
                                    </div>
                                    <h3 class="role-card-name"><%# HttpUtility.HtmlEncode(Eval("role_name").ToString()) %></h3>
                                    <p class="role-card-desc"><%# HttpUtility.HtmlEncode(Eval("description").ToString()) %></p>
                                    <div class="role-card-meta">
                                        <div class="role-user-count">
                                            <span><i class="fas fa-users" style="margin-right: 5px;"></i><%# Eval("user_count") %> Users</span>
                                        </div>
                                        <span class='<%# "permission-count-badge " + (Convert.ToInt32(Eval("permission_count")) >= 25 ? "full" : (Convert.ToInt32(Eval("permission_count")) > 10 ? "partial" : "limited")) %>' id='<%# "role-badge-" + Eval("id") %>'>
                                            <%# Convert.ToInt32(Eval("permission_count")) >= 30 ? "All Permissions" : Eval("permission_count") + " Permissions" %>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Permission Matrix -->
                <div class="matrix-section">
                    <div class="matrix-header">
                        <div class="matrix-title">
                            <div class="matrix-icon"><i class="fas fa-table"></i></div>
                            <div>
                                <h3>Permission Matrix</h3>
                                <p>Manage and adjust module permissions for each role. Checkboxes reflect changes directly to the database.</p>
                            </div>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="button" class="btn btn-sm btn-primary" id="saveMatrixBtn" onclick="savePermissionMatrix()">
                                <i class="fas fa-save"></i> Save Changes
                            </button>
                        </div>
                    </div>

                    <div class="matrix-table-wrapper">
                        <table class="matrix-table" id="permissionMatrixTable">
                            <thead id="matrixHead">
                                <!-- Roles columns loaded by JavaScript -->
                            </thead>
                            <tbody id="matrixBody">
                                <!-- Permission rows loaded by JavaScript -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </main>

        <!-- Create / Edit Role Modal -->
        <div class="modal-overlay" id="roleModal">
            <div class="modal-card">
                <div class="modal-header">
                    <h2 id="roleModalTitle">Create New Role</h2>
                    <button type="button" class="modal-close" onclick="closeRoleModal()"><i class="fas fa-times"></i></button>
                </div>
                <div class="modal-body">
                    <div class="form-group">
                        <label class="form-label required" for="roleName">Role Name</label>
                        <asp:TextBox ID="roleName" runat="server" ClientIDMode="Static"
                            CssClass="form-control" MaxLength="50" placeholder="e.g., Marketing Manager" />
                        <asp:RequiredFieldValidator ID="rfvRoleName" runat="server"
                            ControlToValidate="roleName" ValidationGroup="RoleValidation"
                            ErrorMessage="Role name is required." CssClass="validation-error"
                            Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revRoleName" runat="server"
                            ControlToValidate="roleName" ValidationGroup="RoleValidation"
                            ValidationExpression="^[A-Za-z][A-Za-z0-9 &amp;_-]{1,49}$"
                            ErrorMessage="Role name must be 2-50 characters."
                            CssClass="validation-error" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label class="form-label required" for="roleDesc">Description</label>
                        <asp:TextBox ID="roleDesc" runat="server" ClientIDMode="Static"
                            CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="300"
                            placeholder="Describe this role's responsibilities..." />
                        <asp:RequiredFieldValidator ID="rfvRoleDesc" runat="server"
                            ControlToValidate="roleDesc" ValidationGroup="RoleValidation"
                            ErrorMessage="Role description is required." CssClass="validation-error"
                            Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revRoleDesc" runat="server"
                            ControlToValidate="roleDesc" ValidationGroup="RoleValidation"
                            ValidationExpression="^[\s\S]{5,300}$"
                            ErrorMessage="Description must be between 5 and 300 characters."
                            CssClass="validation-error" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Role Color</label>
                        <div class="color-picker-row">
                            <div class="color-option selected" style="background: var(--primary)" data-color="primary"></div>
                            <div class="color-option" style="background: var(--info)" data-color="info"></div>
                            <div class="color-option" style="background: var(--success)" data-color="success"></div>
                            <div class="color-option" style="background: var(--warning)" data-color="warning"></div>
                            <div class="color-option" style="background: var(--danger)" data-color="danger"></div>
                            <div class="color-option" style="background: var(--tertiary)" data-color="tertiary"></div>
                            <div class="color-option" style="background: #8b5cf6" data-color="purple"></div>
                            <div class="color-option" style="background: #ec4899" data-color="pink"></div>
                        </div>
                        <asp:CustomValidator ID="cvRoleColor" runat="server"
                            ValidationGroup="RoleValidation" OnServerValidate="cvRoleColor_ServerValidate"
                            ValidateEmptyText="true" ErrorMessage="Select a role color."
                            CssClass="validation-error" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <label class="form-label mb-0">Permissions</label>
                            <div class="d-flex gap-2">
                                <button type="button" class="btn btn-xs btn-outline-secondary" onclick="toggleAllModalPerms(true)" style="font-size:11px; padding:2px 8px; border-radius:4px; border:1px solid #ccc; background:#fff; cursor:pointer;">Select All</button>
                                <button type="button" class="btn btn-xs btn-outline-secondary" onclick="toggleAllModalPerms(false)" style="font-size:11px; padding:2px 8px; border-radius:4px; border:1px solid #ccc; background:#fff; cursor:pointer;">Clear All</button>
                            </div>
                        </div>
                        <div class="modal-permissions" id="modalPermissionsList">
                            <!-- Dashboard -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-home"></i></div><p class="modal-perm-name">Dashboard</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="dashboard_view" onclick="togglePermBtn(this)">View</button>
                                </div>
                            </div>
                            <!-- Inquiries -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-clipboard-list"></i></div><p class="modal-perm-name">Inquiries</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="inquiries_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="inquiries_create" onclick="togglePermBtn(this)">Create</button>
                                    <button type="button" class="perm-toggle-btn" data-code="inquiries_edit" onclick="togglePermBtn(this)">Edit</button>
                                    <button type="button" class="perm-toggle-btn" data-code="inquiries_delete" onclick="togglePermBtn(this)">Delete</button>
                                </div>
                            </div>
                            <!-- Counseling -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-user-tie"></i></div><p class="modal-perm-name">Counseling</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="counseling_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="counseling_create" onclick="togglePermBtn(this)">Create</button>
                                    <button type="button" class="perm-toggle-btn" data-code="counseling_edit" onclick="togglePermBtn(this)">Edit</button>
                                    <button type="button" class="perm-toggle-btn" data-code="counseling_delete" onclick="togglePermBtn(this)">Delete</button>
                                </div>
                            </div>
                            <!-- Follow-ups -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-phone-alt"></i></div><p class="modal-perm-name">Follow-ups</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="followups_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="followups_create" onclick="togglePermBtn(this)">Create</button>
                                    <button type="button" class="perm-toggle-btn" data-code="followups_edit" onclick="togglePermBtn(this)">Edit</button>
                                    <button type="button" class="perm-toggle-btn" data-code="followups_delete" onclick="togglePermBtn(this)">Delete</button>
                                </div>
                            </div>
                            <!-- Applications -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-file-alt"></i></div><p class="modal-perm-name">Applications</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="applications_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="applications_create" onclick="togglePermBtn(this)">Create</button>
                                    <button type="button" class="perm-toggle-btn" data-code="applications_edit" onclick="togglePermBtn(this)">Edit</button>
                                    <button type="button" class="perm-toggle-btn" data-code="applications_verify" onclick="togglePermBtn(this)">Verify</button>
                                    <button type="button" class="perm-toggle-btn" data-code="applications_decide" onclick="togglePermBtn(this)">Decide</button>
                                    <button type="button" class="perm-toggle-btn" data-code="applications_delete" onclick="togglePermBtn(this)">Delete</button>
                                </div>
                            </div>
                            <!-- Students -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-user-graduate"></i></div><p class="modal-perm-name">Students</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="students_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="students_create" onclick="togglePermBtn(this)">Create</button>
                                    <button type="button" class="perm-toggle-btn" data-code="students_edit" onclick="togglePermBtn(this)">Edit</button>
                                    <button type="button" class="perm-toggle-btn" data-code="students_delete" onclick="togglePermBtn(this)">Delete</button>
                                </div>
                            </div>
                            <!-- Users -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-users-cog"></i></div><p class="modal-perm-name">Users</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="users_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="users_create" onclick="togglePermBtn(this)">Create</button>
                                    <button type="button" class="perm-toggle-btn" data-code="users_edit" onclick="togglePermBtn(this)">Edit</button>
                                    <button type="button" class="perm-toggle-btn" data-code="users_delete" onclick="togglePermBtn(this)">Delete</button>
                                </div>
                            </div>
                            <!-- Reports -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-chart-bar"></i></div><p class="modal-perm-name">Reports</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="reports_view" onclick="togglePermBtn(this)">View</button>
                                    <button type="button" class="perm-toggle-btn" data-code="reports_export" onclick="togglePermBtn(this)">Export</button>
                                </div>
                            </div>
                            <!-- Settings -->
                            <div class="modal-perm-item">
                                <div class="modal-perm-info"><div class="modal-perm-icon"><i class="fas fa-cog"></i></div><p class="modal-perm-name">Settings</p></div>
                                <div class="perm-toggle-group">
                                    <button type="button" class="perm-toggle-btn" data-code="settings_full" onclick="togglePermBtn(this)">Full</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <asp:CustomValidator ID="cvPermissionData" runat="server"
                        ValidationGroup="RoleValidation" OnServerValidate="cvPermissionData_ServerValidate"
                        ValidateEmptyText="true" ErrorMessage="Select at least one permission."
                        CssClass="validation-error" Display="Dynamic" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeRoleModal()"><i class="fas fa-times"></i> Cancel</button>
                    <asp:Button ID="btnSaveRole" runat="server" CssClass="btn btn-primary" Text="Save Role" 
                        ValidationGroup="RoleValidation" CausesValidation="true" 
                        OnClick="btnSaveRole_Click" OnClientClick="return prepareRolePermissions();" />
                </div>
            </div>
        </div>

        <!-- Delete Role Modal -->
        <div class="modal-overlay" id="deleteRoleModal">
            <div class="delete-modal-card">
                <div class="delete-icon"><i class="fas fa-shield-alt"></i></div>
                <h3 style="font-size: 20px; font-weight: 700; margin: 0 0 8px">Delete Role</h3>
                <p style="font-size: 14px; color: var(--on-surface-variant); margin: 0 0 var(--spacing-xl); line-height: 1.6">
                    Are you sure you want to delete role <strong id="deleteRoleName"></strong>? This action cannot be undone. System roles and roles with active assigned users cannot be deleted.
                </p>
                <div style="display: flex; gap: var(--spacing-md); justify-content: center">
                    <button type="button" class="btn btn-secondary" onclick="closeDeleteRoleModal()"><i class="fas fa-times"></i> Cancel</button>
                    <asp:Button ID="btnConfirmDeleteRole" runat="server" CssClass="btn btn-primary" 
                        Style="background: linear-gradient(180deg,var(--danger),#dc2626); box-shadow: 0 4px 6px rgba(239,68,68,.3)" 
                        Text="Delete Role" OnClick="btnConfirmDeleteRole_Click" />
                </div>
            </div>
        </div>

    </form>

    <script>
        var rawRoles = <%= RolesJson %> || [];
        var rawRolePerms = <%= RolePermissionsJson %> || {};

        var matrixDefinitions = [
            { group: 'DASHBOARD', icon: 'fas fa-home', items: [
                { code: 'dashboard_view', label: 'View Dashboard', sub: 'Access dashboard analytics', icon: 'fas fa-chart-line' }
            ]},
            { group: 'INQUIRIES', icon: 'fas fa-clipboard-list', items: [
                { code: 'inquiries_view', label: 'View Inquiries', sub: 'Browse inquiry records', icon: 'fas fa-eye' },
                { code: 'inquiries_create', label: 'Create Inquiries', sub: 'Add new inquiries', icon: 'fas fa-plus' },
                { code: 'inquiries_edit', label: 'Edit Inquiries', sub: 'Modify inquiry details', icon: 'fas fa-edit' },
                { code: 'inquiries_delete', label: 'Delete Inquiries', sub: 'Remove inquiry records', icon: 'fas fa-trash' }
            ]},
            { group: 'COUNSELING', icon: 'fas fa-user-tie', items: [
                { code: 'counseling_view', label: 'View Counseling', sub: 'View counseling appointments', icon: 'fas fa-headset' },
                { code: 'counseling_create', label: 'Schedule Counseling', sub: 'Book counseling sessions', icon: 'fas fa-calendar-plus' },
                { code: 'counseling_edit', label: 'Update Counseling', sub: 'Edit notes & status', icon: 'fas fa-notes-medical' },
                { code: 'counseling_delete', label: 'Cancel Counseling', sub: 'Remove counseling records', icon: 'fas fa-calendar-times' }
            ]},
            { group: 'FOLLOW-UPS', icon: 'fas fa-phone-alt', items: [
                { code: 'followups_view', label: 'View Follow-ups', sub: 'Track scheduled calls & tasks', icon: 'fas fa-list-check' },
                { code: 'followups_create', label: 'Add Follow-up', sub: 'Schedule call or reminder', icon: 'fas fa-phone-volume' },
                { code: 'followups_edit', label: 'Update Follow-up', sub: 'Log outcome and remarks', icon: 'fas fa-comment-dots' },
                { code: 'followups_delete', label: 'Delete Follow-up', sub: 'Remove follow-up logs', icon: 'fas fa-trash-alt' }
            ]},
            { group: 'APPLICATIONS', icon: 'fas fa-file-alt', items: [
                { code: 'applications_view', label: 'View Applications', sub: 'Browse submitted applications', icon: 'fas fa-file-contract' },
                { code: 'applications_create', label: 'Create Application', sub: 'Submit new student application', icon: 'fas fa-file-signature' },
                { code: 'applications_edit', label: 'Edit Application', sub: 'Update application details', icon: 'fas fa-file-invoice' },
                { code: 'applications_verify', label: 'Verify Documents', sub: 'Review & approve student docs', icon: 'fas fa-clipboard-check' },
                { code: 'applications_decide', label: 'Admission Decision', sub: 'Approve or reject admission', icon: 'fas fa-stamp' },
                { code: 'applications_delete', label: 'Delete Application', sub: 'Cancel application files', icon: 'fas fa-trash' }
            ]},
            { group: 'STUDENTS', icon: 'fas fa-user-graduate', items: [
                { code: 'students_view', label: 'View Students', sub: 'Access enrolled student directory', icon: 'fas fa-address-book' },
                { code: 'students_create', label: 'Enroll Student', sub: 'Register student profile', icon: 'fas fa-user-plus' },
                { code: 'students_edit', label: 'Edit Student', sub: 'Update student demographics', icon: 'fas fa-user-edit' },
                { code: 'students_delete', label: 'Delete Student', sub: 'Deactivate student records', icon: 'fas fa-user-times' }
            ]},
            { group: 'USERS & ROLES', icon: 'fas fa-users-cog', items: [
                { code: 'users_view', label: 'View Users', sub: 'List staff and user accounts', icon: 'fas fa-users' },
                { code: 'users_create', label: 'Create Users', sub: 'Provision new staff accounts', icon: 'fas fa-user-plus' },
                { code: 'users_edit', label: 'Edit Users', sub: 'Modify user access & credentials', icon: 'fas fa-user-shield' },
                { code: 'users_delete', label: 'Delete Users', sub: 'Remove staff accounts', icon: 'fas fa-user-minus' }
            ]},
            { group: 'REPORTS', icon: 'fas fa-chart-bar', items: [
                { code: 'reports_view', label: 'View Reports', sub: 'Analytics & conversion metrics', icon: 'fas fa-chart-pie' },
                { code: 'reports_export', label: 'Export Reports', sub: 'Download Excel / PDF reports', icon: 'fas fa-file-export' }
            ]},
            { group: 'SETTINGS', icon: 'fas fa-cog', items: [
                { code: 'settings_full', label: 'System Settings', sub: 'Configuration & preferences', icon: 'fas fa-sliders-h' }
            ]}
        ];

        function getRoleIconJs(color, name) {
            color = (color || '').toLowerCase();
            name = (name || '').toLowerCase();
            if (name.indexOf('admin') !== -1 || color === 'admin') return 'fas fa-shield-alt';
            if (name.indexOf('manager') !== -1 || color === 'manager') return 'fas fa-user-tie';
            if (name.indexOf('counselor') !== -1 || color === 'counselor') return 'fas fa-headset';
            if (name.indexOf('staff') !== -1 || color === 'staff') return 'fas fa-user';
            if (name.indexOf('viewer') !== -1 || color === 'viewer') return 'fas fa-eye';
            return 'fas fa-user-shield';
        }

        function initPermissionMatrix() {
            var thead = document.getElementById('matrixHead');
            var tbody = document.getElementById('matrixBody');
            if (!thead || !tbody) return;

            // Render Head
            var headHtml = '<tr><th>Module / Permission</th>';
            rawRoles.forEach(function(r) {
                var icon = getRoleIconJs(r.color, r.role_name);
                headHtml += '<th><div class="role-col-header">' +
                    '<div class="role-col-icon ' + escapeHtml(r.color) + '"><i class="' + icon + '"></i></div>' +
                    '<span class="role-col-name">' + escapeHtml(r.role_name) + '</span>' +
                    '</div></th>';
            });
            headHtml += '</tr>';
            thead.innerHTML = headHtml;

            // Render Body
            var bodyHtml = '';
            var colCount = rawRoles.length + 1;

            matrixDefinitions.forEach(function(group) {
                bodyHtml += '<tr class="module-group-row"><td colspan="' + colCount + '">' +
                    '<i class="' + group.icon + '" style="margin-right: 8px"></i>' + escapeHtml(group.group) + '</td></tr>';

                group.items.forEach(function(item) {
                    bodyHtml += '<tr><td><div class="module-name">' +
                        '<div class="module-icon"><i class="' + item.icon + '"></i></div>' +
                        '<div><div class="module-label">' + escapeHtml(item.label) + '</div>' +
                        '<div class="module-sub">' + escapeHtml(item.sub) + '</div></div>' +
                        '</div></td>';

                    rawRoles.forEach(function(role) {
                        var rolePerms = rawRolePerms[role.id] || [];
                        var isChecked = rolePerms.indexOf(item.code) !== -1;
                        var isSuperAdmin = (role.id === 1 || (role.is_system == 1 && role.role_name.toLowerCase().indexOf('admin') !== -1));

                        var checkedAttr = (isChecked || isSuperAdmin) ? 'checked' : '';
                        var disabledAttr = isSuperAdmin ? 'disabled title="Super Admin always retains all permissions"' : '';

                        bodyHtml += '<td><input type="checkbox" class="perm-check" ' +
                            'data-role-id="' + role.id + '" ' +
                            'data-perm="' + item.code + '" ' +
                            checkedAttr + ' ' + disabledAttr + '></td>';
                    });

                    bodyHtml += '</tr>';
                });
            });

            tbody.innerHTML = bodyHtml;
        }

        function escapeHtml(str) {
            if (!str) return '';
            return String(str)
                .replace(/&/g, '&amp;')
                .replace(/</g, '&lt;')
                .replace(/>/g, '&gt;')
                .replace(/"/g, '&quot;')
                .replace(/'/g, '&#39;');
        }

        function selectRoleCard(roleId) {
            document.querySelectorAll('.role-card').forEach(function(c) {
                c.classList.remove('active');
            });
            var sel = document.querySelector('.role-card-' + roleId);
            if (sel) sel.classList.add('active');
        }

        // Color Picker
        document.querySelectorAll('.color-option').forEach(function(opt) {
            opt.addEventListener('click', function() {
                var color = this.getAttribute('data-color') || 'primary';
                setRoleColor(color);
            });
        });

        function setRoleColor(color) {
            document.getElementById('selectedRoleColor').value = color;
            document.querySelectorAll('.color-option').forEach(function(o) {
                if (o.getAttribute('data-color') === color) {
                    o.classList.add('selected');
                } else {
                    o.classList.remove('selected');
                }
            });
        }

        // Permission Toggle Button in Modal
        function togglePermBtn(btn) {
            btn.classList.toggle('active');
        }

        function toggleAllModalPerms(enable) {
            document.querySelectorAll('#modalPermissionsList .perm-toggle-btn').forEach(function(btn) {
                if (enable) btn.classList.add('active');
                else btn.classList.remove('active');
            });
        }

        // Open Create or Edit Modal
        function openCreateRoleModal(mode, roleId) {
            document.getElementById('roleMode').value = mode || 'create';
            var title = document.getElementById('roleModalTitle');
            var txtName = document.getElementById('roleName');
            var txtDesc = document.getElementById('roleDesc');
            var hfId = document.getElementById('hfEditRoleId');

            if (mode === 'edit' && roleId) {
                hfId.value = roleId;
                var r = rawRoles.find(function(x) { return x.id == roleId; });
                if (r) {
                    title.textContent = 'Edit Role: ' + r.role_name;
                    txtName.value = r.role_name;
                    txtDesc.value = r.description || '';
                    setRoleColor(r.color || 'primary');
                    
                    var perms = rawRolePerms[roleId] || [];
                    document.querySelectorAll('#modalPermissionsList .perm-toggle-btn').forEach(function(btn) {
                        var code = btn.getAttribute('data-code');
                        if (perms.indexOf(code) !== -1) {
                            btn.classList.add('active');
                        } else {
                            btn.classList.remove('active');
                        }
                    });
                }
            } else {
                hfId.value = '0';
                title.textContent = 'Create New Role';
                txtName.value = '';
                txtDesc.value = '';
                setRoleColor('primary');
                document.querySelectorAll('#modalPermissionsList .perm-toggle-btn').forEach(function(btn) {
                    btn.classList.remove('active');
                });
            }

            document.getElementById('roleModal').classList.add('show');
        }

        function editRoleFromCard(roleId) {
            openCreateRoleModal('edit', roleId);
        }

        function closeRoleModal() {
            document.getElementById('roleModal').classList.remove('show');
        }

        function prepareRolePermissions() {
            var perms = [];
            document.querySelectorAll('#modalPermissionsList .perm-toggle-btn.active').forEach(function(btn) {
                var code = btn.getAttribute('data-code');
                if (code) perms.push(code);
            });
            document.getElementById('permissionData').value = JSON.stringify(perms);
            return true;
        }

        // Delete Role Modal
        function deleteRoleFromCard(roleId, roleName) {
            document.getElementById('hfDeleteRoleId').value = roleId;
            document.getElementById('deleteRoleName').textContent = roleName;
            document.getElementById('deleteRoleModal').classList.add('show');
        }

        function closeDeleteRoleModal() {
            document.getElementById('deleteRoleModal').classList.remove('show');
        }

        // Save Matrix
        function savePermissionMatrix() {
            var matrix = {};
            rawRoles.forEach(function(r) {
                matrix[r.id] = [];
            });

            document.querySelectorAll('#permissionMatrixTable input.perm-check').forEach(function(cb) {
                var roleId = cb.getAttribute('data-role-id');
                var perm = cb.getAttribute('data-perm');
                if (cb.checked && roleId && perm) {
                    if (!matrix[roleId]) matrix[roleId] = [];
                    matrix[roleId].push(perm);
                }
            });

            document.getElementById('matrixData').value = JSON.stringify(matrix);
            document.getElementById('btnSaveMatrix').click();
        }

        // Close modals on overlay click
        document.getElementById('roleModal')?.addEventListener('click', function(e) { if (e.target === this) closeRoleModal(); });
        document.getElementById('deleteRoleModal')?.addEventListener('click', function(e) { if (e.target === this) closeDeleteRoleModal(); });

        // Initialize table on DOM ready
        document.addEventListener('DOMContentLoaded', function() {
            initPermissionMatrix();
        });
    </script>
</asp:Content>