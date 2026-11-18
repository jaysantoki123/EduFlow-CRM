<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add_Course.aspx.cs" Inherits="EduFlow.Admission_Manager.Add_Course" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Add Course | EduFlow CRM
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-layout {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: var(--spacing-lg)
        }

        .form-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg)
        }

        .form-section {
            margin-bottom: var(--spacing-xl);
            padding-bottom: var(--spacing-xl);
            border-bottom: 1px solid var(--border-subtle)
        }

            .form-section:last-child {
                border-bottom: none;
                margin-bottom: 0;
                padding-bottom: 0
            }

        .section-title {
            font-size: 18px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 12px
        }

        .section-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg,rgba(79,70,229,.1),rgba(0,81,213,.1));
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary)
        }

        .form-group {
            margin-bottom: var(--spacing-lg)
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

        .form-control, .form-select {
            height: 48px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 12px 16px;
            font-size: 14px;
            background: white;
            width: 100%;
            transition: all .2s
        }

            .form-control:focus, .form-select:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79,70,229,.1)
            }

            .form-control.is-invalid {
                border-color: var(--error)
            }

        textarea.form-control {
            height: 120px;
            resize: vertical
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

        .semester-builder {
            display: flex;
            flex-direction: column;
            gap: var(--spacing-md)
        }

        .semester-item {
            background: var(--surface-container-low);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            display: flex;
            align-items: center;
            gap: var(--spacing-md)
        }

        .semester-number {
            width: 40px;
            height: 40px;
            background: var(--primary);
            color: white;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 14px;
            flex-shrink: 0
        }

        .semester-input {
            flex: 1
        }

        .semester-remove {
            width: 32px;
            height: 32px;
            border: none;
            background: transparent;
            color: var(--on-surface-variant);
            cursor: pointer;
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all .2s
        }

            .semester-remove:hover {
                background: rgba(239,68,68,.1);
                color: var(--danger)
            }

        .eligibility-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            padding: 10px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            background: white;
            min-height: 48px;
            cursor: text
        }

            .eligibility-tags:focus-within {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79,70,229,.1)
            }

        .elig-tag {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            background: var(--primary);
            color: white;
            border-radius: var(--radius-full);
            font-size: 13px
        }

            .elig-tag button {
                background: none;
                border: none;
                color: white;
                cursor: pointer;
                padding: 0;
                font-size: 14px
            }

        .elig-input {
            border: none;
            outline: none;
            flex: 1;
            min-width: 120px;
            font-size: 14px;
            padding: 4px
        }

        .form-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
            padding-top: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
            margin-top: var(--spacing-xl)
        }

        /* Preview */
        .preview-card {
            background: rgba(255,255,255,.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            position: sticky;
            top: 96px
        }

        .preview-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 8px
        }

        .preview-banner {
            height: 100px;
            border-radius: var(--radius-lg);
            margin-bottom: var(--spacing-md);
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg,var(--primary),var(--secondary))
        }

            .preview-banner i {
                font-size: 36px;
                color: rgba(255,255,255,.2)
            }

        .preview-item {
            display: flex;
            align-items: flex-start;
            gap: var(--spacing-sm);
            padding: var(--spacing-sm) 0;
            border-bottom: 1px solid var(--border-subtle)
        }

            .preview-item:last-child {
                border-bottom: none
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
            margin-top: 2px
        }

        .preview-label {
            font-size: 11px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em
        }

        .preview-value {
            font-size: 14px;
            font-weight: 500;
            color: var(--on-surface)
        }

        @media(max-width:1024px) {
            .form-layout {
                grid-template-columns: 1fr
            }

            .preview-card {
                position: static
            }
        }

        @media(max-width:768px) {
            .form-card {
                padding: var(--spacing-lg)
            }

            .form-actions {
                flex-direction: column
            }

                .form-actions button, .form-actions a {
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
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="headline-lg mb-1" id="pageTitle">Add New Course</h1>
                    <p class="text-muted">Create a new academic program</p>
                </div>
                <a href="<%= ResolveUrl("~/Admission-Manager/Course_List.aspx") %>" class="btn btn-secondary"><i class="fas fa-arrow-left"></i>Back to Courses</a>
            </div>

            <form id="courseForm" runat="server">
                <div class="form-layout">
                    <div>
                        <div class="form-card">
                            <!-- Basic Info -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-book"></i></div>
                                    <span>Basic Information</span>
                                </div>
                                <div class="row">
                                    <div class="col-md-8">
                                        <div class="form-group">
                                            <label class="form-label required">Course Name</label>
                                            <asp:TextBox ID="courseName" runat="server" ClientIDMode="Static" CssClass="form-control" Text="" placeholder="e.g., B.Tech Computer Science" />
                                            <asp:RequiredFieldValidator ID="rfvcourseName" runat="server" ControlToValidate="courseName" ErrorMessage="Course name is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revcourseName" runat="server" ControlToValidate="courseName" ValidationExpression="^[A-Za-z0-9][A-Za-z0-9 .&amp;()/-]{1,99}$" ErrorMessage="Course name must be 2-100 characters and contain valid characters." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Course Code</label>
                                            <asp:TextBox ID="courseCode" runat="server" ClientIDMode="Static" CssClass="form-control" Text="" placeholder="e.g., CSE-BTECH-001" />
                                            <asp:RequiredFieldValidator ID="rfvcourseCode" runat="server" ControlToValidate="courseCode" ErrorMessage="Course code is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revcourseCode" runat="server" ControlToValidate="courseCode" ValidationExpression="^[A-Za-z0-9]+(?:[-_][A-Za-z0-9]+)*$" ErrorMessage="Use letters/numbers, with optional hyphens or underscores (e.g. CSE-BTECH-001)." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Department</label>
                                            <asp:DropDownList ID="department" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select...</asp:ListItem>
                                                <asp:ListItem Value="Engineering">Engineering</asp:ListItem>
                                                <asp:ListItem Value="Management">Management</asp:ListItem>
                                                <asp:ListItem Value="Science">Science</asp:ListItem>
                                                <asp:ListItem Value="Computer Applications">Computer Applications</asp:ListItem>
                                                <asp:ListItem Value="Arts &amp; Humanities">Arts & Humanities</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvdepartment" runat="server" ControlToValidate="department" ErrorMessage="Select a department." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Level</label>
                                            <asp:DropDownList ID="level" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select...</asp:ListItem>
                                                <asp:ListItem Value="Undergraduate">Undergraduate</asp:ListItem>
                                                <asp:ListItem Value="Postgraduate">Postgraduate</asp:ListItem>
                                                <asp:ListItem Value="Diploma">Diploma</asp:ListItem>
                                                <asp:ListItem Value="Certificate">Certificate</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvlevel" runat="server" ControlToValidate="level" ErrorMessage="Select a level." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Mode</label>
                                            <asp:DropDownList ID="mode" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select Mode</asp:ListItem>
                                                <asp:ListItem Value="Full-Time">Full-Time</asp:ListItem>
                                                <asp:ListItem Value="Part-Time">Part-Time</asp:ListItem>
                                                <asp:ListItem Value="Online">Online</asp:ListItem>
                                                <asp:ListItem Value="Hybrid">Hybrid</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvmode" runat="server" ControlToValidate="mode" ErrorMessage="Select a study mode." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label required">Description</label>
                                    <asp:TextBox ID="description" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="form-control" placeholder="Detailed course description..."></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvdescription" runat="server" ControlToValidate="description" ErrorMessage="Description is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                    <asp:RegularExpressionValidator ID="revdescription" runat="server" ControlToValidate="description" ValidationExpression="^[\s\S]{10,2000}$" ErrorMessage="Description must be between 10 and 2000 characters." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                </div>
                            </div>

                            <!-- Duration & Structure -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-calendar-alt"></i></div>
                                    <span>Duration & Structure</span>
                                </div>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Duration</label>
                                            <asp:DropDownList ID="duration" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select Duration</asp:ListItem>
                                                <asp:ListItem Value="1 Year">1 Year</asp:ListItem>
                                                <asp:ListItem Value="2 Years">2 Years</asp:ListItem>
                                                <asp:ListItem Value="3 Years">3 Years</asp:ListItem>
                                                <asp:ListItem Value="4 Years">4 Years</asp:ListItem>
                                                <asp:ListItem Value="5 Years">5 Years</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvduration" runat="server" ControlToValidate="duration" ErrorMessage="Select a duration." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Total Semesters</label>
                                            <asp:TextBox ID="semesters" runat="server" ClientIDMode="Static" CssClass="form-control" Text="8" TextMode="Number" />
                                            <asp:RequiredFieldValidator ID="rfvsemesters" runat="server" ControlToValidate="semesters" ErrorMessage="Total semesters is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revsemesters" runat="server" ControlToValidate="semesters" ValidationExpression="^[1-9][0-9]?$" ErrorMessage="Enter a whole number of semesters between 1 and 99." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Total Seats</label>
                                            <asp:TextBox ID="seats" runat="server" ClientIDMode="Static" CssClass="form-control" Text="120" TextMode="Number" />
                                            <asp:RequiredFieldValidator ID="rfvseats" runat="server" ControlToValidate="seats" ErrorMessage="Total seats is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revseats" runat="server" ControlToValidate="seats" ValidationExpression="^[1-9][0-9]{0,5}$" ErrorMessage="Seats must be a whole number between 1 and 999999." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label required">Semester Subjects</label>
                                    <div class="semester-builder" id="semesterBuilder">
                                        <div class="semester-item">
                                            <div class="semester-number">1</div>
                                            <div class="semester-input">
                                                <input type="text" class="form-control" placeholder="e.g., Programming, Data Structures, Math" style="height: 40px" required maxlength="200" pattern=".{2,200}" title="Enter 2 to 200 characters.">
                                            </div>
                                            <button type="button" class="semester-remove" onclick="this.parentElement.remove()"><i class="fas fa-times"></i></button>
                                        </div>
                                        <div class="semester-item">
                                            <div class="semester-number">2</div>
                                            <div class="semester-input">
                                                <input type="text" class="form-control" placeholder="e.g., Algorithms, DBMS, OS" style="height: 40px" required maxlength="200" pattern=".{2,200}" title="Enter 2 to 200 characters.">
                                            </div>
                                            <button type="button" class="semester-remove" onclick="this.parentElement.remove()"><i class="fas fa-times"></i></button>
                                        </div>
                                    </div>
                                    <button type="button" class="btn btn-sm btn-secondary mt-2" id="addSemesterBtn"><i class="fas fa-plus"></i>Add Semester</button>
                                </div>
                            </div>

                            <!-- Fee & Financial -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-rupee-sign"></i></div>
                                    <span>Fee Structure</span>
                                </div>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label required">Tuition Fee (per year)</label>
                                            <asp:TextBox ID="tuitionFee" runat="server" ClientIDMode="Static" CssClass="form-control" Text="380000" placeholder="₹" TextMode="Number" />
                                            <asp:RequiredFieldValidator ID="rfvtuitionFee" runat="server" ControlToValidate="tuitionFee" ErrorMessage="Tuition fee is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revtuitionFee" runat="server" ControlToValidate="tuitionFee" ValidationExpression="^[0-9]{1,9}(\.[0-9]{1,2})?$" ErrorMessage="Enter a valid non-negative tuition fee." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label">Registration Fee</label>
                                            <asp:TextBox ID="registrationFee" runat="server" ClientIDMode="Static" CssClass="form-control" Text="10000" placeholder="₹" TextMode="Number" />
                                            <asp:RequiredFieldValidator ID="rfvregistrationFee" runat="server" ControlToValidate="registrationFee" ErrorMessage="Registration fee is required (enter 0 if none)." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revregistrationFee" runat="server" ControlToValidate="registrationFee" ValidationExpression="^[0-9]{1,9}(\.[0-9]{1,2})?$" ErrorMessage="Enter a valid non-negative registration fee." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="form-label">Other Charges</label>
                                            <asp:TextBox ID="otherCharges" runat="server" ClientIDMode="Static" CssClass="form-control" Text="25000" placeholder="₹" TextMode="Number" />
                                            <asp:RequiredFieldValidator ID="rfvotherCharges" runat="server" ControlToValidate="otherCharges" ErrorMessage="Other charges are required (enter 0 if none)." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revotherCharges" runat="server" ControlToValidate="otherCharges" ValidationExpression="^[0-9]{1,9}(\.[0-9]{1,2})?$" ErrorMessage="Enter valid non-negative other charges." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label required">Scholarship Available (select at least one)</label>
                                    <div class="d-flex gap-4 flex-wrap">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="meritScholarship" runat="server" ClientIDMode="Static" /><label for="meritScholarship" style="font-size: 14px; cursor: pointer">Merit-Based</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="needScholarship" runat="server" ClientIDMode="Static" /><label for="needScholarship" style="font-size: 14px; cursor: pointer">Need-Based</label>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:CheckBox ID="sportsScholarship" runat="server" ClientIDMode="Static" /><label for="sportsScholarship" style="font-size: 14px; cursor: pointer">Sports</label>
                                        </div>
                                    </div>
                                </div>

                                <asp:CustomValidator
                                    ID="cvScholarship"
                                    runat="server"
                                    OnServerValidate="cvScholarship_ServerValidate"
                                    ErrorMessage="Select at least one scholarship type."
                                    CssClass="validation-error"
                                    ValidationGroup="AddCourse"
                                    Display="Dynamic"
                                    ForeColor="Red" />

                            </div>

                            <!-- Eligibility -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-list-check"></i></div>
                                    <span>Eligibility & Requirements</span>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Minimum Qualification</label>
                                            <asp:DropDownList ID="minQualification" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select Minimum Qualification</asp:ListItem>
                                                <asp:ListItem Value="10th Standard">10th Standard</asp:ListItem>
                                                <asp:ListItem Value="12th Standard">12th Standard</asp:ListItem>
                                                <asp:ListItem Value="Diploma">Diploma</asp:ListItem>
                                                <asp:ListItem Value="Bachelor's Degree">Bachelor's Degree</asp:ListItem>
                                                <asp:ListItem Value="Master's Degree">Master's Degree</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvminQualification" runat="server" ControlToValidate="minQualification" InitialValue="" ErrorMessage="Select the minimum qualification." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Minimum Percentage</label>
                                            <asp:TextBox ID="minPercentage" runat="server" ClientIDMode="Static" CssClass="form-control" Text="60" placeholder="e.g., 60" TextMode="Number" />
                                            <asp:RequiredFieldValidator ID="rfvminPercentage" runat="server" ControlToValidate="minPercentage" ErrorMessage="Minimum percentage is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                            <asp:RegularExpressionValidator ID="revminPercentage" runat="server" ControlToValidate="minPercentage" ValidationExpression="^(100(\.0{1,2})?|[0-9]{1,2}(\.[0-9]{1,2})?)$" ErrorMessage="Enter a percentage from 0 to 100 (up to 2 decimal places)." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label required">Entrance Exam Required</label>
                                    <asp:DropDownList ID="entranceExam" runat="server" ClientIDMode="Static" CssClass="form-select">
                                        <asp:ListItem Value="">Select Entrance Exam Option</asp:ListItem>
                                        <asp:ListItem Value="none">None</asp:ListItem>
                                        <asp:ListItem Value="jee">JEE Main/Advanced</asp:ListItem>
                                        <asp:ListItem Value="cat">CAT</asp:ListItem>
                                        <asp:ListItem Value="gate">GATE</asp:ListItem>
                                        <asp:ListItem Value="cuet">CUET</asp:ListItem>
                                        <asp:ListItem Value="internal">Internal Exam</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfventranceExam" runat="server" ControlToValidate="entranceExam" InitialValue="" ErrorMessage="Select an entrance exam option." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Additional Criteria</label>
                                    <div class="eligibility-tags" id="eligTags">
                                        <div class="elig-tag">
                                            Physics & Math in 12th
                     <button onclick="this.parentElement.remove()">&times;</button>
                                        </div>
                                        <asp:TextBox ID="eligInput" runat="server" ClientIDMode="Static" CssClass="elig-input" Text="" placeholder="Type &amp; press Enter..." />
                                        <asp:RequiredFieldValidator ID="rfveligInput" runat="server" ControlToValidate="eligInput" ErrorMessage="Additional criteria is required." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        <asp:RegularExpressionValidator ID="reveligInput" runat="server" ControlToValidate="eligInput" ValidationExpression="^[A-Za-z0-9][A-Za-z0-9 ,.&amp;()'/-]{1,199}$" ErrorMessage="Enter valid additional criteria (2-200 characters)." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                    </div>
                                </div>
                            </div>

                            <!-- Settings -->
                            <div class="form-section">
                                <div class="section-title">
                                    <div class="section-icon"><i class="fas fa-cog"></i></div>
                                    <span>Settings</span>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Status</label>
                                            <asp:DropDownList ID="status" runat="server" ClientIDMode="Static" CssClass="form-select">
                                                <asp:ListItem Value="">Select Status</asp:ListItem>
                                                <asp:ListItem Value="active">Active</asp:ListItem>
                                                <asp:ListItem Value="inactive">Inactive</asp:ListItem>
                                                <asp:ListItem Value="upcoming">Upcoming</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:RequiredFieldValidator ID="rfvstatus" runat="server" ControlToValidate="status" InitialValue="" ErrorMessage="Select a course status." CssClass="validation-error" ValidationGroup="AddCourse" Display="Dynamic" ForeColor="Red" />
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label required">Accreditation</label>
                                            <!-- Added 'required' class to label since it's now required -->
                                            <asp:TextBox ID="accreditation" runat="server" ClientIDMode="Static" CssClass="form-control" Text="" placeholder="e.g., AICTE, UGC, NAAC" />

                                            <%-- Required Field Validator --%>
                                            <asp:RequiredFieldValidator ID="rfvAccreditation" runat="server"
                                                ControlToValidate="accreditation"
                                                ErrorMessage="Accreditation is required."
                                                CssClass="validation-error"
                                                ValidationGroup="AddCourse"
                                                Display="Dynamic"
                                                ForeColor="Red" />

                                            <%-- Regular Expression Validator (format check: letters, numbers, spaces, commas, periods, hyphens, max 150 chars) --%>
                                            <asp:RegularExpressionValidator ID="revAccreditation" runat="server"
                                                ControlToValidate="accreditation"
                                                ValidationExpression="^[A-Za-z0-9\s,.\-]{1,150}$"
                                                ErrorMessage="Enter a valid accreditation (max 150 characters)."
                                                CssClass="validation-error"
                                                ValidationGroup="AddCourse"
                                                Display="Dynamic"
                                                ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label required">Course Highlights</label>
                                    <asp:TextBox ID="highlights" runat="server" ClientIDMode="Static" TextMode="MultiLine" CssClass="form-control" placeholder="Key features, placements, industry partnerships..."></asp:TextBox>

                                    <%-- 1. This makes the field strictly required --%>
                                    <asp:RequiredFieldValidator ID="rfvHighlights" runat="server"
                                        ControlToValidate="highlights"
                                        ErrorMessage="Course highlights are required."
                                        CssClass="validation-error"
                                        ValidationGroup="AddCourse"
                                        Display="Dynamic"
                                        ForeColor="Red" />

                                    <%-- 2. This limits the maximum length to 1000 characters (including line breaks) --%>
                                    <asp:RegularExpressionValidator ID="revHighlightsLength" runat="server"
                                        ControlToValidate="highlights"
                                        ValidationExpression="^[\s\S]{1,1000}$"
                                        ErrorMessage="Course highlights cannot exceed 1000 characters."
                                        CssClass="validation-error"
                                        ValidationGroup="AddCourse"
                                        Display="Dynamic"
                                        ForeColor="Red" />
                                </div>
                            </div>

                            <div class="form-actions">
                                <a href="<%= ResolveUrl("~/Admission-Manager/Course_List.aspx") %>" class="btn btn-secondary"><i class="fas fa-times"></i>Cancel</a>
                                <asp:Button ID="btnSaveCourse" runat="server" CssClass="btn btn-primary" Text="Save Course" ValidationGroup="AddCourse" CausesValidation="true" OnClick="btnSaveCourse_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Preview -->
                    <div>
                        <div class="preview-card">
                            <h3 class="preview-title"><i class="fas fa-eye" style="color: var(--primary)"></i>Course Preview</h3>
                            <div class="preview-banner"><i class="fas fa-book-open"></i></div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-book"></i></div>
                                <div>
                                    <p class="preview-label">Name</p>
                                    <p class="preview-value" id="prevName"></p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-code"></i></div>
                                <div>
                                    <p class="preview-label">Code</p>
                                    <p class="preview-value" id="prevCode"></p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-building"></i></div>
                                <div>
                                    <p class="preview-label">Department</p>
                                    <p class="preview-value" id="prevDept"></p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-layer-group"></i></div>
                                <div>
                                    <p class="preview-label">Level</p>
                                    <p class="preview-value" id="prevLevel"></p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="far fa-clock"></i></div>
                                <div>
                                    <p class="preview-label">Duration</p>
                                    <p class="preview-value" id="prevDuration">4 Years</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-chair"></i></div>
                                <div>
                                    <p class="preview-label">Seats</p>
                                    <p class="preview-value" id="prevSeats">120</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-rupee-sign"></i></div>
                                <div>
                                    <p class="preview-label">Fee / Year</p>
                                    <p class="preview-value" id="prevFee">₹3,80,000</p>
                                </div>
                            </div>
                            <div class="preview-item">
                                <div class="preview-icon"><i class="fas fa-toggle-on"></i></div>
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

    <script>
        // Check edit mode
        if (window.location.search.includes('edit=1')) {
            var pt = document.getElementById('pageTitle'); if (pt) pt.textContent = 'Edit Course';
            var cn = document.getElementById('courseName'); if (cn) cn['value'] = 'B.Tech Computer Science';
            var cc = document.getElementById('courseCode'); if (cc) cc['value'] = 'CSE-BTECH-001';
            var cd = document.getElementById('description'); if (cd) cd['value'] = 'Bachelor of Technology in Computer Science and Engineering.';
        }

        // Live Preview helpers
        function bindInputPreview(inputId, prevId, isCurrency) {
            var input = document.getElementById(inputId);
            var prev = document.getElementById(prevId);
            if (!input || !prev) return;
            input.addEventListener('input', function (e) {
                var el = (e && e.currentTarget) ? e.currentTarget : input;
                var val = el ? String(el['value'] || '') : '';
                if (isCurrency) {
                    prev.textContent = val ? ('₹' + Number(val).toLocaleString('en-IN')) : '—';
                } else {
                    prev.textContent = val || '—';
                }
            });
        }

        function bindSelectPreview(selectId, prevId) {
            var sel = document.getElementById(selectId);
            var prev = document.getElementById(prevId);
            if (!sel || !prev) return;
            sel.addEventListener('change', function (e) {
                var el = (e && e.currentTarget) ? e.currentTarget : sel;
                if (el && el['options'] && el['selectedIndex'] >= 0) {
                    prev.textContent = el['options'][el['selectedIndex']].text || '—';
                }
            });
        }

        bindInputPreview('courseName', 'prevName', false);
        bindInputPreview('courseCode', 'prevCode', false);
        bindSelectPreview('department', 'prevDept');
        bindSelectPreview('level', 'prevLevel');
        bindSelectPreview('duration', 'prevDuration');
        bindInputPreview('seats', 'prevSeats', false);
        bindInputPreview('tuitionFee', 'prevFee', true);
        bindSelectPreview('status', 'prevStatus');

        // Add Semester
        var semCount = 2;
        var addSemBtn = document.getElementById('addSemesterBtn');
        var semBuilder = document.getElementById('semesterBuilder');
        if (addSemBtn && semBuilder) {
            addSemBtn.addEventListener('click', function () {
                semCount++;
                var item = document.createElement('div');
                item.className = 'semester-item';
                item.innerHTML = '<div class="semester-number">' + semCount + '</div><div class="semester-input"><input type="text" class="form-control" placeholder="Subjects for semester ' + semCount + '" style="height:40px"></div><button type="button" class="semester-remove" onclick="this.parentElement.remove()"><i class="fas fa-times"></i></button>';
                semBuilder.appendChild(item);
            });
        }

        // Eligibility Tags
        var eligInput = document.getElementById('eligInput');
        if (eligInput) {
            eligInput.addEventListener('keydown', function (e) {
                var el = (e && e.currentTarget) ? e.currentTarget : eligInput;
                var val = el ? String(el['value'] || '').trim() : '';
                if (e.key === 'Enter' && val) {
                    e.preventDefault();
                    var tag = document.createElement('div');
                    tag.className = 'elig-tag';
                    tag.innerHTML = val + ' <button onclick="this.parentElement.remove()">&times;</button>';
                    if (el.parentElement) {
                        el.parentElement.insertBefore(tag, el);
                    }
                    el['value'] = '';
                }
            });
        }

        document.querySelectorAll('.form-control,.form-select').forEach(function (el) {
            el.addEventListener('input', function (e) {
                var target = (e && e.currentTarget) ? e.currentTarget : el;
                if (target && target.classList) target.classList.remove('is-invalid');
            });
        });
    </script>

</asp:Content>
