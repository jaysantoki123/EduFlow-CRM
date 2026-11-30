<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Application_Details.aspx.cs" Inherits="EduFlow.Counselor.Application_Details" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
      <style>
        .details-card {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .doc-item-counselor {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px;
            background: var(--surface-container-low);
            border-radius: var(--radius-md);
            margin-bottom: 8px;
        }

        .activity-timeline {
            position: relative;
            padding-left: 20px;
            border-left: 2px solid var(--border-subtle);
        }

        .activity-item {
            position: relative;
            margin-bottom: 16px;
        }

        .activity-item::before {
            content: '';
            position: absolute;
            left: -25px;
            top: 4px;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: var(--primary);
        }

        /* Vertical Activity Timeline Styles */
        .v-timeline { position: relative; padding: 4px 0; }
        .v-timeline-item { display: flex; gap: 14px; align-items: flex-start; background: var(--surface-container-low); border: 1px solid var(--border-subtle); border-radius: var(--radius-lg); padding: 12px 14px; transition: all 0.2s ease; }
        .v-timeline-item:hover { box-shadow: var(--shadow-sm); border-color: var(--primary); }
        .v-timeline-badge { width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 15px; flex-shrink: 0; }
        .v-timeline-content { flex: 1; }
        .v-timeline-arrow { text-align: center; color: var(--primary); font-size: 13px; margin: 4px 0; opacity: 0.75; }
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
                        <input type="text" placeholder="Search application details...">
                    </div>
                </div>
            </header>

            <div class="content-area">
                <!-- Header Breadcrumb & Actions Bar -->
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <a href="<%= ResolveUrl("~/Counselor/Applications.aspx") %>" class="text-muted small text-decoration-none"><i class="fas fa-arrow-left me-1"></i> Back to My Applications</a>
                        <h1 class="headline-lg mb-1 mt-1">Application #<asp:Literal ID="litHeaderAppNo" runat="server" Text="APP" /></h1>
                        <span class="badge bg-primary px-3 py-1">Status: <asp:Literal ID="litHeaderStatus" runat="server" Text="Submitted" /></span>
                    </div>

                    <!-- Counselor Action Buttons -->
                    <div class="d-flex gap-2 flex-wrap">
                        <asp:HyperLink ID="lnkScheduleCounseling" runat="server" CssClass="btn btn-outline-primary btn-sm"><i class="fas fa-user-tie me-1"></i> Counseling</asp:HyperLink>
                        <asp:HyperLink ID="lnkScheduleFollowup" runat="server" CssClass="btn btn-outline-secondary btn-sm"><i class="fas fa-calendar-plus me-1"></i> Follow-up</asp:HyperLink>
                        <button type="button" class="btn btn-outline-info btn-sm" data-bs-toggle="modal" data-bs-target="#uploadDocModal"><i class="fas fa-upload me-1"></i> Upload Document</button>
                        <button type="button" class="btn btn-success btn-sm" data-bs-toggle="modal" data-bs-target="#recommendApproveModal"><i class="fas fa-thumbs-up me-1"></i> Forward for Review</button>
                    </div>
                </div>

                <div class="row g-4">
                    <div class="col-lg-8">
                        <!-- Section 1: Student Information -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-user-graduate text-primary me-2"></i>Section 1: Student Information</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Student Name</span>
                                    <strong class="fs-6"><asp:Literal ID="litApplicantName" runat="server" /></strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Target Course</span>
                                    <strong class="fs-6"><asp:Literal ID="litCourseName" runat="server" /></strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Phone Number</span>
                                    <span><asp:Literal ID="litPhone" runat="server" /></span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Email Address</span>
                                    <span><asp:Literal ID="litEmail" runat="server" /></span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Application No &amp; Status</span>
                                    <span class="badge bg-light text-dark border">#<asp:Literal ID="litAppNo" runat="server" /> • <asp:Literal ID="litStatus" runat="server" /></span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Assigned Counselor</span>
                                    <span class="fw-semibold text-primary"><i class="fas fa-user-tie me-1"></i> <asp:Literal ID="litCounselorName" runat="server" /></span>
                                </div>
                            </div>
                        </div>

                        <!-- Section 2: Academic Details -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-award text-primary me-2"></i>Section 2: Academic &amp; Application Details</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Highest Qualification</span>
                                    <strong><asp:Literal ID="litQualification" runat="server" /></strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">City</span>
                                    <span><asp:Literal ID="litCity" runat="server" /></span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Application Date</span>
                                    <span><asp:Literal ID="litAppDate" runat="server" /></span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Remarks</span>
                                    <span><asp:Literal ID="litRemarks" runat="server" /></span>
                                </div>
                            </div>
                        </div>

                        <!-- Section 3: Documents -->
                        <div class="details-card">
                            <div class="d-flex justify-content-between align-items-center border-bottom pb-2 mb-3">
                                <h5 class="fw-bold mb-0"><i class="fas fa-file-alt text-primary me-2"></i>Section 3: Uploaded Documents</h5>
                                <button type="button" class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#requestDocModal">
                                    <i class="fas fa-exclamation-circle me-1"></i> Request Missing Document
                                </button>
                            </div>

                            <asp:Repeater ID="rptDocuments" runat="server">
                                <ItemTemplate>
                                    <div class="doc-item-counselor">
                                        <div>
                                            <i class="fas fa-file-alt text-primary me-2 fs-5"></i>
                                            <strong><%# Server.HtmlEncode(Convert.ToString(Eval("document_name"))) %></strong>
                                            <span class="text-muted small ms-2">(<%# Server.HtmlEncode(Convert.ToString(Eval("verification_status"))) %>)</span>
                                            <div class="text-muted small ms-4"><%# Server.HtmlEncode(Convert.ToString(Eval("remarks") ?? "")) %></div>
                                        </div>
                                        <span class='badge <%# string.Equals(Convert.ToString(Eval("verification_status")), "Verified", StringComparison.OrdinalIgnoreCase) ? "bg-success" : (string.Equals(Convert.ToString(Eval("verification_status")), "Rejected", StringComparison.OrdinalIgnoreCase) ? "bg-danger" : "bg-warning text-dark") %>'>
                                            <%# Server.HtmlEncode(Convert.ToString(Eval("verification_status"))) %>
                                        </span>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                            <asp:Panel ID="pnlNoDocs" runat="server" Visible="false" CssClass="text-muted small py-2">
                                No documents uploaded yet for this application.
                            </asp:Panel>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Section 4: Fee Summary -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-wallet text-primary me-2"></i>Section 4: Program Fee Summary</h5>
                            <div class="mb-2 d-flex justify-content-between">
                                <span class="text-muted">Tuition Fee:</span>
                                <strong class="fs-6"><asp:Literal ID="litTuitionFee" runat="server" Text="₹0" /></strong>
                            </div>
                            <div class="mb-2 d-flex justify-content-between">
                                <span class="text-muted">Registration &amp; Lab Fee:</span>
                                <strong class="fs-6">₹50,000</strong>
                            </div>
                            <div class="mb-3 d-flex justify-content-between">
                                <span class="text-muted">Total Program Fee:</span>
                                <strong class="text-primary fs-6"><asp:Literal ID="litTotalFee" runat="server" Text="₹0" /></strong>
                            </div>
                            <div class="small text-muted">
                                Status: <strong><asp:Literal ID="litFeeStatus" runat="server" Text="Pending Approval" /></strong>
                            </div>
                        </div>

                        <!-- Vertical Activity Timeline Card -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-stream text-primary me-2"></i>Activity Lifecycle Timeline</h5>
                            <div class="v-timeline">
                                <asp:Repeater ID="rptTimeline" runat="server">
                                    <ItemTemplate>
                                        <div class="v-timeline-item mb-2">
                                            <div class='v-timeline-badge <%# Eval("BadgeClass") %>'><i class='<%# Eval("IconClass") %>'></i></div>
                                            <div class="v-timeline-content">
                                                <div class="d-flex justify-content-between align-items-center mb-1">
                                                    <h6 class="fw-bold mb-0" style="font-size:13px"><%# Server.HtmlEncode(Convert.ToString(Eval("Title"))) %></h6>
                                                    <span class="badge bg-light text-dark border"><%# Eval("DateLabel") %></span>
                                                </div>
                                                <p class="text-muted small mb-0"><%# Server.HtmlEncode(Convert.ToString(Eval("Description"))) %></p>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

    <!-- Upload Document Modal -->
    <div class="modal fade" id="uploadDocModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-upload text-info me-2"></i>Upload Application Document</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Document Type</label>
                        <asp:DropDownList ID="ddlNewDocType" runat="server" CssClass="form-select">
                            <asp:ListItem Value="10th Marksheet">10th Standard Marksheet</asp:ListItem>
                            <asp:ListItem Value="12th Marksheet">12th Standard Marksheet</asp:ListItem>
                            <asp:ListItem Value="Identity Proof (Aadhaar)">Identity Proof (Aadhaar / Passport)</asp:ListItem>
                            <asp:ListItem Value="Transfer Certificate">Transfer / Migration Certificate</asp:ListItem>
                            <asp:ListItem Value="Entrance Scorecard">Entrance Scorecard</asp:ListItem>
                            <asp:ListItem Value="Passport Size Photograph">Passport Size Photograph</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Select File (PDF, PNG, JPG)</label>
                        <asp:FileUpload ID="fuApplicationDoc" runat="server" CssClass="form-control" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <asp:Button ID="btnUploadAppDoc" runat="server" Text="Upload & Attach" CssClass="btn btn-primary" OnClick="btnUploadAppDoc_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>

    <!-- Recommend Approval Modal -->
    <div class="modal fade" id="recommendApproveModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-thumbs-up text-success me-2"></i>Forward Application to Admission Manager</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p class="small text-muted">Mark this application Under Review and record your counseling recommendation for Admission Manager verification.</p>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Recommendation Remarks</label>
                        <asp:TextBox ID="txtRecommendRemarks" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"
                            placeholder="Student meets eligibility and is ready for document verification & approval..." />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnForwardForReview" runat="server" Text="Forward for Review" CssClass="btn btn-success" OnClick="btnForwardForReview_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>

    <!-- Request Doc Modal -->
    <div class="modal fade" id="requestDocModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-paper-plane text-warning me-2"></i>Request Missing Document</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Select Missing Document</label>
                        <asp:DropDownList ID="ddlMissingDocName" runat="server" CssClass="form-select">
                            <asp:ListItem Value="12th Marksheet">12th Standard Marksheet</asp:ListItem>
                            <asp:ListItem Value="10th Marksheet">10th Standard Marksheet</asp:ListItem>
                            <asp:ListItem Value="Identity Proof (Aadhaar)">Identity Proof (Aadhaar / Passport)</asp:ListItem>
                            <asp:ListItem Value="Transfer Certificate">Transfer / Migration Certificate</asp:ListItem>
                            <asp:ListItem Value="Entrance Scorecard">Entrance Scorecard</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Reminder Note</label>
                        <asp:TextBox ID="txtMissingDocNote" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"
                            placeholder="Please submit original or scanned document." />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <asp:Button ID="btnSendDocRequest" runat="server" Text="Send Request" CssClass="btn btn-warning text-dark" OnClick="btnSendDocRequest_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>
    </form>
</asp:Content>
