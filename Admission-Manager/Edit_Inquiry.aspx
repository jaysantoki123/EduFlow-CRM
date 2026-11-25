<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Edit_Inquiry.aspx.cs"
    Inherits="EduFlow.Admission_Manager.Edit_Inquiry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Edit Inquiry | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Same styles as add-inquiry.html */
        .form-card {
            background: rgba(255, 255, 255, 0.8);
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
            color: var(--on-surface);
            margin-bottom: var(--spacing-md);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.1) 0%, rgba(0, 81, 213, 0.1) 100%);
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
            letter-spacing: 0.02em;
        }

            .form-label.required::after {
                content: '*';
                color: var(--danger);
                margin-left: 4px;
            }

        .form-control,
        .form-select {
            height: 48px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 12px 16px;
            font-size: 14px;
            background: white;
            transition: all 0.2s ease;
        }

            .form-control:focus,
            .form-select:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

            .form-control.is-invalid {
                border-color: var(--error);
            }

        textarea.form-control {
            height: 120px;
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

        .radio-group,
        .checkbox-group {
            display: flex;
            gap: var(--spacing-lg);
            flex-wrap: wrap;
        }

        .radio-option,
        .checkbox-option {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
        }

            .radio-option input[type="radio"],
            .checkbox-option input[type="checkbox"] {
                width: 18px;
                height: 18px;
                cursor: pointer;
                accent-color: var(--primary);
            }

            .radio-option label,
            .checkbox-option label {
                font-size: 14px;
                color: var(--on-surface);
                cursor: pointer;
                margin: 0;
            }

        .input-with-icon {
            position: relative;
        }

            .input-with-icon i {
                position: absolute;
                left: 16px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--on-surface-variant);
            }

            .input-with-icon .form-control {
                padding-left: 44px;
            }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl);
        }

        .info-alert {
            background: rgba(79, 70, 229, 0.1);
            border: 1px solid rgba(79, 70, 229, 0.2);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: flex-start;
            gap: 12px;
        }

            .info-alert i {
                color: var(--primary);
                font-size: 20px;
                margin-top: 2px;
            }

        .info-alert-content {
            flex: 1;
        }

        .info-alert-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--primary);
            margin: 0 0 4px 0;
        }

        .info-alert-text {
            font-size: 13px;
            color: var(--on-surface);
            margin: 0;
        }

        @media (max-width: 768px) {
            .form-card {
                padding: var(--spacing-lg);
            }

            .radio-group,
            .checkbox-group {
                flex-direction: column;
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

            .table-container,
            .user-table-card,
            .inquiry-table-card,
            .counseling-table-card,
            .followup-table-card,
            .student-table-card,
            .application-table-card {
                overflow-x: auto !important;
                -webkit-overflow-scrolling: touch;
            }

            .table,
            .user-table,
            .matrix-table {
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
              <div class="topbar-search">
    <i class="fas fa-search"></i>
    <input type="text" placeholder="Search applications, students...">
</div>
            </div>
           
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1">Edit Inquiry</h1>
                    <p class="text-muted">Inquiry ID: #INQ-2024-001</p>
                </div>
                <a href="<%= ResolveUrl("~/Admission-Manager/Inquiry_List.aspx") %>" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    Back to List
                </a>
            </div>

            <!-- Info Alert -->
            <div class="info-alert">
                <i class="fas fa-info-circle"></i>
                <div class="info-alert-content">
                    <p class="info-alert-title">Editing Inquiry</p>
                    <p class="info-alert-text">
                        You are editing the inquiry for Rajesh Kumar. Created on Dec 15, 2024
                            at 10:30 AM
                    </p>
                </div>
            </div>

            <!-- Form -->
            <form id="editInquiryForm" runat="server">
                <!-- Personal Information -->
                <div class="form-card">
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon">
                                <i class="fas fa-user"></i>
                            </div>
                            <span>Personal Information</span>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">First Name</label>
                                    <asp:TextBox ID="firstName" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="Rajesh" />
                                    <asp:RegularExpressionValidator ID="revFirstName" runat="server"
                                        ControlToValidate="firstName" ValidationExpression="^[A-Za-z\s.\-']{2,50}$"
                                        ErrorMessage="First name must be 2-50 characters and may contain letters, spaces, periods, hyphens, or apostrophes."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                    <asp:RequiredFieldValidator ID="rfvfirstName" runat="server"
                                        ControlToValidate="firstName" ErrorMessage="First name is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                    <div class="invalid-feedback">First name is required</div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">Middle Name</label>
                                    <asp:TextBox ID="middleName" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="" />
                                    <asp:RequiredFieldValidator ID="rfvMiddleName" runat="server"
                                        ControlToValidate="middleName" ErrorMessage="Middle name is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revMiddleName" runat="server"
                                        ControlToValidate="middleName"
                                        ValidationExpression="^$|^[A-Za-z\s.\-']{1,50}$"
                                        ErrorMessage="Middle name may contain only letters, spaces, periods, hyphens, or apostrophes (maximum 50 characters)."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">Last Name</label>
                                    <asp:TextBox ID="lastName" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="Kumar" />
                                    <asp:RegularExpressionValidator ID="revLastName" runat="server"
                                        ControlToValidate="lastName" ValidationExpression="^[A-Za-z\s.\-']{2,50}$"
                                        ErrorMessage="Last name must be 2-50 characters and may contain letters, spaces, periods, hyphens, or apostrophes."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                    <asp:RequiredFieldValidator ID="rfvlastName" runat="server"
                                        ControlToValidate="lastName" ErrorMessage="Last name is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                    <div class="invalid-feedback">Last name is required</div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Email Address</label>
                                    <div class="input-with-icon">
                                        <i class="fas fa-envelope"></i>
                                        <asp:TextBox ID="email" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="rajesh.kumar@email.com"
                                            TextMode="Email" />
                                        <asp:RegularExpressionValidator ID="revemailFormat" runat="server"
                                            ControlToValidate="email"
                                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                            ErrorMessage="Enter a valid email address." CssClass="validation-error"
                                            ValidationGroup="EditInquiry" Display="Dynamic" />
                                        <asp:RequiredFieldValidator ID="rfvemail" runat="server"
                                            ControlToValidate="email" ErrorMessage="Email address is required."
                                            CssClass="validation-error" ValidationGroup="EditInquiry"
                                            Display="Dynamic" />
                                    </div>
                                    <div class="invalid-feedback">Please enter a valid email</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Phone Number</label>
                                    <div class="input-with-icon">
                                        <i class="fas fa-phone"></i>
                                        <asp:TextBox ID="phone" runat="server" ClientIDMode="Static"
                                            CssClass="form-control" Text="+91 98765 43210" />
                                        <asp:RegularExpressionValidator ID="revphoneFormat" runat="server"
                                            ControlToValidate="phone"
                                            ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$"
                                            ErrorMessage="Enter a valid 10-digit Indian mobile number."
                                            CssClass="validation-error" ValidationGroup="EditInquiry"
                                            Display="Dynamic" />
                                        <asp:RequiredFieldValidator ID="rfvphone" runat="server"
                                            ControlToValidate="phone" ErrorMessage="Phone number is required."
                                            CssClass="validation-error" ValidationGroup="EditInquiry"
                                            Display="Dynamic" />
                                    </div>
                                    <div class="invalid-feedback">Phone number is required</div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">Date of Birth</label>
                                    <asp:TextBox ID="dob" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="2000-05-15" TextMode="Date" />
                                    <asp:RangeValidator ID="rngDob" runat="server" ControlToValidate="dob"
                                        Type="Date" MinimumValue="1900-01-01" MaximumValue="2026-10-15"
                                        ErrorMessage="Enter a valid date of birth between 01-Jan-1900 and 15-Oct-2026."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                    <asp:RequiredFieldValidator ID="rfvdob" runat="server" ControlToValidate="dob"
                                        ErrorMessage="Date of birth is required." CssClass="validation-error"
                                        ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <div class="invalid-feedback">Date of birth is required</div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">Gender</label>
                                    <asp:DropDownList ID="gender" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Gender</asp:ListItem>
                                        <asp:ListItem Value="male" Selected="True">Male</asp:ListItem>
                                        <asp:ListItem Value="female">Female</asp:ListItem>
                                        <asp:ListItem Value="other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvgender" runat="server"
                                        ControlToValidate="gender" ErrorMessage="Select a gender."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic"
                                        InitialValue="" />
                                    <div class="invalid-feedback">Gender is required</div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">Nationality</label>
                                    <asp:DropDownList ID="nationality" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Nationality</asp:ListItem>
                                        <asp:ListItem Value="indian" Selected="True">Indian</asp:ListItem>
                                        <asp:ListItem Value="other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvNationality" runat="server"
                                        ControlToValidate="nationality" InitialValue=""
                                        ErrorMessage="Select a nationality." CssClass="validation-error"
                                        ValidationGroup="EditInquiry" Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label required">Address</label>
                            <asp:TextBox ID="address" runat="server" ClientIDMode="Static" TextMode="MultiLine"
                                CssClass="form-control" Rows="3">123 Main Street, Sector 5</asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                                ControlToValidate="address" ErrorMessage="Address is required."
                                CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                            <asp:RegularExpressionValidator ID="revAddressLength" runat="server"
                                ControlToValidate="address" ValidationExpression="^[\s\S]{0,250}$"
                                ErrorMessage="Address cannot exceed 250 characters." CssClass="validation-error"
                                ValidationGroup="EditInquiry" Display="Dynamic" />
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">City</label>
                                    <asp:TextBox ID="city" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="Mumbai" />
                                    <asp:RequiredFieldValidator ID="rfvCity" runat="server"
                                        ControlToValidate="city" ErrorMessage="City is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revCity" runat="server"
                                        ControlToValidate="city"
                                        ValidationExpression="^$|^[A-Za-z][A-Za-z\s.\-']{0,49}$"
                                        ErrorMessage="Enter a valid city name (maximum 50 characters)."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">State</label>
                                    <asp:TextBox ID="state" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="Maharashtra" />
                                    <asp:RequiredFieldValidator ID="rfvState" runat="server"
                                        ControlToValidate="state" ErrorMessage="State is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revState" runat="server"
                                        ControlToValidate="state"
                                        ValidationExpression="^$|^[A-Za-z][A-Za-z\s.\-']{0,49}$"
                                        ErrorMessage="Enter a valid state name (maximum 50 characters)."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required">PIN Code</label>
                                    <asp:TextBox ID="pincode" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="400001" />
                                    <asp:RequiredFieldValidator ID="rfvPincode" runat="server"
                                        ControlToValidate="pincode" ErrorMessage="PIN code is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revpincodeFormat" runat="server"
                                        ControlToValidate="pincode" ValidationExpression="^[0-9]{6}$"
                                        ErrorMessage="Enter a valid 6-digit pincode." CssClass="validation-error"
                                        ValidationGroup="EditInquiry" Display="Dynamic" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Academic Details -->
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon">
                                <i class="fas fa-graduation-cap"></i>
                            </div>
                            <span>Academic Details</span>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Highest Qualification</label>
                                    <asp:DropDownList ID="qualification" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Qualification</asp:ListItem>
                                        <asp:ListItem Value="10th">10th Standard</asp:ListItem>
                                        <asp:ListItem Value="12th" Selected="True">12th Standard</asp:ListItem>
                                        <asp:ListItem Value="diploma">Diploma</asp:ListItem>
                                        <asp:ListItem Value="bachelors">Bachelor's Degree</asp:ListItem>
                                        <asp:ListItem Value="masters">Master's Degree</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvqualification" runat="server"
                                        ControlToValidate="qualification" ErrorMessage="Select a qualification."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic"
                                        InitialValue="" />
                                    <div class="invalid-feedback">Qualification is required</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Percentage/CGPA</label>
                                    <asp:TextBox ID="marks" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="85%" />
                                    <asp:RequiredFieldValidator ID="rfvMarks" runat="server"
                                        ControlToValidate="marks" ErrorMessage="Percentage/CGPA is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revmarksFormat" runat="server"
                                        ControlToValidate="marks"
                                        ValidationExpression="^(100(\.0{1,2})?%?|[0-9]{1,2}(\.[0-9]{1,2})?%?|10(\.0{1,2})?\s*CGPA|[0-9](\.[0-9]{1,2})?\s*CGPA)$"
                                        ErrorMessage="Enter a percentage from 0 to 100 or a CGPA."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Last Institution</label>
                                    <asp:TextBox ID="lastInstitution" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="ABC Higher Secondary School" />
                                    <asp:RegularExpressionValidator ID="revLastInstitution" runat="server"
                                        ControlToValidate="lastInstitution"
                                        ValidationExpression="^[A-Za-z0-9][A-Za-z0-9\s.,()&'\-/]{1,149}$"
                                        ErrorMessage="Enter a valid institution name (2-150 characters)."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RequiredFieldValidator ID="rfvLastInstitution" runat="server"
                                        ControlToValidate="lastInstitution" ErrorMessage="Last institution is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Year of Passing</label>
                                    <asp:TextBox ID="yearOfPassing" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="2023" TextMode="Number" />
                                    <asp:RequiredFieldValidator ID="rfvYearOfPassing" runat="server"
                                        ControlToValidate="yearOfPassing" ErrorMessage="Year of passing is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RangeValidator ID="rngyearOfPassingYear" runat="server"
                                        ControlToValidate="yearOfPassing" Type="Integer" MinimumValue="1990"
                                        MaximumValue="2026"
                                        ErrorMessage="Passing year must be between 1990 and 2026."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Inquiry Information -->
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon">
                                <i class="fas fa-clipboard-list"></i>
                            </div>
                            <span>Inquiry Information</span>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Course Interested</label>
                                    <asp:DropDownList ID="courseInterest" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Course</asp:ListItem>
                                        <asp:ListItem Value="btech-cse" Selected="True">B.Tech Computer Science
                                        </asp:ListItem>
                                        <asp:ListItem Value="btech-me">B.Tech Mechanical</asp:ListItem>
                                        <asp:ListItem Value="mba">MBA</asp:ListItem>
                                        <asp:ListItem Value="bca">BCA</asp:ListItem>
                                        <asp:ListItem Value="bsc">B.Sc Physics</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvcourseInterest" runat="server"
                                        ControlToValidate="courseInterest" ErrorMessage="Select a course."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic"
                                        InitialValue="" />
                                    <div class="invalid-feedback">Course interest is required</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Inquiry Source</label>
                                    <asp:DropDownList ID="source" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Source</asp:ListItem>
                                        <asp:ListItem Value="website" Selected="True">Website</asp:ListItem>
                                        <asp:ListItem Value="referral">Referral</asp:ListItem>
                                        <asp:ListItem Value="social">Social Media</asp:ListItem>
                                        <asp:ListItem Value="walkin">Walk-in</asp:ListItem>
                                        <asp:ListItem Value="exhibition">Exhibition</asp:ListItem>
                                        <asp:ListItem Value="advertisement">Advertisement</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvsource" runat="server"
                                        ControlToValidate="source" ErrorMessage="Select an inquiry source."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic"
                                        InitialValue="" />
                                    <div class="invalid-feedback">Source is required</div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Priority</label>
                                    <div class="radio-group">
                                        <div class="radio-option">
                                            <asp:RadioButton ID="priorityHigh" runat="server" ClientIDMode="Static"
                                                GroupName="priority" />
                                            <label for="priorityHigh">High</label>
                                        </div>
                                        <div class="radio-option">
                                            <asp:RadioButton ID="priorityMedium" runat="server" ClientIDMode="Static"
                                                GroupName="priority" />
                                            <label for="priorityMedium">Medium</label>
                                        </div>
                                        <div class="radio-option">
                                            <asp:RadioButton ID="priorityLow" runat="server" ClientIDMode="Static"
                                                GroupName="priority" />
                                            <label for="priorityLow">Low</label>
                                        </div>
                                    </div>
                                    <asp:CustomValidator ID="cvPriority" runat="server"
                                        ErrorMessage="Select a priority."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" OnServerValidate="cvPriority_ServerValidate"
                                        ClientValidationFunction="validatePriority" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Preferred Session</label>
                                    <asp:DropDownList ID="preferredSession" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Session</asp:ListItem>
                                        <asp:ListItem Value="2024-2025" Selected="True">2024-2025</asp:ListItem>
                                        <asp:ListItem Value="2025-2026">2025-2026</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvPreferredSession" runat="server"
                                        ControlToValidate="preferredSession" InitialValue=""
                                        ErrorMessage="Select a preferred session." CssClass="validation-error"
                                        ValidationGroup="EditInquiry" Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label required">Additional Notes</label>
                            <asp:TextBox ID="notes" runat="server" ClientIDMode="Static" TextMode="MultiLine"
                                CssClass="form-control" Rows="4">Student is very interested in AI and Machine
          Learning.</asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvNotes" runat="server"
                                ControlToValidate="notes" ErrorMessage="Additional notes are required."
                                CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                            <asp:RegularExpressionValidator ID="revNotesLength" runat="server"
                                ControlToValidate="notes" ValidationExpression="^[\s\S]{0,1000}$"
                                ErrorMessage="Additional notes cannot exceed 1000 characters."
                                CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                        </div>
                    </div>

                    <!-- Assignment & Status -->
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon">
                                <i class="fas fa-user-check"></i>
                            </div>
                            <span>Assignment & Status</span>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Assign to Counselor</label>
                                    <asp:DropDownList ID="assignCounselor" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="">Select Counselor</asp:ListItem>
                                        <asp:ListItem Value="1" Selected="True">Sarah Patel</asp:ListItem>
                                        <asp:ListItem Value="2">Rahul Gupta</asp:ListItem>
                                        <asp:ListItem Value="3">Meera Patil</asp:ListItem>
                                        <asp:ListItem Value="4">Vikram Kumar</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvAssignCounselor" runat="server"
                                        ControlToValidate="assignCounselor" InitialValue=""
                                        ErrorMessage="Select a counselor." CssClass="validation-error"
                                        ValidationGroup="EditInquiry" Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Status</label>
                                    <asp:DropDownList ID="status" runat="server" ClientIDMode="Static"
                                        CssClass="form-select">
                                        <asp:ListItem Value="new" Selected="True">New</asp:ListItem>
                                        <asp:ListItem Value="contacted">Contacted</asp:ListItem>
                                        <asp:ListItem Value="qualified">Qualified</asp:ListItem>
                                        <asp:ListItem Value="converted">Converted</asp:ListItem>
                                        <asp:ListItem Value="lost">Lost</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvstatus" runat="server"
                                        ControlToValidate="status" InitialValue="" ErrorMessage="Select a status."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Follow-up Required</label>
                            <div class="checkbox-group">
                                <div class="checkbox-option">
                                    <asp:CheckBox ID="followupRequired" runat="server" ClientIDMode="Static"
                                        Checked="true" />
                                    <label for="followupRequired">Yes, schedule follow-up</label>
                                </div>
                            </div>
                        </div>

                        <div class="row" id="followupFields">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Follow-up Date</label>
                                    <asp:TextBox ID="followupDate" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="2024-12-20" TextMode="Date" />
                                    <asp:RequiredFieldValidator ID="rfvFollowupDate" runat="server"
                                        ControlToValidate="followupDate" ErrorMessage="Follow-up date is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                    <asp:RangeValidator ID="rngFollowupDate" runat="server"
                                        ControlToValidate="followupDate" Type="Date" MinimumValue="2026-10-15"
                                        MaximumValue="2099-12-31"
                                        ErrorMessage="Follow-up date must be today or a future date."
                                        CssClass="validation-error" ValidationGroup="EditInquiry"
                                        Display="Dynamic" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Follow-up Time</label>
                                    <asp:TextBox ID="followupTime" runat="server" ClientIDMode="Static"
                                        CssClass="form-control" Text="10:00" TextMode="Time" />
                                    <asp:RequiredFieldValidator ID="rfvFollowupTime" runat="server"
                                        ControlToValidate="followupTime" ErrorMessage="Follow-up time is required."
                                        CssClass="validation-error" ValidationGroup="EditInquiry" Display="Dynamic" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <asp:ValidationSummary ID="vsEditInquiry" runat="server" ValidationGroup="EditInquiry"
                        CssClass="validation-error" HeaderText="Please correct the following errors:"
                        DisplayMode="BulletList" />

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <a href="<%= ResolveUrl(" ~/Admission-Manager/Inquiry_List.aspx") %>" class="btn
      btn-secondary">
                            <i class="fas fa-times"></i>
                            Cancel
                        </a>
                        <asp:Button ID="btnUpdateInquiry" runat="server" CssClass="btn btn-primary"
                            Text="Update Inquiry" ValidationGroup="EditInquiry" CausesValidation="true" />
                    </div>
                </div>
            </form>
        </div>
    </main>
</asp:Content>
