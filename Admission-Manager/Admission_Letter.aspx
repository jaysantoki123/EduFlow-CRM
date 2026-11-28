<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admission_Letter.aspx.cs" Inherits="EduFlow.Admission_Manager.Admission_Letter" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admission Letter | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
.letter-wrapper {
            max-width: 900px;
            margin: 0 auto;
        }

        /* Action Bar */
        .action-bar {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-md) var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .action-bar-left {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
        }

        .action-bar-right {
            display: flex;
            gap: var(--spacing-sm);
        }

        /* Letter Container */
        .letter-container {
            background: white;
            border-radius: var(--radius-xl);
            box-shadow: 0 4px 24px rgba(0, 0, 0, 0.08);
            overflow: hidden;
            position: relative;
        }

        /* Letter Header */
        .letter-header {
            background: linear-gradient(135deg, #0F172A 0%, #1e293b 100%);
            padding: 40px;
            color: white;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .letter-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, var(--primary), var(--secondary), var(--tertiary));
        }

        .letter-header::after {
            content: '';
            position: absolute;
            bottom: -50px;
            left: -50px;
            width: 200px;
            height: 200px;
            background: radial-gradient(circle, rgba(79, 70, 229, 0.1) 0%, transparent 70%);
            border-radius: 50%;
        }

        .institution-logo {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: var(--radius-xl);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            margin: 0 auto 16px;
            box-shadow: 0 8px 16px rgba(79, 70, 229, 0.3);
        }

        .institution-name {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 700;
            margin: 0 0 4px 0;
            letter-spacing: 0.02em;
        }

        .institution-tagline {
            font-size: 14px;
            opacity: 0.8;
            margin: 0 0 4px 0;
            letter-spacing: 0.1em;
            text-transform: uppercase;
        }

        .institution-address {
            font-size: 13px;
            opacity: 0.7;
            margin: 0;
        }

        /* Letter Body */
        .letter-body {
            padding: 48px;
            font-family: 'Inter', serif;
            line-height: 1.8;
            color: #1a1a2e;
        }

        .letter-ref {
            display: flex;
            justify-content: space-between;
            margin-bottom: 32px;
            font-size: 14px;
            color: #555;
        }

        .letter-title {
            text-align: center;
            margin-bottom: 32px;
        }

        .letter-title h2 {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            margin: 0 0 4px 0;
            text-transform: uppercase;
            letter-spacing: 0.1em;
        }

        .letter-title-line {
            width: 80px;
            height: 3px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            margin: 8px auto 0;
            border-radius: 2px;
        }

        .letter-greeting {
            font-size: 16px;
            margin-bottom: 20px;
        }

        .letter-text {
            font-size: 15px;
            margin-bottom: 20px;
            text-align: justify;
        }

        .admission-details-table {
            width: 100%;
            border-collapse: collapse;
            margin: 24px 0;
            border: 1px solid #e0e0e0;
        }

        .admission-details-table td {
            padding: 12px 16px;
            border: 1px solid #e0e0e0;
            font-size: 14px;
        }

        .admission-details-table td:first-child {
            font-weight: 600;
            color: #333;
            background: #f8f9fa;
            width: 40%;
        }

        .admission-details-table td:last-child {
            color: #1a1a2e;
        }

        .letter-instructions {
            background: #f8f9ff;
            border-left: 4px solid var(--primary);
            padding: 20px;
            margin: 24px 0;
            border-radius: 0 8px 8px 0;
        }

        .letter-instructions h4 {
            font-size: 15px;
            font-weight: 600;
            color: var(--primary);
            margin: 0 0 12px 0;
        }

        .letter-instructions ol {
            margin: 0;
            padding-left: 20px;
        }

        .letter-instructions li {
            font-size: 14px;
            margin-bottom: 8px;
            color: #444;
        }

        .letter-closing {
            margin-top: 40px;
        }

        .letter-closing p {
            font-size: 15px;
            margin: 0 0 4px 0;
        }

        .signature-area {
            margin-top: 40px;
            display: flex;
            justify-content: space-between;
        }

        .signature-block {
            text-align: center;
        }

        .signature-line {
            width: 200px;
            height: 1px;
            background: #333;
            margin: 40px auto 8px;
        }

        .signature-name {
            font-size: 15px;
            font-weight: 600;
            color: #1a1a2e;
            margin: 0;
        }

        .signature-title {
            font-size: 13px;
            color: #666;
            margin: 0;
        }

        /* Letter Footer */
        .letter-footer {
            background: #f8f9fa;
            padding: 20px 48px;
            border-top: 1px solid #e0e0e0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .letter-footer-text {
            font-size: 11px;
            color: #888;
            margin: 0;
        }

        .letter-qr {
            width: 64px;
            height: 64px;
            background: #ddd;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            color: #888;
            text-align: center;
        }

        /* Watermark */
        .watermark {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) rotate(-35deg);
            font-size: 120px;
            font-weight: 900;
            color: rgba(79, 70, 229, 0.03);
            pointer-events: none;
            white-space: nowrap;
            font-family: 'Montserrat', sans-serif;
        }

        /* Print Styles */
        @media print {
            body { background: white !important; }
            .sidebar, .topbar, .action-bar, .main-content { margin: 0 !important; padding: 0 !important; }
            .sidebar { display: none !important; }
            .main-content { margin-left: 0 !important; }
            .topbar { display: none !important; }
            .action-bar { display: none !important; }
            .content-area { padding: 0 !important; }
            .letter-container { box-shadow: none !important; border-radius: 0 !important; }
            .letter-wrapper { max-width: 100%; }
        }

        @media (max-width: 768px) {
            .letter-body { padding: 24px; }
            .letter-header { padding: 24px; }
            .signature-area { flex-direction: column; gap: 32px; }
            .letter-footer { padding: 16px 24px; }
        }
