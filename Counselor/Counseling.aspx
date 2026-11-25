<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Counseling.aspx.cs" Inherits="EduFlow.Counselor.Counseling" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .counselor-banner {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            color: white;
            margin-bottom: var(--spacing-lg);
            position: relative;
            overflow: hidden;
        }

            .counselor-banner::after {
                content: '\f501';
                font-family: 'Font Awesome 6 Free';
                font-weight: 900;
                position: absolute;
                right: 20px;
                bottom: -20px;
                font-size: 140px;
                opacity: 0.1;
                color: white;
            }

        .session-card-counselor {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-md);
            transition: all 0.3s ease;
        }

            .session-card-counselor:hover {
                transform: translateY(-3px);
                box-shadow: var(--shadow-lg);
            }

        .student-avatar-lg {
            width: 52px;
            height: 52px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 18px;
            flex-shrink: 0;
        }

        .badge-mode {
            padding: 4px 10px;
            border-radius: var(--radius-full);
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
        }

            .badge-mode.online {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
            }

            .badge-mode.offline {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

        .notes-box {
            background: var(--surface-container-low);
            border-radius: var(--radius-md);
            padding: 12px;
            font-size: 13px;
            border-left: 3px solid var(--primary);
            margin-top: 12px;
        }

        .upload-dropzone {
            border: 2px dashed var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: 24px;
            text-align: center;
            background: var(--surface-container-low);
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .upload-dropzone:hover {
                border-color: var(--primary);
                background: rgba(79, 70, 229, 0.04);
            }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="form1" runat="server" enctype="multipart/form-data">
<main class="main-content" id="mainContent">
    <!-- Topbar -->
    <header class="topbar">
        <div class="topbar-left">
            <div class="topbar-search">
                <i class="fas fa-search"></i>
                <input type="text" placeholder="Search sessions, students...">
            </div>
        </div>
    </header>

    <div class="content-area">
        <!-- Page Banner -->
        <div class="counselor-banner">
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1" style="color: white;">My Counseling Workspace</h1>
                    <p class="mb-0" style="opacity: 0.9;">Focus on student interaction, notes, assessment, and session execution.</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="<%: ResolveUrl("~/Counselor/Couseling_History") %>" class="btn btn-outline-light">
                        <i class="fas fa-history me-1"></i>Counseling History
                    </a>
                    <button class="btn btn-secondary" data-bs-toggle="modal" data-bs-target="#newSessionModal">
                        <i class="fas fa-plus me-1"></i>Schedule Session
                    </button>
                </div>
            </div>
        </div>

        <!-- Tabs Filter -->
        <div class="d-flex border-bottom mb-4 bg-white p-2 rounded-3 shadow-sm">
            <button class="btn btn-sm btn-primary me-2"><i class="fas fa-calendar-day me-1"></i>Today's Sessions (5)</button>
            <button class="btn btn-sm btn-outline-secondary me-2"><i class="fas fa-clock me-1"></i>Upcoming (12)</button>
            <button class="btn btn-sm btn-outline-secondary me-2"><i class="fas fa-check-circle me-1"></i>Completed (28)</button>
        </div>

        <!-- Session Cards List -->
        <div class="row g-3">
            <!-- Session Card 1 -->
            <div class="col-12">
                <div class="session-card-counselor">
                    <div class="d-flex justify-content-between align-items-start flex-wrap gap-3 mb-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="student-avatar-lg">NP</div>
                            <div>
                                <h5 class="mb-1">Neha Patel <span class="badge badge-mode online ms-2"><i class="fas fa-video me-1"></i>Online</span></h5>
                                <p class="text-muted small mb-0"><i class="fas fa-book me-1"></i>Applied for B.Tech CSE | Application ID: #APP2024-1245</p>
                            </div>
                        </div>
                        <div class="text-end">
                            <span class="badge bg-warning text-dark px-3 py-2 rounded-pill"><i class="fas fa-clock me-1"></i>10:00 AM - 11:00 AM (Today)</span>
                        </div>
                    </div>

                    <div class="row g-2 text-secondary small mb-3">
                        <div class="col-md-3"><i class="fas fa-envelope text-primary me-1"></i>neha.patel@email.com</div>
                        <div class="col-md-3"><i class="fas fa-phone text-primary me-1"></i>+91 98765 43210</div>
                        <div class="col-md-3"><i class="fas fa-map-marker-alt text-primary me-1"></i>Mumbai, Maharashtra</div>
                        <div class="col-md-3"><i class="fas fa-link text-primary me-1"></i><a href="#" class="text-primary fw-semibold">Join Google Meet</a></div>
                    </div>

                    <div class="notes-box">
                        <strong>Previous Counselor Note:</strong> Student interested in AI specialization. Parent requested scholarship fee structure.
                    </div>

                    <div class="d-flex justify-content-end gap-2 mt-3 flex-wrap">
                        <button type="button" class="btn btn-sm btn-outline-primary" data-bs-toggle="modal" data-bs-target="#notesModal"><i class="fas fa-edit me-1"></i>Add Session Notes</button>
                        <button type="button" class="btn btn-sm btn-outline-info" data-bs-toggle="modal" data-bs-target="#uploadDocModal"><i class="fas fa-upload me-1"></i>Upload Documents</button>
                        <button class="btn btn-sm btn-success"><i class="fas fa-check-double me-1"></i>Mark Completed</button>
                    </div>
                </div>
            </div>

            <!-- Session Card 2 -->
            <div class="col-12">
                <div class="session-card-counselor">
                    <div class="d-flex justify-content-between align-items-start flex-wrap gap-3 mb-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="student-avatar-lg" style="background: linear-gradient(135deg, var(--secondary) 0%, var(--tertiary) 100%);">VS</div>
                            <div>
                                <h5 class="mb-1">Vikram Singh <span class="badge badge-mode offline ms-2"><i class="fas fa-building me-1"></i>In-Person Office</span></h5>
                                <p class="text-muted small mb-0"><i class="fas fa-book me-1"></i>Applied for MBA Finance | Inquiry ID: #INQ2024-8831</p>
                            </div>
                        </div>
                        <div class="text-end">
                            <span class="badge bg-primary px-3 py-2 rounded-pill"><i class="fas fa-clock me-1"></i>02:00 PM - 03:00 PM (Today)</span>
                        </div>
                    </div>

                    <div class="row g-2 text-secondary small mb-3">
                        <div class="col-md-3"><i class="fas fa-envelope text-primary me-1"></i>vikram.singh@email.com</div>
                        <div class="col-md-3"><i class="fas fa-phone text-primary me-1"></i>+91 98765 43211</div>
                        <div class="col-md-3"><i class="fas fa-building text-primary me-1"></i>Counseling Desk 4</div>
                        <div class="col-md-3"><i class="fas fa-user-check text-primary me-1"></i>Checked-in at Reception</div>
                    </div>

                    <div class="notes-box">
                        <strong>Assessment Summary:</strong> Strong academic background in B.Com. Interested in Dual Specialization (Finance + Analytics).
                    </div>

                    <div class="d-flex justify-content-end gap-2 mt-3 flex-wrap">
                        <button type="button" class="btn btn-sm btn-outline-primary" data-bs-toggle="modal" data-bs-target="#notesModal"><i class="fas fa-edit me-1"></i>Add Session Notes</button>
                        <button type="button" class="btn btn-sm btn-outline-info" data-bs-toggle="modal" data-bs-target="#uploadDocModal"><i class="fas fa-upload me-1"></i>Upload Documents</button>
                        <button class="btn btn-sm btn-success"><i class="fas fa-check-double me-1"></i>Mark Completed</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>


<!-- Notes Modal -->
<div class="modal fade" id="notesModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-clipboard-list text-primary me-2"></i>Record Counseling Notes & Recommendations</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
               
                <div class="mb-3">
                    <label class="form-label fw-semibold" for="txtCounselingNotes">Counseling Discussion Notes</label>
                    <asp:TextBox ID="txtCounselingNotes" runat="server" ClientIDMode="Static"
        CssClass="form-area form-control" TextMode="MultiLine" Rows="4" MaxLength="2000"
        placeholder="Detail student career goals, course interest, parent concerns, and fee expectations..." />
    <asp:RequiredFieldValidator ID="rfvCounselingNotes" runat="server"
        ControlToValidate="txtCounselingNotes" ValidationGroup="SaveNotes"
        ErrorMessage="Counseling discussion notes are required."
        CssClass="text-danger small" Display="Dynamic" />
    <asp:RegularExpressionValidator ID="revCounselingNotes" runat="server"
        ControlToValidate="txtCounselingNotes" ValidationGroup="SaveNotes"
        ValidationExpression="^[\s\S]{10,2000}$"
        ErrorMessage="Notes must contain between 10 and 2000 characters."
        CssClass="text-danger small" Display="Dynamic" />
    <asp:CustomValidator ID="cvCounselingNotes" runat="server"
        ControlToValidate="txtCounselingNotes" ValidationGroup="SaveNotes"
        OnServerValidate="cvCounselingNotes_ServerValidate" ValidateEmptyText="true"
        ErrorMessage="Notes cannot contain only whitespace."
        CssClass="text-danger small" Display="Dynamic" />
                </div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Student Readiness Rating</label>
                        <asp:DropDownList ID="ddlReadinessRating" runat="server" ClientIDMode="Static" CssClass="form-select">
                            <asp:ListItem Value="">-- Select readiness rating --</asp:ListItem>
                            <asp:ListItem Value="5">5 - Highly Interested &amp; Ready to Enroll</asp:ListItem>
                            <asp:ListItem Value="4">4 - Interested (Awaiting Parent Approval)</asp:ListItem>
                            <asp:ListItem Value="3">3 - Neutral (Exploring Options)</asp:ListItem>
                            <asp:ListItem Value="2">2 - Low Interest</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvReadinessRating" runat="server"
                            ControlToValidate="ddlReadinessRating" InitialValue="" ValidationGroup="SaveNotes"
                            ErrorMessage="Please select a student readiness rating."
                            CssClass="text-danger small" Display="Dynamic" />
                        <asp:CustomValidator ID="cvReadinessRating" runat="server"
                            ControlToValidate="ddlReadinessRating" ValidationGroup="SaveNotes"
                            OnServerValidate="cvReadinessRating_ServerValidate" ValidateEmptyText="true"
                            ErrorMessage="Select a valid readiness rating."
                            CssClass="text-danger small" Display="Dynamic" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Recommended Course</label>
                        <asp:DropDownList ID="ddlRecommendedCourse" runat="server" ClientIDMode="Static" CssClass="form-select">
                            <asp:ListItem Value="">-- Select recommended course --</asp:ListItem>
                            <asp:ListItem Value="BTechComputerScience">B.Tech Computer Science</asp:ListItem>
                            <asp:ListItem Value="MBAFinance">MBA Finance</asp:ListItem>
                            <asp:ListItem Value="BCACLoudComputing">BCA Cloud Computing</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvRecommendedCourse" runat="server"
                            ControlToValidate="ddlRecommendedCourse" InitialValue="" ValidationGroup="SaveNotes"
                            ErrorMessage="Please select a recommended course."
                            CssClass="text-danger small" Display="Dynamic" />
                        <asp:CustomValidator ID="cvRecommendedCourse" runat="server"
                            ControlToValidate="ddlRecommendedCourse" ValidationGroup="SaveNotes"
                            OnServerValidate="cvRecommendedCourse_ServerValidate" ValidateEmptyText="true"
                            ErrorMessage="Select a valid recommended course."
                            CssClass="text-danger small" Display="Dynamic" />
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <asp:Button ID="btnSaveNotes" runat="server" Text="Save Notes"
                    CssClass="btn btn-primary" ValidationGroup="SaveNotes"
                    CausesValidation="true" OnClick="btnSaveNotes_Click" />
            </div>
        </div>
    </div>
</div>

<!-- Upload Document Modal -->
<div class="modal fade" id="uploadDocModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-upload text-info me-2"></i>Upload Student Documents</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <
                <div class="upload-dropzone mb-3">
                    <i class="fas fa-cloud-upload-alt fs-1 text-primary mb-2"></i>
                    <p class="mb-1 fw-semibold">Click or Drag & Drop Documents Here</p>
                    <span class="text-muted small">Supports PDF, PNG, JPG (maximum 10 MB)</span>
                    <asp:FileUpload ID="fuStudentDocument" runat="server" CssClass="form-control mt-2" />
                    <asp:CustomValidator ID="cvStudentDocument" runat="server"
                        ValidationGroup="UploadDocument" OnServerValidate="cvStudentDocument_ServerValidate"
                        ValidateEmptyText="true"
                        ErrorMessage="Choose a PDF, PNG, or JPG file no larger than 10 MB."
                        CssClass="text-danger small" Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Document Category</label>
                    <asp:DropDownList ID="ddlDocumentCategory" runat="server" ClientIDMode="Static" CssClass="form-select">
                        <asp:ListItem Value="">-- Select document category --</asp:ListItem>
                        <asp:ListItem Value="AcademicTranscript">Academic Transcript / Marksheet</asp:ListItem>
                        <asp:ListItem Value="IdentityProof">Identity Proof (Aadhaar / Passport)</asp:ListItem>
                        <asp:ListItem Value="EntranceExamScorecard">Entrance Exam Scorecard</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvDocumentCategory" runat="server"
                        ControlToValidate="ddlDocumentCategory" InitialValue="" ValidationGroup="UploadDocument"
                        ErrorMessage="Please select a document category."
                        CssClass="text-danger small" Display="Dynamic" />
                    <asp:CustomValidator ID="cvDocumentCategory" runat="server"
                        ControlToValidate="ddlDocumentCategory" ValidationGroup="UploadDocument"
                        OnServerValidate="cvDocumentCategory_ServerValidate" ValidateEmptyText="true"
                        ErrorMessage="Select a valid document category."
                        CssClass="text-danger small" Display="Dynamic" />
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <asp:Button ID="btnUploadDocument" runat="server" Text="Upload Files"
                    CssClass="btn btn-primary" ValidationGroup="UploadDocument"
                    CausesValidation="true" OnClick="btnUploadDocument_Click" />
            </div>
        </div>
    </div>
</div>
</form>
</asp:Content>
