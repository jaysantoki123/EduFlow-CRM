<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Schedule_Counseling.aspx.cs" Inherits="EduFlow.Admission_Manager.Schedule_Counseling" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Schedule Counseling | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .schedule-layout {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: var(--spacing-lg);
        }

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

        /* Time Slots */
        .time-slots-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(110px, 1fr));
            gap: 8px;
        }

        .time-slot {
            padding: 10px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            text-align: center;
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            background: white;
        }

            .time-slot:hover {
                border-color: var(--primary);
                color: var(--primary);
            }

            .time-slot.selected {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            .time-slot.disabled {
                opacity: 0.4;
                cursor: not-allowed;
                background: var(--surface-container);
            }

        /* Mode Selector */
        .mode-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: var(--spacing-md);
        }

        .mode-option {
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-xl);
            padding: var(--spacing-lg);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

            .mode-option:hover {
                border-color: var(--primary);
            }

            .mode-option.selected {
                border-color: var(--primary);
                background: rgba(79, 70, 229, 0.05);
            }

        .mode-icon {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin: 0 auto var(--spacing-sm);
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.1) 0%, rgba(0, 81, 213, 0.1) 100%);
            color: var(--primary);
        }

        .mode-option.selected .mode-icon {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
        }

        .mode-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 4px 0;
        }

        .mode-desc {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        /* Sidebar Preview */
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

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl);
        }

        @media (max-width: 1024px) {
            .schedule-layout {
                grid-template-columns: 1fr;
            }

            .preview-card {
                position: static;
            }

            .mode-options {
                grid-template-columns: 1fr;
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
            <div class="topbar-left">
                <button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>
            </div>
            <div class="topbar-right">
                <button class="topbar-icon-btn"><i class="fas fa-bell"></i><span class="badge"></span></button>
                <button class="topbar-icon-btn"><i class="fas fa-user-circle"></i></button>
            </div>
        </header>

        <div class="content-area">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1">Schedule Counseling Session</h1>
                    <p class="text-muted">Create a new counseling appointment</p>
                </div>
                <a href="<%= ResolveUrl("~/Admission-Manager/Counseling_List.aspx") %>" class="btn btn-secondary"><i class="fas fa-arrow-left"></i>Back to List</a>
            </div>

            <form id="scheduleForm" runat="server">
                <div class="schedule-layout">
                    <!-- Left Column: Form -->
                    <div>
                        <!-- Student Selection -->
                        <div class="form-card">
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-user"></i></div>
                                    <span>Student Information</span>
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Select Student / Inquiry</label>
                                    <asp:DropDownList ID="studentSelect" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Search and select a student...</asp:ListItem>
                                        <asp:ListItem Value="">Search and select a student...</asp:ListItem>
                                        <asp:ListItem Value="1">Rajesh Kumar (#INQ-2024-001) — B.Tech CSE</asp:ListItem>
                                        <asp:ListItem Value="2">Priya Sharma (#INQ-2024-002) — MBA Finance</asp:ListItem>
                                        <asp:ListItem Value="3">Amit Verma (#INQ-2024-003) — BCA</asp:ListItem>
                                        <asp:ListItem Value="4">Sneha Kapoor (#INQ-2024-004) — B.Sc Physics</asp:ListItem>
                                        <asp:ListItem Value="5">Karan Malhotra (#INQ-2024-005) — M.Tech AI</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvStudent" runat="server" ControlToValidate="studentSelect" InitialValue="" ValidationGroup="ScheduleSession" ErrorMessage="Please select a student." CssClass="validation-error" Display="Dynamic" />
                                </div>
                            </div>

                            <!-- Counselor Selection -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-user-tie"></i></div>
                                    <span>Counselor Assignment</span>
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Select Counselor</label>
                                    <asp:DropDownList ID="counselorSelect" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Choose a counselor...</asp:ListItem>
                                        <asp:ListItem Value="1">Sarah Patel — Senior Counselor (Available)</asp:ListItem>
                                        <asp:ListItem Value="2">Rahul Gupta — Counselor (Available)</asp:ListItem>
                                        <asp:ListItem Value="3">Meera Patil — Senior Counselor (Busy until 3 PM)</asp:ListItem>
                                        <asp:ListItem Value="4">Vikram Kumar — Counselor (Available)</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvCounselor" runat="server" ControlToValidate="counselorSelect" InitialValue="" ValidationGroup="ScheduleSession" ErrorMessage="Please select a counselor." CssClass="validation-error" Display="Dynamic" />
                                </div>
                            </div>

                            <!-- Session Details -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-calendar-alt"></i></div>
                                    <span>Session Details</span>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Session Type</label>
                                            <asp:DropDownList ID="sessionType" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select type...</asp:ListItem>
                                                <asp:ListItem Value="first">First Counseling</asp:ListItem>
                                                <asp:ListItem Value="followup">Follow-up Session</asp:ListItem>
                                                <asp:ListItem Value="career">Career Guidance</asp:ListItem>
                                                <asp:ListItem Value="admission">Admission Guidance</asp:ListItem>
                                                <asp:ListItem Value="fee">Fee Discussion</asp:ListItem>
                                                <asp:ListItem Value="scholarship">Scholarship Counseling</asp:ListItem>
                                            </asp:DropDownList>

                                            <asp:RequiredFieldValidator
                                                ID="rfvSessionType"
                                                runat="server"
                                                ControlToValidate="sessionType"
                                                InitialValue=""
                                                ValidationGroup="ScheduleSession"
                                                ErrorMessage="Please select a session type."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Duration</label>
                                            <asp:DropDownList ID="duration" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select duration...</asp:ListItem>
                                                <asp:ListItem Value="30">30 Minutes</asp:ListItem>
                                                <asp:ListItem Value="45">45 Minutes</asp:ListItem>
                                                <asp:ListItem Value="60">60 Minutes</asp:ListItem>
                                                <asp:ListItem Value="90">90 Minutes</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator
                                                ID="rfvDuration"
                                                runat="server"
                                                ControlToValidate="duration"
                                                InitialValue=""
                                                ValidationGroup="ScheduleSession"
                                                ErrorMessage="Please select a session duration."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Date</label>
                                    <asp:TextBox ID="sessionDate" runat="server" ClientIDMode="Static" TextMode="Date" CssClass="form-control" />
                                    <asp:RequiredFieldValidator ID="rfvSessionDate" runat="server" ControlToValidate="sessionDate" ValidationGroup="ScheduleSession" ErrorMessage="Date is required." CssClass="validation-error" Display="Dynamic" />
                                    <asp:CustomValidator ID="cvSessionDate" runat="server" ControlToValidate="sessionDate" ValidationGroup="ScheduleSession" OnServerValidate="cvSessionDate_ServerValidate" ErrorMessage="Session date cannot be in the past." CssClass="validation-error" Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Available Time Slots</label>
                                    <asp:HiddenField ID="selectedTime" runat="server" ClientIDMode="Static" />
                                    <asp:CustomValidator ID="cvSelectedTime" runat="server" ValidationGroup="ScheduleSession" OnServerValidate="cvSelectedTime_ServerValidate" ErrorMessage="Please select an available time slot." CssClass="validation-error" Display="Dynamic" />
                                    <div class="time-slots-grid" id="timeSlots">
                                        <div class="time-slot" data-time="09:00">9:00 AM</div>
                                        <div class="time-slot" data-time="09:30">9:30 AM</div>
                                        <div class="time-slot" data-time="10:00">10:00 AM</div>
                                        <div class="time-slot disabled" data-time="10:30">10:30 AM</div>
                                        <div class="time-slot" data-time="11:00">11:00 AM</div>
                                        <div class="time-slot" data-time="11:30">11:30 AM</div>
                                        <div class="time-slot disabled" data-time="12:00">12:00 PM</div>
                                        <div class="time-slot" data-time="14:00">2:00 PM</div>
                                        <div class="time-slot" data-time="14:30">2:30 PM</div>
                                        <div class="time-slot" data-time="15:00">3:00 PM</div>
                                        <div class="time-slot" data-time="15:30">3:30 PM</div>
                                        <div class="time-slot" data-time="16:00">4:00 PM</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Mode Selection -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-laptop"></i></div>
                                    <span>Session Mode</span>
                                </div>

                                <asp:HiddenField ID="selectedMode" runat="server" ClientIDMode="Static" Value="online" />
                                <asp:CustomValidator ID="cvSelectedMode" runat="server" ValidationGroup="ScheduleSession" OnServerValidate="cvSelectedMode_ServerValidate" ErrorMessage="Please select a session mode." CssClass="validation-error" Display="Dynamic" />
                                <div class="mode-options">
                                    <div class="mode-option selected" data-mode="online">
                                        <div class="mode-icon"><i class="fas fa-video"></i></div>
                                        <p class="mode-title">Online</p>
                                        <p class="mode-desc">Video call via Zoom or Meet</p>
                                    </div>
                                    <div class="mode-option" data-mode="offline">
                                        <div class="mode-icon"><i class="fas fa-building"></i></div>
                                        <p class="mode-title">In-Office</p>
                                        <p class="mode-desc">Physical meeting at office</p>
                                    </div>
                                    <div class="mode-option" data-mode="phone">
                                        <div class="mode-icon"><i class="fas fa-phone"></i></div>
                                        <p class="mode-title">Phone Call</p>
                                        <p class="mode-desc">Telephonic session</p>
                                    </div>
                                </div>

                                <div class="row mt-3" id="onlineFields">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Meeting Platform</label>
                                            <asp:DropDownList ID="platform" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select platform...</asp:ListItem>
                                                <asp:ListItem Value="zoom">Zoom</asp:ListItem>
                                                <asp:ListItem Value="meet">Google Meet</asp:ListItem>
                                                <asp:ListItem Value="teams">Microsoft Teams</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator
                                                ID="rfvPlatform"
                                                runat="server"
                                                ControlToValidate="platform"
                                                InitialValue=""
                                                ValidationGroup="ScheduleSession"
                                                ErrorMessage="Please select a meeting platform."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Meeting Link</label>
                                            <asp:TextBox ID="meetingLink" runat="server" ClientIDMode="Static" CssClass="form-control" placeholder="Paste meeting URL" />
                                            <asp:RequiredFieldValidator
                                                ID="rfvMeetingLink"
                                                runat="server"
                                                ControlToValidate="meetingLink"
                                                ValidationGroup="ScheduleSession"
                                                ErrorMessage="Please enter the meeting link."
                                                CssClass="validation-error"
                                                Display="Dynamic" />

                                            <asp:RegularExpressionValidator
                                                ID="revMeetingLink"
                                                runat="server"
                                                ControlToValidate="meetingLink"
                                                ValidationGroup="ScheduleSession"
                                                ValidationExpression="^https?://[^\s]+$"
                                                ErrorMessage="Enter a valid HTTP or HTTPS meeting URL."
                                                CssClass="validation-error"
                                                Display="Dynamic" />
                                        </div>
                                    </div>
                                </div>

                                <div class="row mt-3" id="officeFields" style="display: none;">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Room / Location</label>
                                            <asp:DropDownList ID="room" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select room...</asp:ListItem>
                                                <asp:ListItem Value="101">Room 101 - Ground Floor</asp:ListItem>
                                                <asp:ListItem Value="205">Room 205 - Second Floor</asp:ListItem>
                                                <asp:ListItem Value="conference">Conference Hall</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Notes -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-sticky-note"></i></div>
                                    <span>Additional Information</span>
                                </div>

                                <div class="form-group">
                                    <label class="form-label required">Agenda / Notes</label>
                                    <asp:TextBox ID="agenda" runat="server" ClientIDMode="Static" TextMode="MultiLine" Rows="3" MaxLength="1000" CssClass="form-control" placeholder="Describe the purpose and agenda for this session..." />
                                    <asp:RequiredFieldValidator
                                        ID="rfvAgenda"
                                        runat="server"
                                        ControlToValidate="agenda"
                                        ValidationGroup="ScheduleSession"
                                        ErrorMessage="Please enter the session agenda."
                                        CssClass="validation-error"
                                        Display="Dynamic" />

                                    <asp:RegularExpressionValidator
                                        ID="revAgenda"
                                        runat="server"
                                        ControlToValidate="agenda"
                                        ValidationGroup="ScheduleSession"
                                        ValidationExpression="^[\s\S]{1,1000}$"
                                        ErrorMessage="Agenda must contain no more than 1000 characters."
                                        CssClass="validation-error"
                                        Display="Dynamic" />
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Send Notification</label>
                                    <div class="d-flex gap-3">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifyEmail" runat="server" ClientIDMode="Static" Checked="true" />
                                            <label for="notifyEmail" style="font-size: 14px; cursor: pointer">Email</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifySMS" runat="server" ClientIDMode="Static" />
                                            <label for="notifySMS" style="font-size: 14px; cursor: pointer">SMS</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="notifyWhatsApp" runat="server" ClientIDMode="Static" Checked="true" />
                                            <label for="notifyWhatsApp" style="font-size: 14px; cursor: pointer">WhatsApp</label>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="form-actions">
                                <a href="counseling-list.html" class="btn btn-secondary"><i class="fas fa-times"></i>Cancel</a>
                                <asp:Button ID="btnScheduleSession" runat="server" CssClass="btn btn-primary" Text="Schedule Session" ValidationGroup="ScheduleSession" CausesValidation="true" OnClick="btnScheduleSession_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Right Column: Preview -->
                    <div>
                        <div class="preview-card">
                            <h3 class="preview-title"><i class="fas fa-eye" style="color: var(--primary)"></i>Session Preview</h3>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-user"></i></div>
                                <div>
                                    <p class="preview-label">Student</p>
                                    <p class="preview-value" id="previewStudent">Not selected</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-user-tie"></i></div>
                                <div>
                                    <p class="preview-label">Counselor</p>
                                    <p class="preview-value" id="previewCounselor">Not selected</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-tag"></i></div>
                                <div>
                                    <p class="preview-label">Session Type</p>
                                    <p class="preview-value" id="previewType">Not selected</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-calendar"></i></div>
                                <div>
                                    <p class="preview-label">Date</p>
                                    <p class="preview-value" id="previewDate">Not selected</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-clock"></i></div>
                                <div>
                                    <p class="preview-label">Time</p>
                                    <p class="preview-value" id="previewTime">Not selected</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-hourglass-half"></i></div>
                                <div>
                                    <p class="preview-label">Duration</p>
                                    <p class="preview-value" id="previewDuration">60 Minutes</p>
                                </div>
                            </div>

                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-laptop"></i></div>
                                <div>
                                    <p class="preview-label">Mode</p>
                                    <p class="preview-value" id="previewMode">Online</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form>

            <script type="text/javascript">
(function () {
    var timeSlots = document.querySelectorAll("#timeSlots .time-slot:not(.disabled)");
    var selectedTime = document.getElementById("selectedTime");
    var modes = document.querySelectorAll(".mode-option");
    var selectedMode = document.getElementById("selectedMode");
    var onlineFields = document.getElementById("onlineFields");
    var officeFields = document.getElementById("officeFields");

    function selectedText(id, fallback) {
        var el = document.getElementById(id);
        return el && el.selectedIndex >= 0 && el.value
            ? el.options[el.selectedIndex].text
            : fallback;
    }

    function updatePreview() {
        document.getElementById("previewStudent").textContent = selectedText("studentSelect", "Not selected");
        document.getElementById("previewCounselor").textContent = selectedText("counselorSelect", "Not selected");
        document.getElementById("previewType").textContent = selectedText("sessionType", "Not selected");
        document.getElementById("previewDuration").textContent = selectedText("duration", "Not selected");

        var dateValue = document.getElementById("sessionDate").value;
        document.getElementById("previewDate").textContent = dateValue
            ? new Date(dateValue + "T00:00:00").toLocaleDateString()
            : "Not selected";

        var selectedSlot = document.querySelector("#timeSlots .time-slot.selected");
        document.getElementById("previewTime").textContent = selectedSlot
            ? selectedSlot.textContent.trim()
            : "Not selected";

        var selectedModeOption = document.querySelector(".mode-option.selected");
        document.getElementById("previewMode").textContent = selectedModeOption
            ? selectedModeOption.querySelector(".mode-title").textContent
            : "Not selected";
    }

    timeSlots.forEach(function (slot) {
        slot.addEventListener("click", function () {
            timeSlots.forEach(function (item) { item.classList.remove("selected"); });
            slot.classList.add("selected");
            selectedTime.value = slot.getAttribute("data-time") || "";
            updatePreview();
        });
    });

    modes.forEach(function (option) {
        option.addEventListener("click", function () {
            modes.forEach(function (item) { item.classList.remove("selected"); });
            option.classList.add("selected");
            selectedMode.value = option.getAttribute("data-mode") || "";

            onlineFields.style.display = selectedMode.value === "online" ? "" : "none";
            officeFields.style.display = selectedMode.value === "offline" ? "" : "none";
            updatePreview();
        });
    });

    ["studentSelect", "counselorSelect", "sessionType", "duration"].forEach(function (id) {
        document.getElementById(id).addEventListener("change", updatePreview);
    });
    document.getElementById("sessionDate").addEventListener("change", updatePreview);

    updatePreview();
})();
            </script>
</asp:Content>
