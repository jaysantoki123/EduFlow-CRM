<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add_Followup.aspx.cs" Inherits="EduFlow.Admission_Manager.Add_Followup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Add Follow-up | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .add-layout {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: var(--spacing-lg);
        }

        .form-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-xl);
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
            margin-bottom: var(--spacing-lg);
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
            width: 100%;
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

        /* Type Selection */
        .type-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(140px, 1fr));
            gap: var(--spacing-sm);
        }

        .type-option {
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

            .type-option:hover {
                border-color: var(--primary);
            }

            .type-option.selected {
                border-color: var(--primary);
                background: rgba(79, 70, 229, 0.05);
            }

        .type-option-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            margin: 0 auto var(--spacing-sm);
            background: var(--surface-container-low);
            color: var(--on-surface-variant);
            transition: all 0.3s ease;
        }

        .type-option.selected .type-option-icon {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
        }

        .type-option-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        /* Priority Selection */
        .priority-options {
            display: flex;
            gap: var(--spacing-md);
        }

        .priority-option {
            flex: 1;
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

            .priority-option:hover {
                border-color: var(--primary);
            }

            .priority-option.selected.high {
                border-color: var(--danger);
                background: rgba(239, 68, 68, 0.05);
            }

            .priority-option.selected.medium {
                border-color: var(--warning);
                background: rgba(245, 158, 11, 0.05);
            }

            .priority-option.selected.low {
                border-color: var(--success);
                background: rgba(34, 197, 94, 0.05);
            }

        .priority-dot-large {
            width: 16px;
            height: 16px;
            border-radius: 50%;
            margin: 0 auto var(--spacing-sm);
        }

            .priority-dot-large.high {
                background: var(--danger);
            }

            .priority-dot-large.medium {
                background: var(--warning);
            }

            .priority-dot-large.low {
                background: var(--success);
            }

        .priority-label {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        /* Reminder Options */
        .reminder-options {
            display: flex;
            flex-wrap: wrap;
            gap: var(--spacing-sm);
        }

        .reminder-chip {
            padding: 8px 16px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-full);
            font-size: 13px;
            font-weight: 500;
            color: var(--on-surface-variant);
            cursor: pointer;
            transition: all 0.2s ease;
            background: white;
        }

            .reminder-chip:hover {
                border-color: var(--primary);
                color: var(--primary);
            }

            .reminder-chip.selected {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        /* Preview Card */
        .preview-card {
            background: rgba(255, 255, 255, 0.8);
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
            color: var(--on-surface);
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 8px;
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
            letter-spacing: 0.05em;
        }

        .preview-value {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface);
        }

        /* Recent Follow-ups */
        .recent-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-top: var(--spacing-lg);
        }

        .recent-item {
            display: flex;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm) 0;
            border-bottom: 1px solid var(--border-subtle);
        }

            .recent-item:last-child {
                border-bottom: none;
            }

        .recent-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            margin-top: 6px;
            flex-shrink: 0;
        }

            .recent-dot.completed {
                background: var(--success);
            }

            .recent-dot.overdue {
                background: var(--danger);
            }

        .recent-text {
            font-size: 13px;
            color: var(--on-surface);
            margin: 0;
        }

        .recent-time {
            font-size: 11px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl);
        }

        @media (max-width: 1024px) {
            .add-layout {
                grid-template-columns: 1fr;
            }

            .preview-card {
                position: static;
            }

            .type-grid {
                grid-template-columns: repeat(3, 1fr);
            }

            .priority-options {
                flex-wrap: wrap;
            }
        }

        @media (max-width: 768px) {
            .form-card {
                padding: var(--spacing-lg);
            }

            .type-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .form-actions {
                flex-direction: column;
            }

                .form-actions button,
                .form-actions a {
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
        <header class="topbar">
            <div class="topbar-search">
                <i class="fas fa-search"></i>
                <input type="text" placeholder="Search applications, students...">
            </div>
        </header>

        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1">Add Follow-up</h1>
                    <p class="text-muted">Create a new follow-up activity</p>
                </div>
                <a href="<%= ResolveUrl("~/Admission-Manager/Followup_List.aspx") %>" class="btn btn-secondary"><i class="fas fa-arrow-left"></i>Back to List</a>
            </div>

           <form id="addFollowupForm" runat="server">
                <div class="add-layout">
                    <!-- Left Column: Form -->
                    <div>
                        <div class="form-card">
                            <!-- Student Selection -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-user"></i></div>
                                    <span>Student / Inquiry</span>
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Select Student</label>
                                    <asp:DropDownList ID="studentSelect" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Search and select student...</asp:ListItem>
                                        <asp:ListItem Value="1">Rajesh Kumar (#INQ-2024-001) - B.Tech CSE</asp:ListItem>
                                        <asp:ListItem Value="2">Priya Sharma (#INQ-2024-002) - MBA Finance</asp:ListItem>
                                        <asp:ListItem Value="3">Amit Verma (#INQ-2024-003) - BCA</asp:ListItem>
                                        <asp:ListItem Value="4">Sneha Kapoor (#INQ-2024-004) - B.Sc Physics</asp:ListItem>
                                        <asp:ListItem Value="5">Karan Malhotra (#INQ-2024-005) - M.Tech AI</asp:ListItem>
                                        <asp:ListItem Value="6">Nikhil Kumar (#INQ-2024-006) - M.Tech AI</asp:ListItem>
                                        <asp:ListItem Value="7">Divya Reddy (#INQ-2024-007) - MBA Marketing</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvStudentSelect" runat="server"
                                        ControlToValidate="studentSelect" InitialValue=""
                                        ErrorMessage="Please select a student." ValidationGroup="AddFollowup" CssClass="validation-error" Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Assign to Counselor</label>
                                    <asp:DropDownList ID="counselorSelect" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select counselor...</asp:ListItem>
                                        <asp:ListItem Value="1">Sarah Patel - Senior Counselor</asp:ListItem>
                                        <asp:ListItem Value="2">Rahul Gupta - Counselor</asp:ListItem>
                                        <asp:ListItem Value="3">Meera Patil - Senior Counselor</asp:ListItem>
                                        <asp:ListItem Value="4">Vikram Kumar - Counselor</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvCounselorSelect" runat="server"
                                        ControlToValidate="counselorSelect" InitialValue=""
                                        ValidationGroup="AddFollowup" ErrorMessage="Please select a counselor."
                                        CssClass="validation-error" Display="Dynamic" />
                                </div>
                            </div>

                            <!-- Follow-up Type -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-clipboard"></i></div>
                                    <span>Follow-up Type</span>
                                </div>

                                <div class="type-grid" id="typeGrid">
                                    <div class="type-option selected" data-type="call">
                                        <div class="type-option-icon"><i class="fas fa-phone"></i></div>
                                        <p class="type-option-label">Phone Call</p>
                                    </div>
                                    <div class="type-option" data-type="email">
                                        <div class="type-option-icon"><i class="fas fa-envelope"></i></div>
                                        <p class="type-option-label">Email</p>
                                    </div>
                                    <div class="type-option" data-type="whatsapp">
                                        <div class="type-option-icon"><i class="fab fa-whatsapp"></i></div>
                                        <p class="type-option-label">WhatsApp</p>
                                    </div>
                                    <div class="type-option" data-type="sms">
                                        <div class="type-option-icon"><i class="fas fa-sms"></i></div>
                                        <p class="type-option-label">SMS</p>
                                    </div>
                                    <div class="type-option" data-type="meeting">
                                        <div class="type-option-icon"><i class="fas fa-video"></i></div>
                                        <p class="type-option-label">Meeting</p>
                                    </div>
                                    <div class="type-option" data-type="visit">
                                        <div class="type-option-icon"><i class="fas fa-building"></i></div>
                                        <p class="type-option-label">Office Visit</p>
                                    </div>
                                </div>
                                <asp:HiddenField ID="selectedFollowupType" runat="server" ClientIDMode="Static" Value="call" />
                                <asp:CustomValidator ID="cvFollowupType" runat="server"
                                    ValidationGroup="AddFollowup" OnServerValidate="cvFollowupType_ServerValidate"
                                    ClientValidationFunction="validateFollowupType"
                                    ErrorMessage="Please select a follow-up type."
                                    CssClass="validation-error" Display="Dynamic" />
                            </div>

                            <!-- Schedule -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-calendar-alt"></i></div>
                                    <span>Schedule</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Follow-up Date</label>
                                            <asp:TextBox ID="followupDate" runat="server" ClientIDMode="Static"
                                                CssClass="form-control" TextMode="Date" />
                                            <asp:RequiredFieldValidator ID="rfvFollowupDate" runat="server"
                                                ControlToValidate="followupDate"
                                                ErrorMessage="Follow-up date is required." ValidationGroup="AddFollowup" CssClass="validation-error" Display="Dynamic" />
                                            <asp:CompareValidator ID="cvFollowupDate" runat="server"
                                                ControlToValidate="followupDate" Operator="DataTypeCheck" Type="Date"
                                                ErrorMessage="Enter a valid date." ValidationGroup="AddFollowup" CssClass="validation-error" Display="Dynamic" />
                                            <asp:CustomValidator ID="cvFollowupDateFuture" runat="server"
                                                ControlToValidate="followupDate" ValidationGroup="AddFollowup"
                                                OnServerValidate="cvFollowupDateFuture_ServerValidate"
                                                ClientValidationFunction="validateFollowupDate"
                                                ErrorMessage="Follow-up date cannot be in the past."
                                                CssClass="validation-error" Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Follow-up Time</label>
                                            <asp:TextBox ID="followupTime" runat="server" ClientIDMode="Static"
                                                CssClass="form-control" TextMode="Time" />
                                            <asp:RequiredFieldValidator ID="rfvFollowupTime" runat="server"
                                                ControlToValidate="followupTime"
                                                ErrorMessage="Follow-up time is required." ValidationGroup="AddFollowup" CssClass="validation-error" Display="Dynamic" />
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Priority -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-flag"></i></div>
                                    <span>Priority</span>
                                </div>

                                <div class="priority-options" id="priorityOptions">
                                    <div class="priority-option selected high" data-priority="high">
                                        <div class="priority-dot-large high"></div>
                                        <p class="priority-label">High</p>
                                    </div>
                                    <div class="priority-option medium" data-priority="medium">
                                        <div class="priority-dot-large medium"></div>
                                        <p class="priority-label">Medium</p>
                                    </div>
                                    <div class="priority-option low" data-priority="low">
                                        <div class="priority-dot-large low"></div>
                                        <p class="priority-label">Low</p>
                                    </div>
                                </div>
                                <asp:HiddenField ID="selectedPriority" runat="server" ClientIDMode="Static" Value="high" />
                                <asp:CustomValidator ID="cvPriority" runat="server"
                                    ValidationGroup="AddFollowup" OnServerValidate="cvPriority_ServerValidate"
                                    ClientValidationFunction="validatePriority"
                                    ErrorMessage="Please select a priority."
                                    CssClass="validation-error" Display="Dynamic" />
                            </div>

                            <!-- Details -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-sticky-note"></i></div>
                                    <span>Details &amp; Notes</span>
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Subject</label>
                                    <asp:TextBox ID="subject" runat="server" ClientIDMode="Static" CssClass="form-control"
                                        placeholder="Brief subject of follow-up" MaxLength="120" />
                                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="subject"
                                        ValidationGroup="AddFollowup" ErrorMessage="Subject is required."
                                        CssClass="validation-error" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revSubject" runat="server" ControlToValidate="subject"
                                        ValidationGroup="AddFollowup" ValidationExpression="^[A-Za-z0-9][A-Za-z0-9 .,'()&amp;:/#-]{1,119}$"
                                        ErrorMessage="Subject must be 2-120 characters and contain valid text."
                                        CssClass="validation-error" Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Notes / Description</label>
                                    <asp:TextBox ID="notes" runat="server" ClientIDMode="Static" TextMode="MultiLine"
                                        CssClass="form-control"
                                        placeholder="Describe the purpose and details of this follow-up..." MaxLength="2000" />
                                    <asp:RequiredFieldValidator ID="rfvNotes" runat="server"
                                        ControlToValidate="notes"
                                        ErrorMessage="Notes / description is required." ValidationGroup="AddFollowup" CssClass="validation-error" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revNotes" runat="server" ControlToValidate="notes"
                                        ValidationGroup="AddFollowup" ValidationExpression="^[\s\S]{1,2000}$"
                                        ErrorMessage="Notes must not exceed 2000 characters."
                                        CssClass="validation-error" Display="Dynamic" />
                                </div>
                            </div>

                            <!-- Reminder -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-bell"></i></div>
                                    <span>Reminders &amp; Notifications</span>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Set Reminder</label>
                                    <div class="reminder-options" id="reminderOptions">
                                        <div class="reminder-chip" data-reminder="15">15 min before</div>
                                        <div class="reminder-chip selected" data-reminder="30">30 min before</div>
                                        <div class="reminder-chip" data-reminder="60">1 hour before</div>
                                        <div class="reminder-chip" data-reminder="1440">1 day before</div>
                                        <div class="reminder-chip" data-reminder="custom">Custom</div>
                                    </div>
                                    <asp:HiddenField ID="selectedReminder" runat="server" ClientIDMode="Static" Value="30" />
                                    <asp:CustomValidator ID="cvReminder" runat="server"
                                        ValidationGroup="AddFollowup" OnServerValidate="cvReminder_ServerValidate"
                                        ClientValidationFunction="validateReminder"
                                        ErrorMessage="Please select a reminder option."
                                        CssClass="validation-error" Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Notify Via</label>
                                    <div class="d-flex gap-4 flex-wrap">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifyEmail" runat="server" ClientIDMode="Static" Checked="true"
                                                Style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer" />
                                            <label for="notifyEmail" style="font-size: 14px; cursor: pointer">Email</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifySMS" runat="server" ClientIDMode="Static"
                                                Style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer" />
                                            <label for="notifySMS" style="font-size: 14px; cursor: pointer">SMS</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifyWhatsApp" runat="server" ClientIDMode="Static" Checked="true"
                                                Style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer" />
                                            <label for="notifyWhatsApp" style="font-size: 14px; cursor: pointer">WhatsApp</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifySystem" runat="server" ClientIDMode="Static" Checked="true"
                                                Style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer" />
                                            <label for="notifySystem" style="font-size: 14px; cursor: pointer">In-App</label>
                                        </div>
                                    </div>
                                    <asp:CustomValidator ID="cvNotification" runat="server"
                                        ValidationGroup="AddFollowup" OnServerValidate="cvNotification_ServerValidate"
                                        ClientValidationFunction="validateNotifications"
                                        ErrorMessage="Select at least one notification method."
                                        CssClass="validation-error" Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Recurring Follow-up</label>
                                    <div class="d-flex align-items-center gap-2 mb-3">
                                        <asp:CheckBox ID="isRecurring" runat="server" ClientIDMode="Static"
                                            Style="accent-color: var(--primary); width: 18px; height: 18px; cursor: pointer" />
                                        <label for="isRecurring" style="font-size: 14px; cursor: pointer">Set as recurring follow-up</label>
                                    </div>
                                    <div class="row" id="recurringFields" style="display: none">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label">Repeat Every</label>
                                                <asp:DropDownList ID="repeatFrequency" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                    <asp:ListItem Value="daily">Daily</asp:ListItem>
                                                    <asp:ListItem Value="weekly" Selected="True">Weekly</asp:ListItem>
                                                    <asp:ListItem Value="biweekly">Bi-weekly</asp:ListItem>
                                                    <asp:ListItem Value="monthly">Monthly</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label class="form-label">End After</label>
                                                <asp:DropDownList ID="repeatEnd" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                    <asp:ListItem Value="3 occurrences">3 occurrences</asp:ListItem>
                                                    <asp:ListItem Value="5 occurrences">5 occurrences</asp:ListItem>
                                                    <asp:ListItem Value="10 occurrences">10 occurrences</asp:ListItem>
                                                    <asp:ListItem Value="Custom date">Custom date</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                    <asp:CustomValidator ID="cvRecurringOptions" runat="server"
                                        ValidationGroup="AddFollowup" OnServerValidate="cvRecurringOptions_ServerValidate"
                                        ClientValidationFunction="validateRecurringOptions"
                                        ErrorMessage="Choose repeat frequency and end condition for recurring follow-ups."
                                        CssClass="validation-error" Display="Dynamic" />
                                </div>
                            </div>

                            <!-- Form Actions -->
                            <div class="form-actions">
                                <a href="<%= ResolveUrl("~/Admission-Manager/Followup_List.aspx") %>" class="btn btn-secondary"><i class="fas fa-times"></i>Cancel</a>
                              
                                <asp:Button ID="btnCreateFollowup" runat="server" CssClass="btn btn-primary" Text="Create Follow-up"
                                    ValidationGroup="AddFollowup" CausesValidation="true" OnClick="btnCreateFollowup_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Right Column -->
                    <div>
                        <!-- Preview -->
                        <div class="preview-card">
                            <h3 class="preview-title"><i class="fas fa-eye" style="color: var(--primary)"></i>Follow-up Preview</h3>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-user"></i></div>
                                <div>
                                    <p class="preview-label">Student</p>
                                    <p class="preview-value" id="prevStudent">Not selected</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-user-tie"></i></div>
                                <div>
                                    <p class="preview-label">Counselor</p>
                                    <p class="preview-value" id="prevCounselor">Not selected</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-clipboard"></i></div>
                                <div>
                                    <p class="preview-label">Type</p>
                                    <p class="preview-value" id="prevType">Phone Call</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-calendar"></i></div>
                                <div>
                                    <p class="preview-label">Date</p>
                                    <p class="preview-value" id="prevDate">Not selected</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-clock"></i></div>
                                <div>
                                    <p class="preview-label">Time</p>
                                    <p class="preview-value" id="prevTime">Not selected</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-flag"></i></div>
                                <div>
                                    <p class="preview-label">Priority</p>
                                    <p class="preview-value" id="prevPriority">High</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-bell"></i></div>
                                <div>
                                    <p class="preview-label">Reminder</p>
                                    <p class="preview-value" id="prevReminder">30 min before</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            
<style>
    .validation-error {
        display: block;
        color: #dc3545;
        font-size: 13px;
        margin-top: 5px;
    }
</style>

<script type="text/javascript">
(function () {
    function bindChoice(containerId, itemSelector, hiddenId, dataAttribute, previewId) {
        var container = document.getElementById(containerId);
        var hidden = document.getElementById(hiddenId);
        if (!container || !hidden) return;

        container.querySelectorAll(itemSelector).forEach(function (item) {
            item.addEventListener("click", function () {
                container.querySelectorAll(itemSelector).forEach(function (x) {
                    x.classList.remove("selected");
                });
                item.classList.add("selected");
                hidden.value = item.getAttribute(dataAttribute) || "";

                if (previewId) {
                    var label = item.querySelector(".type-option-label, .priority-label");
                    var preview = document.getElementById(previewId);
                    if (preview && label) preview.textContent = label.textContent.trim();
                }
            });
        });
    }

    bindChoice("typeGrid", ".type-option", "selectedFollowupType", "data-type", "prevType");
    bindChoice("priorityOptions", ".priority-option", "selectedPriority", "data-priority", "prevPriority");

    var reminders = document.getElementById("reminderOptions");
    var reminderField = document.getElementById("selectedReminder");
    if (reminders && reminderField) {
        reminders.querySelectorAll(".reminder-chip").forEach(function (item) {
            item.addEventListener("click", function () {
                reminders.querySelectorAll(".reminder-chip").forEach(function (x) {
                    x.classList.remove("selected");
                });
                item.classList.add("selected");
                reminderField.value = item.getAttribute("data-reminder") || "";
                var preview = document.getElementById("prevReminder");
                if (preview) preview.textContent = item.textContent.trim();
            });
        });
    }

    function updatePreview() {
        var student = document.getElementById("studentSelect");
        var counselor = document.getElementById("counselorSelect");
        var date = document.getElementById("followupDate");
        var time = document.getElementById("followupTime");
        var prevStudent = document.getElementById("prevStudent");
        var prevCounselor = document.getElementById("prevCounselor");
        if (student && prevStudent) prevStudent.textContent = student.value ? student.options[student.selectedIndex].text : "Not selected";
        if (counselor && prevCounselor) prevCounselor.textContent = counselor.value ? counselor.options[counselor.selectedIndex].text : "Not selected";
        if (date) document.getElementById("prevDate").textContent = date.value || "Not selected";
        if (time) document.getElementById("prevTime").textContent = time.value || "Not selected";
    }

    ["studentSelect", "counselorSelect"].forEach(function (id) {
        var field = document.getElementById(id);
        if (field) field.addEventListener("change", updatePreview);
    });
    ["followupDate", "followupTime"].forEach(function (id) {
        var field = document.getElementById(id);
        if (field) field.addEventListener("change", updatePreview);
    });

    var recurring = document.getElementById("isRecurring");
    var recurringFields = document.getElementById("recurringFields");
    if (recurring && recurringFields) {
        recurring.addEventListener("change", function () {
            recurringFields.style.display = recurring.checked ? "" : "none";
        });
    }

    updatePreview();
})();

function validateFollowupType(sender, args) {
    var field = document.getElementById("selectedFollowupType");
    args.IsValid = !!(field && ["call", "email", "whatsapp", "sms", "meeting", "visit"].includes(field.value));
}
function validatePriority(sender, args) {
    var field = document.getElementById("selectedPriority");
    args.IsValid = !!(field && ["high", "medium", "low"].includes(field.value));
}
function validateReminder(sender, args) {
    var field = document.getElementById("selectedReminder");
    args.IsValid = !!(field && ["15", "30", "60", "1440", "custom"].includes(field.value));
}
function validateFollowupDate(sender, args) {
    if (!args.Value) { args.IsValid = false; return; }
    var chosen = new Date(args.Value + "T00:00:00");
    var today = new Date(); today.setHours(0, 0, 0, 0);
    args.IsValid = !isNaN(chosen.getTime()) && chosen >= today;
}
function validateNotifications(sender, args) {
    args.IsValid = ["notifyEmail", "notifySMS", "notifyWhatsApp", "notifySystem"]
        .some(function (id) { var e = document.getElementById(id); return e && e.checked; });
}
function validateRecurringOptions(sender, args) {
    var recurring = document.getElementById("isRecurring");
    args.IsValid = !recurring || !recurring.checked ||
        (!!document.getElementById("repeatFrequency").value && !!document.getElementById("repeatEnd").value);
}
</script>

</form>
        </div>
    </main>

    <script>
        // Sidebar
        document.getElementById('sidebarToggle').addEventListener('click', function () {
            document.getElementById('sidebar').classList.toggle('collapsed');
            document.getElementById('mainContent').classList.toggle('sidebar-collapsed');
        });

        // Type Selection
        document.querySelectorAll('.type-option').forEach(opt => {
            opt.addEventListener('click', function () {
                document.querySelectorAll('.type-option').forEach(o => o.classList.remove('selected'));
                this.classList.add('selected');
                document.getElementById('prevType').textContent = this.querySelector('.type-option-label').textContent;
            });
        });

        // Priority Selection
        document.querySelectorAll('.priority-option').forEach(opt => {
            opt.addEventListener('click', function () {
                document.querySelectorAll('.priority-option').forEach(o => o.classList.remove('selected'));
                this.classList.add('selected');
                document.getElementById('prevPriority').textContent = this.querySelector('.priority-label').textContent;
            });
        });

        // Reminder Selection
        document.querySelectorAll('.reminder-chip').forEach(chip => {
            chip.addEventListener('click', function () {
                document.querySelectorAll('.reminder-chip').forEach(c => c.classList.remove('selected'));
                this.classList.add('selected');
                document.getElementById('prevReminder').textContent = this.textContent;
            });
        });

        // Recurring Toggle
        document.getElementById('isRecurring').addEventListener('change', function () {
            document.getElementById('recurringFields').style.display = this.checked ? 'flex' : 'none';
        });

        // Live Preview
        document.getElementById('studentSelect').addEventListener('change', function () {
            document.getElementById('prevStudent').textContent = this.options[this.selectedIndex].text || 'Not selected';
        });

        document.getElementById('counselorSelect').addEventListener('change', function () {
            document.getElementById('prevCounselor').textContent = this.options[this.selectedIndex].text || 'Not selected';
        });

        document.getElementById('followupDate').addEventListener('change', function () {
            const date = new Date(this.value);
            document.getElementById('prevDate').textContent = date.toLocaleDateString('en-US', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' });
        });

        document.getElementById('followupTime').addEventListener('change', function () {
            const [hours, minutes] = this.value.split(':');
            const h = parseInt(hours);
            const ampm = h >= 12 ? 'PM' : 'AM';
            const displayHour = h % 12 || 12;
            document.getElementById('prevTime').textContent = `${displayHour}:${minutes} ${ampm}`;
        });

        // Form Validation
        document.getElementById('addFollowupForm').addEventListener('submit', function (e) {
            e.preventDefault();
            let isValid = true;

            const studentSelect = document.getElementById('studentSelect');
            const followupDate = document.getElementById('followupDate');
            const followupTime = document.getElementById('followupTime');
            const notes = document.getElementById('notes');

            [studentSelect, followupDate, followupTime, notes].forEach(el => el.classList.remove('is-invalid'));

            if (!studentSelect.value) { studentSelect.classList.add('is-invalid'); isValid = false; }
            if (!followupDate.value) { followupDate.classList.add('is-invalid'); isValid = false; }
            if (!followupTime.value) { followupTime.classList.add('is-invalid'); isValid = false; }
            if (!notes.value.trim()) { notes.classList.add('is-invalid'); isValid = false; }

            if (isValid) {
                alert('Follow-up created successfully!');
                window.location.href = '<%= ResolveUrl("~/Admission-Manager/Followup_List.aspx") %>';
            } else {
                const firstError = this.querySelector('.is-invalid');
                if (firstError) firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        });

        // Save & Add Another
        document.getElementById('saveAnotherBtn').addEventListener('click', function () {
            alert('Follow-up saved! Add another.');
            document.getElementById('addFollowupForm').reset();
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });

        // Remove invalid on input
        document.querySelectorAll('.form-control, .form-select').forEach(el => {
            el.addEventListener('input', function () { this.classList.remove('is-invalid'); });
            el.addEventListener('change', function () { this.classList.remove('is-invalid'); });
        });
    </script>
    <script>
        function validateAddFollowup(source, args) {
            var form = document.getElementById('addFollowupForm');
            if (!form) { args.IsValid = false; return; }
            form.querySelectorAll('label.form-label.required').forEach(function (label) {
                var control = label.htmlFor ? document.getElementById(label.htmlFor) : null;
                if (!control || !form.contains(control)) {
                    var group = label.closest('.form-group') || label.parentElement;
                    control = group.querySelector('input:not([type=checkbox]), select, textarea');
                }
                if (control && !control.disabled) control.required = true;
            });
            var fields = Array.prototype.slice.call(form.querySelectorAll('input:not([type=button]):not([type=submit]):not([type=reset]):not([type=checkbox]), select, textarea'));
            args.IsValid = fields.filter(function (field) { return !field.disabled && field.getClientRects().length > 0; }).every(function (field) { return field.checkValidity(); });
        }
        (function () {
            var form = document.getElementById('addFollowupForm');
            if (form) form.addEventListener('submit', function (event) {
                if (typeof Page_ClientValidate === 'function' && !Page_ClientValidate('AddFollowup')) {
                    event.preventDefault();
                    event.stopImmediatePropagation();
                }
            }, true);
        })();
        var saveAnother = document.getElementById('saveAnotherBtn');
        if (saveAnother) saveAnother.addEventListener('click', function (event) {
            if (typeof Page_ClientValidate === 'function' && !Page_ClientValidate('AddFollowup')) { event.preventDefault(); event.stopImmediatePropagation(); }
        }, true);</script>
</asp:Content>
