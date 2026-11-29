<%@ Page Title="Convert Inquiry to Application - EduFlow" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Convert_Application.aspx.cs" Inherits="EduFlow.Counselor.Convert_Application" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Convert to Application - EduFlow
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .convert-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            box-shadow: var(--shadow-sm);
        }

        .section-heading {
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
        }

        .section-badge-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(79, 70, 229, 0.1);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .summary-box {
            background: var(--surface-container-low);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
        }

        .doc-upload-row {
            background: var(--surface-container-low);
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: 14px 16px;
            margin-bottom: 12px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search inquiries or applications..." />
                </div>
            </div>
        </header>

        <form id="form1" runat="server" enctype="multipart/form-data">
            <div class="content-area">
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <h1 class="headline-lg mb-1">Convert Inquiry to Application</h1>
                        <p class="text-muted mb-0">Submit official admission application and attach student verification documents.</p>
                    </div>
                    <a href="<%= ResolveUrl("~/Counselor/Assign-inquiries.aspx") %>" class="btn btn-secondary btn-sm">
                        <i class="fas fa-arrow-left me-1"></i>Back to Assigned Inquiries
                    </a>
                </div>

                <asp:Panel ID="pnlAlreadyConverted" runat="server" Visible="false" CssClass="alert alert-info d-flex justify-content-between align-items-center flex-wrap gap-2">
                    <div>
                        <i class="fas fa-info-circle me-2"></i>
                        <strong>Application Already Exists:</strong> Inquiry converted to
                        <asp:Literal ID="litExistingAppNo" runat="server" /> (<asp:Literal ID="litExistingAppStatus" runat="server" />).
                    </div>
                    <asp:HyperLink ID="lnkViewExistingApp" runat="server" CssClass="btn btn-sm btn-primary">
                        <i class="fas fa-eye me-1"></i>View Application Details
                    </asp:HyperLink>
                </asp:Panel>

                <div class="row g-4">
                    <div class="col-lg-8">
                        <div class="convert-card">
                            <div class="section-heading">
                                <div class="section-badge-icon"><i class="fas fa-user-graduate"></i></div>
                                <div>
                                    <h4 class="mb-0">1. Student &amp; Program Selection</h4>
                                    <small class="text-muted">Confirm the convinced lead and chosen academic program</small>
                                </div>
                            </div>

                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold" for="ddlInquiry">Assigned Inquiry <span class="text-danger">*</span></label>
                                    <asp:DropDownList ID="ddlInquiry" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlInquiry_SelectedIndexChanged" />
                                    <asp:RequiredFieldValidator ID="rfvInquiry" runat="server" ControlToValidate="ddlInquiry" InitialValue=""
                                        ValidationGroup="ConvertGroup" ErrorMessage="Please select an inquiry." CssClass="text-danger small d-block mt-1" Display="Dynamic" />
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-semibold" for="ddlCourse">Program / Course <span class="text-danger">*</span></label>
                                    <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-select" />
                                    <asp:RequiredFieldValidator ID="rfvCourse" runat="server" ControlToValidate="ddlCourse" InitialValue=""
                                        ValidationGroup="ConvertGroup" ErrorMessage="Please select a course." CssClass="text-danger small d-block mt-1" Display="Dynamic" />
                                </div>

                                <div class="col-12">
                                    <label class="form-label fw-semibold" for="txtRemarks">Counselor Recommendation &amp; Application Notes</label>
                                    <asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"
                                        placeholder="Summarize counseling outcome, student readiness, scholarship notes, or special requests..." />
                                </div>
                            </div>
                        </div>

                        <div class="convert-card">
                            <div class="section-heading">
                                <div class="section-badge-icon"><i class="fas fa-folder-open"></i></div>
                                <div>
                                    <h4 class="mb-0">2. Student Documents (Digital Upload &amp; Verification Checklist)</h4>
                                    <small class="text-muted">Upload PDF/JPG/PNG files (max 10 MB) or mark checklist items as pending physical verification</small>
                                </div>
                            </div>

                            <div class="doc-upload-row">
                                <div class="row align-items-center g-2">
                                    <div class="col-md-5">
                                        <asp:CheckBox ID="chkDoc10th" runat="server" Checked="true" Text=" 10th Standard Marksheet" CssClass="fw-semibold" />
                                    </div>
                                    <div class="col-md-7">
                                        <asp:FileUpload ID="fuDoc10th" runat="server" CssClass="form-control form-control-sm" />
                                    </div>
                                </div>
                            </div>

                            <div class="doc-upload-row">
                                <div class="row align-items-center g-2">
                                    <div class="col-md-5">
                                        <asp:CheckBox ID="chkDoc12th" runat="server" Checked="true" Text=" 12th / Qualifying Marksheet" CssClass="fw-semibold" />
                                    </div>
                                    <div class="col-md-7">
                                        <asp:FileUpload ID="fuDoc12th" runat="server" CssClass="form-control form-control-sm" />
                                    </div>
                                </div>
                            </div>

                            <div class="doc-upload-row">
                                <div class="row align-items-center g-2">
                                    <div class="col-md-5">
                                        <asp:CheckBox ID="chkDocId" runat="server" Checked="true" Text=" Identity Proof (Aadhaar / Passport)" CssClass="fw-semibold" />
                                    </div>
                                    <div class="col-md-7">
                                        <asp:FileUpload ID="fuDocId" runat="server" CssClass="form-control form-control-sm" />
                                    </div>
                                </div>
                            </div>

                            <div class="doc-upload-row">
                                <div class="row align-items-center g-2">
                                    <div class="col-md-5">
                                        <asp:CheckBox ID="chkDocTC" runat="server" Checked="true" Text=" Transfer / Migration Certificate" CssClass="fw-semibold" />
                                    </div>
                                    <div class="col-md-7">
                                        <asp:FileUpload ID="fuDocTC" runat="server" CssClass="form-control form-control-sm" />
                                    </div>
                                </div>
                            </div>

                            <div class="doc-upload-row">
                                <div class="row align-items-center g-2">
                                    <div class="col-md-5">
                                        <asp:CheckBox ID="chkDocPhoto" runat="server" Checked="true" Text=" Passport Size Photograph" CssClass="fw-semibold" />
                                    </div>
                                    <div class="col-md-7">
                                        <asp:FileUpload ID="fuDocPhoto" runat="server" CssClass="form-control form-control-sm" />
                                    </div>
                                </div>
                            </div>

                            <div class="d-flex justify-content-end gap-2 mt-4">
                                <a href="<%= ResolveUrl("~/Counselor/Assign-inquiries.aspx") %>" class="btn btn-outline-secondary">Cancel</a>
                                <asp:Button ID="btnSubmitApplication" runat="server" Text="Convert & Submit Application"
                                    CssClass="btn btn-primary" ValidationGroup="ConvertGroup" CausesValidation="true" OnClick="btnSubmitApplication_Click" />
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="convert-card">
                            <div class="section-heading">
                                <div class="section-badge-icon"><i class="fas fa-id-card"></i></div>
                                <div>
                                    <h4 class="mb-0">Applicant Summary</h4>
                                    <small class="text-muted">Details from selected inquiry</small>
                                </div>
                            </div>

                            <div class="summary-box d-flex flex-column gap-2">
                                <div><small class="text-muted d-block">Full Name</small><strong><asp:Literal ID="litStudentName" runat="server" Text="Select an inquiry" /></strong></div>
                                <div><small class="text-muted d-block">Email</small><span><asp:Literal ID="litEmail" runat="server" Text="—" /></span></div>
                                <div><small class="text-muted d-block">Phone</small><span><asp:Literal ID="litPhone" runat="server" Text="—" /></span></div>
                                <div><small class="text-muted d-block">City</small><span><asp:Literal ID="litCity" runat="server" Text="—" /></span></div>
                                <div><small class="text-muted d-block">Qualification</small><span><asp:Literal ID="litQualification" runat="server" Text="—" /></span></div>
                                <div><small class="text-muted d-block">Current Lead Status</small><span class="badge bg-primary-subtle text-primary"><asp:Literal ID="litStatus" runat="server" Text="—" /></span></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </main>
</asp:Content>
