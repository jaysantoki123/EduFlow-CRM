<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Document_Verification.aspx.cs" Inherits="EduFlow.Admission_Manager.Document_Verification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Document Verification | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .verification-layout {
            display: grid;
            grid-template-columns: 360px 1fr;
            gap: var(--spacing-lg);
        }

        /* Document List Panel */
        .doc-list-panel {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            position: sticky;
            top: 96px;
            max-height: calc(100vh - 120px);
            overflow-y: auto;
        }

        .doc-list-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
        }

        .doc-list-title {
            font-size: 18px;
            font-weight: 600;
            margin: 0 0 4px 0;
        }

        .doc-list-sub {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .doc-progress-bar {
            margin-top: var(--spacing-md);
        }

        .doc-progress-text {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            margin-bottom: 6px;
        }

        .doc-progress-track {
            height: 8px;
            background: var(--border-subtle);
            border-radius: 4px;
            overflow: hidden;
        }

        .doc-progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--primary), var(--success));
            border-radius: 4px;
            transition: width 0.3s;
        }

        .doc-list-body {
            padding: var(--spacing-sm);
        }

        .doc-list-item {
            display: flex;
            align-items: center;
            gap: var(--spacing-sm);
            padding: var(--spacing-md);
            border-radius: var(--radius-lg);
            cursor: pointer;
            transition: all 0.2s ease;
            border: 2px solid transparent;
        }

            .doc-list-item:hover {
                background: var(--surface-container-low);
            }

            .doc-list-item.active {
                background: rgba(79,70,229,0.05);
                border-color: var(--primary);
            }

        .doc-list-icon {
            width: 40px;
            height: 40px;
            border-radius: var(--radius-lg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            flex-shrink: 0;
        }

            .doc-list-icon.pdf {
                background: rgba(239,68,68,0.1);
                color: var(--danger);
            }

            .doc-list-icon.image {
                background: rgba(0,81,213,0.1);
                color: var(--info);
            }

        .doc-list-info {
            flex: 1;
        }

        .doc-list-name {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .doc-list-meta {
            font-size: 11px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .doc-list-status {
            flex-shrink: 0;
        }

        .doc-status-icon {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
        }

            .doc-status-icon.verified {
                background: var(--success);
                color: white;
            }

            .doc-status-icon.pending {
                background: var(--warning);
                color: white;
            }

            .doc-status-icon.rejected {
                background: var(--danger);
                color: white;
            }

        /* Document Preview Panel */
        .doc-preview-panel {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .preview-toolbar {
            padding: var(--spacing-md) var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .preview-doc-name {
            font-size: 16px;
            font-weight: 600;
            color: var(--on-surface);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .preview-toolbar-actions {
            display: flex;
            gap: var(--spacing-sm);
        }

        .toolbar-btn {
            width: 36px;
            height: 36px;
            border: 1px solid var(--border-subtle);
            background: white;
            border-radius: var(--radius-md);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            color: var(--on-surface-variant);
        }

            .toolbar-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        .preview-area {
            background: #f0f0f0;
            min-height: 500px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: var(--spacing-lg);
        }

        .preview-placeholder {
            text-align: center;
            color: var(--on-surface-variant);
        }

            .preview-placeholder i {
                font-size: 80px;
                color: var(--outline-variant);
                margin-bottom: var(--spacing-md);
            }

            .preview-placeholder p {
                font-size: 16px;
                font-weight: 500;
                margin: 0 0 4px 0;
            }

            .preview-placeholder span {
                font-size: 13px;
            }

        .doc-image-preview {
            max-width: 100%;
            max-height: 500px;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
        }

        /* Verification Form */
        .verification-form {
            padding: var(--spacing-xl);
            border-top: 1px solid var(--border-subtle);
        }

        .verification-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--on-surface);
        }

        .verify-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .verify-option {
            border: 2px solid var(--border-subtle);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

            .verify-option:hover {
                border-color: var(--primary);
            }

            .verify-option.selected.approve {
                border-color: var(--success);
                background: rgba(34,197,94,0.05);
            }

            .verify-option.selected.reject {
                border-color: var(--danger);
                background: rgba(239,68,68,0.05);
            }

            .verify-option.selected.reupload {
                border-color: var(--warning);
                background: rgba(245,158,11,0.05);
            }

        .verify-option-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin: 0 auto var(--spacing-sm);
        }

        .verify-option.approve .verify-option-icon {
            background: rgba(34,197,94,0.1);
            color: var(--success);
        }

        .verify-option.reject .verify-option-icon {
            background: rgba(239,68,68,0.1);
            color: var(--danger);
        }

        .verify-option.reupload .verify-option-icon {
            background: rgba(245,158,11,0.1);
            color: var(--warning);
        }

        .verify-option-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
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

        .form-control, .form-select {
            height: 48px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 12px 16px;
            font-size: 14px;
            background: white;
            width: 100%;
        }

            .form-control:focus, .form-select:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79,70,229,0.1);
            }

        textarea.form-control {
            height: 100px;
            resize: vertical;
        }

        .verify-actions {
            display: flex;
            gap: var(--spacing-md);
            justify-content: flex-end;
        }

        /* Info Alert */
        .info-alert {
            background: rgba(79,70,229,0.05);
            border: 1px solid rgba(79,70,229,0.2);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: flex-start;
            gap: 12px;
        }

            .info-alert i {
                color: var(--primary);
                font-size: 20px;
                margin-top: 2px;
            }

        .info-alert-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--primary);
            margin: 0 0 4px 0;
        }

        .info-alert-text {
            font-size: 13px;
            color: var(--on-surface);
            margin: 0;
        }

        @media (max-width: 1024px) {
            .verification-layout {
                grid-template-columns: 1fr;
            }

            .doc-list-panel {
                position: static;
                max-height: 400px;
            }
        }

        @media (max-width: 768px) {
            .verify-options {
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
    <form id="form1" runat="server">
        <main class="main-content" id="mainContent">
            <header class="topbar">
                <div class="topbar-search"><i class="fas fa-search"></i>
                    <input type="text" placeholder="Search applications, students..." /></div>
            </header>
            <div class="content-area">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h1 class="headline-lg mb-1">Document Verification</h1>
                        <p class="text-muted">Priya Sharma - #APP-2024-0090 - MBA Finance</p>
                    </div>
                    <a href="<%= ResolveUrl("~/Admission-Manager/Application-Details.aspx") %>" class="btn btn-secondary"><i class="fas fa-arrow-left"></i>Back to Application</a>
                </div>
                <div class="info-alert"><i class="fas fa-info-circle"></i>
                    <div>
                        <p class="info-alert-title">Verification Guide</p>
                        <p class="info-alert-text">Review each document carefully. Verify authenticity, check legibility, and ensure required information is present. Mark each document Approved, Rejected, or Request Re-upload.</p>
                    </div>
                </div>
                <div class="verification-layout">
                    <div class="doc-list-panel">
                        <div class="doc-list-header">
                            <h3 class="doc-list-title">Documents (8)</h3>
                            <p class="doc-list-sub">5 verified - 3 pending</p>
                            <div class="doc-progress-bar">
                                <div class="doc-progress-text"><span>Verification Progress</span><span>62%</span></div>
                                <div class="doc-progress-track">
                                    <div class="doc-progress-fill" style="width: 62%"></div>
                                </div>
                            </div>
                        </div>
                        <div class="doc-list-body" id="docList">
                            <div class="doc-list-item active" data-doc="1">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">10th Marksheet</p>
                                    <p class="doc-list-meta">PDF - 2.4 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon verified"><i class="fas fa-check"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="2">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">12th Marksheet</p>
                                    <p class="doc-list-meta">PDF - 2.1 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon verified"><i class="fas fa-check"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="3">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">Graduation Certificate</p>
                                    <p class="doc-list-meta">PDF - 3.2 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon verified"><i class="fas fa-check"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="4">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">CAT Scorecard</p>
                                    <p class="doc-list-meta">PDF - 1.5 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon pending"><i class="fas fa-clock"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="5">
                                <div class="doc-list-icon image"><i class="fas fa-file-image"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">Passport Photo</p>
                                    <p class="doc-list-meta">JPG - 800 KB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon pending"><i class="fas fa-clock"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="6">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">Aadhar Card</p>
                                    <p class="doc-list-meta">PDF - 1.2 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon verified"><i class="fas fa-check"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="7">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">Experience Letter</p>
                                    <p class="doc-list-meta">PDF - 1.8 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon pending"><i class="fas fa-clock"></i></div>
                                </div>
                            </div>
                            <div class="doc-list-item" data-doc="8">
                                <div class="doc-list-icon pdf"><i class="fas fa-file-pdf"></i></div>
                                <div class="doc-list-info">
                                    <p class="doc-list-name">Transfer Certificate</p>
                                    <p class="doc-list-meta">PDF - 1.6 MB</p>
                                </div>
                                <div class="doc-list-status">
                                    <div class="doc-status-icon verified"><i class="fas fa-check"></i></div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="doc-preview-panel">
                        <div class="preview-toolbar">
                            <div class="preview-doc-name"><i class="fas fa-file-pdf" style="color: var(--danger)"></i><span id="currentDocName">10th Marksheet</span></div>
                           
                        </div>
                        <div class="preview-area" id="previewArea">
                            <div class="preview-placeholder"><i class="fas fa-file-pdf"></i>
                                <p>10th Standard Marksheet</p>
                                <span>Uploaded on Dec 14, 2024 - PDF 2.4 MB</span><div style="margin-top: var(--spacing-lg); padding: var(--spacing-lg); background: white; border-radius: var(--radius-lg); max-width: 500px">
                                    <table style="width: 100%; font-size: 13px; text-align: left">
                                        <tr>
                                            <td>Student Name</td>
                                            <td>Priya Sharma</td>
                                        </tr>
                                        <tr>
                                            <td>Board</td>
                                            <td>CBSE</td>
                                        </tr>
                                        <tr>
                                            <td>Year</td>
                                            <td>2017</td>
                                        </tr>
                                        <tr>
                                            <td>Percentage</td>
                                            <td>88.4%</td>
                                        </tr>
                                        <tr>
                                            <td>Roll Number</td>
                                            <td>CBSE/2017/98765</td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </div>
                        <div class="verification-form">
                            <h4 class="verification-title"><i class="fas fa-clipboard-check"></i>Verify This Document</h4>
                            <asp:HiddenField ID="verificationAction" runat="server" ClientIDMode="Static" />
                            <asp:CustomValidator ID="cvVerificationAction" runat="server" ValidationGroup="verifyGroup" OnServerValidate="cvVerificationAction_ServerValidate" ClientValidationFunction="validateVerificationAction" ErrorMessage="Please select Approve, Reject, or Re-upload." CssClass="text-danger validation-error" Display="Dynamic" />
                            <div class="verify-options" id="verifyOptions">
                                <div class="verify-option approve" data-action="approve" tabindex="0" role="button">
                                    <div class="verify-option-icon"><i class="fas fa-check-circle"></i></div>
                                    <p class="verify-option-title">Approve</p>
                                </div>
                                <div class="verify-option reject" data-action="reject" tabindex="0" role="button">
                                    <div class="verify-option-icon"><i class="fas fa-times-circle"></i></div>
                                    <p class="verify-option-title">Reject</p>
                                </div>
                                <div class="verify-option reupload" data-action="reupload" tabindex="0" role="button">
                                    <div class="verify-option-icon"><i class="fas fa-redo"></i></div>
                                    <p class="verify-option-title">Re-upload</p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Verification Checklist</label><div class="d-flex flex-column gap-2">
                                            <asp:CheckBox ID="chkLegible" runat="server" Text="Document is legible" />
                                            <asp:CheckBox ID="chkNameMatches" runat="server" Text="Name matches application" />
                                            <asp:CheckBox ID="chkNoTampering" runat="server" Text="No signs of tampering" />
                                            <asp:CheckBox ID="chkOfficialSeal" runat="server" Text="Official seal/stamp visible" />
                                        </div>
                                        <asp:CustomValidator ID="cvChecklist" runat="server" ValidationGroup="verifyGroup" OnServerValidate="cvChecklist_ServerValidate" ErrorMessage="Confirm all verification checklist items." CssClass="text-danger validation-error" Display="Dynamic" />
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label" for="rejectionReason">Rejection Reason (required when rejecting)</label>
                                        <asp:DropDownList ID="rejectionReason" runat="server" ClientIDMode="Static" CssClass="form-select">
                                            <asp:ListItem Value="">Select reason...</asp:ListItem>
                                            <asp:ListItem Value="Document is blurry / not readable">Document is blurry / not readable</asp:ListItem>
                                            <asp:ListItem Value="Name mismatch">Name mismatch</asp:ListItem>
                                            <asp:ListItem Value="Expired document">Expired document</asp:ListItem>
                                            <asp:ListItem Value="Suspected tampering">Suspected tampering</asp:ListItem>
                                            <asp:ListItem Value="Wrong document uploaded">Wrong document uploaded</asp:ListItem>
                                            <asp:ListItem Value="Missing stamp / seal">Missing stamp / seal</asp:ListItem>
                                            <asp:ListItem Value="Other">Other</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:CustomValidator ID="cvRejectionReason" runat="server" ValidationGroup="verifyGroup" OnServerValidate="cvRejectionReason_ServerValidate" ClientValidationFunction="validateRejectionReason" ErrorMessage="Please select a rejection reason." CssClass="text-danger validation-error" Display="Dynamic" />
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="form-label required" for="verificationComments">Verification Notes</label>
                                <asp:TextBox ID="verificationComments" runat="server" ClientIDMode="Static" TextMode="MultiLine" Rows="4" MaxLength="1000" CssClass="form-control" placeholder="Add comments or observations..." />
                                <asp:RequiredFieldValidator ID="rfvVerificationComments" runat="server" ControlToValidate="verificationComments" ValidationGroup="verifyGroup" ErrorMessage="Please enter verification notes." CssClass="text-danger validation-error" Display="Dynamic" />
                                <asp:RegularExpressionValidator ID="revVerificationComments" runat="server" ControlToValidate="verificationComments" ValidationGroup="verifyGroup" ValidationExpression="^[\s\S]{1,1000}$" ErrorMessage="Verification notes must be no longer than 1,000 characters." CssClass="text-danger validation-error" Display="Dynamic" />
                            </div>
                            <div class="verify-actions">
                                <asp:Button ID="saveVerifyBtn" runat="server" Text="Save &amp; Next Document" CssClass="btn btn-primary" ValidationGroup="verifyGroup" CausesValidation="true" OnClick="saveVerifyBtn_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <style>
        .validation-error {
            display: block;
            margin-top: 5px;
            font-size: 13px;
            color: #dc3545
        }
    </style>
    <script type="text/javascript">
(function(){
 var options=document.querySelectorAll("#verifyOptions .verify-option");
 var actionField=document.getElementById("verificationAction");
 function selectAction(option){
  options.forEach(function(item){item.classList.remove("selected");});
  option.classList.add("selected");
  actionField.value=option.getAttribute("data-action")||"";
 }
 options.forEach(function(option){
  option.addEventListener("click",function(){selectAction(option);});
  option.addEventListener("keydown",function(event){
   if(event.key==="Enter"||event.key===" "){event.preventDefault();selectAction(option);}
  });
 });
})();
function validateVerificationAction(sender,args){
 var field=document.getElementById("verificationAction");
 args.IsValid=!!field&&["approve","reject","reupload"].indexOf(field.value)>=0;
}
function validateRejectionReason(sender,args){
 var action=document.getElementById("verificationAction").value;
 var reason=document.getElementById("rejectionReason").value;
 args.IsValid=action!=="reject"||!!reason;
}
    </script>
  
</asp:Content>
