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
                        <a href="counselor-application-list.html" class="text-muted small text-decoration-none"><i class="fas fa-arrow-left me-1"></i> Back to My Applications</a>
                        <h1 class="headline-lg mb-1 mt-1">Application #APP2024-1245</h1>
                        <span class="badge bg-primary px-3 py-1">Counselor View - Counseling In Progress</span>
                    </div>

                    <!-- Counselor Action Buttons (Recommend Approval/Rejection, Notes, Followup) -->
                    <div class="d-flex gap-2 flex-wrap">
                        <button class="btn btn-outline-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addNoteModal"><i class="fas fa-sticky-note me-1"></i> Add Counseling Note</button>
                        <button class="btn btn-outline-secondary btn-sm" data-bs-toggle="modal" data-bs-target="#followupModal"><i class="fas fa-calendar-plus me-1"></i> Schedule Follow-up</button>
                        <button class="btn btn-success btn-sm" data-bs-toggle="modal" data-bs-target="#recommendApproveModal"><i class="fas fa-thumbs-up me-1"></i> Recommend Approval</button>
                        <button class="btn btn-outline-danger btn-sm" data-bs-toggle="modal" data-bs-target="#recommendRejectModal"><i class="fas fa-thumbs-down me-1"></i> Recommend Rejection</button>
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
                                    <strong class="fs-6">Arjun Kumar</strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Target Course</span>
                                    <strong class="fs-6">B.Tech Computer Science</strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Phone Number</span>
                                    <span>+91 98765 43210</span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Email Address</span>
                                    <span>arjun.kumar@email.com</span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Inquiry Source</span>
                                    <span class="badge bg-light text-dark border">Website Portal</span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Assigned Counselor</span>
                                    <span class="fw-semibold text-primary"><i class="fas fa-user-tie me-1"></i> Sarah Patel (You)</span>
                                </div>
                            </div>
                        </div>

                        <!-- Section 2: Academic Details -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-award text-primary me-2"></i>Section 2: Academic Details</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Highest Qualification</span>
                                    <strong>12th Standard (Higher Secondary - CBSE)</strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Academic Marks / Percentage</span>
                                    <strong class="text-success fs-6">88.5% (Physics, Chem, Math)</strong>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Entrance Exam Score</span>
                                    <span>JEE Main 2024: <strong>94.2 Percentile</strong></span>
                                </div>
                                <div class="col-md-6">
                                    <span class="text-muted small d-block">Prior Experience / Projects</span>
                                    <span>Python Programming Certification (Coursera)</span>
                                </div>
                            </div>
                        </div>

                        <!-- Section 3: Documents (View, Download, Comment + Request Missing Doc. NO VERIFY ALL) -->
                        <div class="details-card">
                            <div class="d-flex justify-content-between align-items-center border-bottom pb-2 mb-3">
                                <h5 class="fw-bold mb-0"><i class="fas fa-file-alt text-primary me-2"></i>Section 3: Uploaded Documents</h5>
                                <button class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#requestDocModal">
                                    <i class="fas fa-exclamation-circle me-1"></i> Request Missing Document
                                </button>
                            </div>

                            <div class="doc-item-counselor">
                                <div>
                                    <i class="fas fa-file-pdf text-danger me-2 fs-5"></i>
                                    <strong>12th Marksheet & Board Passing Certificate.pdf</strong>
                                    <span class="text-muted small ms-2">(Uploaded Dec 14)</span>
                                </div>
                                <div class="d-flex gap-2">
                                    <button class="btn btn-sm btn-light"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-sm btn-light"><i class="fas fa-download"></i> Download</button>
                                    <button class="btn btn-sm btn-outline-secondary" data-bs-toggle="modal" data-bs-target="#docCommentModal"><i class="fas fa-comment"></i> Comment</button>
                                </div>
                            </div>

                            <div class="doc-item-counselor">
                                <div>
                                    <i class="fas fa-file-image text-primary me-2 fs-5"></i>
                                    <strong>Aadhaar_ID_Proof.jpg</strong>
                                    <span class="text-muted small ms-2">(Uploaded Dec 14)</span>
                                </div>
                                <div class="d-flex gap-2">
                                    <button class="btn btn-sm btn-light"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-sm btn-light"><i class="fas fa-download"></i> Download</button>
                                    <button class="btn btn-sm btn-outline-secondary" data-bs-toggle="modal" data-bs-target="#docCommentModal"><i class="fas fa-comment"></i> Comment</button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Section 4: Fee Summary (Simple High-Level: Admission Fee, Paid, Pending. Hides Scholarships & Accounting controls) -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-wallet text-primary me-2"></i>Section 4: Fee Summary</h5>
                            <div class="mb-2 d-flex justify-content-between">
                                <span class="text-muted">Admission Fee:</span>
                                <strong class="fs-6">₹1,50,000</strong>
                            </div>
                            <div class="mb-2 d-flex justify-content-between">
                                <span class="text-muted">Paid Amount:</span>
                                <strong class="text-success fs-6">₹50,000</strong>
                            </div>
                            <div class="mb-3 d-flex justify-content-between">
                                <span class="text-muted">Pending Amount:</span>
                                <strong class="text-danger fs-6">₹1,00,000</strong>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-success" style="width: 33.3%;"></div>
                            </div>
                        </div>

                        <!-- Vertical Activity Timeline Card -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-stream text-primary me-2"></i>Activity Lifecycle Timeline</h5>
                            <div class="v-timeline">
                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge bg-primary text-white"><i class="fas fa-file-alt"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Inquiry Created</h6>
                                            <span class="badge bg-light text-dark border">Dec 1</span>
                                        </div>
                                        <p class="text-muted small mb-0">Web inquiry received for B.Tech CSE</p>
                                    </div>
                                </div>
                                <div class="v-timeline-arrow"><i class="fas fa-arrow-down"></i></div>

                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge bg-info text-white"><i class="fas fa-user-check"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Assigned to Sarah</h6>
                                            <span class="badge bg-light text-dark border">Dec 2</span>
                                        </div>
                                        <p class="text-muted small mb-0">Assigned to Counselor Sarah Patel</p>
                                    </div>
                                </div>
                                <div class="v-timeline-arrow"><i class="fas fa-arrow-down"></i></div>

                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge bg-warning text-dark"><i class="fas fa-user-tie"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Counseling Completed</h6>
                                            <span class="badge bg-light text-dark border">Dec 3</span>
                                        </div>
                                        <p class="text-muted small mb-0">1-on-1 counseling completed</p>
                                    </div>
                                </div>
                                <div class="v-timeline-arrow"><i class="fas fa-arrow-down"></i></div>

                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge bg-primary text-white"><i class="fas fa-phone-alt"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Follow-up Done</h6>
                                            <span class="badge bg-light text-dark border">Dec 5</span>
                                        </div>
                                        <p class="text-muted small mb-0">Fee structure call done</p>
                                    </div>
                                </div>
                                <div class="v-timeline-arrow"><i class="fas fa-arrow-down"></i></div>

                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge text-white" style="background:#8b5cf6"><i class="fas fa-paper-plane"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Application Submitted</h6>
                                            <span class="badge bg-light text-dark border">Dec 7</span>
                                        </div>
                                        <p class="text-muted small mb-0">Application form submitted</p>
                                    </div>
                                </div>
                                <div class="v-timeline-arrow"><i class="fas fa-arrow-down"></i></div>

                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge bg-secondary text-white"><i class="fas fa-check-double"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Documents Verified</h6>
                                            <span class="badge bg-light text-dark border">Dec 9</span>
                                        </div>
                                        <p class="text-muted small mb-0">12th marksheet & ID proof verified</p>
                                    </div>
                                </div>
                                <div class="v-timeline-arrow"><i class="fas fa-arrow-down"></i></div>

                                <div class="v-timeline-item">
                                    <div class="v-timeline-badge bg-success text-white"><i class="fas fa-graduation-cap"></i></div>
                                    <div class="v-timeline-content">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <h6 class="fw-bold mb-0" style="font-size:13px">Admission Approved</h6>
                                            <span class="badge bg-success text-white">Dec 10</span>
                                        </div>
                                        <p class="text-muted small mb-0">Admission approved & seat allocated</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Section 5: Activity Log (Student Interaction Milestones Only) -->
                        <div class="details-card">
                            <h5 class="fw-bold mb-3 border-bottom pb-2"><i class="fas fa-history text-primary me-2"></i>Section 5: Activity Log</h5>
                            <div class="activity-timeline">
                                <div class="activity-item">
                                    <strong class="d-block text-dark">Document Uploaded</strong>
                                    <span class="text-muted small">12th Marksheet uploaded by student</span>
                                    <span class="d-block text-muted fs-7">Dec 14, 04:30 PM</span>
                                </div>
                                <div class="activity-item">
                                    <strong class="d-block text-dark">Counseling Completed</strong>
                                    <span class="text-muted small">Session completed by Sarah Patel</span>
                                    <span class="d-block text-muted fs-7">Dec 14, 11:00 AM</span>
                                </div>
                                <div class="activity-item">
                                    <strong class="d-block text-dark">Follow-up Done</strong>
                                    <span class="text-muted small">Fee structure call answered</span>
                                    <span class="d-block text-muted fs-7">Dec 12, 02:15 PM</span>
                                </div>
                                <div class="activity-item">
                                    <strong class="d-block text-dark">Application Submitted</strong>
                                    <span class="text-muted small">Student submitted online application form</span>
                                    <span class="d-block text-muted fs-7">Dec 10, 09:00 AM</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

    <!-- Recommend Approval Modal -->
    <div class="modal fade" id="recommendApproveModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-thumbs-up text-success me-2"></i>Recommend Application Approval</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p class="small text-muted">Submit your recommendation to the Admission Manager for final approval.</p>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Recommendation Remarks</label>
                        <textarea class="form-control" rows="3">Student meets all academic criteria (88.5% in 12th PCM). Documents verified and fee commitment confirmed.</textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-success" data-bs-dismiss="modal">Submit Recommendation</button>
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
                        <select class="form-select">
                            <option>Entrance Scorecard (JEE Main 2024 Original Copy)</option>
                            <option>Migration Certificate</option>
                            <option>Category / Caste Certificate</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-warning text-dark" data-bs-dismiss="modal">Send Request</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
