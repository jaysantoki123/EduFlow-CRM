<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add_Application.aspx.cs" Inherits="EduFlow.Admission_Manager.Add_Application" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Add Application - EduFlow CRM 
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-card {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            box-shadow: var(--shadow-md);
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
            font-size: 17px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: var(--spacing-md);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-icon {
            width: 38px;
            height: 38px;
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.1), rgba(0, 81, 213, 0.1));
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            flex-shrink: 0;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: 6px;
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
            height: 46px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 10px 14px;
            font-size: 14px;
            background: white;
            transition: all 0.2s ease;
            color: var(--on-surface);
        }

            .form-control:focus,
            .form-select:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        textarea.form-control {
            height: auto;
            resize: vertical;
            min-height: 90px;
        }

        /* Application Number Banner */
        .app-number-banner {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            color: white;
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: var(--spacing-md);
            box-shadow: 0 8px 32px rgba(79, 70, 229, 0.3);
        }

        .app-number-left {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
        }

        .app-number-icon {
            width: 56px;
            height: 56px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .app-number-label {
            font-size: 13px;
            opacity: 0.85;
            margin-bottom: 4px;
        }

        .app-number-value {
            font-size: 28px;
            font-weight: 700;
            font-family: 'Montserrat', sans-serif;
            letter-spacing: 0.03em;
        }

        .app-number-badge {
            background: rgba(255,255,255,0.2);
            border: 1px solid rgba(255,255,255,0.3);
            padding: 6px 16px;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        /* Student Info Preview */
        .student-preview-card {
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            padding: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
            border: 1px solid var(--border-subtle);
        }

        .student-preview-avatar {
            width: 64px;
            height: 64px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
            font-weight: 700;
            flex-shrink: 0;
        }

        .student-preview-info h4 {
            font-size: 17px;
            font-weight: 700;
            margin: 0 0 4px;
        }

        .student-preview-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 6px;
        }

        .student-meta-item {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 13px;
            color: var(--on-surface-variant);
        }

            .student-meta-item i {
                color: var(--primary);
                width: 14px;
                font-size: 12px;
            }

        /* Workflow Steps */
        .workflow-steps {
            display: flex;
            gap: 0;
            margin-bottom: var(--spacing-lg);
            overflow-x: auto;
        }

        .workflow-step {
            flex: 1;
            min-width: 120px;
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
        }

            .workflow-step:not(:last-child)::after {
                content: '';
                position: absolute;
                top: 16px;
                left: 60%;
                width: 80%;
                height: 2px;
                background: var(--border-subtle);
            }

            .workflow-step.completed:not(:last-child)::after {
                background: var(--success);
            }

        .step-circle {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--border-subtle);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface-variant);
            z-index: 1;
            margin-bottom: 6px;
        }

        .workflow-step.completed .step-circle {
            background: var(--success);
            color: white;
        }

        .workflow-step.active .step-circle {
            background: var(--primary);
            color: white;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.15);
        }

        .step-label {
            font-size: 11px;
            font-weight: 500;
            color: var(--on-surface-variant);
            text-align: center;
            white-space: nowrap;
        }

        .workflow-step.completed .step-label,
        .workflow-step.active .step-label {
            color: var(--on-surface);
            font-weight: 600;
        }

        /* Checklist items */
        .checklist-item {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
            padding: 14px var(--spacing-md);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
            background: white;
            margin-bottom: 10px;
            transition: all 0.2s ease;
        }

            .checklist-item:hover {
                border-color: var(--primary);
                box-shadow: var(--shadow-sm);
            }

        .checklist-icon {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

            .checklist-icon.done {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .checklist-icon.pending {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

        .checklist-content {
            flex: 1;
        }

        .checklist-title {
            font-size: 14px;
            font-weight: 600;
            margin: 0 0 2px;
        }

        .checklist-sub {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: var(--spacing-md);
            margin-top: var(--spacing-xl);
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            flex-wrap: wrap;
        }

        .btn-success-custom {
            background: linear-gradient(135deg, var(--success) 0%, #16a34a 100%);
            color: white;
            border: none;
            box-shadow: 0 4px 6px -1px rgba(34, 197, 94, 0.3);
        }

            .btn-success-custom:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 15px -3px rgba(34, 197, 94, 0.4);
                color: white;
            }

        /* Alert box */
        .info-alert {
            background: rgba(79, 70, 229, 0.06);
            border: 1px solid rgba(79, 70, 229, 0.2);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md) var(--spacing-lg);
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: var(--spacing-lg);
        }

            .info-alert i {
                color: var(--primary);
                margin-top: 2px;
                flex-shrink: 0;
            }

            .info-alert p {
                margin: 0;
                font-size: 13px;
                color: var(--on-surface);
                line-height: 1.5;
            }

        @media (max-width: 768px) {
            .app-number-banner {
                flex-direction: column;
                align-items: flex-start;
            }

            .form-actions {
                flex-direction: column;
            }

                .form-actions .btn {
                    width: 100%;
                    justify-content: center;
                }

            .workflow-steps {
                padding-bottom: 8px;
            }
        }


       
    .validation-error {
        display: block;
        color: #dc3545;
        font-size: 13px;
        font-weight: 500;
        margin-top: 5px;
    }

    .validation-summary-errors {
        display: block;
        color: #842029;
        background: #f8d7da;
        border: 1px solid #f5c2c7;
        border-radius: 6px;
        padding: 12px 16px;
        margin: 16px 0;
    }

        .validation-summary-errors ul {
            margin: 8px 0 0;
            padding-left: 22px;
        }

        .validation-summary-errors li {
            margin-bottom: 4px;
        }

    input.input-validation-error,
    select.input-validation-error,
    textarea.input-validation-error {
        border: 1px solid #dc3545 !important;
    }
</style>
  
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
 <form id="form1" runat="server">
     
     <main class="main-content" id="mainContent">
         <!-- Topbar -->
         <header class="topbar">
             <div class="topbar-left">
                 <div class="topbar-search">
                     <i class="fas fa-search"></i>
                     <asp:TextBox placeholder="Search students, inquiries..." runat="server" />
                 </div>
             </div>
            
         </header>

         <!-- Content Area -->
         <div class="content-area">
             <!-- Breadcrumb -->
             <nav aria-label="breadcrumb" class="mb-3">
                 <ol class="breadcrumb" style="font-size: 13px;">
                     <li class="breadcrumb-item"><a href="inquiry-list.html" style="color: var(--primary);">Inquiries</a></li>
                     <li class="breadcrumb-item"><a href="inquiry-details.html" style="color: var(--primary);">Inquiry #INQ2026042</a></li>
                     <li class="breadcrumb-item active" aria-current="page">Convert to Application</li>
                 </ol>
             </nav>

             <!-- Page Header -->
             <div class="d-flex justify-content-between align-items-center mb-4">
                 <div>
                     <h1 class="headline-md mb-1">Convert to Application</h1>
                     <p class="text-muted" style="font-size: 13px;">Review student details and create a formal admission application</p>
                 </div>
                 <a href="inquiry-details.html" class="btn btn-secondary">
                     <i class="fas fa-arrow-left"></i>Back to Inquiry
                 </a>
             </div>

             <!-- Workflow Progress -->
             <div class="form-card mb-3" style="padding: var(--spacing-lg);">
                 <div class="workflow-steps">
                     <div class="workflow-step completed">
                         <div class="step-circle"><i class="fas fa-check"></i></div>
                         <span class="step-label">Inquiry</span>
                     </div>
                     <div class="workflow-step completed">
                         <div class="step-circle"><i class="fas fa-check"></i></div>
                         <span class="step-label">Assigned</span>
                     </div>
                     <div class="workflow-step completed">
                         <div class="step-circle"><i class="fas fa-check"></i></div>
                         <span class="step-label">Contacted</span>
                     </div>
                     <div class="workflow-step completed">
                         <div class="step-circle"><i class="fas fa-check"></i></div>
                         <span class="step-label">Counseling</span>
                     </div>
                     <div class="workflow-step active">
                         <div class="step-circle">5</div>
                         <span class="step-label">Application</span>
                     </div>
                     <div class="workflow-step">
                         <div class="step-circle">6</div>
                         <span class="step-label">Documents</span>
                     </div>
                     <div class="workflow-step">
                         <div class="step-circle">7</div>
                         <span class="step-label">Approval</span>
                     </div>
                 </div>
             </div>

             <!-- Auto-Generated Application Number Banner -->
             <div class="app-number-banner">
                 <div class="app-number-left">
                     <div class="app-number-icon">
                         <i class="fas fa-file-invoice"></i>
                     </div>
                     <div>
                         <p class="app-number-label">Auto-Generated Application Number</p>
                         <div class="app-number-value" id="appNumberDisplay">APP2026043</div>
                     </div>
                 </div>
                 <div class="d-flex align-items-center gap-3">
                     <div class="app-number-badge">
                         <i class="fas fa-clock"></i>
                         Generated just now
                     </div>
                     
                 </div>
             </div>

             <!-- Pre-Conversion Checklist -->
             <div class="form-card">
                 <div class="section-title">
                     <div class="section-icon"><i class="fas fa-clipboard-check"></i></div>
                     Pre-Conversion Checklist
                 </div>
                 <p class="text-muted mb-3" style="font-size: 13px;">Ensure all the following are completed before converting this inquiry to an application.</p>

                 <div class="checklist-item">
                     <div class="checklist-icon done"><i class="fas fa-check"></i></div>
                     <div class="checklist-content">
                         <p class="checklist-title">Counselor Assigned</p>
                         <p class="checklist-sub">Sarah Patel • Assigned on 08 Jul 2026</p>
                     </div>
                     <span class="badge badge-success">Done</span>
                 </div>
                 <div class="checklist-item">
                     <div class="checklist-icon done"><i class="fas fa-check"></i></div>
                     <div class="checklist-content">
                         <p class="checklist-title">Initial Contact Made</p>
                         <p class="checklist-sub">Phone call on 09 Jul 2026 — Student interested</p>
                     </div>
                     <span class="badge badge-success">Done</span>
                 </div>
                 <div class="checklist-item">
                     <div class="checklist-icon done"><i class="fas fa-check"></i></div>
                     <div class="checklist-content">
                         <p class="checklist-title">Counseling Session Completed</p>
                         <p class="checklist-sub">Session on 10 Jul 2026 — Course recommended: B.Tech CSE</p>
                     </div>
                     <span class="badge badge-success">Done</span>
                 </div>
                 <div class="checklist-item">
                     <div class="checklist-icon done"><i class="fas fa-check"></i></div>
                     <div class="checklist-content">
                         <p class="checklist-title">Student Confirmed Interest</p>
                         <p class="checklist-sub">Outcome marked as "Interested" in counseling notes</p>
                     </div>
                     <span class="badge badge-success">Done</span>
                 </div>
             </div>

             <!-- Student Info Review -->
             <div class="form-card">
                 <div class="section-title mb-3">
                     <div class="section-icon"><i class="fas fa-user-graduate"></i></div>
                     Student Information Review
                 </div>

                 <div class="student-preview-card">
                     <div class="student-preview-avatar">RK</div>
                     <div class="student-preview-info">
                         <h4>Rahul Kumar</h4>
                         <span class="badge badge-primary">INQ2026042</span>
                         <div class="student-preview-meta">
                             <span class="student-meta-item"><i class="fas fa-envelope"></i>rahul.kumar@email.com</span>
                             <span class="student-meta-item"><i class="fas fa-phone"></i>+91 98765 43210</span>
                             <span class="student-meta-item"><i class="fas fa-map-marker-alt"></i>Mumbai, Maharashtra</span>
                             <span class="student-meta-item"><i class="fas fa-calendar"></i>Inquired: 07 Jul 2026</span>
                         </div>
                     </div>
                 </div>

                 <div class="info-alert">
                     <i class="fas fa-info-circle"></i>
                     <p>The information below is pre-filled from the inquiry. Please verify and update if needed before submitting the application.</p>
                 </div>

                 <div class="form-section">
                     <div class="section-title" style="font-size: 15px;">
                         <div class="section-icon" style="width: 32px; height: 32px; font-size: 14px;"><i class="fas fa-user"></i></div>
                         Personal Details
                     </div>
                     <div class="row g-3">
                         <div class="col-md-4">
                             <label class="form-label required" for="firstName">First Name</label>
                             <asp:TextBox ID="firstName" CssClass="form-control" Text="Rahul" placeholder="First name" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="firstName" ErrorMessage="First name is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RegularExpressionValidator ID="revFirstName" runat="server" ControlToValidate="firstName" ValidationExpression="^[A-Za-z][A-Za-z\s.'-]{1,49}$" ErrorMessage="Enter a valid first name (2-50 letters)." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="middleName">Middle Name</label>
                             <asp:TextBox ID="middleName" CssClass="form-control" placeholder="Middle name" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvMiddleName" runat="server" ControlToValidate="middleName" ErrorMessage="Middle name is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revMiddleName" runat="server" ControlToValidate="middleName" ValidationExpression="^[A-Za-z][A-Za-z\s.'-]{0,49}$" ErrorMessage="Enter a valid middle name." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="lastName">Last Name</label>
                             <asp:TextBox ID="lastName" CssClass="form-control" Text="Kumar" placeholder="Last name" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="lastName" ErrorMessage="Last name is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RegularExpressionValidator ID="revLastName" runat="server" ControlToValidate="lastName" ValidationExpression="^[A-Za-z][A-Za-z\s.'-]{1,49}$" ErrorMessage="Enter a valid last name (2-50 letters)." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="dob">Date of Birth</label>
                             <asp:TextBox ID="dob" CssClass="form-control" TextMode="Date" Text="2005-03-15" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvDob" runat="server" ControlToValidate="dob" ErrorMessage="Date of birth is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:CompareValidator ID="cvDob" runat="server" ControlToValidate="dob" Operator="DataTypeCheck" Type="Date" ErrorMessage="Enter a valid date of birth." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="gender">Gender</label>
                             <asp:DropDownList ID="gender" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Gender</asp:ListItem>
                                 <asp:ListItem Value="male">Male</asp:ListItem>
                                 <asp:ListItem Value="female">Female</asp:ListItem>
                                 <asp:ListItem Value="other">Other</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="gender" InitialValue="" ErrorMessage="Gender is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="category">Category</label>
                             <asp:DropDownList ID="category" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Category</asp:ListItem>
                                 <asp:ListItem Value="general">General</asp:ListItem>
                                 <asp:ListItem Value="obc">OBC</asp:ListItem>
                                 <asp:ListItem Value="sc">SC</asp:ListItem>
                                 <asp:ListItem Value="st">ST</asp:ListItem>
                                 <asp:ListItem Value="ews">EWS</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="category" InitialValue="" ErrorMessage="Category is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="email">Email Address</label>
                             <asp:TextBox ID="email" CssClass="form-control" TextMode="Email" Text="rahul.kumar@email.com" placeholder="Email" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="email" ErrorMessage="Email is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="email" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email address." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="mobile">Mobile Number</label>
                             <asp:TextBox ID="mobile" CssClass="form-control" TextMode="Phone" Text="+91 98765 43210" placeholder="Mobile" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvMobile" runat="server" ControlToValidate="mobile" ErrorMessage="Mobile number is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RegularExpressionValidator ID="revMobile" runat="server" ControlToValidate="mobile" ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="altMobile">Alternate Mobile</label>
                             <asp:TextBox ID="altMobile" CssClass="form-control" TextMode="Phone" placeholder="Alternate mobile" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvAltMobile" runat="server" ControlToValidate="altMobile" ErrorMessage="Alternate mobile number is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revAltMobile" runat="server" ControlToValidate="altMobile" ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="aadhaar">Aadhaar Number</label>
                             <asp:TextBox ID="aadhaar" CssClass="form-control" placeholder="XXXX-XXXX-XXXX" MaxLength="14" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvAadhaar" runat="server" ControlToValidate="aadhaar" ErrorMessage="Aadhaar number is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revAadhaar" runat="server" ControlToValidate="aadhaar" ValidationExpression="^(\d{12}|\d{4}-\d{4}-\d{4})$" ErrorMessage="Enter 12 digits, with or without hyphens." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                     </div>
                 </div>

                 <div class="form-section">
                     <div class="section-title" style="font-size: 15px;">
                         <div class="section-icon" style="width: 32px; height: 32px; font-size: 14px;"><i class="fas fa-map-marker-alt"></i></div>
                         Address Details
                     </div>
                     <div class="row g-3">
                         <div class="col-12">
                             <label class="form-label required" for="address">Current Address</label>
                             <asp:TextBox ID="address" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Full address" Text="12, Shivaji Nagar, Andheri East, Mumbai" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="address" ErrorMessage="Current address is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="city">City</label>
                             <asp:TextBox ID="city" CssClass="form-control" Text="Mumbai" placeholder="City" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="city" ErrorMessage="City is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revCity" runat="server" ControlToValidate="city" ValidationExpression="^[A-Za-z][A-Za-z\s.'-]{1,49}$" ErrorMessage="Enter a valid city name." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="state">State</label>
                             <asp:DropDownList ID="state" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select State</asp:ListItem>
                                 <asp:ListItem Value="maharashtra">Maharashtra</asp:ListItem>
                                 <asp:ListItem Value="gujarat">Gujarat</asp:ListItem>
                                 <asp:ListItem Value="delhi">Delhi</asp:ListItem>
                                 <asp:ListItem Value="karnataka">Karnataka</asp:ListItem>
                                 <asp:ListItem Value="tamilnadu">Tamil Nadu</asp:ListItem>
                                 <asp:ListItem Value="other">Other</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="state" InitialValue="" ErrorMessage="State is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="pincode">Pincode</label>
                             <asp:TextBox ID="pincode" CssClass="form-control" Text="400069" placeholder="6-digit pincode" MaxLength="6" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvPincode" runat="server" ControlToValidate="pincode" ErrorMessage="PIN code is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revPincode" runat="server" ControlToValidate="pincode" ValidationExpression="^[1-9][0-9]{5}$" ErrorMessage="Enter a valid 6-digit Indian pincode." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                     </div>
                 </div>

                 <div class="form-section">
                     <div class="section-title" style="font-size: 15px;">
                         <div class="section-icon" style="width: 32px; height: 32px; font-size: 14px;"><i class="fas fa-users"></i></div>
                         Parent / Guardian Details
                     </div>
                     <div class="row g-3">
                         <div class="col-md-6">
                             <label class="form-label required" for="fatherName">Father's Name</label>
                             <asp:TextBox ID="fatherName" CssClass="form-control" placeholder="Father's full name" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvFatherName" runat="server" ControlToValidate="fatherName" ErrorMessage="Father's name is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revFatherName" runat="server" ControlToValidate="fatherName" ValidationExpression="^[A-Za-z][A-Za-z\s.'-]{1,79}$" ErrorMessage="Enter a valid father's name." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="fatherMobile">Father's Mobile</label>
                             <asp:TextBox ID="fatherMobile" CssClass="form-control" TextMode="Phone" placeholder="Father's mobile (optional)" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvFatherMobile" runat="server" ControlToValidate="fatherMobile" ErrorMessage="Father's mobile number is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revFatherMobile" runat="server" ControlToValidate="fatherMobile" ValidationExpression="^(\+?91[\s-]?)?[6-9][0-9]{4}[\s-]?[0-9]{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="motherName">Mother's Name</label>
                             <asp:TextBox ID="motherName" CssClass="form-control" placeholder="Mother's full name" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvMotherName" runat="server" ControlToValidate="motherName" ErrorMessage="Mother's name is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revMotherName" runat="server" ControlToValidate="motherName" ValidationExpression="^[A-Za-z][A-Za-z\s.'-]{1,49}$" ErrorMessage="Enter a valid mother's name." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="fatherOccupation">Parent's Occupation</label>
                             <asp:TextBox ID="fatherOccupation" CssClass="form-control" placeholder="Occupation" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvFatherOccupation" runat="server" ControlToValidate="fatherOccupation" ErrorMessage="Parent's occupation is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                              <asp:RegularExpressionValidator ID="revFatherOccupation" runat="server" ControlToValidate="fatherOccupation" ValidationExpression="^[A-Za-z][A-Za-z\s&.'-]{1,59}$" ErrorMessage="Enter a valid occupation." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="annualIncome">Annual Family Income</label>
                             <asp:DropDownList ID="annualIncome" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Range</asp:ListItem>
                                 <asp:ListItem Value="below2">Below ₹2 Lakh</asp:ListItem>
                                 <asp:ListItem Value="2to5">₹2 – ₹5 Lakh</asp:ListItem>
                                 <asp:ListItem Value="5to10">₹5 – ₹10 Lakh</asp:ListItem>
                                 <asp:ListItem Value="above10">Above ₹10 Lakh</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvAnnualIncome" runat="server" ControlToValidate="annualIncome" InitialValue="" ErrorMessage="Annual family income is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                     </div>
                 </div>

                 <div class="form-section">
                     <div class="section-title" style="font-size: 15px;">
                         <div class="section-icon" style="width: 32px; height: 32px; font-size: 14px;"><i class="fas fa-graduation-cap"></i></div>
                         Academic Background
                     </div>
                     <div class="row g-3">
                         <div class="col-md-4">
                             <label class="form-label required" for="sscBoard">SSC Board</label>
                             <asp:DropDownList ID="sscBoard" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Board</asp:ListItem>
                                 <asp:ListItem Value="cbse">CBSE</asp:ListItem>
                                 <asp:ListItem Value="icse">ICSE</asp:ListItem>
                                 <asp:ListItem Value="state">State Board</asp:ListItem>
                                 <asp:ListItem Value="other">Other</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvSscBoard" runat="server" ControlToValidate="sscBoard" InitialValue="" ErrorMessage="SSC Board is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="sscYear">SSC Passing Year</label>
                             <asp:TextBox ID="sscYear" CssClass="form-control" TextMode="Number" Text="2023" placeholder="YYYY" min="2000" max="2026" runat="server" />
                             <asp:RegularExpressionValidator ID="revSscYear" runat="server" ControlToValidate="sscYear" ValidationExpression="^(19[8-9][0-9]|20[0-2][0-9])$" ErrorMessage="Enter a valid four-digit SSC passing year." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RequiredFieldValidator ID="rfvSscYear" runat="server" ControlToValidate="sscYear" ErrorMessage="SSC passing year is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="sscPercentage">SSC Percentage / CGPA</label>
                             <asp:TextBox ID="sscPercentage" CssClass="form-control" Text="88.4%" placeholder="e.g. 85 or 85.5%" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvSscPercentage" runat="server" ControlToValidate="sscPercentage" ErrorMessage="SSC percentage/CGPA is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RegularExpressionValidator ID="revSscPercentage" runat="server" ControlToValidate="sscPercentage" ValidationExpression="^(100(\.0{1,2})?|[0-9]{1,2}(\.[0-9]{1,2})?)%?$" ErrorMessage="Enter a valid SSC percentage between 0 and 100 (for example, 88.4%)." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="hscBoard">HSC Board</label>
                             <asp:DropDownList ID="hscBoard" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Board</asp:ListItem>
                                 <asp:ListItem Value="cbse">CBSE</asp:ListItem>
                                 <asp:ListItem Value="icse">ICSE</asp:ListItem>
                                 <asp:ListItem Value="state">State Board</asp:ListItem>
                                 <asp:ListItem Value="other">Other</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvHscBoard" runat="server" ControlToValidate="hscBoard" InitialValue="" ErrorMessage="HSC Board is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="hscYear">HSC Passing Year</label>
                             <asp:TextBox ID="hscYear" CssClass="form-control" TextMode="Number" Text="2025" placeholder="YYYY" min="2000" max="2026" runat="server" />
                             <asp:RegularExpressionValidator ID="revHscYear" runat="server" ControlToValidate="hscYear" ValidationExpression="^(19[8-9][0-9]|20[0-2][0-9])$" ErrorMessage="Enter a valid four-digit HSC passing year." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RequiredFieldValidator ID="rfvHscYear" runat="server" ControlToValidate="hscYear" ErrorMessage="HSC passing year is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-4">
                             <label class="form-label required" for="hscPercentage">HSC Percentage / CGPA</label>
                             <asp:TextBox ID="hscPercentage" CssClass="form-control" Text="79.6%" placeholder="e.g. 75 or 75.5%" runat="server" />
                             <asp:RequiredFieldValidator ID="rfvHscPercentage" runat="server" ControlToValidate="hscPercentage" ErrorMessage="HSC percentage/CGPA is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RegularExpressionValidator ID="revHscPercentage" runat="server" ControlToValidate="hscPercentage" ValidationExpression="^(100(\.0{1,2})?|[0-9]{1,2}(\.[0-9]{1,2})?)%?$" ErrorMessage="Enter a valid HSC percentage between 0 and 100 (for example, 79.6%)." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="hscStream">HSC Stream</label>
                             <asp:DropDownList ID="hscStream" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Stream</asp:ListItem>
                                 <asp:ListItem Value="science">Science (PCM)</asp:ListItem>
                                 <asp:ListItem Value="science-bio">Science (PCB)</asp:ListItem>
                                 <asp:ListItem Value="commerce">Commerce</asp:ListItem>
                                 <asp:ListItem Value="arts">Arts / Humanities</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvHscStream" runat="server" ControlToValidate="hscStream" InitialValue="" ErrorMessage="HSC stream is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="entranceExam">Entrance Exam (if any)</label>
                             <asp:DropDownList ID="entranceExam" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Entrance Exam</asp:ListItem>
                                 <asp:ListItem Value="none">None (Not Applicable)</asp:ListItem>
                                 <asp:ListItem Value="jee-mains">JEE Mains</asp:ListItem>
                                 <asp:ListItem Value="jee-advanced">JEE Advanced</asp:ListItem>
                                 <asp:ListItem Value="neet">NEET</asp:ListItem>
                                 <asp:ListItem Value="cat">CAT</asp:ListItem>
                                 <asp:ListItem Value="other">Other</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvEntranceExam" runat="server" ControlToValidate="entranceExam" InitialValue="" ErrorMessage="Entrance exam selection is required. Select None if not applicable." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="entranceScore">Entrance Score / Rank</label>
                             <asp:TextBox ID="entranceScore" CssClass="form-control" Text="AIR 4821" placeholder="Score/rank, or N/A" runat="server" />
                             <asp:RegularExpressionValidator ID="revEntranceScore" runat="server" ControlToValidate="entranceScore" ValidationExpression="^(N/A|n/a|[A-Za-z0-9 .,#/-]{1,30})$" ErrorMessage="Enter a valid score/rank or N/A." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                             <asp:RequiredFieldValidator ID="rfvEntranceScore" runat="server" ControlToValidate="entranceScore" ErrorMessage="Entrance score/rank is required. Enter N/A if not applicable." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                     </div>
                 </div>

                 <div class="form-section">
                     <div class="section-title" style="font-size: 15px;">
                         <div class="section-icon" style="width: 32px; height: 32px; font-size: 14px;"><i class="fas fa-book-open"></i></div>
                         Course &amp; Admission Details
                     </div>
                     <div class="row g-3">
                         <div class="col-md-6">
                             <label class="form-label required" for="appliedCourse">Applied Course</label>
                             <asp:DropDownList ID="appliedCourse" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Course</asp:ListItem>
                                 <asp:ListItem Value="btech-cse">B.Tech – Computer Science Engineering</asp:ListItem>
                                 <asp:ListItem Value="btech-mech">B.Tech – Mechanical Engineering</asp:ListItem>
                                 <asp:ListItem Value="btech-civil">B.Tech – Civil Engineering</asp:ListItem>
                                 <asp:ListItem Value="mba">MBA – Business Administration</asp:ListItem>
                                 <asp:ListItem Value="bca">BCA – Computer Applications</asp:ListItem>
                                 <asp:ListItem Value="mca">MCA – Computer Applications</asp:ListItem>
                                 <asp:ListItem Value="bsc">B.Sc – Physics / Chemistry / Math</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvAppliedCourse" runat="server" ControlToValidate="appliedCourse" InitialValue="" ErrorMessage="Applied course is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="admissionYear">Admission Year</label>
                             <asp:DropDownList ID="admissionYear" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select Admission Year</asp:ListItem>
                                 <asp:ListItem Value="2026">2026-27</asp:ListItem>
                                 <asp:ListItem Value="2027">2027-28</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvAdmissionYear" runat="server" ControlToValidate="admissionYear" InitialValue="" ErrorMessage="Admission year is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="preferredBatch">Preferred Batch / Shift</label>
                             <asp:DropDownList ID="preferredBatch" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="none">No Preference</asp:ListItem>
                                 <asp:ListItem Value="morning">Morning</asp:ListItem>
                                 <asp:ListItem Value="afternoon">Afternoon</asp:ListItem>
                                 <asp:ListItem Value="evening">Evening</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvPreferredBatch" runat="server" ControlToValidate="preferredBatch" InitialValue="" ErrorMessage="Preferred batch/shift is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-md-6">
                             <label class="form-label required" for="scholarshipInterest">Scholarship Interest</label>
                             <asp:DropDownList ID="scholarshipInterest" CssClass="form-select" runat="server">
                                 <asp:ListItem Value="">Select</asp:ListItem>
                                 <asp:ListItem Value="yes">Yes – Needs scholarship info</asp:ListItem>
                                 <asp:ListItem Value="no">No</asp:ListItem>
                             </asp:DropDownList>
                             <asp:RequiredFieldValidator ID="rfvScholarshipInterest" runat="server" ControlToValidate="scholarshipInterest" InitialValue="" ErrorMessage="Scholarship interest selection is required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                         <div class="col-12">
                             <label class="form-label required" for="additionalRemarks">Additional Remarks</label>
                             <asp:TextBox ID="additionalRemarks" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Any special requirements, notes from counseling session, etc." Text="Student is interested in hostel accommodation. Father discussed fees concern – scholarship options were provided." runat="server" />
                             <asp:RequiredFieldValidator ID="rfvAdditionalRemarks" runat="server" ControlToValidate="additionalRemarks" ErrorMessage="Additional remarks are required." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" SetFocusOnError="true" />
                         </div>
                     </div>
                 </div>

                 <!-- Declaration -->
                 <div class="form-section">
                     <div class="section-title" style="font-size: 15px;">
                         <div class="section-icon"
                             style="width: 32px; height: 32px; font-size: 14px;">
                             <i class="fas fa-shield-alt"></i>
                         </div>
                         Declaration

                     </div>

                     <div class="form-check"
                         style="padding: var(--spacing-md); background: var(--surface-container-low); border-radius: var(--radius-lg); border: 1px solid var(--border-subtle);">

                         <asp:CheckBox ID="chkDeclaration" runat="server" CssClass="form-check-input" />
                         <asp:CustomValidator ID="cvDeclaration" runat="server" ErrorMessage="Please confirm the declaration." CssClass="validation-error" ValidationGroup="ConvertApp" Display="Dynamic" ForeColor="Red" ClientValidationFunction="validateDeclaration" OnServerValidate="cvDeclaration_ServerValidate" />

                         <label class="form-check-label required"
                             style="font-size: 13px; color: var(--on-surface); cursor: pointer;">
                             I confirm that the information entered above has been
         verified with the student and/or guardian, and the student
         has agreed to proceed with the admission application for
        
                             <strong>B.Tech - Computer Science Engineering</strong>
                             for the academic year <strong>2026-27</strong>.
    
                         </label>



                     </div>
                 </div>

                 <!-- Form Actions -->
                 <div class="form-actions">
                     <a href="inquiry-details.html" class="btn btn-secondary">
                         <i class="fas fa-times"></i>Cancel
                     </a>
                     <button type="button" class="btn btn-secondary" onclick="saveDraft()">
                         <i class="fas fa-save"></i>Save as Draft
                     </button>
                     <asp:Button ID="btnSubmitApplication" runat="server" CssClass="btn btn-success-custom" Text="Submit Application" CausesValidation="true" ValidationGroup="ConvertApp" OnClick="btnSubmitApplication_Click" />
                 </div>
             </div>
         </div>
     </main>

 

    <script type="text/javascript">
        function validateDeclaration(sender, args) {
            var checkbox = document.getElementById('<%= chkDeclaration.ClientID %>');
            args.IsValid = checkbox !== null && checkbox.checked;
        }
    </script>


<style>
    .validation-error {
        display: block;
        color: #dc3545 !important;
        font-size: 0.875rem;
        margin-top: 5px;
        line-height: 1.35;
    }
</style>
</form>




    <div class="modal fade" id="successModal" tabindex="-1" aria-labelledby="successModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: var(--radius-xl); border: none; overflow: hidden;">
                <div class="modal-body text-center p-5">
                    <div style="width: 80px; height: 80px; background: rgba(34,197,94,0.1); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 20px; font-size: 36px; color: var(--success);">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h3 style="font-family: 'Montserrat',sans-serif; font-size: 22px; font-weight: 700; margin-bottom: 8px;">Application Submitted!</h3>
                    <p class="text-muted mb-1">Application Number</p>
                    <div style="font-size: 26px; font-weight: 700; color: var(--primary); font-family: 'Montserrat',sans-serif; margin-bottom: 16px;" id="modalAppNumber">APP2026043</div>
                    <p class="text-muted mb-4" style="font-size: 13px;">The application has been successfully created. The student will need to submit required documents in the next step.</p>
                    <div class="d-flex gap-3 justify-content-center flex-wrap">
                        <a href="document-verification.html" class="btn btn-primary">
                            <i class="fas fa-folder-open"></i>Proceed to Documents
                        </a>
                        <a href="application-list.html" class="btn btn-secondary">
                            <i class="fas fa-list"></i>View All Applications
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    

    <script>
        // Generate Application Number
        function generateAppNumber() {
            const year = new Date().getFullYear();
            const seq = Math.floor(Math.random() * 900) + 100;
            return `APP${year}${String(seq).padStart(3, '0')}`;
        }

        const appNumber = generateAppNumber();
        document.getElementById('appNumberDisplay').textContent = appNumber;
        document.getElementById('modalAppNumber').textContent = appNumber;

        

       

    </script>
</asp:Content>
