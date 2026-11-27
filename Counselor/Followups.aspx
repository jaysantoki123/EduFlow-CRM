<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Followups.aspx.cs" Inherits="EduFlow.Counselor.Followups" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .followup-card-counselor {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-md);
            transition: all 0.3s ease;
        }

            .followup-card-counselor:hover {
                transform: translateY(-3px);
                box-shadow: var(--shadow-lg);
            }

        .priority-indicator {
            width: 8px;
            height: 100%;
            position: absolute;
            left: 0;
            top: 0;
            border-radius: 4px 0 0 4px;
        }

            .priority-indicator.high {
                background: var(--danger);
            }

            .priority-indicator.medium {
                background: var(--warning);
            }

            .priority-indicator.low {
                background: var(--success);
            }

        .history-timeline {
            position: relative;
            padding-left: 24px;
            margin-top: 16px;
            border-left: 2px solid var(--border-subtle);
        }

        .history-item {
            position: relative;
            margin-bottom: 12px;
        }

            .history-item::before {
                content: '';
                position: absolute;
                left: -29px;
                top: 4px;
                width: 12px;
                height: 12px;
                border-radius: 50%;
                background: var(--primary);
                border: 2px solid white;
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
                    <input type="text" placeholder="Search follow-ups...">
                </div>
            </div>
        </header>

        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">My Follow-ups</h1>
                    <p class="text-muted mb-0">Track daily student follow-ups, interaction history, and progress updates.</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="<%: ResolveUrl("~/Counselor/Counseling_Calendar.aspx") %>" class="btn btn-outline-primary">
                        <i class="fas fa-calendar-alt me-1"></i>Calendar View
                    </a>
                    <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#scheduleFollowupModal">
                        <i class="fas fa-calendar-plus me-1"></i>Schedule Next Follow-up
                    </button>
                </div>
            </div>

            <!-- Status Filter Badges -->
            <div class="d-flex border-bottom mb-4 bg-white p-2 rounded-3 shadow-sm flex-wrap gap-2">
                <asp:Button ID="btnTabAll" runat="server" CssClass="btn btn-sm btn-primary" Text="All (0)" OnClick="FilterTab_Click" CommandArgument="" CausesValidation="false" />
                <asp:Button ID="btnTabOverdue" runat="server" CssClass="btn btn-sm btn-outline-danger" Text="Overdue (0)" OnClick="FilterTab_Click" CommandArgument="Overdue" CausesValidation="false" />
                <asp:Button ID="btnTabPending" runat="server" CssClass="btn btn-sm btn-outline-secondary" Text="Pending (0)" OnClick="FilterTab_Click" CommandArgument="Pending" CausesValidation="false" />
                <asp:Button ID="btnTabCompleted" runat="server" CssClass="btn btn-sm btn-outline-success" Text="Completed (0)" OnClick="FilterTab_Click" CommandArgument="Completed" CausesValidation="false" />
            </div>

            <asp:HiddenField ID="hfActiveFollowupId" runat="server" ClientIDMode="Static" />
            <asp:HiddenField ID="hfActiveInquiryId" runat="server" ClientIDMode="Static" />

            <!-- Follow-up Cards List -->
            <div class="row g-3">
                <asp:Repeater ID="rptFollowups" runat="server" OnItemCommand="rptFollowups_ItemCommand">
                    <ItemTemplate>
                        <div class="col-12">
                            <div class="followup-card-counselor position-relative ps-4">
                                <div class='priority-indicator <%# Convert.ToString(Eval("priority")).ToLowerInvariant() %>'></div>
                                <div class="d-flex justify-content-between align-items-start flex-wrap gap-3 mb-2">
                                    <div>
                                        <h5 class="mb-1">
                                            <%# Eval("contact_name") %>
                                            <span class='badge <%# string.Equals(Convert.ToString(Eval("priority")), "High", StringComparison.OrdinalIgnoreCase) ? "bg-danger" : (string.Equals(Convert.ToString(Eval("priority")), "Medium", StringComparison.OrdinalIgnoreCase) ? "bg-warning text-dark" : "bg-success") %> ms-2'><%# Eval("priority") %> Priority</span>
                                        </h5>
                                        <p class="text-muted small mb-0"><i class="fas fa-book me-1"></i><%# Eval("course_name") %> | <i class="fas fa-phone me-1"></i><%# Eval("contact_phone") %> | Subject: <%# Eval("subject") %></p>
                                    </div>
                                    <div class="text-end">
                                        <span class='badge <%# string.Equals(Convert.ToString(Eval("status")), "Completed", StringComparison.OrdinalIgnoreCase) ? "bg-success" : "bg-warning text-dark" %> px-3 py-2 rounded-pill'>
                                            <i class="fas fa-clock me-1"></i><%# Eval("followup_type") %> • <%# FormatDate(Eval("followup_date")) %> (<%# Eval("status") %>)
                                        </span>
                                    </div>
                                </div>

                                <div class="history-timeline">
                                    <div class="history-item">
                                        <span class="fw-semibold text-dark">Task Description:</span> <%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("description"))) ? "—" : Server.HtmlEncode(Convert.ToString(Eval("description"))) %>
                                    </div>
                                    <div class="history-item">
                                        <span class="fw-semibold text-dark">Latest Outcome / Note:</span> <%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("outcome"))) ? "No interaction outcome recorded yet." : Server.HtmlEncode(Convert.ToString(Eval("outcome"))) %>
                                    </div>
                                </div>

                                <div class="d-flex justify-content-end gap-2 mt-3 flex-wrap">
                                    <button type="button" class="btn btn-sm btn-outline-primary" data-bs-toggle="modal" data-bs-target="#addNoteModal" onclick='setActiveFollowup(<%# Eval("id") %>, <%# Eval("inquiry_id") != DBNull.Value ? Eval("inquiry_id") : 0 %>)'><i class="fas fa-edit me-1"></i>Add Follow-up Note</button>
                                    <button type="button" class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#updateProgressModal" onclick='setActiveFollowup(<%# Eval("id") %>, <%# Eval("inquiry_id") != DBNull.Value ? Eval("inquiry_id") : 0 %>)'><i class="fas fa-tasks me-1"></i>Update Progress Stage</button>
                                    <asp:LinkButton ID="btnCompleteFollowup" runat="server" CssClass="btn btn-sm btn-success" CommandName="CompleteFollowup" CommandArgument='<%# Eval("id") %>' Visible='<%# !string.Equals(Convert.ToString(Eval("status")), "Completed", StringComparison.OrdinalIgnoreCase) %>' CausesValidation="false">
                                        <i class="fas fa-check me-1"></i>Mark Completed
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:Panel ID="pnlNoFollowups" runat="server" Visible="false" CssClass="col-12">
                    <div class="followup-card-counselor text-center text-muted py-4">
                        No follow-ups found for this filter.
                    </div>
                </asp:Panel>
            </div>
        </div>
    </main>

    <!-- Add Note Modal -->
    
        <div class="modal fade" id="addNoteModal" tabindex="-1" aria-labelledby="addNoteModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title" id="addNoteModalLabel">
                            <i class="fas fa-edit text-primary me-2"></i>
                            Add Follow-up Interaction Note
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body">
                       

                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="ddlInteractionChannel">Interaction Channel</label>

                            <asp:DropDownList
                                ID="ddlInteractionChannel"
                                runat="server"
                                ClientIDMode="Static"
                                CssClass="form-select">
                                <asp:ListItem Value="">-- Select Interaction Channel --</asp:ListItem>
                                <asp:ListItem Value="PhoneCall">Phone Call</asp:ListItem>
                                <asp:ListItem Value="WhatsApp">WhatsApp Message</asp:ListItem>
                                <asp:ListItem Value="Email">Email</asp:ListItem>
                                <asp:ListItem Value="InPerson">In-Person Visit</asp:ListItem>
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator
                                ID="rfvInteractionChannel"
                                runat="server"
                                ControlToValidate="ddlInteractionChannel"
                                InitialValue=""
                                ValidationGroup="AddNote"
                                ErrorMessage="Please select an interaction channel."
                                CssClass="text-danger small"
                                Display="Dynamic" />

                            <asp:RegularExpressionValidator
                                ID="revInteractionChannel"
                                runat="server"
                                ControlToValidate="ddlInteractionChannel"
                                ValidationGroup="AddNote"
                                ValidationExpression="^(PhoneCall|WhatsApp|Email|InPerson)$"
                                ErrorMessage="Select a valid interaction channel."
                                CssClass="text-danger small"
                                Display="Dynamic" />

                            <asp:CustomValidator
                                ID="cvInteractionChannel"
                                runat="server"
                                ControlToValidate="ddlInteractionChannel"
                                ValidationGroup="AddNote"
                                OnServerValidate="cvInteractionChannel_ServerValidate"
                                ValidateEmptyText="true"
                                ErrorMessage="The selected interaction channel is not allowed."
                                CssClass="text-danger small"
                                Display="Dynamic" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="txtInteractionOutcome">Call / Message Outcome</label>

                            <asp:TextBox
                                ID="txtInteractionOutcome"
                                runat="server"
                                ClientIDMode="Static"
                                CssClass="form-control"
                                TextMode="MultiLine"
                                Rows="3"
                                MaxLength="1000"
                                placeholder="Enter conversation details, student objections, or interest level..." />

                            <asp:RequiredFieldValidator
                                ID="rfvInteractionOutcome"
                                runat="server"
                                ControlToValidate="txtInteractionOutcome"
                                ValidationGroup="AddNote"
                                ErrorMessage="Interaction outcome is required."
                                CssClass="text-danger small"
                                Display="Dynamic" />

                            <asp:RegularExpressionValidator
                                ID="revInteractionOutcome"
                                runat="server"
                                ControlToValidate="txtInteractionOutcome"
                                ValidationGroup="AddNote"
                                ValidationExpression="^[\s\S]{5,1000}$"
                                ErrorMessage="Interaction outcome must be between 5 and 1000 characters."
                                CssClass="text-danger small"
                                Display="Dynamic" />

                            <asp:CustomValidator
                                ID="cvInteractionOutcome"
                                runat="server"
                                ControlToValidate="txtInteractionOutcome"
                                ValidationGroup="AddNote"
                                OnServerValidate="cvInteractionOutcome_ServerValidate"
                                ValidateEmptyText="true"
                                ErrorMessage="Interaction outcome cannot contain only whitespace."
                                CssClass="text-danger small"
                                Display="Dynamic" />
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>

                        <asp:Button
                            ID="btnSaveNote"
                            runat="server"
                            Text="Save Note"
                            CssClass="btn btn-primary"
                            ValidationGroup="AddNote"
                            CausesValidation="true"
                            OnClick="btnSaveNote_Click" />
                    </div>

                </div>
            </div>
        </div>
    

    
        <!-- Update Progress Modal -->
        <div class="modal fade" id="updateProgressModal" tabindex="-1" aria-labelledby="updateProgressModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title" id="updateProgressModalLabel">
                            <i class="fas fa-tasks text-warning me-2"></i>
                            Update Student Lead Progress
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body">
                     
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="ddlLeadStage">Lead Stage</label>

                            <asp:DropDownList
                                ID="ddlLeadStage"
                                runat="server"
                                ClientIDMode="Static"
                                CssClass="form-select">
                                <asp:ListItem Value="">-- Select Lead Stage --</asp:ListItem>
                                <asp:ListItem Value="Interested">Interested (Engaged in Counseling)</asp:ListItem>
                                <asp:ListItem Value="ApplicationSubmitted">Application Submitted</asp:ListItem>
                                <asp:ListItem Value="DocumentsVerificationPending">Documents Verification Pending</asp:ListItem>
                                <asp:ListItem Value="FeePaymentPending">Fee Payment Pending</asp:ListItem>
                                <asp:ListItem Value="Admitted">Admitted</asp:ListItem>
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator
                                ID="rfvLeadStage"
                                runat="server"
                                ControlToValidate="ddlLeadStage"
                                InitialValue=""
                                ValidationGroup="UpdateProgress"
                                ErrorMessage="Please select a lead stage."
                                CssClass="text-danger small"
                                Display="Dynamic" />

                            <asp:RegularExpressionValidator
                                ID="revLeadStage"
                                runat="server"
                                ControlToValidate="ddlLeadStage"
                                ValidationGroup="UpdateProgress"
                                ValidationExpression="^(Interested|ApplicationSubmitted|DocumentsVerificationPending|FeePaymentPending|Admitted)$"
                                ErrorMessage="Select a valid lead stage."
                                CssClass="text-danger small"
                                Display="Dynamic" />

                            <asp:CustomValidator
                                ID="cvLeadStage"
                                runat="server"
                                ControlToValidate="ddlLeadStage"
                                ValidationGroup="UpdateProgress"
                                OnServerValidate="cvLeadStage_ServerValidate"
                                ValidateEmptyText="true"
                                ErrorMessage="The selected lead stage is not allowed."
                                CssClass="text-danger small"
                                Display="Dynamic" />
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>

                        <asp:Button
                            ID="btnUpdateStage"
                            runat="server"
                            Text="Update Stage"
                            CssClass="btn btn-warning text-dark"
                            ValidationGroup="UpdateProgress"
                            CausesValidation="true"
                            OnClick="btnUpdateStage_Click" />
                    </div>

                </div>
            </div>
        </div>
    

    <!-- Schedule Followup Modal -->
    
        <div class="modal fade" id="scheduleFollowupModal" tabindex="-1" aria-labelledby="scheduleFollowupModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title" id="scheduleFollowupModalLabel">
                            <i class="fas fa-calendar-plus text-primary me-2"></i>
                            Schedule Next Follow-up
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body">

                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="ddlStudent">Select Student</label>
                            <asp:DropDownList
                                ID="ddlStudent"
                                runat="server"
                                ClientIDMode="Static"
                                CssClass="form-select">
                                <asp:ListItem Value="">-- Select Student --</asp:ListItem>
                                <asp:ListItem Value="1">Anjali Sharma (BCA)</asp:ListItem>
                                <asp:ListItem Value="2">Rahul Deshmukh (B.Tech CSE)</asp:ListItem>
                                <asp:ListItem Value="3">Neha Patel (B.Tech CSE)</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator
                                ID="rfvStudent"
                                runat="server"
                                ControlToValidate="ddlStudent"
                                InitialValue=""
                                ValidationGroup="ScheduleFollowup"
                                ErrorMessage="Please select a student."
                                CssClass="text-danger small"
                                Display="Dynamic" />
                            <asp:CustomValidator
                                ID="cvStudent"
                                runat="server"
                                ControlToValidate="ddlStudent"
                                ValidationGroup="ScheduleFollowup"
                                OnServerValidate="cvStudent_ServerValidate"
                                ValidateEmptyText="true"
                                ErrorMessage="Select a valid student from the list."
                                CssClass="text-danger small"
                                Display="Dynamic" />
                        </div>

                        <div class="row g-2 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold" for="ddlFollowupType">Follow-up Type</label>
                                <asp:DropDownList ID="ddlFollowupType" runat="server" ClientIDMode="Static" CssClass="form-select">
                                    <asp:ListItem Value="Phone Call">Phone Call</asp:ListItem>
                                    <asp:ListItem Value="WhatsApp">WhatsApp</asp:ListItem>
                                    <asp:ListItem Value="Email">Email</asp:ListItem>
                                    <asp:ListItem Value="Office Visit">Office Visit</asp:ListItem>
                                    <asp:ListItem Value="Meeting">Meeting</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold" for="ddlFollowupPriority">Priority</label>
                                <asp:DropDownList ID="ddlFollowupPriority" runat="server" ClientIDMode="Static" CssClass="form-select">
                                    <asp:ListItem Value="High">High</asp:ListItem>
                                    <asp:ListItem Value="Medium" Selected="True">Medium</asp:ListItem>
                                    <asp:ListItem Value="Low">Low</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="txtFollowupSubject">Subject</label>
                            <asp:TextBox ID="txtFollowupSubject" runat="server" ClientIDMode="Static" CssClass="form-control" MaxLength="150" placeholder="e.g., Discuss fee installment / document reminder" />
                        </div>

                        <div class="row g-2 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold" for="txtFollowupDate">Date</label>
                                <asp:TextBox
                                    ID="txtFollowupDate"
                                    runat="server"
                                    ClientIDMode="Static"
                                    CssClass="form-control"
                                    TextMode="Date" />
                                <asp:RequiredFieldValidator
                                    ID="rfvFollowupDate"
                                    runat="server"
                                    ControlToValidate="txtFollowupDate"
                                    ValidationGroup="ScheduleFollowup"
                                    ErrorMessage="Follow-up date is required."
                                    CssClass="text-danger small"
                                    Display="Dynamic" />
                                <asp:RegularExpressionValidator
                                    ID="revFollowupDate"
                                    runat="server"
                                    ControlToValidate="txtFollowupDate"
                                    ValidationGroup="ScheduleFollowup"
                                    ValidationExpression="^\d{4}-\d{2}-\d{2}$"
                                    ErrorMessage="Enter a valid date."
                                    CssClass="text-danger small"
                                    Display="Dynamic" />
                                <asp:CustomValidator
                                    ID="cvFollowupDate"
                                    runat="server"
                                    ControlToValidate="txtFollowupDate"
                                    ValidationGroup="ScheduleFollowup"
                                    OnServerValidate="cvFollowupDate_ServerValidate"
                                    ValidateEmptyText="true"
                                    ErrorMessage="Follow-up date cannot be in the past."
                                    CssClass="text-danger small"
                                    Display="Dynamic" />
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold" for="txtFollowupTime">Time</label>
                                <asp:TextBox
                                    ID="txtFollowupTime"
                                    runat="server"
                                    ClientIDMode="Static"
                                    CssClass="form-control"
                                    TextMode="Time" />
                                <asp:RequiredFieldValidator
                                    ID="rfvFollowupTime"
                                    runat="server"
                                    ControlToValidate="txtFollowupTime"
                                    ValidationGroup="ScheduleFollowup"
                                    ErrorMessage="Follow-up time is required."
                                    CssClass="text-danger small"
                                    Display="Dynamic" />
                                <asp:RegularExpressionValidator
                                    ID="revFollowupTime"
                                    runat="server"
                                    ControlToValidate="txtFollowupTime"
                                    ValidationGroup="ScheduleFollowup"
                                    ValidationExpression="^([01]\d|2[0-3]):[0-5]\d$"
                                    ErrorMessage="Enter a valid time."
                                    CssClass="text-danger small"
                                    Display="Dynamic" />
                                <asp:CustomValidator
                                    ID="cvFollowupDateTime"
                                    runat="server"
                                    ValidationGroup="ScheduleFollowup"
                                    OnServerValidate="cvFollowupDateTime_ServerValidate"
                                    ValidateEmptyText="true"
                                    ErrorMessage="The follow-up date and time must be in the future."
                                    CssClass="text-danger small"
                                    Display="Dynamic" />
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="txtFollowupNotes">Agenda / Notes</label>
                            <asp:TextBox ID="txtFollowupNotes" runat="server" ClientIDMode="Static" CssClass="form-control" TextMode="MultiLine" Rows="2" MaxLength="500" placeholder="Key points to cover during this follow-up..." />
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        <asp:Button
                            ID="btnSaveFollowup"
                            runat="server"
                            Text="Save Follow-up"
                            CssClass="btn btn-primary"
                            ValidationGroup="ScheduleFollowup"
                            CausesValidation="true"
                            OnClick="btnSaveFollowup_Click" />
                    </div>

                </div>
            </div>
        </div>
</form>
<script>
    function setActiveFollowup(followupId, inquiryId) {
        var hfF = document.getElementById('hfActiveFollowupId');
        var hfI = document.getElementById('hfActiveInquiryId');
        if (hfF) hfF['value'] = followupId;
        if (hfI) hfI['value'] = inquiryId || 0;
    }
</script>
</asp:Content>
