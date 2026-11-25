<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="EduFlow.Admission_Manager.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Profile - Education CRM
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Profile Banner */
        .profile-banner {
            height: 220px;
            background: linear-gradient(135deg, #4f46e5 0%, #0051d5 50%, #006d62 100%);
            border-radius: var(--radius-xl) var(--radius-xl) 0 0;
            position: relative;
            overflow: hidden;
        }

            .profile-banner::before {
                content: '';
                position: absolute;
                inset: 0;
                background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='100' height='100'%3E%3Ccircle cx='50' cy='50' r='30' fill='none' stroke='rgba(255,255,255,0.04)' stroke-width='2'/%3E%3C/svg%3E");
            }

        .banner-actions {
            position: absolute;
            top: var(--spacing-md);
            right: var(--spacing-md);
            display: flex;
            gap: var(--spacing-sm);
        }

        .banner-btn {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            padding: 8px 16px;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .banner-btn:hover {
                background: rgba(255, 255, 255, 0.3);
            }

        /* Profile Header Card */
        .profile-header-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-top: none;
            border-radius: 0 0 var(--radius-xl) var(--radius-xl);
            padding: 0 var(--spacing-xl) var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
        }

        .profile-top {
            display: flex;
            gap: var(--spacing-xl);
            align-items: flex-end;
            margin-top: -56px;
        }

        .profile-avatar-wrapper {
            flex-shrink: 0;
            position: relative;
        }

        .profile-avatar {
            width: 128px;
            height: 128px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: 6px solid white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 52px;
            font-weight: 700;
            color: white;
            box-shadow: var(--shadow-lg);
        }

        .avatar-edit-btn {
            position: absolute;
            bottom: 8px;
            right: 8px;
            width: 36px;
            height: 36px;
            background: var(--primary);
            color: white;
            border: 3px solid white;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s;
        }

            .avatar-edit-btn:hover {
                background: var(--primary-dark);
                transform: scale(1.1);
            }

        .online-indicator {
            position: absolute;
            top: 8px;
            right: 12px;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: var(--success);
            border: 4px solid white;
        }

        .profile-info {
            flex: 1;
            padding-bottom: var(--spacing-md);
        }

        .profile-name {
            font-size: 32px;
            font-weight: 700;
            color: var(--on-surface);
            margin: 0 0 4px;
        }

        .profile-role-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 16px;
            background: rgba(79, 70, 229, 0.1);
            color: var(--primary);
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 600;
            margin-bottom: var(--spacing-sm);
        }

        .profile-meta {
            display: flex;
            gap: var(--spacing-lg);
            flex-wrap: wrap;
        }

        .profile-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            color: var(--on-surface-variant);
        }

            .profile-meta-item i {
                color: var(--primary);
                width: 16px;
            }

        .profile-actions-row {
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
            transition: all 0.3s;
        }

            .quick-stat-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-md);
            }

        .qs-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto var(--spacing-sm);
        }

        .qs-value {
            font-size: 24px;
            font-weight: 700;
            margin: 0;
        }

        .qs-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-top: 4px;
        }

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
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

            .profile-tab:hover {
                background: var(--surface-container);
            }

            .profile-tab.active {
                background: var(--primary);
                color: white;
            }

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

        .section-title-icon {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-icon {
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

        .section-title h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0;
        }

        .section-title p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: var(--spacing-lg);
        }

        .info-item {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .info-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .info-value {
            font-size: 15px;
            font-weight: 500;
            color: var(--on-surface);
        }

            .info-value.highlighted {
                color: var(--primary);
                font-weight: 600;
            }

        /* Edit Form */
        .edit-form {
            display: none;
        }

            .edit-form.show {
                display: block;
            }

        .view-mode.hide {
            display: none;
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
            height: 100px;
            resize: vertical;
        }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
        }

        /* Activity Item */
        .activity-item {
            display: flex;
            gap: 12px;
            padding: 12px 0;
            border-bottom: 1px solid var(--border-subtle);
        }

            .activity-item:last-child {
                border-bottom: none;
            }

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

        .activity-content {
            flex: 1;
        }

        .activity-title {
            font-size: 14px;
            font-weight: 500;
            margin: 0;
        }

        .activity-time {
            font-size: 12px;
            color: var(--on-surface-variant);
        }

        /* Session Item */
        .session-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            margin-bottom: var(--spacing-sm);
        }

        .session-device {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
        }

        .session-icon {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-lg);
            background: rgba(79, 70, 229, 0.1);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .session-name {
            font-size: 14px;
            font-weight: 600;
            margin: 0;
        }

        .session-meta {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .session-current {
            font-size: 11px;
            font-weight: 600;
            color: var(--success);
            background: rgba(34, 197, 94, 0.1);
            padding: 3px 10px;
            border-radius: var(--radius-full);
        }

        @media (max-width: 768px) {
            .profile-top {
                flex-direction: column;
                align-items: center;
                text-align: center;
            }

            .profile-info {
                text-align: center;
            }

            .profile-meta {
                justify-content: center;
            }

            .profile-actions-row {
                justify-content: center;
            }

            .profile-avatar {
                width: 100px;
                height: 100px;
                font-size: 40px;
            }

            .form-actions {
                flex-direction: column;
            }

                .form-actions button {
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
    <form id="profileForm" runat="server">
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
                <!-- Banner -->
                <div class="profile-banner">
                    <div class="banner-actions">
                        <button type="button" class="banner-btn" id="editProfileBtn"><i class="fas fa-edit"></i>Edit Profile</button>
                        <a href="<%= ResolveUrl("~/Admission-Manager/Change_Password.aspx") %>" class="banner-btn"><i class="fas fa-lock"></i>Change Password</a>
                    </div>
                </div>

                <!-- Profile Header -->
                <div class="profile-header-card">
                    <div class="profile-top">
                        <div class="profile-avatar-wrapper">
                            <div class="profile-avatar">AS</div>
                            <button class="avatar-edit-btn" title="Change Photo"><i class="fas fa-camera"></i></button>
                            <div class="online-indicator"></div>
                        </div>
                        <div class="profile-info">
                            <h1 class="profile-name">Asha Sharma</h1>
                            <span class="profile-role-badge"><i class="fas fa-shield-alt"></i>Admission Manager</span>
                            <div class="profile-meta">
                                <div class="profile-meta-item"><i class="fas fa-id-badge"></i>ADM-MGR-001</div>
                                <div class="profile-meta-item"><i class="fas fa-envelope"></i>asha.sharma@eduflowcrm.com</div>
                                <div class="profile-meta-item"><i class="fas fa-phone"></i>+91 98765 10001</div>
                                <div class="profile-meta-item"><i class="fas fa-calendar"></i>Joined Aug 2021</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row g-3">
                    <div class="col-lg-12">
                        <!-- Personal Information (View Mode) -->
                        <div class="detail-section view-mode" id="viewMode">
                            <div class="section-header">
                                <div class="section-title-icon">
                                    <div class="section-icon"><i class="fas fa-user"></i></div>
                                    <div class="section-title">
                                        <h3>Personal Information</h3>
                                        <p>Your personal and contact details</p>
                                    </div>
                                </div>
                                <button type="button" class="btn btn-sm btn-primary" onclick="toggleEdit(true)"><i class="fas fa-edit"></i>Edit</button>
                            </div>
                            <div class="info-grid">
                                <div class="info-item"><span class="info-label">Full Name</span><span class="info-value">Asha Sharma</span></div>
                                <div class="info-item"><span class="info-label">Email</span><span class="info-value highlighted">asha.sharma@eduflowcrm.com</span></div>
                                <div class="info-item"><span class="info-label">Phone</span><span class="info-value highlighted">+91 98765 10001</span></div>
                                <div class="info-item"><span class="info-label">Department</span><span class="info-value">Admissions</span></div>
                                <div class="info-item"><span class="info-label">Designation</span><span class="info-value">Admission Manager</span></div>
                                <div class="info-item"><span class="info-label">Employee ID</span><span class="info-value highlighted">ADM-MGR-001</span></div>
                                <div class="info-item"><span class="info-label">Date of Birth</span><span class="info-value">August 12, 1988</span></div>
                                <div class="info-item"><span class="info-label">Gender</span><span class="info-value">Female</span></div>
                                <div class="info-item" style="grid-column: 1/-1"><span class="info-label">Address</span><span class="info-value">Pune, Maharashtra</span></div>
                                <div class="info-item" style="grid-column: 1/-1"><span class="info-label">Bio</span><span class="info-value">Coordinates admission operations and application processing.</span></div>
                            </div>
                        </div>

                        <!-- Personal Information (Edit Mode) -->
                        <div class="detail-section edit-form" id="editMode">
                            <div class="section-header">
                                <div class="section-title-icon">
                                    <div class="section-icon"><i class="fas fa-edit"></i></div>
                                    <div class="section-title">
                                        <h3>Edit Profile</h3>
                                        <p>Update your personal details</p>
                                    </div>
                                </div>
                            </div>

                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label required" for="editFirstName">First Name</label>
                                        <asp:TextBox ID="editFirstName" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="Asha" MaxLength="50" />
                                        <asp:RequiredFieldValidator ID="rfvEditFirstName" runat="server"
                                            ControlToValidate="editFirstName" ValidationGroup="EditProfile"
                                            ErrorMessage="First name is required." CssClass="validation-error"
                                            Display="Dynamic" />
                                        <asp:RegularExpressionValidator ID="revEditFirstName" runat="server"
                                            ControlToValidate="editFirstName" ValidationGroup="EditProfile"
                                            ValidationExpression="^[A-Za-z][A-Za-z .'-]{0,49}$"
                                            ErrorMessage="First name must be 1-50 characters and contain only letters, spaces, periods, apostrophes, or hyphens."
                                            CssClass="validation-error" Display="Dynamic" />
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label required" for="editLastName">Last Name</label>
                                        <asp:TextBox ID="editLastName" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="Sharma" MaxLength="50" />
                                        <asp:RequiredFieldValidator ID="rfvEditLastName" runat="server"
                                            ControlToValidate="editLastName" ValidationGroup="EditProfile"
                                            ErrorMessage="Last name is required." CssClass="validation-error"
                                            Display="Dynamic" />
                                        <asp:RegularExpressionValidator ID="revEditLastName" runat="server"
                                            ControlToValidate="editLastName" ValidationGroup="EditProfile"
                                            ValidationExpression="^[A-Za-z][A-Za-z .'-]{0,49}$"
                                            ErrorMessage="Last name must be 1-50 characters and contain only letters, spaces, periods, apostrophes, or hyphens."
                                            CssClass="validation-error" Display="Dynamic" />
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label required" for="editEmail">Email</label>
                                        <asp:TextBox ID="editEmail" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="asha.sharma@eduflowcrm.com"
                                            TextMode="Email" MaxLength="254" />
                                        <asp:RequiredFieldValidator ID="rfvEditEmail" runat="server"
                                            ControlToValidate="editEmail" ValidationGroup="EditProfile"
                                            ErrorMessage="Email is required." CssClass="validation-error"
                                            Display="Dynamic" />
                                        <asp:RegularExpressionValidator ID="revEditEmail" runat="server"
                                            ControlToValidate="editEmail" ValidationGroup="EditProfile"
                                            ValidationExpression="^[A-Za-z0-9.!#$%&amp;'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+$"
                                            ErrorMessage="Enter a valid email address." CssClass="validation-error"
                                            Display="Dynamic" />
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label required" for="editPhone">Phone</label>
                                        <asp:TextBox ID="editPhone" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="+91 98765 10001" MaxLength="16" />
                                        <asp:RequiredFieldValidator ID="rfvEditPhone" runat="server"
                                            ControlToValidate="editPhone" ValidationGroup="EditProfile"
                                            ErrorMessage="Phone number is required." CssClass="validation-error"
                                            Display="Dynamic" />
                                        <asp:RegularExpressionValidator ID="revEditPhone" runat="server"
                                            ControlToValidate="editPhone" ValidationGroup="EditProfile"
                                            ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$"
                                            ErrorMessage="Enter a valid 10-digit Indian mobile number."
                                            CssClass="validation-error" Display="Dynamic" />
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label required" for="editDob">Date of Birth</label>
                                        <asp:TextBox ID="editDob" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="1988-08-12" TextMode="Date" />
                                        <asp:RequiredFieldValidator ID="rfvEditDob" runat="server"
                                            ControlToValidate="editDob" ValidationGroup="EditProfile"
                                            ErrorMessage="Date of birth is required." CssClass="validation-error"
                                            Display="Dynamic" />
                                        <asp:CustomValidator ID="cvEditDob" runat="server"
                                            ControlToValidate="editDob" ValidationGroup="EditProfile"
                                            OnServerValidate="cvEditDob_ServerValidate"
                                            ClientValidationFunction="validateEditDob"
                                            ErrorMessage="Enter a valid date of birth between 01-Jan-1900 and today."
                                            CssClass="validation-error" Display="Dynamic" ValidateEmptyText="false" />
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label required" for="editGender">Gender</label>
                                        <asp:DropDownList ID="editGender" runat="server" ClientIDMode="Static"
                                            CssClass="form-select">
                                            <asp:ListItem Value="">Select Gender</asp:ListItem>
                                            <asp:ListItem Value="Female">Female</asp:ListItem>
                                            <asp:ListItem Value="Male">Male</asp:ListItem>
                                            <asp:ListItem Value="Other">Other</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvEditGender" runat="server"
                                            ControlToValidate="editGender" InitialValue=""
                                            ValidationGroup="EditProfile" ErrorMessage="Select a gender."
                                            CssClass="validation-error" Display="Dynamic" />
                                    </div>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label required" for="editAddress">Address</label>
                                <asp:TextBox ID="editAddress" runat="server" ClientIDMode="Static"
                                    TextMode="MultiLine" CssClass="form-control" Rows="3" MaxLength="250">Pune, Maharashtra</asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvEditAddress" runat="server"
                                    ControlToValidate="editAddress" ValidationGroup="EditProfile"
                                    ErrorMessage="Address is required." CssClass="validation-error"
                                    Display="Dynamic" />
                                <asp:RegularExpressionValidator ID="revEditAddress" runat="server"
                                    ControlToValidate="editAddress" ValidationGroup="EditProfile"
                                    ValidationExpression="^[\s\S]{1,250}$"
                                    ErrorMessage="Address must be between 1 and 250 characters."
                                    CssClass="validation-error" Display="Dynamic" />
                            </div>

                            <div class="form-group">
                                <label class="form-label required" for="editBio">Bio</label>
                                <asp:TextBox ID="editBio" runat="server" ClientIDMode="Static"
                                    TextMode="MultiLine" CssClass="form-control" Rows="3" MaxLength="500">Coordinates admission operations and application processing.</asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvEditBio" runat="server"
                                    ControlToValidate="editBio" ValidationGroup="EditProfile"
                                    ErrorMessage="Bio is required." CssClass="validation-error"
                                    Display="Dynamic" />
                                <asp:RegularExpressionValidator ID="revEditBio" runat="server"
                                    ControlToValidate="editBio" ValidationGroup="EditProfile"
                                    ValidationExpression="^[\s\S]{1,500}$"
                                    ErrorMessage="Bio must be between 1 and 500 characters."
                                    CssClass="validation-error" Display="Dynamic" />
                            </div>

                            <div class="form-actions">
                                <button type="button" class="btn btn-secondary" onclick="toggleEdit(false)">
                                    <i class="fas fa-times"></i>Cancel
                                </button>
                                <asp:Button ID="btnSaveProfile" runat="server" ClientIDMode="Static"
                                    CssClass="btn btn-primary" Text="Save Changes"
                                    ValidationGroup="EditProfile" CausesValidation="true"
                                    OnClick="btnSaveProfile_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <script type="text/javascript">
            function validateEditDob(sender, args) {
                if (!args.Value) {
                    args.IsValid = false;
                    return;
                }

                var dob = new Date(args.Value + "T00:00:00");
                var minimum = new Date("1900-01-01T00:00:00");
                var today = new Date();
                today.setHours(0, 0, 0, 0);

                args.IsValid = !isNaN(dob.getTime()) &&
                    dob >= minimum && dob <= today;
            }
        </script>
    </form>
    <script>
            function toggleEdit(show) {
                document.getElementById('viewMode').classList.toggle('hide', show);
                document.getElementById('editMode').classList.toggle('show', show);
            }
            function saveProfile() {
                if (typeof Page_ClientValidate === 'function' && !Page_ClientValidate('ProfileEdit')) return;
                var fullName = (document.getElementById('editFirstName').value.trim() + ' ' + document.getElementById('editLastName').value.trim()).trim();
                var fields = {
                    'Full Name': fullName,
                    'Email': document.getElementById('editEmail').value.trim(),
                    'Phone': document.getElementById('editPhone').value.trim(),
                    'Date of Birth': document.getElementById('editDob').value,
                    'Gender': document.getElementById('editGender').value,
                    'Address': document.getElementById('editAddress').value.trim(),
                    'Bio': document.getElementById('editBio').value.trim()
                };
                document.querySelectorAll('#viewMode .info-item').forEach(function (item) {
                    var label = item.querySelector('.info-label');
                    if (label && Object.prototype.hasOwnProperty.call(fields, label.textContent.trim())) {
                        item.querySelector('.info-value').textContent = fields[label.textContent.trim()];
                    }
                });
                document.querySelector('.profile-name').textContent = fullName;
                var meta = document.querySelectorAll('.profile-meta-item');
                if (meta.length > 1) meta[1].lastChild.nodeValue = ' ' + fields.Email;
                if (meta.length > 2) meta[2].lastChild.nodeValue = ' ' + fields.Phone;
                var parts = fullName.split(/\s+/).filter(Boolean);
                document.querySelector('.profile-avatar').textContent = parts.length > 1 ? parts[0][0] + parts[parts.length - 1][0] : (parts[0] || '').substring(0, 2);
                toggleEdit(false);
            }
            document.getElementById('editProfileBtn').addEventListener('click', function () { toggleEdit(true); });
                    function validateProfileEdit(source, args) {
                var firstName = document.getElementById('editFirstName').value.trim();
                var lastName = document.getElementById('editLastName').value.trim();
                var email = document.getElementById('editEmail');
                var phone = document.getElementById('editPhone').value.trim();
                email.required = true;
                args.IsValid = !!firstName && !!lastName && email.checkValidity() && /^[0-9+()\s-]{7,20}$/.test(phone);
            }</script>
</asp:Content>
