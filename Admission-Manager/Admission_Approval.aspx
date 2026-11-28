        <%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admission_Approval.aspx.cs" Inherits="EduFlow.Admission_Manager.Admission_Approval" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admission Approval | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Approval Header */
        .approval-header {
            border-radius: var(--radius-xl);
            overflow: hidden;   
            margin-bottom: var(--spacing-lg);
        }

        .approval-header-gradient {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            padding: var(--spacing-xl);
            color: white;
        }

        .approval-header-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: var(--spacing-lg);
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .header-badges {
            display: flex;
            gap: var(--spacing-sm);
            flex-wrap: wrap;
        }

        .header-badge {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            padding: 6px 16px;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

            .header-badge.warning {
                background: rgba(245, 158, 11, 0.3);
            }

        .header-actions {
            display: flex;
            gap: var(--spacing-sm);
        }

        .header-btn {
            background: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            padding: 8px 16px;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .header-btn:hover {
                background: rgba(255, 255, 255, 0.3);
            }

        .header-body {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: var(--spacing-xl);
        }

        .header-section-label {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            opacity: 0.7;
            margin-bottom: var(--spacing-sm);
        }

        .header-person {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .header-avatar {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-full);
            background: rgba(255, 255, 255, 0.2);
            border: 3px solid rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: 700;
            flex-shrink: 0;
        }

        .header-person-name {
            font-size: 22px;
            font-weight: 700;
            margin: 0;
        }

        .header-person-sub {
            font-size: 13px;
            opacity: 0.9;
            margin: 0;
        }

        .header-value {
            font-size: 20px;
            font-weight: 700;
            margin: 0;
        }

        .header-sub {
            font-size: 13px;
            opacity: 0.9;
            margin: 0;
        }

        /* Readiness Strip */
        .readiness-strip {
            background: rgba(255, 255, 255, 0.95);
            border: 1px solid var(--border-subtle);
            border-top: none;
            border-radius: 0 0 var(--radius-xl) var(--radius-xl);
            padding: var(--spacing-lg) var(--spacing-xl);
        }

        .readiness-items {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: var(--spacing-md);
        }

        .readiness-item {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm);
            border-radius: var(--radius-lg);
        }

        .readiness-icon {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            flex-shrink: 0;
        }

            .readiness-icon.pass {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .readiness-icon.fail {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

            .readiness-icon.pending {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

        .readiness-text {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .readiness-sub {
            font-size: 11px;
            color: var(--on-surface-variant);
            margin: 0;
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

        .section-icon-circle {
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

        .section-title-text h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0;
        }

        .section-title-text p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        /* Checklist */
        .checklist {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-sm);
        }

        .checklist-item {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
            transition: all 0.2s ease;
        }

            .checklist-item.checked {
                border-color: rgba(34, 197, 94, 0.3);
                background: rgba(34, 197, 94, 0.05);
            }

            .checklist-item.warning {
                border-color: rgba(245, 158, 11, 0.3);
                background: rgba(245, 158, 11, 0.05);
            }

            .checklist-item.error {
                border-color: rgba(239, 68, 68, 0.3);
                background: rgba(239, 68, 68, 0.05);
            }

        .checklist-checkbox {
            width: 24px;
            height: 24px;
            border-radius: var(--radius-full);
            border: 2px solid var(--border-subtle);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            transition: all 0.2s ease;
        }

        .checklist-item.checked .checklist-checkbox {
            background: var(--success);
            border-color: var(--success);
            color: white;
            font-size: 12px;
        }

        .checklist-item.warning .checklist-checkbox {
            background: var(--warning);
            border-color: var(--warning);
            color: white;
            font-size: 12px;
        }

        .checklist-item.error .checklist-checkbox {
            background: var(--danger);
            border-color: var(--danger);
            color: white;
            font-size: 12px;
        }

        .checklist-content {
            flex: 1;
        }

        .checklist-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .checklist-desc {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .checklist-action {
            flex-shrink: 0;
        }

        /* Summary Table */
        .summary-table {
            width: 100%;
            border-collapse: collapse;
        }

            .summary-table td {
                padding: 12px 0;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
            }

            .summary-table tr:last-child td {
                border-bottom: none;
                font-weight: 700;
                font-size: 16px;
                padding-top: var(--spacing-md);
            }

        /* Decision Panel */
        .decision-panel {
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.05), rgba(0, 81, 213, 0.05));
            border: 2px solid rgba(79, 70, 229, 0.2);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
        }

        .decision-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--on-surface);
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 12px;
        }

            .decision-title i {
                color: var(--primary);
            }

        .decision-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: var(--spacing-lg);
            margin-bottom: var(--spacing-xl);
        }

        .decision-option {
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: white;
        }

            .decision-option:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
            }

            .decision-option.selected.approve {
                border-color: var(--success);
                background: rgba(34, 197, 94, 0.05);
            }

            .decision-option.selected.conditional {
                border-color: var(--warning);
                background: rgba(245, 158, 11, 0.05);
            }

            .decision-option.selected.reject {
                border-color: var(--danger);
                background: rgba(239, 68, 68, 0.05);
            }

        .decision-icon {
            width: 72px;
            height: 72px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin: 0 auto var(--spacing-md);
        }

        .decision-option.approve .decision-icon {
            background: rgba(34, 197, 94, 0.1);
            color: var(--success);
        }

        .decision-option.conditional .decision-icon {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning);
        }

        .decision-option.reject .decision-icon {
            background: rgba(239, 68, 68, 0.1);
            color: var(--danger);
        }

        .decision-option.selected.approve .decision-icon {
            background: var(--success);
            color: white;
        }

        .decision-option.selected.conditional .decision-icon {
            background: var(--warning);
            color: white;
        }

        .decision-option.selected.reject .decision-icon {
            background: var(--danger);
            color: white;
        }

        .decision-option-title {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 4px 0;
        }

        .decision-option-desc {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        /* Conditional Fields */
        .conditional-fields {
            display: none;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
        }

            .conditional-fields.show {
                display: block;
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
            height: 120px;
            resize: vertical;
        }

        .tag-input-area {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            padding: 10px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            background: white;
            min-height: 48px;
            cursor: text;
        }

            .tag-input-area:focus-within {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        .condition-tag {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            background: var(--warning);
            color: white;
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500;
        }

            .condition-tag button {
                background: none;
                border: none;
                color: white;
                cursor: pointer;
                padding: 0;
                font-size: 14px;
                line-height: 1;
            }

        .tag-input {
            border: none;
            outline: none;
            flex: 1;
            min-width: 120px;
            font-size: 14px;
            padding: 4px;
        }

        /* Final Actions */
        .final-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-lg);
        }

        .btn-lg {
            padding: 14px 32px;
            font-size: 16px;
            font-weight: 600;
        }

        /* Approval History */
        .approval-log-item {
            display: flex;
            gap: var(--spacing-md);
            padding: var(--spacing-md) 0;
            border-bottom: 1px solid var(--border-subtle);
        }

            .approval-log-item:last-child {
                border-bottom: none;
            }

        .log-icon {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

            .log-icon.info {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
            }

            .log-icon.success {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .log-icon.warning {
                background: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }

        .log-content {
            flex: 1;
        }

        .log-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .log-meta {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        @media (max-width: 768px) {
            .header-body {
                grid-template-columns: 1fr;
            }

            .decision-options {
                grid-template-columns: 1fr;
            }

            .readiness-items {
                grid-template-columns: repeat(2, 1fr);
            }

            .final-actions {
                flex-direction: column;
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
   <form runat="server">
     <main class="main-content" id="mainContent">
         <header class="topbar">
             <div class="topbar-search">
                 <i class="fas fa-search"></i>
                 <input type="text" placeholder="Search applications, students...">
             </div>
         </header>

         <div class="content-area">
             <div class="mb-3"><asp:HyperLink ID="lnkBackToApp" runat="server" CssClass="btn btn-secondary btn-sm"><i class="fas fa-arrow-left"></i> Back to Application</asp:HyperLink></div>

             <!-- Header -->
             <div class="approval-header">
                 <div class="approval-header-gradient">
                     <div class="approval-header-top">
                         <div class="header-badges">
                             <span class="header-badge"><i class="fas fa-hashtag"></i><asp:Literal ID="litAppNo" runat="server" Text="APP-2026-001" /></span>
                             <span class="header-badge warning"><i class="fas fa-hourglass-half"></i><asp:Literal ID="litAppStatus" runat="server" Text="Pending Approval" /></span>
                         </div>
                         <div class="header-actions">
                             <asp:HyperLink ID="lnkViewDetailsTop" runat="server" CssClass="header-btn"><i class="fas fa-eye"></i> View Details</asp:HyperLink>
                         </div>
                     </div>
                     <div class="header-body">
                         <div>
                             <div class="header-section-label">Student</div>
                             <div class="header-person">
                                 <div class="header-avatar"><asp:Literal ID="litAvatar" runat="server" Text="ST" /></div>
                                 <div>
                                     <p class="header-person-name"><asp:Literal ID="litStudentName" runat="server" Text="Student Name" /></p>
                                     <p class="header-person-sub"><asp:Literal ID="litStudentEmail" runat="server" Text="email@educrm.com" /></p>
                                     <p class="header-person-sub"><asp:Literal ID="litStudentPhone" runat="server" Text="+91 98765 00000" /></p>
                                 </div>
                             </div>
                         </div>
                         <div>
                             <div class="header-section-label">Course</div>
                             <p class="header-value"><asp:Literal ID="litCourseName" runat="server" Text="Course Name" /></p>
                             <p class="header-sub">Code: <asp:Literal ID="litCourseCode" runat="server" Text="CRM" /></p>
                             <p class="header-sub"><asp:Literal ID="litCourseDuration" runat="server" Text="Full-Time Program" /></p>
                         </div>
                         <div>
                             <div class="header-section-label">Academic &amp; Counselor</div>
                             <p class="header-value"><asp:Literal ID="litAcademicScore" runat="server" Text="Record" /></p>
                             <p class="header-sub">Counselor: <asp:Literal ID="litCounselorHeader" runat="server" Text="Assigned Counselor" /></p>
                             <p class="header-sub">Applied: <asp:Literal ID="litAppliedDateHeader" runat="server" Text="Today" /></p>
                         </div>
                     </div>
                 </div>

                 <!-- Readiness Strip -->
                 <div class="readiness-strip">
                     <div class="readiness-items">
                         <div class="readiness-item">
                             <div class="readiness-icon pass"><i class="fas fa-check"></i></div>
                             <div>
                                 <p class="readiness-text">Application</p>
                                 <p class="readiness-sub">Submitted</p>
                             </div>
                         </div>
                         <div class="readiness-item">
                             <div class='readiness-icon <%= DocsAllVerified ? "pass" : "pending" %>'><i class='fas <%= DocsAllVerified ? "fa-check" : "fa-clock" %>'></i></div>
                             <div>
                                 <p class="readiness-text">Documents</p>
                                 <p class="readiness-sub"><asp:Literal ID="litReadinessDocs" runat="server" Text="0/0 Verified" /></p>
                             </div>
                         </div>
                         <div class="readiness-item">
                             <div class="readiness-icon pass"><i class="fas fa-check"></i></div>
                             <div>
                                 <p class="readiness-text">Counseling</p>
                                 <p class="readiness-sub"><asp:Literal ID="litReadinessCounseling" runat="server" Text="Recorded" /></p>
                             </div>
                         </div>
                         <div class="readiness-item">
                             <div class='readiness-icon <%= IsApprovedOrEnrolled ? "pass" : "pending" %>'><i class='fas <%= IsApprovedOrEnrolled ? "fa-check" : "fa-clock" %>'></i></div>
                             <div>
                                 <p class="readiness-text">Decision</p>
                                 <p class="readiness-sub"><asp:Literal ID="litReadinessDecision" runat="server" Text="Awaiting" /></p>
                             </div>
                         </div>
                     </div>
                 </div>
             </div>

             <div class="row g-3">
                 <div class="col-lg-8">
                     <!-- Admission Checklist -->
                     <div class="detail-section">
                         <div class="section-header">
                             <div class="section-title-icon">
                                 <div class="section-icon-circle"><i class="fas fa-tasks"></i></div>
                                 <div class="section-title-text">
                                     <h3>Admission Checklist</h3>
                                     <p>Live readiness verification from CRM records</p>
                                 </div>
                             </div>
                         </div>

                         <div class="checklist">
                             <div class="checklist-item checked">
                                 <div class="checklist-checkbox"><i class="fas fa-check"></i></div>
                                 <div class="checklist-content">
                                     <p class="checklist-title">Application Form Submitted</p>
                                     <p class="checklist-desc"><asp:Literal ID="litChecklistAppDesc" runat="server" Text="Submitted via EduCRM" /></p>
                                 </div>
                             </div>
                             <div class="checklist-item checked">
                                 <div class="checklist-checkbox"><i class="fas fa-check"></i></div>
                                 <div class="checklist-content">
                                     <p class="checklist-title">Academic Background</p>
                                     <p class="checklist-desc"><asp:Literal ID="litChecklistEligibility" runat="server" Text="On File" /></p>
                                 </div>
                             </div>
                             <div class='checklist-item <%= DocsAllVerified ? "checked" : "warning" %>'>
                                 <div class="checklist-checkbox"><i class='fas <%= DocsAllVerified ? "fa-check" : "fa-clock" %>'></i></div>
                                 <div class="checklist-content">
                                     <p class="checklist-title">Document Verification</p>
                                     <p class="checklist-desc"><asp:Literal ID="litChecklistDocs" runat="server" Text="0 of 0 documents verified" /></p>
                                 </div>
                                 <div class="checklist-action"><asp:HyperLink ID="lnkVerifyDocsChecklist" runat="server" CssClass="btn btn-sm btn-primary"><i class="fas fa-check-double"></i> Verify</asp:HyperLink></div>
                             </div>
                             <div class="checklist-item checked">
                                 <div class="checklist-checkbox"><i class="fas fa-check"></i></div>
                                 <div class="checklist-content">
                                     <p class="checklist-title">Counseling &amp; Follow-ups</p>
                                     <p class="checklist-desc"><asp:Literal ID="litChecklistCounseling" runat="server" Text="Counseling recorded" /></p>
                                 </div>
                             </div>
                         </div>
                     </div>

                     <!-- Decision Panel -->
                     <div class="decision-panel">
                         <h2 class="decision-title"><i class="fas fa-gavel"></i>Admission Decision</h2>

                         <asp:RadioButtonList ID="decisionChoice" runat="server" ClientIDMode="Static"
                                CssClass="decision-options" RepeatLayout="Flow"
                                RepeatDirection="Vertical">
                                <asp:ListItem Value="approve">Approve Admission - Grant admission &amp; generate offer letter</asp:ListItem>
                                <asp:ListItem Value="conditional">Conditional Approval - Hold under review with specific conditions</asp:ListItem>
                                <asp:ListItem Value="reject">Reject Application - Deny admission to the program</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:CustomValidator ID="cvDecisionChoice" runat="server"
                                ValidationGroup="AdmissionDecision"
                                OnServerValidate="cvDecisionChoice_ServerValidate"
                                ErrorMessage="Please select an admission decision."
                                CssClass="text-danger d-block" Display="Dynamic" />

                         <!-- Conditional Fields -->
                         <div class="conditional-fields" id="conditionalFields">
                             <div class="form-group">
                                 <label class="form-label">Conditions (if conditional approval)</label>
                                 <div class="tag-input-area" id="conditionTags">
                                     <asp:TextBox ID="conditionInput" runat="server" ClientIDMode="Static"
                                          CssClass="tag-input" Text="" MaxLength="500"
                                          placeholder="Enter admission condition (e.g., Submit migration certificate)..." />
                                 </div>
                                 <asp:CustomValidator ID="cvConditionInput" runat="server"
                                      ValidationGroup="AdmissionDecision"
                                      OnServerValidate="cvConditionInput_ServerValidate"
                                      ErrorMessage="Enter the condition for conditional approval."
                                      CssClass="text-danger d-block" Display="Dynamic" />
                             </div>

                             <div class="form-group">
                                 <label class="form-label">Deadline for Conditions</label>
                                 <asp:TextBox ID="conditionDeadline" runat="server" ClientIDMode="Static"
                                      CssClass="form-control" Text="" TextMode="Date" />
                                  <asp:CustomValidator ID="cvConditionDeadline" runat="server"
                                      ValidationGroup="AdmissionDecision"
                                      OnServerValidate="cvConditionDeadline_ServerValidate"
                                      ErrorMessage="Select a valid deadline today or in the future for conditional approval."
                                      CssClass="text-danger d-block" Display="Dynamic" />
                             </div>
                         </div>

                         <!-- Rejection Fields -->
                         <div class="conditional-fields" id="rejectFields">
                             <div class="form-group">
                                 <label class="form-label required">Rejection Reason</label>
                                 <asp:DropDownList ID="admissionRejectionReason" runat="server" ClientIDMode="Static" CssClass="form-select">
                                     <asp:ListItem Value="">Select reason...</asp:ListItem>
                                     <asp:ListItem Value="Does not meet eligibility criteria">Does not meet eligibility criteria</asp:ListItem>
                                     <asp:ListItem Value="Incomplete documents">Incomplete documents</asp:ListItem>
                                     <asp:ListItem Value="Failed entrance exam">Failed entrance exam</asp:ListItem>
                                     <asp:ListItem Value="Fraudulent documents">Fraudulent documents</asp:ListItem>
                                     <asp:ListItem Value="Seats full">Seats full</asp:ListItem>
                                     <asp:ListItem Value="Other">Other</asp:ListItem>
                                 </asp:DropDownList>
                                 <asp:CustomValidator ID="cvAdmissionRejectionReason" runat="server"
                                      ValidationGroup="AdmissionDecision"
                                      OnServerValidate="cvAdmissionRejectionReason_ServerValidate"
                                      ErrorMessage="Select a rejection reason."
                                      CssClass="text-danger d-block" Display="Dynamic" />
                             </div>
                         </div>

                         <!-- Common Fields -->
                         <div class="form-group" style="margin-top: var(--spacing-lg)">
                             <label class="form-label">Scholarship</label>
                             <div class="row g-3">
                                 <div class="col-md-6">
                                     <asp:DropDownList ID="scholarshipType" runat="server" ClientIDMode="Static" CssClass="form-select">
                                         <asp:ListItem Value="">Select scholarship...</asp:ListItem>
                                          <asp:ListItem Value="none">No Scholarship</asp:ListItem>
                                         <asp:ListItem Value="merit">Merit Scholarship</asp:ListItem>
                                         <asp:ListItem Value="need">Need-based Scholarship</asp:ListItem>
                                         <asp:ListItem Value="sports">Sports Scholarship</asp:ListItem>
                                     </asp:DropDownList>
                                 </div>
                                 <div class="col-md-6">
                                     <asp:DropDownList ID="scholarshipPercent" runat="server" ClientIDMode="Static" CssClass="form-select">
                                         <asp:ListItem Value="">Select percentage...</asp:ListItem>
                                          <asp:ListItem Value="0">0%</asp:ListItem>
                                         <asp:ListItem Value="10">10%</asp:ListItem>
                                         <asp:ListItem Value="20">20%</asp:ListItem>
                                         <asp:ListItem Value="30">30%</asp:ListItem>
                                         <asp:ListItem Value="50">50%</asp:ListItem>
                                         <asp:ListItem Value="100">100% (Full)</asp:ListItem>
                                     </asp:DropDownList>
                                 </div>
                             </div>
                         </div>

                         <div class="form-group">
                             <label class="form-label required">Decision Remarks</label>
                             <asp:TextBox ID="decisionRemarks" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="form-control" placeholder="Add detailed remarks for this decision..."></asp:TextBox>
                         </div>

                         <div class="form-group">
                             <label class="form-label">Notify Student</label>
                             <div class="d-flex gap-4 flex-wrap">
                                 <div class="d-flex align-items-center gap-2">
                                     <input type="checkbox" id="notifyEmail" checked style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer"><label for="notifyEmail" style="font-size: 14px; cursor: pointer">Email</label>
                                 </div>
                                 <div class="d-flex align-items-center gap-2">
                                     <input type="checkbox" id="notifySMS" style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer"><label for="notifySMS" style="font-size: 14px; cursor: pointer">SMS</label>
                                 </div>
                                 <div class="d-flex align-items-center gap-2">
                                     <input type="checkbox" id="notifyWhatsApp" checked style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer"><label for="notifyWhatsApp" style="font-size: 14px; cursor: pointer">WhatsApp</label>
                                 </div>
                                 <div class="d-flex align-items-center gap-2">
                                     <input type="checkbox" id="generateLetter" checked style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer"><label for="generateLetter" style="font-size: 14px; cursor: pointer">Generate Admission Letter</label>
                                 </div>
                             </div>
                         </div>

                         <div class="final-actions">
                             <asp:HyperLink ID="lnkCancelApp" runat="server" CssClass="btn btn-secondary btn-lg"><i class="fas fa-times"></i> Cancel</asp:HyperLink>
                             <asp:Button ID="submitDecision" runat="server"
                                  Text="Submit Decision" CssClass="btn btn-primary btn-lg"
                                  ValidationGroup="AdmissionDecision" CausesValidation="true"
                                  OnClick="submitDecision_Click" />
                         </div>
                     </div>
                 </div>

                 <div class="col-lg-4">
                     <!-- Fee Summary -->
                     <div class="detail-section">
                         <div class="section-header">
                             <div class="section-title-icon">
                                 <div class="section-icon-circle"><i class="fas fa-rupee-sign"></i></div>
                                 <div class="section-title-text">
                                     <h3>Fee Summary</h3>
                                 </div>
                             </div>
                         </div>
                         <table class="summary-table">
                             <tr>
                                 <td>Tuition Fee</td>
                                 <td style="text-align: right"><asp:Literal ID="litTuitionFee" runat="server" Text="₹0" /></td>
                             </tr>
                             <tr>
                                 <td>Registration &amp; Lab</td>
                                 <td style="text-align: right">₹50,000</td>
                             </tr>
                             <tr>
                                 <td style="color: var(--primary)">Total Program Fee</td>
                                 <td style="text-align: right; color: var(--primary)"><asp:Literal ID="litTotalFee" runat="server" Text="₹0" /></td>
                             </tr>
                         </table>
                     </div>

                     <!-- Approval History -->
                     <div class="detail-section">
                         <div class="section-header">
                             <div class="section-title-icon">
                                 <div class="section-icon-circle"><i class="fas fa-history"></i></div>
                                 <div class="section-title-text">
                                     <h3>Activity Log</h3>
                                 </div>
                             </div>
                         </div>

                         <asp:Repeater ID="rptApprovalTimeline" runat="server">
                             <ItemTemplate>
                                 <div class="approval-log-item">
                                     <div class='log-icon info'><i class='<%# Eval("IconClass") %>'></i></div>
                                     <div class="log-content">
                                         <p class="log-title"><%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %></p>
                                         <p class="log-meta"><%# Eval("DateLabel") %> • <%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                                     </div>
                                 </div>
                             </ItemTemplate>
                         </asp:Repeater>
                     </div>
                 </div>
             </div>
         </div>
     </main>
 </form>

    <script>
        (function () {
            function syncDecisionFields() {
                var selected = document.querySelector('#decisionChoice input[type="radio"]:checked');
                var val = selected ? selected.value : '';
                var cond = document.getElementById('conditionalFields');
                var rej = document.getElementById('rejectFields');
                if (cond) cond.classList.toggle('show', val === 'conditional');
                if (rej) rej.classList.toggle('show', val === 'reject');
            }

            document.querySelectorAll('#decisionChoice input[type="radio"]').forEach(function (radio) {
                radio.addEventListener('change', syncDecisionFields);
            });
            syncDecisionFields();
        })();
    </script>
</asp:Content>
