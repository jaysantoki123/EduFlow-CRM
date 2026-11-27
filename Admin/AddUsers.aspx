
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="AddUsers.aspx.cs" Inherits="EduFlow.Admin.AddUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Add New User
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-layout {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: var(--spacing-lg);
        }

        .form-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
        }

        .form-section {
            margin-bottom: var(--spacing-xl);
            padding-bottom: var(--spacing-xl);
            border-bottom: 1px solid var(--border-subtle);
        }

        .form-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .section-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg,rgba(79,70,229,.1),rgba(0,81,213,.1));
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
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
            box-shadow: 0 0 0 3px rgba(79,70,229,.1);
        }

        .form-control.is-invalid {
            border-color: var(--error);
        }

        textarea.form-control {
            height: 100px;
            resize: vertical;
        }

        .invalid-feedback {
            font-size: 12px;
            color: var(--error);
            margin-top: 4px;
            display: none;
        }

        .form-control.is-invalid ~ .invalid-feedback {
            display: block;
        }

        .validation-error {
            display: block;
            color: var(--error);
            font-size: 12px;
            margin-top: 4px;
        }

        /* Role Selection */
        .role-select-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill,minmax(140px,1fr));
            gap: var(--spacing-sm);
        }

        .role-option {
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            text-align: center;
            cursor: pointer;
            transition: all .3s;
        }

        .role-option:hover {
            border-color: var(--primary);
        }

        .role-option.selected {
            border-color: var(--primary);
            background: rgba(79,70,229,.05);
        }

        .role-option-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            margin: 0 auto var(--spacing-sm);
            transition: all .3s;
        }

        .role-option.selected .role-option-icon {
            color: white;
        }

        .role-option[data-role="admin"] .role-option-icon {
            background: rgba(79,70,229,.1);
            color: var(--primary);
        }

        .role-option[data-role="admin"].selected .role-option-icon {
            background: var(--primary);
        }

        .role-option[data-role="manager"] .role-option-icon {
            background: rgba(0,81,213,.1);
            color: var(--info);
        }

        .role-option[data-role="manager"].selected .role-option-icon {
            background: var(--info);
        }

        .role-option[data-role="counselor"] .role-option-icon {
            background: rgba(34,197,94,.1);
            color: var(--success);
        }

        .role-option[data-role="counselor"].selected .role-option-icon {
            background: var(--success);
        }

        .role-option-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        /* Permissions Grid */
        .permissions-grid {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm);
        }

        .permission-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
        }

        .permission-info {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
        }

        .permission-icon {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-md);
            background: rgba(79,70,229,.1);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }

        .permission-name {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .permission-desc {
            font-size: 11px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .toggle-switch {
            position: relative;
            width: 44px;
            height: 24px;
            flex-shrink: 0;
        }

        .toggle-switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .toggle-slider {
            position: absolute;
            cursor: pointer;
            inset: 0;
            background: var(--border-subtle);
            border-radius: 12px;
            transition: .3s;
        }

        .toggle-slider::before {
            content: '';
            position: absolute;
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background: white;
            border-radius: 50%;
            transition: .3s;
        }

        .toggle-switch input:checked + .toggle-slider {
            background: var(--primary);
        }

        .toggle-switch input:checked + .toggle-slider::before {
            transform: translateX(20px);
        }

        /* Preview */
        .preview-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            position: sticky;
            top: 96px;
        }

        .preview-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .preview-avatar {
            width: 80px;
            height: 80px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg,var(--primary),var(--secondary));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 700;
            margin: 0 auto var(--spacing-md);
        }

        .preview-item {
            display: flex;
            align-items: flex-start;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm) 0;
            border-bottom: 1px solid var(--border-subtle);
        }

        .preview-item:last-child {
            border-bottom: none;
        }

        .preview-icon {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-md);
            background: var(--surface-container);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            flex-shrink: 0;
            margin-top: 2px;
        }

        .preview-label {
            font-size: 11px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em;
        }

        .preview-value {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
        }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl);
        }

        @media(max-width:1024px) {
            .form-layout {
                grid-template-columns: 1fr;
            }

            .preview-card {
                position: static;
            }
        }

        @media(max-width:768px) {
            .form-card {
                padding: var(--spacing-lg);
            }

            .role-select-grid {
                grid-template-columns: repeat(2,1fr);
            }

            .form-actions {
                flex-direction: column;
            }

            .form-actions button, .form-actions a {
                width: 100%;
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
                
            </div>

            <div class="topbar-right">
                
                <a href="<%= ResolveUrl("~/Admin/Profile.aspx") %>" class="topbar-icon-btn" title="My Profile"><i class="fas fa-user-circle"></i></a>
            </div>
        </header>

        <div class="content-area">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1" id="pageTitle">Add New User</h1>
                    <p class="text-muted">Create a new team member account</p>
                </div>

                <a href="<%= ResolveUrl("~/Admin/Users.aspx") %>" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Back
                </a>
            </div>

            <form id="userForm" runat="server" novalidate>

                <div class="form-layout">

                    <div>
                        <div class="form-card">

                            <!-- Personal Information -->
                            <div class="form-section">

                                <div class="section-title">
                                    <div class="section-icon">
                                        <i class="fas fa-user"></i>
                                    </div>
                                    <span>Personal Information</span>
                                </div>

                                <div class="row">

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">First Name</label>

                                            <asp:TextBox ID="firstName" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                MaxLength="50" />

                                            <asp:RequiredFieldValidator ID="rfvFirstName"
                                                runat="server"
                                                ControlToValidate="firstName"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="First name is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator ID="revFirstName"
                                                runat="server"
                                                ControlToValidate="firstName"
                                                ValidationGroup="CreateUser"
                                                ValidationExpression="^[A-Za-z][A-Za-z .'-]{0,49}$"
                                                ErrorMessage="First name must contain 1-50 letters and valid punctuation only."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Last Name</label>

                                            <asp:TextBox ID="lastName" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                MaxLength="50" />

                                            <asp:RequiredFieldValidator ID="rfvLastName"
                                                runat="server"
                                                ControlToValidate="lastName"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Last name is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator ID="revLastName"
                                                runat="server"
                                                ControlToValidate="lastName"
                                                ValidationGroup="CreateUser"
                                                ValidationExpression="^[A-Za-z][A-Za-z .'-]{0,49}$"
                                                ErrorMessage="Last name must contain 1-50 letters and valid punctuation only."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                </div>

                                <div class="row">

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Email Address</label>

                                            <asp:TextBox ID="email" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                TextMode="Email"
                                                MaxLength="254" />

                                            <asp:RequiredFieldValidator ID="rfvEmail"
                                                runat="server"
                                                ControlToValidate="email"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Email address is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator ID="revEmail"
                                                runat="server"
                                                ControlToValidate="email"
                                                ValidationGroup="CreateUser"
                                                ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$"
                                                ErrorMessage="Enter a valid email address."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Phone Number</label>

                                            <asp:TextBox ID="phone" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                MaxLength="16" />

                                            <asp:RequiredFieldValidator ID="rfvPhone"
                                                runat="server"
                                                ControlToValidate="phone"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Phone number is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator ID="revPhone"
                                                runat="server"
                                                ControlToValidate="phone"
                                                ValidationGroup="CreateUser"
                                                ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$"
                                                ErrorMessage="Enter a valid 10-digit Indian mobile number."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                </div>

                                <div class="row">

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label">Department</label>

                                            <asp:DropDownList ID="department" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-select">

                                                <asp:ListItem Value="">Select Department</asp:ListItem>
                                                <asp:ListItem Value="Admissions">Admissions</asp:ListItem>
                                                <asp:ListItem Value="Counseling">Counseling</asp:ListItem>
                                                <asp:ListItem Value="Academics">Academics</asp:ListItem>
                                                <asp:ListItem Value="Administration">Administration</asp:ListItem>
                                                <asp:ListItem Value="Finance">Finance</asp:ListItem>

                                            </asp:DropDownList>

                                            <asp:RequiredFieldValidator ID="rfvDepartment"
                                                runat="server"
                                                ControlToValidate="department"
                                                InitialValue=""
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Select a department."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label">Designation</label>

                                            <asp:TextBox ID="designation" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                placeholder="e.g., Senior Counselor"
                                                MaxLength="80" />

                                            <asp:RequiredFieldValidator ID="rfvDesignation"
                                                runat="server"
                                                ControlToValidate="designation"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Designation is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator ID="revDesignation"
                                                runat="server"
                                                ControlToValidate="designation"
                                                ValidationGroup="CreateUser"
                                                ValidationExpression="^[A-Za-z][A-Za-z0-9 &amp;.,()/'-]{1,79}$"
                                                ErrorMessage="Enter a valid designation (2-80 characters)."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                </div>

                            </div>

                            <!-- Role Assignment -->
                            <div class="form-section">

                                <div class="section-title">
                                    <div class="section-icon">
                                        <i class="fas fa-shield-alt"></i>
                                    </div>
                                    <span>Role Assignment</span>
                                </div>

                                <div class="form-group">

                                    <label class="form-label required">Select Role</label>

                                    <asp:HiddenField ID="selectedRole"
                                        runat="server"
                                        ClientIDMode="Static"
                                        Value="counselor" />

                                    <asp:CustomValidator ID="cvRole"
                                        runat="server"
                                        ValidationGroup="CreateUser"
                                        ClientValidationFunction="validateSelectedRole"
                                        OnServerValidate="cvRole_ServerValidate"
                                        ErrorMessage="Select a role."
                                        CssClass="validation-error"
                                        Display="Dynamic" />

                                    <div class="role-select-grid" id="roleGrid">

                                        <div class="role-option" data-role="admin">
                                            <div class="role-option-icon">
                                                <i class="fas fa-shield-alt"></i>
                                            </div>
                                            <p class="role-option-label">Admin</p>
                                        </div>

                                        <div class="role-option" data-role="manager">
                                            <div class="role-option-icon">
                                                <i class="fas fa-user-tie"></i>
                                            </div>
                                            <p class="role-option-label">Admission Manager</p>
                                        </div>

                                        <div class="role-option selected" data-role="counselor">
                                            <div class="role-option-icon">
                                                <i class="fas fa-headset"></i>
                                            </div>
                                            <p class="role-option-label">Counselor</p>
                                        </div>

                                    </div>

                                </div>
                            </div>

                            <!-- Account Settings -->
                            <div class="form-section">

                                <div class="section-title">
                                    <div class="section-icon">
                                        <i class="fas fa-lock"></i>
                                    </div>
                                    <span>Account Settings</span>
                                </div>

                                <div class="row">

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Password</label>

                                            <asp:TextBox ID="password" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                TextMode="Password"
                                                placeholder="Min 8 characters"
                                                MaxLength="128" />

                                            <asp:RequiredFieldValidator ID="rfvPassword"
                                                runat="server"
                                                ControlToValidate="password"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Password is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator ID="revPassword"
                                                runat="server"
                                                ControlToValidate="password"
                                                ValidationGroup="CreateUser"
                                                ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9\s]).{8,128}$"
                                                ErrorMessage="Password must be 8-128 characters and include uppercase, lowercase, a number, and a special character."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Confirm Password</label>

                                            <asp:TextBox ID="confirmPassword" runat="server"
                                                ClientIDMode="Static"
                                                CssClass="form-control"
                                                TextMode="Password"
                                                MaxLength="128" />

                                            <asp:RequiredFieldValidator ID="rfvConfirmPassword"
                                                runat="server"
                                                ControlToValidate="confirmPassword"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Confirm password is required."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:CompareValidator ID="cvConfirmPassword"
                                                runat="server"
                                                ControlToValidate="confirmPassword"
                                                ControlToCompare="password"
                                                ValidationGroup="CreateUser"
                                                ErrorMessage="Passwords do not match."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                </div>

                                <div class="form-group">
                                    <label class="form-label">Account Status</label>

                                    <asp:DropDownList ID="status" runat="server"
                                        ClientIDMode="Static"
                                        CssClass="form-select">

                                        <asp:ListItem Value="">Select Status</asp:ListItem>
                                        <asp:ListItem Value="active">Active</asp:ListItem>
                                        <asp:ListItem Value="inactive">Inactive</asp:ListItem>

                                    </asp:DropDownList>

                                    <asp:RequiredFieldValidator ID="rfvStatus"
                                        runat="server"
                                        ControlToValidate="status"
                                        InitialValue=""
                                        ValidationGroup="CreateUser"
                                        ErrorMessage="Select an account status."
                                        CssClass="validation-error"
                                        Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <div class="d-flex align-items-center gap-2">
                                        <asp:CheckBox ID="sendCredentials" runat="server"
                                            ClientIDMode="Static"
                                            Checked="true"
                                            Style="accent-color: var(--primary); width: 18px; height: 18px" />

                                        <label for="sendCredentials" style="font-size: 14px; cursor: pointer">
                                            Send login credentials via email
                                        </label>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <div class="d-flex align-items-center gap-2">
                                        <asp:CheckBox ID="forceReset" runat="server"
                                            ClientIDMode="Static"
                                            Checked="true"
                                            Style="accent-color: var(--primary); width: 18px; height: 18px" />

                                        <label for="forceReset" style="font-size: 14px; cursor: pointer">
                                            Force password change on first login
                                        </label>
                                    </div>
                                </div>

                            </div>

                            <!-- Permissions -->
                            <div class="form-section">

                                <div class="section-title">
                                    <div class="section-icon">
                                        <i class="fas fa-key"></i>
                                    </div>
                                    <span>Permissions</span>
                                </div>

                                <div class="permissions-grid">

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-clipboard-list"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Inquiries</p>
                                                <p class="permission-desc">View, add, edit inquiries</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permInquiries" runat="server"
                                                ClientIDMode="Static" Checked="true" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-user-tie"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Counseling</p>
                                                <p class="permission-desc">Manage counseling sessions</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permCounseling" runat="server"
                                                ClientIDMode="Static" Checked="true" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-phone-alt"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Follow-ups</p>
                                                <p class="permission-desc">Create and manage follow-ups</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permFollowups" runat="server"
                                                ClientIDMode="Static" Checked="true" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-file-alt"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Applications</p>
                                                <p class="permission-desc">Review and approve applications</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permApplications" runat="server"
                                                ClientIDMode="Static" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-user-graduate"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Students</p>
                                                <p class="permission-desc">View student records</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permStudents" runat="server"
                                                ClientIDMode="Static" Checked="true" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-chart-bar"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Reports</p>
                                                <p class="permission-desc">Access analytics and reports</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permReports" runat="server"
                                                ClientIDMode="Static" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-users-cog"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">User Management</p>
                                                <p class="permission-desc">Add, edit, delete users</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permUserManagement" runat="server"
                                                ClientIDMode="Static" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                    <div class="permission-item">
                                        <div class="permission-info">
                                            <div class="permission-icon">
                                                <i class="fas fa-cog"></i>
                                            </div>
                                            <div>
                                                <p class="permission-name">Settings</p>
                                                <p class="permission-desc">System configuration</p>
                                            </div>
                                        </div>

                                        <label class="toggle-switch">
                                            <asp:CheckBox ID="permSettings" runat="server"
                                                ClientIDMode="Static" />
                                            <span class="toggle-slider"></span>
                                        </label>
                                    </div>

                                </div>
                            </div>

                            <!-- Backend message -->
                            <asp:Label ID="lblMessage"
                                runat="server"
                                ClientIDMode="Static"
                                EnableViewState="false" />

                            <!-- Form Buttons -->
                            <div class="form-actions">

                                <a href="<%= ResolveUrl("~/Admin/Users.aspx") %>"
                                    class="btn btn-secondary">
                                    <i class="fas fa-times"></i> Cancel
                                </a>

                                <asp:Button ID="btnCreateUser"
                                    runat="server"
                                    CssClass="btn btn-primary"
                                    Text="Create User"
                                    ValidationGroup="CreateUser"
                                    CausesValidation="true"
                                    OnClick="btnCreateUser_Click" />

                            </div>

                        </div>
                    </div>

                    <!-- User Preview -->
                    <div>
                        <div class="preview-card">

                            <h3 class="preview-title">
                                <i class="fas fa-eye" style="color: var(--primary)"></i>
                                User Preview
                            </h3>

                            <div class="preview-avatar" id="prevAvatar">?</div>

                            <div class="preview-item">
                                <div class="preview-icon">
                                    <i class="fas fa-user"></i>
                                </div>
                                <div>
                                    <p class="preview-label">Name</p>
                                    <p class="preview-value" id="prevName">—</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon">
                                    <i class="fas fa-envelope"></i>
                                </div>
                                <div>
                                    <p class="preview-label">Email</p>
                                    <p class="preview-value" id="prevEmail">—</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon">
                                    <i class="fas fa-phone"></i>
                                </div>
                                <div>
                                    <p class="preview-label">Phone</p>
                                    <p class="preview-value" id="prevPhone">—</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon">
                                    <i class="fas fa-shield-alt"></i>
                                </div>
                                <div>
                                    <p class="preview-label">Role</p>
                                    <p class="preview-value" id="prevRole">Counselor</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon">
                                    <i class="fas fa-building"></i>
                                </div>
                                <div>
                                    <p class="preview-label">Department</p>
                                    <p class="preview-value" id="prevDept">Admissions</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon">
                                    <i class="fas fa-toggle-on"></i>
                                </div>
                                <div>
                                    <p class="preview-label">Status</p>
                                    <p class="preview-value" id="prevStatus">Active</p>
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
            </form>
        </div>
    </main>

    <script type="text/javascript">
        (function () {
            var grid = document.getElementById("roleGrid");
            var roleField = document.getElementById("selectedRole");

            if (grid && roleField) {
                grid.querySelectorAll(".role-option").forEach(function (option) {
                    option.addEventListener("click", function () {
                        grid.querySelectorAll(".role-option").forEach(function (item) {
                            item.classList.remove("selected");
                        });

                        option.classList.add("selected");
                        roleField['value'] = option.getAttribute("data-role") || "";

                        var label = option.querySelector(".role-option-label");
                        var prevRole = document.getElementById("prevRole");
                        if (prevRole) {
                            prevRole.textContent = label ? (label.textContent || "") : "";
                        }
                    });
                });
            }
        })();

        function validateSelectedRole(sender, args) {
            var roleField = document.getElementById("selectedRole");
            var val = roleField ? String(roleField['value'] || '') : '';
            args.IsValid = !!(
                val === "admin" ||
                val === "manager" ||
                val === "counselor"
            );
        }

        var sidebarToggle = document.getElementById("sidebarToggle");

        if (sidebarToggle) {
            sidebarToggle.addEventListener("click", function () {
                var sidebar = document.getElementById("sidebar");
                var mainContent = document.getElementById("mainContent");

                if (sidebar) {
                    sidebar.classList.toggle("collapsed");
                }

                if (mainContent) {
                    mainContent.classList.toggle("sidebar-collapsed");
                }
            });
        }

        // Live preview
        function updatePreview() {
            var firstEl = document.getElementById("firstName");
            var lastEl = document.getElementById("lastName");
            var first = firstEl ? String(firstEl['value'] || '') : '';
            var last = lastEl ? String(lastEl['value'] || '') : '';

            var prevName = document.getElementById("prevName");
            if (prevName) {
                prevName.textContent = (first || last) ? (first + " " + last).trim() : "—";
            }

            var prevAvatar = document.getElementById("prevAvatar");
            if (prevAvatar) {
                prevAvatar.textContent = (first && last) ? first.charAt(0) + last.charAt(0) : "?";
            }
        }

        var fnInput = document.getElementById("firstName");
        if (fnInput) fnInput.addEventListener("input", updatePreview);

        var lnInput = document.getElementById("lastName");
        if (lnInput) lnInput.addEventListener("input", updatePreview);

        var emInput = document.getElementById("email");
        if (emInput) {
            emInput.addEventListener("input", function (e) {
                var target = (e && e.currentTarget) ? e.currentTarget : this;
                var prevEmail = document.getElementById("prevEmail");
                if (prevEmail) prevEmail.textContent = target ? (target['value'] || "—") : "—";
            });
        }

        var phInput = document.getElementById("phone");
        if (phInput) {
            phInput.addEventListener("input", function (e) {
                var target = (e && e.currentTarget) ? e.currentTarget : this;
                var prevPhone = document.getElementById("prevPhone");
                if (prevPhone) prevPhone.textContent = target ? (target['value'] || "—") : "—";
            });
        }

        var deptSelect = document.getElementById("department");
        if (deptSelect) {
            deptSelect.addEventListener("change", function (e) {
                var sel = (e && e.currentTarget) ? e.currentTarget : this;
                var prevDept = document.getElementById("prevDept");
                if (prevDept && sel && sel['options'] && sel['selectedIndex'] >= 0) {
                    prevDept.textContent = sel['options'][sel['selectedIndex']].text;
                }
            });
        }

        var statusSelect = document.getElementById("status");
        if (statusSelect) {
            statusSelect.addEventListener("change", function (e) {
                var sel = (e && e.currentTarget) ? e.currentTarget : this;
                var prevStatus = document.getElementById("prevStatus");
                if (prevStatus && sel && sel['options'] && sel['selectedIndex'] >= 0) {
                    prevStatus.textContent = sel['options'][sel['selectedIndex']].text;
                }
            });
        }
    </script>

</asp:Content>



