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
    <main class="main-content" id="mainContent">
            <!-- Topbar -->
            <header class="topbar">
                <div class="topbar-left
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
                        <p class="text-muted mb-0">Help your assigned students complete their admission requirements and recommendations.</p>
                    </div>
                </div>

                <!-- Stats summary -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon primary"><i class="fas fa-user-clock"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Assigned Students</div>
                                <div class="stats-value">18</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon warning"><i class="fas fa-exclamation-circle"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Missing Documents</div>
                                <div class="stats-value">5</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon info"><i class="fas fa-thumbs-up"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Recommended for Review</div>
                                <div class="stats-value">6</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="stats-card">
                            <div class="stats-icon success"><i class="fas fa-graduation-cap"></i></div>
                            <div class="stats-content">
                                <div class="stats-label">Admission Complete</div>
                                <div class="stats-value">7</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Counselor Pipeline View (Assigned, Counseling Done, Pending Docs, Ready For Review, Admission Complete) -->
                <div class="counselor-pipeline">
                    <!-- Stage 1: Assigned -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot assigned"></div>
                                Assigned
                            </div>
                            <span class="badge bg-light text-dark">4</span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <div class="counselor-card">
                                <div class="d-flex justify-content-between text-muted small mb-1">
                                    <span>#APP2024-1288</span>
                                    <span>Dec 16</span>
                                </div>
                                <h6 class="mb-1"><a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="text-dark">Arjun Kumar</a></h6>
                                <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> B.Tech CSE</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="badge bg-primary-subtle text-primary">New Assignment</span>
                                    <a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Stage 2: Counseling Done -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot counseling-done"></div>
                                Counseling Done
                            </div>
                            <span class="badge bg-light text-dark">3</span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <div class="counselor-card">
                                <div class="d-flex justify-content-between text-muted small mb-1">
                                    <span>#APP2024-1244</span>
                                    <span>Dec 15</span>
                                </div>
                                <h6 class="mb-1"><a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="text-dark">Priya Malhotra</a></h6>
                                <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> MBA Finance</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="badge bg-info-subtle text-info">Counseling Logged</span>
                                    <a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Stage 3: Pending Docs -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot pending-docs"></div>
                                Pending Docs
                            </div>
                            <span class="badge bg-light text-dark">5</span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <div class="counselor-card border-warning">
                                <div class="d-flex justify-content-between text-muted small mb-1">
                                    <span>#APP2024-1210</span>
                                    <span>Dec 14</span>
                                </div>
                                <h6 class="mb-1"><a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="text-dark">Rohan Verma</a></h6>
                                <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> BCA Cloud</p>
                                <p class="text-danger small mb-2"><i class="fas fa-exclamation-triangle me-1"></i> Missing: 12th Marksheet</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <button type="button" class="btn btn-sm btn-outline-warning py-0 px-2 fs-7" data-bs-toggle="modal" data-bs-target="#requestDocModal">Request Doc</button>
                                    <a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Stage 4: Ready For Review -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot ready-review"></div>
                                Ready For Review
                            </div>
                            <span class="badge bg-light text-dark">6</span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <div class="counselor-card">
                                <div class="d-flex justify-content-between text-muted small mb-1">
                                    <span>#APP2024-1192</span>
                                    <span>Dec 12</span>
                                </div>
                                <h6 class="mb-1"><a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="text-dark">Sneha Reddy</a></h6>
                                <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> B.Tech CSE</p>
                                <span class="badge bg-purple text-white mb-2 d-inline-block">Recommended Approval</span>
                                <div class="d-flex justify-content-between align-items-center">
                                    <a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="btn btn-sm btn-outline-primary py-0 px-2 fs-7">View Details</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Stage 5: Admission Complete -->
                    <div class="counselor-stage-col">
                        <div class="counselor-stage-header">
                            <div class="counselor-stage-title">
                                <div class="stage-badge-dot complete"></div>
                                Admission Complete
                            </div>
                            <span class="badge bg-light text-dark">7</span>
                        </div>
                        <div class="p-2 overflow-auto">
                            <div class="counselor-card">
                                <div class="d-flex justify-content-between text-muted small mb-1">
                                    <span>#APP2024-1002</span>
                                    <span>Dec 01</span>
                                </div>
                                <h6 class="mb-1"><a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="text-dark">Kavita Iyer</a></h6>
                                <p class="text-muted small mb-2"><i class="fas fa-book me-1"></i> MBA Marketing</p>
                                <span class="badge bg-success text-white mb-2 d-inline-block">Admitted & Enrolled</span>
                                <div class="d-flex justify-content-between align-items-center">
                                    <a href="<%: ResolveUrl("~/Counselor/Application_Details.aspx") %>" class="btn btn-sm btn-outline-secondary py-0 px-2 fs-7">View Summary</a>
                                </div>
                            </div>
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
                        <select class="form-select">
                            <option>12th Standard Marksheet / Board Certificate</option>
                            <option>10th Standard Passing Certificate</option>
                            <option>Identity Proof (Aadhaar / Passport)</option>
                            <option>Entrance Scorecard (JEE / CAT / MAT)</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Message / Reminder Note to Student</label>
                        <textarea class="form-control" rows="3">Dear Student, Please upload your missing 12th marksheet to complete your admission verification.</textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-warning text-dark" data-bs-dismiss="modal">Send Document Request</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
