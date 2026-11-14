<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Change_Password.aspx.cs" Inherits="EduFlow.Admission_Manager.Change_Password" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Change Password - EduFlow
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .password-layout {
            max-width: 800px;
            margin: 0 auto
        }

        .password-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg)
        }

        .card-header-icon {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-xl);
            padding-bottom: var(--spacing-md);
            border-bottom: 2px solid var(--border-subtle)
        }

        .card-icon {
            width: 56px;
            height: 56px;
            background: linear-gradient(135deg,var(--primary),var(--secondary));
            border-radius: var(--radius-xl);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px
        }

        .card-header-text h2 {
            font-size: 22px;
            font-weight: 700;
            margin: 0
        }

        .card-header-text p {
            font-size: 14px;
            color: var(--on-surface-variant);
            margin: 0
        }

        .form-group {
            margin-bottom: var(--spacing-xl)
        }

        .form-label {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: 8px;
            display: block
        }

            .form-label.required::after {
                content: '*';
                color: var(--danger);
                margin-left: 4px
            }

        .password-input-wrapper {
            position: relative
        }

            .password-input-wrapper .form-control {
                padding-right: 48px
            }

        .password-toggle {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--on-surface-variant);
            cursor: pointer;
            padding: 4px;
            transition: color .2s
        }

            .password-toggle:hover {
                color: var(--primary)
            }

        .form-control {
            height: 48px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 12px 16px;
            font-size: 14px;
            background: white;
            width: 100%
        }

            .form-control:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79,70,229,.1)
            }

            .form-control.is-invalid {
                border-color: var(--error)
            }

            .form-control.is-valid {
                border-color: var(--success)
            }

        .invalid-feedback {
            font-size: 12px;
            color: var(--error);
            margin-top: 4px;
            display: none
        }

        .form-control.is-invalid ~ .invalid-feedback {
            display: block
        }

        /* Strength Meter */
        .strength-section {
            margin-top: var(--spacing-md);
            padding: var(--spacing-md);
            background: rgba(79,70,229,.05);
            border-radius: var(--radius-lg);
            border: 1px solid rgba(79,70,229,.1)
        }

        .strength-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: 8px;
            display: flex;
            justify-content: space-between
        }

        .strength-text {
            font-size: 12px;
            font-weight: 600
        }

            .strength-text.weak {
                color: var(--danger)
            }

            .strength-text.medium {
                color: var(--warning)
            }

            .strength-text.strong {
                color: var(--success)
            }

        .strength-bar {
            height: 6px;
            background: var(--border-subtle);
            border-radius: 3px;
            overflow: hidden;
            margin-bottom: var(--spacing-md)
        }

        .strength-fill {
            height: 100%;
            border-radius: 3px;
            transition: all .3s
        }

            .strength-fill.weak {
                width: 33%;
                background: var(--danger)
            }

            .strength-fill.medium {
                width: 66%;
                background: var(--warning)
            }

            .strength-fill.strong {
                width: 100%;
                background: var(--success)
            }

        .requirements-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: 6px
        }

            .requirements-list li {
                font-size: 13px;
                color: var(--on-surface-variant);
                display: flex;
                align-items: center;
                gap: 8px
            }

                .requirements-list li i {
                    font-size: 12px;
                    width: 16px;
                    text-align: center
                }

                .requirements-list li.valid {
                    color: var(--success)
                }

                    .requirements-list li.valid i {
                        color: var(--success)
                    }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl)
        }

        /* Security Tips */
        .tips-card {
            background: linear-gradient(135deg,rgba(79,70,229,.05),rgba(0,81,213,.05));
            border: 1px solid rgba(79,70,229,.15);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl)
        }

        .tips-title {
            font-size: 16px;
            font-weight: 600;
            color: var(--primary);
            margin-bottom: var(--spacing-md);
            display: flex;
            align-items: center;
            gap: 8px
        }

        .tips-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm)
        }

            .tips-list li {
                font-size: 14px;
                color: var(--on-surface-variant);
                display: flex;
                align-items: flex-start;
                gap: 10px;
                padding: var(--spacing-sm) 0
            }

                .tips-list li i {
                    color: var(--primary);
                    margin-top: 3px;
                    flex-shrink: 0
                }

        /* Last Changed Info */
        .last-changed {
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg)
        }

        .last-changed-icon {
            width: 40px;
            height: 40px;
            border-radius: var(--radius-full);
            background: rgba(34,197,94,.1);
            color: var(--success);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px
        }

        .last-changed-text {
            font-size: 14px;
            font-weight: 600;
            margin: 0
        }

        .last-changed-date {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0
        }

        @media(max-width:768px) {
            .form-actions {
                flex-direction: column
            }

                .form-actions button {
                    width: 100%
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
            <div class="topbar-search">
                <i class="fas fa-search"></i>
                <input type="text" placeholder="Search applications, students...">
            </div>
        </header>

        <div class="content-area">
            <div class="password-layout">
                <div class="mb-4">
                    <h1 class="headline-lg mb-1">Change Password</h1>
                    <p class="text-muted">Update your account password to keep it secure</p>
                </div>

                <!-- Last Changed -->
                <div class="last-changed">
                    <div class="last-changed-icon"><i class="fas fa-check-circle"></i></div>
                    <div>
                        <p class="last-changed-text">Password last changed</p>
                        <p class="last-changed-date">November 28, 2024 at 3:45 PM  18 days ago</p>
                    </div>
                </div>

                <div class="row g-3">
                    <div class="col-lg-7">
                        <div class="password-card">
                            <div class="card-header-icon">
                                <div class="card-icon"><i class="fas fa-key"></i></div>
                                <div class="card-header-text">
                                    <h2>Set New Password</h2>
                                    <p>Must be different from your last 5 passwords</p>
                                </div>
                            </div>


                            <form id="passwordForm" runat="server">
                                <asp:Literal ID="litPasswordAlert" runat="server" />

                               
                                <!-- Current Password -->
                                <div class="form-group">
                                    <label class="form-label required" for="currentPassword">
                                        Current Password
                                    </label>

                                    <div class="password-input-wrapper">
                                        <asp:TextBox
                                            ID="currentPassword"
                                            runat="server"
                                            ClientIDMode="Static"
                                            CssClass="form-control"
                                            TextMode="Password"
                                            autocomplete="current-password" />

                                        <button type="button"
                                            class="password-toggle"
                                            onclick="togglePasswordVisibility('currentPassword',this)">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>

                                    <asp:RequiredFieldValidator
                                        ID="rfvCurrentPassword"
                                        runat="server"
                                        ControlToValidate="currentPassword"
                                        ErrorMessage="Current password is required."
                                        CssClass="validation-error"
                                        Display="Dynamic"
                                        ValidationGroup="ChangePassword" />
                                </div>

                                <!-- New Password -->
                                <div class="form-group">
                                    <label class="form-label required" for="newPassword">
                                        New Password
                                    </label>

                                    <div class="password-input-wrapper">
                                        <asp:TextBox
                                            ID="newPassword"
                                            runat="server"
                                            ClientIDMode="Static"
                                            CssClass="form-control"
                                            TextMode="Password"
                                            MaxLength="128"
                                            autocomplete="new-password" />

                                        <button type="button"
                                            class="password-toggle"
                                            onclick="togglePasswordVisibility('newPassword',this)">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>

                                    <asp:RequiredFieldValidator
                                        ID="rfvNewPassword"
                                        runat="server"
                                        ControlToValidate="newPassword"
                                        ErrorMessage="New password is required."
                                        CssClass="validation-error"
                                        Display="Dynamic"
                                        ValidationGroup="ChangePassword" />

                                    <asp:RegularExpressionValidator
                                        ID="revNewPassword"
                                        runat="server"
                                        ControlToValidate="newPassword"
                                        ValidationExpression="^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&amp;*()_+\-=\[\]{};':&quot;\\|,.&lt;&gt;/?`~]).{8,128}$"
                                        ErrorMessage="Password must be 8 to 128 characters and include uppercase, lowercase, number, and special character."
                                        CssClass="validation-error"
                                        Display="Dynamic"
                                        ValidationGroup="ChangePassword" />

                                    <asp:CustomValidator
                                        ID="cvDifferentPassword"
                                        runat="server"
                                        ControlToValidate="newPassword"
                                        OnServerValidate="cvDifferentPassword_ServerValidate"
                                        ValidateEmptyText="true"
                                        ErrorMessage="New password must be different from the current password."
                                        CssClass="validation-error"
                                        Display="Dynamic"
                                        ValidationGroup="ChangePassword" />

                                    <div class="strength-section">
                                        <div class="strength-label">
                                            <span>Password Strength</span>
                                            <span class="strength-text" id="strengthText"></span>
                                        </div>

                                        <div class="strength-bar">
                                            <div class="strength-fill" id="strengthFill"></div>
                                        </div>

                                        <ul class="requirements-list">
                                            <li id="req-length">
                                                <i class="fas fa-circle"></i>
                                                At least 8 characters
                                            </li>
                                            <li id="req-upper">
                                                <i class="fas fa-circle"></i>
                                                One uppercase letter (A-Z)
                                            </li>
                                            <li id="req-lower">
                                                <i class="fas fa-circle"></i>
                                                One lowercase letter (a-z)
                                            </li>
                                            <li id="req-number">
                                                <i class="fas fa-circle"></i>
                                                One number (0-9)
                                            </li>
                                            <li id="req-special">
                                                <i class="fas fa-circle"></i>
                                                One special character
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <!-- Confirm New Password -->
                                <div class="form-group">
                                    <label class="form-label required" for="confirmPassword">
                                        Confirm New Password
                                    </label>

                                    <div class="password-input-wrapper">
                                        <asp:TextBox
                                            ID="confirmPassword"
                                            runat="server"
                                            ClientIDMode="Static"
                                            CssClass="form-control"
                                            TextMode="Password"
                                            autocomplete="new-password" />

                                        <button type="button"
                                            class="password-toggle"
                                            onclick="togglePasswordVisibility('confirmPassword',this)">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>

                                    <asp:RequiredFieldValidator
                                        ID="rfvConfirmPassword"
                                        runat="server"
                                        ControlToValidate="confirmPassword"
                                        ErrorMessage="Confirm password is required."
                                        CssClass="validation-error"
                                        Display="Dynamic"
                                        ValidationGroup="ChangePassword" />

                                    <asp:CompareValidator
                                        ID="cvConfirmPassword"
                                        runat="server"
                                        ControlToValidate="confirmPassword"
                                        ControlToCompare="newPassword"
                                        Operator="Equal"
                                        Type="String"
                                        ErrorMessage="New password and confirmation password do not match."
                                        CssClass="validation-error"
                                        Display="Dynamic"
                                        ValidationGroup="ChangePassword" />
                                </div>

                                <!-- Optional Account Preference -->
                                <div class="form-group">
                                    <div class="d-flex align-items-center gap-2">
                                        <asp:CheckBox
                                            ID="logoutAll"
                                            runat="server"
                                            Text="Log out of all other devices after password change"
                                            CssClass="logout-all-checkbox" />
                                    </div>
                                </div>

                                <!-- Form Actions -->
                                <div class="form-actions">
                                    <a href="Profile.aspx" class="btn btn-secondary">
                                        <i class="fas fa-times"></i>
                                        Cancel
                                    </a>

                                    <asp:Button
                                        ID="btnUpdatePassword"
                                        runat="server"
                                        Text="Update Password"
                                        CssClass="btn btn-primary"
                                        ValidationGroup="ChangePassword"
                                        CausesValidation="true"
                                        OnClick="btnUpdatePassword_Click" />
                                </div>

                            </form>

                        </div>
                    </div>

                    <div class="col-lg-5">
                        <div class="tips-card">
                            <h3 class="tips-title"><i class="fas fa-lightbulb"></i>Security Tips</h3>
                            <ul class="tips-list">
                                <li><i class="fas fa-check-circle"></i>Use a unique password that you don't use for other accounts</li>
                                <li><i class="fas fa-check-circle"></i>Use a mix of letters, numbers, and special characters</li>
                                <li><i class="fas fa-check-circle"></i>Avoid using personal information like names or birthdays</li>
                                <li><i class="fas fa-check-circle"></i>Consider using a password manager</li>
                                <li><i class="fas fa-check-circle"></i>Enable Two-Factor Authentication (2FA) for extra security</li>
                                <li><i class="fas fa-check-circle"></i>Change your password every 90 days</li>
                                <li><i class="fas fa-check-circle"></i>Never share your password with anyone</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
</asp:Content>