@media (max-width: 768px) {
            .calendar-layout { grid-template-columns: 1fr !important; }
            .search-box { width: 100% !important; }
            .filter-group { min-width: auto !important; width: 100% !important; }
            .table-container, .user-table-card, .inquiry-table-card, .counseling-table-card,
            .followup-table-card, .student-table-card, .application-table-card { overflow-x: auto !important; -webkit-overflow-scrolling: touch; }
            .table, .user-table, .matrix-table { min-width: 550px !important; }
            .matrix-table { min-width: 800px !important; }
            .card-header { flex-wrap: wrap !important; gap: 8px !important; }
            .table-header { flex-direction: column !important; align-items: flex-start !important; }
            .table-actions { width: 100% !important; flex-wrap: wrap !important; }
            .table-footer { flex-direction: column !important; gap: 12px !important; align-items: flex-start !important; }
            .permissions-detail-layout { grid-template-columns: 1fr !important; }
            .role-cards-grid { grid-template-columns: 1fr 1fr !important; }
        }
        @media (max-width: 576px) {
            .filter-row { grid-template-columns: 1fr !important; }
            .role-cards-grid { grid-template-columns: 1fr !important; }
            .quick-action-grid { grid-template-columns: repeat(2, 1fr) !important; }
            .users-grid { grid-template-columns: 1fr !important; }
            .form-actions { flex-direction: column !important; }
            .form-actions .btn { width: 100% !important; justify-content: center !important; }
            .stats-grid-4 { grid-template-columns: 1fr 1fr !important; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
<form id="form1" runat="server">
<main class="main-content" id="mainContent">
            <header class="topbar">
                 <div class="topbar-search">
     <i class="fas fa-search"></i>
     <input type="text" placeholder="Search applications, students...">
 </div>
            </header>

            <div class="content-area">
                <div class="letter-wrapper">
                    <!-- Action Bar -->
                    <div class="action-bar">
                        <div class="action-bar-left">
                            <asp:HyperLink ID="lnkBackToApp" runat="server" CssClass="btn btn-secondary btn-sm"><i class="fas fa-arrow-left"></i> Back</asp:HyperLink>
                            <span style="font-size:14px;font-weight:600;color:var(--on-surface)">Admission Letter — #<asp:Literal ID="litAppNoHeader" runat="server" Text="APP-2026-001" /></span>
                        </div>
                        <div class="action-bar-right">
                            <asp:Button ID="btnConfirmAdmissionLetter" runat="server" Text="Confirm Admission &amp; Enroll Student" Visible="false"
                                CssClass="btn btn-success btn-sm fw-semibold" OnClick="btnConfirmAdmissionLetter_Click" CausesValidation="false"
                                OnClientClick="return confirm('Confirm final admission and create active Student enrollment?');" />
                            <button type="button" class="btn btn-secondary" onclick="window.print()"><i class="fas fa-print"></i> Print / Save PDF</button>
                        </div>
                    </div>

                    <!-- Letter -->
                    <div class="letter-container">
                        <div class="watermark"><asp:Literal ID="litWatermark" runat="server" Text="APPROVED" /></div>

                        <!-- Letter Header -->
                        <div class="letter-header">
                            <div class="institution-logo"><i class="fas fa-graduation-cap"></i></div>
                            <h1 class="institution-name">National Institute of Technology & Management</h1>
                            <p class="institution-tagline">Excellence in Education Since 1985</p>
                            <p class="institution-address">University Campus, Sector 62, Mumbai, Maharashtra — 400001 | www.nitm.edu.in</p>
                        </div>

                        <!-- Letter Body -->
                        <div class="letter-body">
                            <div class="letter-ref">
                                <div>
                                    <strong>Ref:</strong> <asp:Literal ID="litRefNo" runat="server" Text="NITM/ADM/2026/001" /><br>
                                    <strong>Date:</strong> <asp:Literal ID="litLetterDate" runat="server" Text="Today" />
                                </div>
                                <div style="text-align:right">
                                    <strong>Academic Year:</strong> <asp:Literal ID="litAcademicYear" runat="server" Text="2026-2027" /><br>
                                    <strong>Application ID:</strong> <asp:Literal ID="litAppId" runat="server" Text="APP-2026-001" />
                                </div>
                            </div>

                            <div class="letter-title">
                                <h2>Letter of Admission</h2>
                                <div class="letter-title-line"></div>
                            </div>

                            <p class="letter-greeting">
                                <strong>Dear <asp:Literal ID="litGreetingName" runat="server" Text="Applicant" />,</strong>
                            </p>

                            <p class="letter-text">
                                We are pleased to inform you that your application for admission to the <strong><asp:Literal ID="litProgramText" runat="server" Text="Applied Program" /></strong> program at the National Institute of Technology & Management has been <strong style="color:var(--success)">APPROVED</strong>.
                            </p>

                            <p class="letter-text">
                                After careful evaluation of your academic credentials, entrance examination scores, and overall profile, the Admissions Committee has decided to offer you a seat in the upcoming academic session. We congratulate you on this achievement and welcome you to our esteemed institution.
                            </p>

                            <table class="admission-details-table">
                                <tr><td>Student Name</td><td><asp:Literal ID="litStudentName" runat="server" Text="Student Name" /></td></tr>
                                <tr><td>Program</td><td><asp:Literal ID="litProgram" runat="server" Text="Program" /></td></tr>
                                <tr><td>Course Code</td><td><asp:Literal ID="litCourseCode" runat="server" Text="Code" /></td></tr>
                                <tr><td>Duration</td><td><asp:Literal ID="litDuration" runat="server" Text="3 Years" /></td></tr>
                                <tr><td>Academic Session</td><td><asp:Literal ID="litSession" runat="server" Text="2026-2027" /></td></tr>
                                <tr><td>Admission Category</td><td>General Merit</td></tr>
                                <tr><td>Scholarship Awarded</td><td>Merit Scholarship Considered</td></tr>
                                <tr><td>Enrollment / Student No</td><td><asp:Literal ID="litEnrollmentNo" runat="server" Text="STU-2026-001" /></td></tr>
                                <tr><td>Total Tuition Fee</td><td><strong><asp:Literal ID="litTotalFee" runat="server" Text="₹0.00" /></strong></td></tr>
                                <tr><td>Fee Payment Deadline</td><td><strong style="color:var(--danger)"><asp:Literal ID="litFeeDeadline" runat="server" Text="Within 15 Days" /></strong></td></tr>
                                <tr><td>Program Start Date</td><td><strong>July 15, 2026</strong></td></tr>
                            </table>

                            <div class="letter-instructions">
                                <h4><i class="fas fa-info-circle"></i> Important Instructions</h4>
                                <ol>
                                    <li>Please complete the fee payment before <strong><asp:Literal ID="litInstrFeeDeadline" runat="server" Text="15 days from offer" /></strong> to confirm your admission.</li>
                                    <li>Submit all original documents for physical verification at the Admissions Office within <strong>7 days</strong> of the program start date.</li>
                                    <li>Report to the campus on <strong><asp:Literal ID="litOrientationDate" runat="server" Text="July 10, 2026" /></strong> for the Orientation Program.</li>
                                    <li>The academic session begins on <strong><asp:Literal ID="litProgramStartDate" runat="server" Text="July 15, 2026" /></strong>. Attendance from Day 1 is mandatory.</li>
                                    <li>Bring the following original documents during reporting:
                                        <ul style="margin-top:6px">
                                            <li>This Admission Letter (printed)</li>
                                            <li>All academic marksheets and certificates</li>
                                            <li>Photo ID proof (Aadhaar / Passport)</li>
                                            <li>6 passport-size photographs</li>
                                            <li>Fee payment receipt</li>
                                        </ul>
                                    </li>
                                </ol>
                            </div>

                            <p class="letter-text">
                                We are confident that you will make the most of this opportunity and contribute positively to the academic community at NITM. Should you have any questions, please do not hesitate to contact our Admissions Office at <strong>admissions@nitm.edu.in</strong> or call <strong>+91 22 1234 5678</strong>.
                            </p>

                            <div class="letter-closing">
                                <p>We look forward to welcoming you to our campus.</p>
                                <p style="margin-top:8px">With warm regards,</p>
                            </div>

                            <div class="signature-area">
                                <div class="signature-block">
                                    <div class="signature-line"></div>
                                    <p class="signature-name">Dr. Ramesh Kumar</p>
                                    <p class="signature-title">Dean of Admissions</p>
                                    <p class="signature-title">NITM, Mumbai</p>
                                </div>
                                <div class="signature-block">
                                    <div class="signature-line"></div>
                                    <p class="signature-name">Prof. Anita Desai</p>
                                    <p class="signature-title">Director</p>
                                    <p class="signature-title">NITM, Mumbai</p>
                                </div>
                            </div>
                        </div>

                        <!-- Letter Footer -->
                        <div class="letter-footer">
                            <div>
                                <p class="letter-footer-text">This is a computer-generated document and does not require a physical signature.</p>
                                <p class="letter-footer-text">Verification: Visit nitm.edu.in/verify with code <strong><asp:Literal ID="litVerifyCode" runat="server" Text="EDU-ADM-2026-VRF" /></strong></p>
                                <p class="letter-footer-text">Generated on December 16, 2024 at 4:30 PM IST</p>
                            </div>
                            <div class="letter-qr">
                                <div>
                                    <i class="fas fa-qrcode" style="font-size:32px;display:block;margin-bottom:4px"></i>
                                    Scan to verify
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
</form>
</asp:Content>
