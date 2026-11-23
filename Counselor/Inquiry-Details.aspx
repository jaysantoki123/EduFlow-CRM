<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Inquiry-Details.aspx.cs" Inherits="EduFlow.Counselor.Inquiry_Details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Inquiry Details - EduFlow
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .details-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            color: white;
        }

        .details-header-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: var(--spacing-lg);
        }

        .inquiry-id-badge {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            padding: 8px 16px;
            border-radius: var(--radius-full);
            font-size: 14px;
            font-weight: 600;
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
        }

            .header-btn:hover {
                background: rgba(255, 255, 255, 0.3);
            }

        .student-profile {
            display: flex;
            align-items: center;
            gap: var(--spacing-lg);
        }

        .student-avatar-large {
            width: 80px;
            height: 80px;
            border-radius: var(--radius-full);
            background: rgba(255, 255, 255, 0.2);
            border: 3px solid rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 700;
        }

        .student-info-header {
            flex: 1;
        }

        .student-name-large {
            font-size: 32px;
            font-weight: 700;
            margin: 0 0 8px 0;
        }

        .student-meta {
            display: flex;
            gap: var(--spacing-lg);
            flex-wrap: wrap;
        }

        .meta-item-header {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
        }

            .meta-item-header i {
                opacity: 0.8;
            }

        .status-badge-large {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border-radius: var(--radius-full);
            font-size: 14px;
            font-weight: 600;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
        }

        .info-section {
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
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.1) 0%, rgba(0, 81, 213, 0.1) 100%);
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
            color: var(--on-surface);
        }

        .section-title-text p {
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

        .quick-actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: var(--spacing-md);
        }

        .quick-action-card {
            background: var(--surface-container-low);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-lg);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

            .quick-action-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
                border-color: var(--primary);
            }

        .quick-action-icon {
            width: 56px;
            height: 56px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto var(--spacing-md);
            color: white;
            font-size: 24px;
        }

        .quick-action-card.success .quick-action-icon {
            background: linear-gradient(135deg, var(--success) 0%, #16a34a 100%);
        }

        .quick-action-card.warning .quick-action-icon {
            background: linear-gradient(135deg, var(--warning) 0%, #d97706 100%);
        }

        .quick-action-card.danger .quick-action-icon {
            background: linear-gradient(135deg, var(--danger) 0%, #dc2626 100%);
        }

        .quick-action-card.whatsapp .quick-action-icon {
            background: linear-gradient(135deg, #25D366 0%, #128C7E 100%);
        }

        .quick-action-card.purple .quick-action-icon {
            background: linear-gradient(135deg, #8b5cf6 0%, #6d28d9 100%);
        }

        .quick-action-card.info .quick-action-icon {
            background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
        }

        .quick-action-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        /* Vertical Activity Timeline Styles */
        .v-timeline {
            position: relative;
            padding: 4px 0;
        }

        .v-timeline-item {
            display: flex;
            gap: 14px;
            align-items: flex-start;
            background: var(--surface-container-low);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: 12px 14px;
            transition: all 0.2s ease;
        }

            .v-timeline-item:hover {
                box-shadow: var(--shadow-sm);
                border-color: var(--primary);
            }

        .v-timeline-badge {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 15px;
            flex-shrink: 0;
        }

        .v-timeline-content {
            flex: 1;
        }

        .v-timeline-arrow {
            text-align: center;
            color: var(--primary);
            font-size: 13px;
            margin: 4px 0;
            opacity: 0.75;
        }

        .note-card {
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-md);
            border-left: 3px solid var(--primary);
        }

        .note-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 6px;
        }

        .note-author {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            font-size: 13px;
        }

        .timeline-user-avatar {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: var(--primary);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
        }

        .note-time {
            font-size: 11px;
            color: var(--on-surface-variant);
        }

        .note-content {
            font-size: 13px;
            margin: 0;
        }

        .add-note-form {
            display: flex;
            gap: 8px;
            margin-top: 12px;
        }

        .add-note-input {
            flex: 1;
            padding: 8px 12px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            font-size: 13px;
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
                    <input type="text" placeholder="Search inquiry details...">
                </div>

            </div>
        </header>

        <form id="form1" runat="server">
        <div class="content-area">
            <!-- Back Button -->
            <div class="mb-3">
                <a href="<%= ResolveUrl("~/Counselor/Assign-inquiries.aspx") %>" class="btn btn-secondary btn-sm">
                    <i class="fas fa-arrow-left me-1"></i>Back to Assigned Inquiries
                </a>
            </div>

            <!-- Details Header Banner -->
            <div class="details-header">
                <div class="details-header-top">
                    <div class="inquiry-id-badge">
                        <i class="fas fa-hashtag"></i><asp:Literal ID="litInquiryNo" runat="server" Text="INQ-000" />
                    </div>
                    <div class="header-actions">
                    </div>
                </div>

                <div class="student-profile">
                    <div class="student-avatar-large"><asp:Literal ID="litAvatar" runat="server" Text="ST" /></div>
                    <div class="student-info-header">
                        <h1 class="student-name-large"><asp:Literal ID="litFullName" runat="server" Text="Student Name" /></h1>
                        <div class="student-meta">
                            <div class="meta-item-header">
                                <i class="fas fa-envelope"></i>
                                <span><asp:Literal ID="litEmail" runat="server" /></span>
                            </div>
                            <div class="meta-item-header">
                                <i class="fas fa-phone"></i>
                                <span><asp:Literal ID="litPhone" runat="server" /></span>
                            </div>
                            <div class="meta-item-header">
                                <i class="fas fa-calendar"></i>
                                <span>Created: <asp:Literal ID="litCreatedDate" runat="server" /></span>
                            </div>
                        </div>
                    </div>
                    <div>
                        <span class="status-badge-large">
                            <i class="fas fa-circle text-success"></i>
                            <asp:Literal ID="litStatusBadge" runat="server" Text="New" />
                        </span>
                    </div>
                </div>
            </div>

            <!-- Quick Actions Card -->
            <div class="info-section">
                <div class="section-header">
                    <div class="section-title-icon">
                        <div class="section-icon-circle">
                            <i class="fas fa-bolt"></i>
                        </div>
                        <div class="section-title-text">
                            <h3>Quick Actions</h3>
                            <p>Take immediate interactive actions on this inquiry</p>
                        </div>
                    </div>
                </div>

                <div class="quick-actions-grid">
                    <a class="quick-action-card warning" href='<%= ResolveUrl("~/Counselor/Counseling.aspx?inquiry_id=" + CurrentInquiryId) %>'>
                        <div class="quick-action-icon">
                            <i class="fas fa-user-tie"></i>
                        </div>
                        <span class="quick-action-title">Counseling Session</span>
                    </a>

                    <a class="quick-action-card primary" href='<%= ResolveUrl("~/Counselor/Followups.aspx?inquiry_id=" + CurrentInquiryId) %>'>
                        <div class="quick-action-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <p class="quick-action-title">Schedule Follow-up</p>
                    </a>

                    <asp:HyperLink ID="lnkConvertOrViewApp" runat="server" CssClass="quick-action-card success">
                        <div class="quick-action-icon">
                            <i class="fas fa-file-signature"></i>
                        </div>
                        <p class="quick-action-title"><asp:Literal ID="litConvertActionText" runat="server" Text="Convert to Application" /></p>
                    </asp:HyperLink>
                </div>
            </div>

            <!-- Detail Grid Sections -->
            <div class="row g-3">
                <div class="col-lg-8">
                    <!-- Personal Information -->
                    <div class="info-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle">
                                    <i class="fas fa-user"></i>
                                </div>
                                <div class="section-title-text">
                                    <h3>Personal Information</h3>
                                    <p>Student's personal details</p>
                                </div>
                            </div>
                        </div>

                        <div class="info-grid">
                            <div class="info-item">
                                <span class="info-label">Full Name</span>
                                <span class="info-value"><asp:Literal ID="litInfoFullName" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Date of Birth</span>
                                <span class="info-value"><asp:Literal ID="litDob" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Gender</span>
                                <span class="info-value"><asp:Literal ID="litGender" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">City</span>
                                <span class="info-value"><asp:Literal ID="litCity" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Email Address</span>
                                <span class="info-value highlighted"><asp:Literal ID="litInfoEmail" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Phone Number</span>
                                <span class="info-value highlighted"><asp:Literal ID="litInfoPhone" runat="server" /></span>
                            </div>
                            <div class="info-item" style="grid-column: 1 / -1;">
                                <span class="info-label">Address</span>
                                <span class="info-value"><asp:Literal ID="litAddress" runat="server" /></span>
                            </div>
                        </div>
                    </div>

                    <!-- Academic Details -->
                    <div class="info-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle">
                                    <i class="fas fa-graduation-cap"></i>
                                </div>
                                <div class="section-title-text">
                                    <h3>Academic &amp; Inquiry Details</h3>
                                    <p>Educational background and course interest</p>
                                </div>
                            </div>
                        </div>

                        <div class="info-grid">
                            <div class="info-item">
                                <span class="info-label">Highest Qualification</span>
                                <span class="info-value"><asp:Literal ID="litQualification" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Last Institution</span>
                                <span class="info-value"><asp:Literal ID="litInstitution" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Course Interested</span>
                                <span class="info-value highlighted"><asp:Literal ID="litCourseName" runat="server" /></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Inquiry Source</span>
                                <span class="info-value"><asp:Literal ID="litSource" runat="server" /></span>
                            </div>
                        </div>
                    </div>

                    <!-- Update Status & Notes -->
                    <div class="info-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle">
                                    <i class="fas fa-edit"></i>
                                </div>
                                <div class="section-title-text">
                                    <h3>Update Inquiry Progress</h3>
                                    <p>Update status, priority, and counseling notes</p>
                                </div>
                            </div>
                        </div>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="info-label">Status</label>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select mt-1">
                                    <asp:ListItem Value="New">New</asp:ListItem>
                                    <asp:ListItem Value="Contacted">Contacted</asp:ListItem>
                                    <asp:ListItem Value="Qualified">Qualified</asp:ListItem>
                                    <asp:ListItem Value="Converted">Converted</asp:ListItem>
                                    <asp:ListItem Value="Lost">Lost</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="info-label">Priority</label>
                                <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-select mt-1">
                                    <asp:ListItem Value="High">High</asp:ListItem>
                                    <asp:ListItem Value="Medium">Medium</asp:ListItem>
                                    <asp:ListItem Value="Low">Low</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-12">
                                <label class="info-label">Counselor Notes</label>
                                <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control mt-1" placeholder="Enter discussion summary or notes..." />
                            </div>
                            <div class="col-12">
                                <asp:Button ID="btnUpdateInquiry" runat="server" CssClass="btn btn-primary" Text="Save Inquiry Progress" OnClick="btnUpdateInquiry_Click" />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Right Column -->
                <div class="col-lg-4">
                    <!-- Assigned Counselor -->
                    <div class="info-section">
                        <div class="section-header">
                            <div class="section-title-icon">
                                <div class="section-icon-circle">
                                    <i class="fas fa-user-tie"></i>
                                </div>
                                <div class="section-title-text">
                                    <h3>Assigned Counselor</h3>
                                    <p>Primary contact officer</p>
                                </div>
                            </div>
                        </div>

                        <div class="info-item mb-3">
                            <span class="info-label">Counselor</span>
                            <div class="d-flex align-items-center gap-2 mt-2">
                                <div class="timeline-user-avatar" style="width: 36px; height: 36px; font-size: 14px;"><asp:Literal ID="litCounselorAvatar" runat="server" Text="C" /></div>
                                <div>
                                    <p style="margin: 0; font-weight: 600; font-size: 14px;"><asp:Literal ID="litCounselorName" runat="server" /></p>
                                    <p style="margin: 0; font-size: 12px; color: var(--on-surface-variant);">Admission Counselor</p>
                                </div>
                            </div>
                        </div>

                        <div class="info-item mb-3">
                            <span class="info-label">Contact</span>
                            <div class="mt-2" style="display: flex; flex-direction: column; gap: 8px;">
                                <div style="display: flex; align-items: center; gap: 8px; font-size: 13px;">
                                    <i class="fas fa-envelope" style="color: var(--primary);"></i>
                                    <span><asp:Literal ID="litCounselorEmail" runat="server" /></span>
                                </div>
                                <div style="display: flex; align-items: center; gap: 8px; font-size: 13px;">
                                    <i class="fas fa-phone" style="color: var(--primary);"></i>
                                    <span><asp:Literal ID="litCounselorPhone" runat="server" /></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        </form>
    </main>
</asp:Content>
