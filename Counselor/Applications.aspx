<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Applications.aspx.cs" Inherits="EduFlow.Counselor.Applications" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .counselor-pipeline {
            display: flex;
            gap: var(--spacing-md);
            overflow-x: auto;
            padding-bottom: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .counselor-stage-col {
            min-width: 280px;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            display: flex;
            flex-direction: column;
            max-height: calc(100vh - 280px);
        }

        .counselor-stage-header {
            padding: var(--spacing-md) var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .counselor-stage-title {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            font-weight: 600;
        }

        .stage-badge-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
        }

        .stage-badge-dot.assigned { background: var(--primary); }
        .stage-badge-dot.counseling-done { background: var(--info); }
        .stage-badge-dot.pending-docs { background: var(--warning); }
        .stage-badge-dot.ready-review { background: #8b5cf6; }
        .stage-badge-dot.complete { background: var(--success); }

        .counselor-card {
            background: white;
            border-radius: var(--radius-lg);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-sm);
            transition: all 0.3s ease;
        }

        .counselor-card:hover {
            box-shadow: var(--shadow-md);
            transform: translateY(-2px);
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
                        <input type="text" placeholder="Search my assigned applications...">
                    </div>
                </div>
            </header>

            <div class="content-area">
                <!-- Page Header -->
                <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                    <div>
                        <h1 class="headline-lg mb-1">My Assigned Applications</h1>
                        <p class="text-muted mb-0">Help your assigned students complete their admission requirements and track verification.</p>
                    </div>
                    <a href="<%= ResolveUrl("~/Counselor/Convert_Application.aspx") %>" class="btn btn-primary">
                        <i class="fas fa-file-export me-1"></i>Convert Inquiry to Application
                    </a>
                </div>

                <asp:HiddenField ID="hfRequestDocAppId" runat="server" ClientIDMode="Static" />

                <!-- Stats summary -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon primary"><i class="fas fa-user-clock"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Assigned Applications</div>
                                <div class="stats-value"><asp:Literal ID="litStatTotal" runat="server" Text="0" /></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon warning"><i class="fas fa-exclamation-circle"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Pending Docs / Review</div>
                                <div class="stats-value"><asp:Literal ID="litStatPending" runat="server" Text="0" /></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon info"><i class="fas fa-thumbs-up"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Docs Verified</div>
                                <div class="stats-value"><asp:Literal ID="litStatVerified" runat="server" Text="0" /></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon success"><i class="fas fa-graduation-cap"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Approved / Enrolled</div>
                                <div class="stats-value"><asp:Literal ID="litStatApproved" runat="server" Text="0" /></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Counselor Pipeline View -->
                <div class="counselor-pipeline">
                    <!-- Stage 1: Submitted -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot assigned"></div>
                                Submitted
                            </div>
                            <span class="badge bg-light text-dark"><asp:Literal ID="litCountSubmitted" runat="server" Text="0" /></span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <asp:Repeater ID="rptSubmitted" runat="server">
                                <ItemTemplate>
                                    <div class="counselor-card">
                                        <div class="d-flex justify-content-between text-muted small mb-1">
                                            <span>#<%# Eval("application_no") %></span>
                                            <span><%# FormatDate(Eval("application_date"), "MMM dd") %></span>
                                        </div>
                                        <h6 class="mb-1"><a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="text-dark"><%# Eval("applicant_name") %></a></h6>
                                        <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> <%# Eval("course_name") %></p>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class="badge bg-primary-subtle text-primary"><%# Eval("status") %></span>
                                            <a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Stage 2: Under Review -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot counseling-done"></div>
                                Under Review
                            </div>
                            <span class="badge bg-light text-dark"><asp:Literal ID="litCountReview" runat="server" Text="0" /></span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <asp:Repeater ID="rptReview" runat="server">
                                <ItemTemplate>
                                    <div class="counselor-card">
                                        <div class="d-flex justify-content-between text-muted small mb-1">
                                            <span>#<%# Eval("application_no") %></span>
                                            <span><%# FormatDate(Eval("application_date"), "MMM dd") %></span>
                                        </div>
                                        <h6 class="mb-1"><a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="text-dark"><%# Eval("applicant_name") %></a></h6>
                                        <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> <%# Eval("course_name") %></p>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class="badge bg-info-subtle text-info">Under Review</span>
                                            <a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Stage 3: Document Pending -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot pending-docs"></div>
                                Pending Docs
                            </div>
                            <span class="badge bg-light text-dark"><asp:Literal ID="litCountPendingDocs" runat="server" Text="0" /></span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <asp:Repeater ID="rptPendingDocs" runat="server">
                                <ItemTemplate>
                                    <div class="counselor-card border-warning">
                                        <div class="d-flex justify-content-between text-muted small mb-1">
                                            <span>#<%# Eval("application_no") %></span>
                                            <span><%# FormatDate(Eval("application_date"), "MMM dd") %></span>
                                        </div>
                                        <h6 class="mb-1"><a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="text-dark"><%# Eval("applicant_name") %></a></h6>
                                        <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> <%# Eval("course_name") %></p>
                                        <p class="text-danger small mb-2"><i class="fas fa-file-alt me-1"></i> Docs: <%# Eval("verified_docs") %>/<%# Eval("total_docs") %></p>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <button type="button" class="btn btn-sm btn-outline-warning py-0 px-2 fs-7" data-bs-toggle="modal" data-bs-target="#requestDocModal" onclick='setReqDocApp(<%# Eval("id") %>)'>Request Doc</button>
                                            <a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Stage 4: Verified / Waitlisted -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot ready-review"></div>
                                Docs Verified
                            </div>
                            <span class="badge bg-light text-dark"><asp:Literal ID="litCountVerified" runat="server" Text="0" /></span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <asp:Repeater ID="rptVerified" runat="server">
                                <ItemTemplate>
                                    <div class="counselor-card">
                                        <div class="d-flex justify-content-between text-muted small mb-1">
                                            <span>#<%# Eval("application_no") %></span>
                                            <span><%# FormatDate(Eval("application_date"), "MMM dd") %></span>
                                        </div>
                                        <h6 class="mb-1"><a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="text-dark"><%# Eval("applicant_name") %></a></h6>
                                        <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> <%# Eval("course_name") %></p>
                                        <span class="badge bg-purple text-white mb-2 d-inline-block"><%# Eval("status") %></span>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Stage 5: Approved / Admitted -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot complete"></div>
                                Approved
                            </div>
                            <span class="badge bg-light text-dark"><asp:Literal ID="litCountApproved" runat="server" Text="0" /></span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <asp:Repeater ID="rptApproved" runat="server">
                                <ItemTemplate>
                                    <div class="counselor-card">
                                        <div class="d-flex justify-content-between text-muted small mb-1">
                                            <span>#<%# Eval("application_no") %></span>
                                            <span><%# FormatDate(Eval("application_date"), "MMM dd") %></span>
                                        </div>
                                        <h6 class="mb-1"><a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="text-dark"><%# Eval("applicant_name") %></a></h6>
                                        <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> <%# Eval("course_name") %></p>
                                        <span class="badge bg-success text-white mb-2 d-inline-block"><%# Eval("status") %></span>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <a href='<%# ResolveUrl("~/Counselor/Application_Details.aspx?id=" + Eval("id")) %>' class="btn btn-sm btn-outline-secondary py-0 px-2 fs-7">View Summary</a>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
        </main>

    <!-- Request Doc Modal -->
    <div class="modal fade" id="requestDocModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-paper-plane text-warning me-2"></i>Request Missing Document from Student</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Select Missing Document</label>
                        <asp:DropDownList ID="ddlMissingDoc" runat="server" CssClass="form-select">
                            <asp:ListItem Value="12th Marksheet">12th Standard Marksheet / Board Certificate</asp:ListItem>
                            <asp:ListItem Value="10th Marksheet">10th Standard Passing Certificate</asp:ListItem>
                            <asp:ListItem Value="Identity Proof (Aadhaar)">Identity Proof (Aadhaar / Passport)</asp:ListItem>
                            <asp:ListItem Value="Transfer Certificate">Transfer / Migration Certificate</asp:ListItem>
                            <asp:ListItem Value="Entrance Scorecard">Entrance Scorecard (JEE / CAT / MAT)</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Message / Reminder Note to Student</label>
                        <asp:TextBox ID="txtMissingDocNote" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"
                            Text="Dear Student, please upload your missing document to complete admission verification." />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <asp:Button ID="btnSendDocRequest" runat="server" Text="Send Document Request" CssClass="btn btn-warning text-dark" OnClick="btnSendDocRequest_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>
    </form>
    <script>
        function setReqDocApp(appId) {
            var hf = document.getElementById('hfRequestDocAppId');
            if (hf) hf['value'] = appId;
        }
    </script>
</asp:Content>
