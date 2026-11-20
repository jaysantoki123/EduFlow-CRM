<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add_Inquiry.aspx.cs" Inherits="EduFlow.Admission_Manager.Add_Inquiry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Add Inquiry | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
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

                .form-control.is-invalid:focus {
                    box-shadow: 0 0 0 3px rgba(186, 26, 26, 0.1);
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

        .file-upload {
            border: 2px dashed var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-xl);
            text-align: center;
            background: var(--surface-container-low);
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .file-upload:hover {
                border-color: var(--primary);
                background: rgba(79, 70, 229, 0.05);
            }

            .file-upload i {
                font-size: 48px;
                color: var(--primary);
                margin-bottom: var(--spacing-md);
            }

        .file-upload-text {
            font-size: 14px;
            color: var(--on-surface);
            margin-bottom: 4px;
        }

        .file-upload-hint {
            font-size: 12px;
            color: var(--on-surface-variant);
        }

        .tag-input-container {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            padding: 8px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            background: white;
            min-height: 48px;
        }

            .tag-input-container:focus-within {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        .tag {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            background: var(--primary);
            color: white;
            border-radius: var(--radius-full);
            font-size: 13px;
        }

        .tag-remove {
            background: none;
            border: none;
            color: white;
            cursor: pointer;
            padding: 0;
            width: 16px;
            height: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .tag-input {
            border: none;
            outline: none;
            flex: 1;
            min-width: 120px;
            font-size: 14px;
            padding: 4px;
        }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl);
        }

        .progress-steps {
            display: flex;
            justify-content: space-between;
            margin-bottom: var(--spacing-xl);
            position: relative;
        }

            .progress-steps::before {
                content: '';
                position: absolute;
                top: 20px;
                left: 0;
                right: 0;
                height: 2px;
                background: var(--border-subtle);
                z-index: 0;
            }

        .progress-step {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 8px;
            position: relative;
            z-index: 1;
        }

        .step-circle {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: white;
            border: 2px solid var(--border-subtle);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            color: var(--on-surface-variant);
            transition: all 0.3s ease;
        }

        .progress-step.active .step-circle {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }

        .progress-step.completed .step-circle {
            background: var(--success);
            border-color: var(--success);
            color: white;
        }

        .step-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            font-weight: 500;
        }

        .progress-step.active .step-label {
            color: var(--primary);
            font-weight: 600;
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

            <div class="topbar-search">
                <i class="fas fa-search"></i>
                <input type="text" placeholder="Search applications, students...">
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1">Add New Inquiry</h1>
                    <p class="text-muted">Create a new student inquiry record</p>
                </div>
                <a href="<%= ResolveUrl("~/Admission-Manager/Inquiry_List.aspx") %>" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    Back to List
                </a>
            </div>

            <!-- Progress Steps -->
            <div class="form-card">
                <div class="progress-steps">
                    <div class="progress-step active">
                        <div class="step-circle">1</div>
                        <span class="step-label">Personal Info</span>
                    </div>
                    <div class="progress-step">
                        <div class="step-circle">2</div>
                        <span class="step-label">Academic Details</span>
                    </div>
                    <div class="progress-step">
                        <div class="step-circle">3</div>
                        <span class="step-label">Inquiry Info</span>
                    </div>
                    <div class="progress-step">
                        <div class="step-circle">4</div>
                        <span class="step-label">Assignment</span>
                    </div>
                </div>
            </div>

            <!-- Form -->
            <form id="addInquiryForm" runat="server">
                <asp:ValidationSummary ID="vsAddInquiry" runat="server"
                    ValidationGroup="AddInquiry" ShowSummary="false" ShowMessageBox="false" />

                <!-- Personal Information -->
                <div class="form-card">
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon"><i class="fas fa-user"></i></div>
                            <span>Personal Information</span></div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="firstName">First Name</label>
                                    <asp:TextBox ID="firstName" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="First name" />
                                    <asp:RequiredFieldValidator ID="rfvfirstName" runat="server" ControlToValidate="firstName" ErrorMessage="First name is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revfirstName" runat="server" ControlToValidate="firstName" ValidationExpression="^[A-Za-z][A-Za-z .'-]{1,49}$" ErrorMessage="Enter a valid first name (2-50 characters; letters, spaces, apostrophe, dot or hyphen)." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="middleName">Middle Name</label>
                                    <asp:TextBox ID="middleName" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="Middle name" />
                                    <asp:RequiredFieldValidator ID="rfvmiddleName" runat="server" ControlToValidate="middleName" ErrorMessage="Middle name is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revmiddleName" runat="server" ControlToValidate="middleName" ValidationExpression="^[A-Za-z][A-Za-z .'-]{1,49}$" ErrorMessage="Enter a valid middle name." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="lastName">Last Name</label>
                                    <asp:TextBox ID="lastName" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="Last name" />
                                    <asp:RequiredFieldValidator ID="rfvlastName" runat="server" ControlToValidate="lastName" ErrorMessage="Last name is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revlastName" runat="server" ControlToValidate="lastName" ValidationExpression="^[A-Za-z][A-Za-z .'-]{1,49}$" ErrorMessage="Enter a valid last name." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="email">Email Address</label>
                                    <div class="input-with-icon">
                                        <i class="fas fa-envelope"></i>
                                        <asp:TextBox ID="email" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="name@example.com" TextMode="Email" />
                                    </div>
                                    <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="email" ErrorMessage="Email address is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revemailFormat" runat="server" ControlToValidate="email" ValidationExpression="^[A-Za-z0-9.!#$%&amp;'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$" ErrorMessage="Enter a valid email address." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="phone">Phone Number</label>
                                    <div class="input-with-icon">
                                        <i class="fas fa-phone"></i>
                                        <asp:TextBox ID="phone" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="9876543210" />
                                    </div>
                                    <asp:RequiredFieldValidator ID="rfvphone" runat="server" ControlToValidate="phone" ErrorMessage="Phone number is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revphoneFormat" runat="server" ControlToValidate="phone" ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="dob">Date of Birth</label>
                                    <asp:TextBox ID="dob" runat="server" ClientIDMode="Static" CssClass="form-control" TextMode="Date" />
                                    <asp:RequiredFieldValidator ID="rfvdob" runat="server" ControlToValidate="dob" ErrorMessage="Date of birth is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:CustomValidator ID="cvDob" runat="server" ControlToValidate="dob" OnServerValidate="cvDob_ServerValidate" ClientValidationFunction="validateDob" ErrorMessage="Date of birth must be a valid date in the past." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="gender">Gender</label>
                                    <asp:DropDownList ID="gender" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Gender</asp:ListItem>
                                        <asp:ListItem Value="male">Male</asp:ListItem>
                                        <asp:ListItem Value="female">Female</asp:ListItem>
                                        <asp:ListItem Value="other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvgender" runat="server" ControlToValidate="gender" InitialValue="" ErrorMessage="Select a gender." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="nationality">Nationality</label>
                                    <asp:DropDownList ID="nationality" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Nationality</asp:ListItem>
                                        <asp:ListItem Value="indian">Indian</asp:ListItem>
                                        <asp:ListItem Value="other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvnationality" runat="server" ControlToValidate="nationality" InitialValue="" ErrorMessage="Select a nationality." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label required" for="address">Address</label>
                            <asp:TextBox ID="address" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="form-control" Rows="3" />
                            <asp:RequiredFieldValidator ID="rfvaddress" runat="server" ControlToValidate="address" ErrorMessage="Address is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                            <asp:RegularExpressionValidator ID="revaddress" runat="server" ControlToValidate="address" ValidationExpression="^[\s\S]{10,250}$" ErrorMessage="Address must be between 10 and 250 characters." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="city">City</label>
                                    <asp:TextBox ID="city" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="Rajkot" />
                                    <asp:RequiredFieldValidator ID="rfvcity" runat="server" ControlToValidate="city" ErrorMessage="City is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revcity" runat="server" ControlToValidate="city" ValidationExpression="^[A-Za-z][A-Za-z .'-]{1,49}$" ErrorMessage="Enter a valid city name." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="state">State</label>
                                    <asp:TextBox ID="state" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="Gujarat" />
                                    <asp:RequiredFieldValidator ID="rfvstate" runat="server" ControlToValidate="state" ErrorMessage="State is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revstate" runat="server" ControlToValidate="state" ValidationExpression="^[A-Za-z][A-Za-z .'-]{1,49}$" ErrorMessage="Enter a valid state name." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="form-label required" for="pincode">PIN Code</label>
                                    <asp:TextBox ID="pincode" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="360002" MaxLength="6" />
                                    <asp:RequiredFieldValidator ID="rfvpincode" runat="server" ControlToValidate="pincode" ErrorMessage="PIN code is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revpincodeFormat" runat="server" ControlToValidate="pincode" ValidationExpression="^[1-9][0-9]{5}$" ErrorMessage="Enter a valid 6-digit Indian PIN code." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Academic Details -->
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon"><i class="fas fa-graduation-cap"></i></div>
                            <span>Academic Details</span></div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="qualification">Highest Qualification</label>
                                    <asp:DropDownList ID="qualification" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Qualification</asp:ListItem>
                                        <asp:ListItem Value="10th">10th Standard</asp:ListItem>
                                        <asp:ListItem Value="12th">12th Standard</asp:ListItem>
                                        <asp:ListItem Value="diploma">Diploma</asp:ListItem>
                                        <asp:ListItem Value="bachelors">Bachelor's Degree</asp:ListItem>
                                        <asp:ListItem Value="masters">Master's Degree</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvqualification" runat="server" ControlToValidate="qualification" InitialValue="" ErrorMessage="Select a qualification." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="marks">Percentage / CGPA</label>
                                    <asp:TextBox ID="marks" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="88.5% or 8.5 CGPA" />
                                    <asp:RequiredFieldValidator ID="rfvmarks" runat="server" ControlToValidate="marks" ErrorMessage="Percentage or CGPA is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revmarksFormat" runat="server" ControlToValidate="marks" ValidationExpression="^(100(\.0{1,2})?%?|([0-9]{1,2})(\.[0-9]{1,2})?%?|10(\.0{1,2})?\s*CGPA|([0-9](\.[0-9]{1,2})?)\s*CGPA)$" ErrorMessage="Enter a percentage from 0 to 100 or a CGPA from 0 to 10 (e.g. 88.5% or 8.5 CGPA)." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="lastInstitution">Last Institution / School</label>
                                    <asp:TextBox ID="lastInstitution" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="Institution name" />
                                    <asp:RequiredFieldValidator ID="rfvlastInstitution" runat="server" ControlToValidate="lastInstitution" ErrorMessage="Last institution or school is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revlastInstitution" runat="server" ControlToValidate="lastInstitution" ValidationExpression="^[A-Za-z0-9][A-Za-z0-9 .,'()&amp;/-]{1,99}$" ErrorMessage="Enter a valid institution name (2-100 characters)." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="yearOfPassing">Year of Passing</label>
                                    <asp:TextBox ID="yearOfPassing" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="2022" MaxLength="4" />
                                    <asp:RequiredFieldValidator ID="rfvyearOfPassing" runat="server" ControlToValidate="yearOfPassing" ErrorMessage="Year of passing is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revyearOfPassing" runat="server" ControlToValidate="yearOfPassing" ValidationExpression="^(19[9][0-9]|20[0-2][0-9])$" ErrorMessage="Enter a four-digit passing year from 1990 to 2029." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Inquiry Information -->
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon"><i class="fas fa-clipboard-list"></i></div>
                            <span>Inquiry Information</span></div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="courseInterest">Course Interested</label>
                                    <asp:DropDownList ID="courseInterest" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Course</asp:ListItem>
                                        <asp:ListItem Value="btech-cse">B.Tech Computer Science</asp:ListItem>
                                        <asp:ListItem Value="btech-me">B.Tech Mechanical</asp:ListItem>
                                        <asp:ListItem Value="mba">MBA</asp:ListItem>
                                        <asp:ListItem Value="bca">BCA</asp:ListItem>
                                        <asp:ListItem Value="bsc">B.Sc Physics</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvcourseInterest" runat="server" ControlToValidate="courseInterest" InitialValue="" ErrorMessage="Select a course." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="source">Inquiry Source</label>
                                    <asp:DropDownList ID="source" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Source</asp:ListItem>
                                        <asp:ListItem Value="website">Website</asp:ListItem>
                                        <asp:ListItem Value="referral">Referral</asp:ListItem>
                                        <asp:ListItem Value="social">Social Media</asp:ListItem>
                                        <asp:ListItem Value="walkin">Walk-in</asp:ListItem>
                                        <asp:ListItem Value="exhibition">Exhibition</asp:ListItem>
                                        <asp:ListItem Value="advertisement">Advertisement</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvsource" runat="server" ControlToValidate="source" InitialValue="" ErrorMessage="Select an inquiry source." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required">Priority</label>
                                    <div class="radio-group">
                                        <div class="radio-option">
                                            <asp:RadioButton ID="priorityHigh" runat="server" ClientIDMode="Static" GroupName="priority" /><label for="priorityHigh">High</label></div>
                                        <div class="radio-option">
                                            <asp:RadioButton ID="priorityMedium" runat="server" ClientIDMode="Static" GroupName="priority" /><label for="priorityMedium">Medium</label></div>
                                        <div class="radio-option">
                                            <asp:RadioButton ID="priorityLow" runat="server" ClientIDMode="Static" GroupName="priority" /><label for="priorityLow">Low</label></div>
                                    </div>
                                    <asp:CustomValidator ID="cvPriority" runat="server" ClientValidationFunction="validatePriority" OnServerValidate="cvPriority_ServerValidate" ErrorMessage="Priority is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="preferredSession">Preferred Session</label>
                                    <asp:DropDownList ID="preferredSession" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Session</asp:ListItem>
                                        <asp:ListItem Value="2026-2027">2026-2027</asp:ListItem>
                                        <asp:ListItem Value="2027-2028">2027-2028</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvpreferredSession" runat="server" ControlToValidate="preferredSession" InitialValue="" ErrorMessage="Select a preferred session." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label required" for="notes">Additional Notes</label>
                            <asp:TextBox ID="notes" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="form-control" Rows="4" />
                            <asp:RequiredFieldValidator ID="rfvnotes" runat="server" ControlToValidate="notes" ErrorMessage="Additional notes are required. Enter N/A if there are no notes." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                            <asp:RegularExpressionValidator ID="revnotes" runat="server" ControlToValidate="notes" ValidationExpression="^[\s\S]{2,1000}$" ErrorMessage="Notes must be between 2 and 1000 characters." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Assignment & Status -->
                    <div class="form-section">
                        <div class="section-title">
                            <div class="section-icon"><i class="fas fa-user-check"></i></div>
                            <span>Assignment &amp; Status</span></div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="assignCounselor">Assign to Counselor</label>
                                    <asp:DropDownList ID="assignCounselor" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Counselor</asp:ListItem>
                                        <asp:ListItem Value="1">Sarah Patel</asp:ListItem>
                                        <asp:ListItem Value="2">Rahul Gupta</asp:ListItem>
                                        <asp:ListItem Value="3">Meera Patil</asp:ListItem>
                                        <asp:ListItem Value="4">Vikram Kumar</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvassignCounselor" runat="server" ControlToValidate="assignCounselor" InitialValue="" ErrorMessage="Select a counselor." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="status">Status</label>
                                    <asp:DropDownList ID="status" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Status</asp:ListItem>
                                        <asp:ListItem Value="new">New</asp:ListItem>
                                        <asp:ListItem Value="contacted">Contacted</asp:ListItem>
                                        <asp:ListItem Value="qualified">Qualified</asp:ListItem>
                                        <asp:ListItem Value="converted">Converted</asp:ListItem>
                                        <asp:ListItem Value="lost">Lost</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvstatus" runat="server" ControlToValidate="status" InitialValue="" ErrorMessage="Select a status." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label required">Follow-up Required</label>
                            <asp:RadioButtonList ID="followupRequired" runat="server" ClientIDMode="Static" RepeatDirection="Horizontal" CssClass="radio-group">
                                <asp:ListItem Value="yes">Yes</asp:ListItem>
                                <asp:ListItem Value="no">No</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:RequiredFieldValidator ID="rfvfollowupRequired" runat="server" ControlToValidate="followupRequired" InitialValue="" ErrorMessage="Choose whether follow-up is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                        </div>
                        <div class="row" id="followupFields">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="followupDate">Follow-up Date</label>
                                    <asp:TextBox ID="followupDate" runat="server" ClientIDMode="Static" CssClass="form-control" TextMode="Date" />
                                    <asp:RequiredFieldValidator ID="rfvfollowupDate" runat="server" ControlToValidate="followupDate" ErrorMessage="Follow-up date is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="form-label required" for="followupTime">Follow-up Time</label>
                                    <asp:TextBox ID="followupTime" runat="server" ClientIDMode="Static" CssClass="form-control" TextMode="Time" />
                                    <asp:RequiredFieldValidator ID="rfvfollowupTime" runat="server" ControlToValidate="followupTime" ErrorMessage="Follow-up time is required." CssClass="validation-error" ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="form-actions">
                        <a href="<%= ResolveUrl("~/Admission-Manager/Inquiry_List.aspx") %>" class="btn btn-secondary"><i class="fas fa-times"></i>Cancel</a>
                        <asp:Button ID="btnCreateInquiry" runat="server" CssClass="btn btn-primary" Text="Create Inquiry" ValidationGroup="AddInquiry" OnClick="btnCreateInquiry_Click" CausesValidation="true" />
                    </div>
                </div>
            </form>
        </div>
    </main>
</asp:Content>
