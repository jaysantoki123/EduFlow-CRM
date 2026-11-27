<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Site1.Master" AutoEventWireup="true" CodeBehind="Inquiries.aspx.cs" Inherits="EduFlow.Admin.Inquiries" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Inquiries - EduFlow CRM
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .filter-section {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
        }

        .filter-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-md);
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .filter-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .filter-select,
        .filter-input {
            height: 40px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 0 12px;
            font-size: 14px;
            background: white;
            transition: all 0.2s ease;
        }

            .filter-select:focus,
            .filter-input:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            }

        .inquiry-table-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
        }

        .table-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .table-actions {
            display: flex;
            gap: var(--spacing-sm);
            align-items: center;
        }

        .search-box {
            position: relative;
            width: 300px;
        }

            .search-box input {
                width: 100%;
                height: 40px;
                padding: 0 16px 0 40px;
                border: 1px solid var(--border-subtle);
                border-radius: var(--radius-full);
                font-size: 14px;
                background: white;
            }

            .search-box i {
                position: absolute;
                left: 16px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--on-surface-variant);
            }

        .inquiry-table {
            width: 100%;
            border-collapse: collapse;
        }

            .inquiry-table thead {
                background: var(--surface-container-low);
            }

            .inquiry-table th {
                padding: 16px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                letter-spacing: 0.05em;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .inquiry-table td {
                padding: 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                color: var(--on-surface);
            }

            .inquiry-table tbody tr {
                transition: all 0.2s ease;
            }

                .inquiry-table tbody tr:hover {
                    background: var(--surface-container-low);
                }

        .inquiry-id {
            font-weight: 600;
            color: var(--primary);
            cursor: pointer;
        }

            .inquiry-id:hover {
                text-decoration: underline;
            }

        .student-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .student-avatar {
            width: 36px;
            height: 36px;
            border-radius: var(--radius-full);
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 13px;
            flex-shrink: 0;
        }

        .student-details {
            display: flex;
            flex-direction: column;
        }

        .student-name {
            font-weight: 600;
            color: var(--on-surface);
            margin: 0;
        }

        .student-contact {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: var(--radius-full);
            font-size: 12px;
            font-weight: 500;
            gap: 6px;
        }

            .status-badge i {
                font-size: 8px;
            }

            .status-badge.new {
                background: rgba(79, 70, 229, 0.1);
                color: var(--primary);
            }

            .status-badge.contacted {
                background: rgba(0, 81, 213, 0.1);
                color: var(--info);
            }

            .status-badge.qualified {
                background: rgba(34, 197, 94, 0.1);
                color: var(--success);
            }

            .status-badge.converted {
                background: rgba(0, 109, 98, 0.1);
                color: var(--tertiary);
            }

            .status-badge.lost {
                background: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }

        .priority-indicator {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 6px;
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

        .action-btn {
            width: 34px;
            height: 34px;
            border: 1px solid var(--border-subtle);
            background: white;
            color: var(--on-surface-variant);
            cursor: pointer;
            border-radius: var(--radius-md);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            margin-right: 4px;
        }

            .action-btn:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            .action-btn.timeline-btn:hover {
                background: var(--info);
                color: white;
                border-color: var(--info);
            }

        .pagination {
            padding: var(--spacing-lg);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border-subtle);
        }

        .pagination-info {
            font-size: 14px;
            color: var(--on-surface-variant);
        }

        .pagination-controls {
            display: flex;
            gap: 8px;
        }

        .page-btn {
            width: 36px;
            height: 36px;
            border: 1px solid var(--border-subtle);
            background: white;
            color: var(--on-surface);
            border-radius: var(--radius-md);
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s ease;
        }

            .page-btn:hover {
                border-color: var(--primary);
                color: var(--primary);
            }

            .page-btn.active {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

        .checkbox-cell {
            width: 40px;
            padding: 16px 16px 16px 24px;
        }

        .custom-checkbox {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: var(--primary);
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <form id="form1" runat="server">
    <asp:HiddenField ID="hfInquiryId" runat="server" ClientIDMode="Static" />
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                
                
            </div>
            <div class="topbar-right">
                
                
                <a href="<%= ResolveUrl("~/Admin/Profile.aspx") %>" class="topbar-icon-btn" title="My Profile"><i class="fas fa-user-circle"></i></a>
            </div>
        </header>

        <!-- Content Area -->
        <div class="content-area">
            <!-- Page Header -->
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="headline-lg mb-1">Inquiry Monitoring &amp; Analytics</h1>
                </div>
            </div>

            <!-- Inquiry Statistics Overview (5 Cards) -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon primary"><i class="fas fa-inbox"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Total Inquiries</div>
                            <asp:Label ID="lblTotalInquiries" runat="server" CssClass="stats-value" Text="0" />
                            <div class="stats-change positive"><i class="fas fa-database"></i><span>Live from database</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon info"><i class="fas fa-star"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">New Inquiries</div>
                            <asp:Label ID="lblNewInquiries" runat="server" CssClass="stats-value" Text="0" />
                            <div class="stats-change positive"><i class="fas fa-clock"></i><span>Status: New</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon warning"><i class="fas fa-hourglass-half"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Pending / Contacted</div>
                            <asp:Label ID="lblPendingInquiries" runat="server" CssClass="stats-value" Text="0" />
                            <div class="stats-change negative"><i class="fas fa-user-clock"></i><span>In progress</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-icon success"><i class="fas fa-check-circle"></i></div>
                        <div class="stats-content">
                            <div class="stats-label">Converted Admissions</div>
                            <asp:Label ID="lblConvertedInquiries" runat="server" CssClass="stats-value" Text="0" />
                            <div class="stats-change positive"><i class="fas fa-chart-line"></i><span>Converted</span></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Filters Section -->
            <div class="filter-section">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3 class="headline-sm mb-0">Search & Filter Inquiries</h3>
                    <button class="btn btn-sm btn-secondary" id="resetFilters"><i class="fas fa-redo"></i>Reset Filters</button>
                </div>
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Status</label>
                        <select class="filter-select" id="filterStatus">
                            <option value="">All Status</option>
                            <option value="new">New</option>
                            <option value="contacted">Contacted</option>
                            <option value="qualified">Qualified</option>
                            <option value="converted">Converted</option>
                            <option value="lost">Lost</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course Interest</label>
                        <select class="filter-select" id="filterCourse">
                            <option value="">All Courses</option>
                            <option value="btech">B.Tech CSE</option>
                            <option value="mba">MBA Finance</option>
                            <option value="bca">BCA</option>
                            <option value="bsc">B.Sc Data Science</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Source</label>
                        <select class="filter-select" id="filterSource">
                            <option value="">All Sources</option>
                            <option value="website">Website</option>
                            <option value="referral">Referral</option>
                            <option value="social">Social Media</option>
                            <option value="walkin">Walk-in</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Date Range</label>
                        <input type="date" class="filter-input" id="filterDate">
                    </div>
                </div>
            </div>

            <!-- Inquiry Table Card (Initial Table View) -->
            <div class="inquiry-table-card">
                <div class="table-header">

                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Search by name, email, phone..." id="tableSearch">
                    </div>

                 


                </div>

                <div style="overflow-x: auto;">
                    <table class="inquiry-table">
                        <thead>
                            <tr>
                                <th>Inquiry ID</th>
                                <th>Student Details</th>
                                <th>Course Interest</th>
                                <th>Source</th>
                                <th>Status</th>
                                <th>Priority</th>
                                <th>Assigned Counselor</th>
                                <th>Inquiry Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="inquiryTableBody">
                            <asp:Repeater ID="rptInquiries" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><a class="inquiry-id" href='<%# ResolveUrl("~/Admin/InquireDetails.aspx?id=") + Eval("id") %>'><%#: Eval("inquiry_no") %></a></td>
                                        <td>
                                            <div class="student-info">
                                                <div class="student-avatar"><%#: GetInitials(Eval("first_name") + " " + Eval("last_name")) %></div>
                                                <div class="student-details">
                                                    <p class="student-name"><%#: Eval("first_name") %> <%#: Eval("last_name") %></p>
                                                    <p class="student-contact"><%#: Eval("phone") %></p>
                                                </div>
                                            </div>
                                        </td>
                                        <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("course_name"))) ? "—" : Eval("course_name") %></td>
                                        <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("inquiry_source"))) ? "—" : Eval("inquiry_source") %></td>
                                        <td><span class='status-badge <%# Convert.ToString(Eval("status")).ToLowerInvariant() %>'><i class="fas fa-circle"></i><%#: Eval("status") %></span></td>
                                        <td><span class='priority-indicator <%# Convert.ToString(Eval("priority")).ToLowerInvariant() %>'></span><%#: Eval("priority") %></td>
                                        <td><%#: string.IsNullOrEmpty(Convert.ToString(Eval("counselor_name"))) ? "Unassigned" : Eval("counselor_name") %></td>
                                        <td><%#: FormatDate(Eval("created_at")) %></td>
                                        <td style="white-space: nowrap;">
                                            <div class="d-flex align-items-center gap-1">
                                                <a class="btn btn-sm btn-outline-secondary" title="View Details" href='<%# ResolveUrl("~/Admin/InquireDetails.aspx?id=") + Eval("id") %>'><i class="fas fa-eye"></i></a>
                                                <button type="button" class="btn btn-sm btn-outline-secondary" title="Update Status"
                                                        data-id='<%# Eval("id") %>' data-status='<%# Eval("status") %>' data-priority='<%# Eval("priority") %>'
                                                        onclick="openEditInquiryModal(this.getAttribute('data-id'), this.getAttribute('data-status'), this.getAttribute('data-priority'))">
                                                    <i class="fas fa-edit"></i>
                                                </button>
                                                <button type="button" class="btn btn-sm btn-outline-danger" title="Delete Inquiry"
                                                        data-id='<%# Eval("id") %>' data-name='<%#: Eval("first_name") + " " + Eval("last_name") %>'
                                                        onclick="openDeleteInquiryModal(this.getAttribute('data-id'), this.getAttribute('data-name'))">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>

                <div class="pagination">
                    <div class="pagination-info">Total: <strong><asp:Label ID="lblShowingTotal" runat="server" Text="0" /></strong> inquiries</div>
                    <div class="pagination-controls">
                        <button class="page-btn" disabled><i class="fas fa-chevron-left"></i></button>
                        <button class="page-btn active">1</button>
                        <button class="page-btn">2</button>
                        <button class="page-btn">3</button>
                        <button class="page-btn"><i class="fas fa-chevron-right"></i></button>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Add Inquiry Modal -->
    <div class="modal fade" id="addInquiryModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-user-plus me-2"></i>Add New Inquiry</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">First Name *</label>
                            <asp:TextBox ID="txtInqFirstName" runat="server" CssClass="form-control" placeholder="First name" />
                            <asp:RequiredFieldValidator ID="rfvInqFirst" runat="server" ControlToValidate="txtInqFirstName" ErrorMessage="First name is required." ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Last Name *</label>
                            <asp:TextBox ID="txtInqLastName" runat="server" CssClass="form-control" placeholder="Last name" />
                            <asp:RequiredFieldValidator ID="rfvInqLast" runat="server" ControlToValidate="txtInqLastName" ErrorMessage="Last name is required." ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                    </div>
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Phone *</label>
                            <asp:TextBox ID="txtInqPhone" runat="server" CssClass="form-control" placeholder="+91 98765 00000" />
                            <asp:RequiredFieldValidator ID="rfvInqPhone" runat="server" ControlToValidate="txtInqPhone" ErrorMessage="Phone is required." ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Email *</label>
                            <asp:TextBox ID="txtInqEmail" runat="server" CssClass="form-control" placeholder="email@example.com" />
                            <asp:RequiredFieldValidator ID="rfvInqEmail" runat="server" ControlToValidate="txtInqEmail" ErrorMessage="Email is required." ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                            <asp:RegularExpressionValidator ID="revInqEmail" runat="server" ControlToValidate="txtInqEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email." ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                    </div>
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Course *</label>
                            <asp:DropDownList ID="ddlInqCourse" runat="server" CssClass="form-select" />
                            <asp:RequiredFieldValidator ID="rfvInqCourse" runat="server" ControlToValidate="ddlInqCourse" InitialValue="0" ErrorMessage="Select a course." ValidationGroup="AddInquiry" Display="Dynamic" ForeColor="Red" Font-Size="12px" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Counselor</label>
                            <asp:DropDownList ID="ddlInqCounselor" runat="server" CssClass="form-select" />
                        </div>
                    </div>
                    <div class="row g-2 mb-2">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Source</label>
                            <asp:DropDownList ID="ddlInqSource" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Website" Value="Website" />
                                <asp:ListItem Text="Walk-in" Value="Walk-in" />
                                <asp:ListItem Text="Referral" Value="Referral" />
                                <asp:ListItem Text="Social Media" Value="Social Media" />
                                <asp:ListItem Text="Education Fair" Value="Education Fair" />
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Priority</label>
                            <asp:DropDownList ID="ddlInqPriority" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Medium" Value="Medium" />
                                <asp:ListItem Text="High" Value="High" />
                                <asp:ListItem Text="Low" Value="Low" />
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="mb-2">
                        <label class="form-label small fw-semibold">Notes</label>
                        <asp:TextBox ID="txtInqNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Optional notes..." />
                    </div>
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveInquiry" runat="server" CssClass="btn btn-primary" Text="Save Inquiry" ValidationGroup="AddInquiry" CausesValidation="true" OnClick="btnSaveInquiry_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Edit Inquiry Status Modal -->
    <div class="modal fade" id="editInquiryModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-edit me-2"></i>Update Inquiry Status</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Status</label>
                        <asp:DropDownList ID="ddlEditInqStatus" runat="server" CssClass="form-select" ClientIDMode="Static">
                            <asp:ListItem Text="New" Value="New" />
                            <asp:ListItem Text="Contacted" Value="Contacted" />
                            <asp:ListItem Text="Qualified" Value="Qualified" />
                            <asp:ListItem Text="Pending" Value="Pending" />
                            <asp:ListItem Text="Converted" Value="Converted" />
                            <asp:ListItem Text="Lost" Value="Lost" />
                        </asp:DropDownList>
                    </div>
                    <div class="mb-2">
                        <label class="form-label small fw-semibold">Priority</label>
                        <asp:DropDownList ID="ddlEditInqPriority" runat="server" CssClass="form-select" ClientIDMode="Static">
                            <asp:ListItem Text="Low" Value="Low" />
                            <asp:ListItem Text="Medium" Value="Medium" />
                            <asp:ListItem Text="High" Value="High" />
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnUpdateInquiry" runat="server" CssClass="btn btn-primary" Text="Update" OnClick="btnUpdateInquiry_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Delete Inquiry Modal -->
    <div class="modal fade" id="deleteInquiryModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-danger text-white rounded-top-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-trash me-2"></i>Delete Inquiry</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    Are you sure you want to delete inquiry for <strong id="deleteInqName"></strong>?
                </div>
                <div class="modal-footer border-0 bg-light rounded-bottom-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:LinkButton ID="btnDeleteInquiry" runat="server" CssClass="btn btn-danger" OnClick="btnDeleteInquiry_Click">
                        <i class="fas fa-trash me-1"></i>Delete
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openEditInquiryModal(id, status, priority) {
            document.getElementById('hfInquiryId').value = id;
            document.getElementById('ddlEditInqStatus').value = status;
            document.getElementById('ddlEditInqPriority').value = priority;
            new bootstrap.Modal(document.getElementById('editInquiryModal')).show();
        }
        function openDeleteInquiryModal(id, name) {
            document.getElementById('hfInquiryId').value = id;
            document.getElementById('deleteInqName').textContent = name;
            new bootstrap.Modal(document.getElementById('deleteInquiryModal')).show();
        }
        function applyInquiryFilters() {
            var st = (document.getElementById('filterStatus').value || '').toLowerCase();
            var crs = (document.getElementById('filterCourse').value || '').toLowerCase();
            var src = (document.getElementById('filterSource').value || '').toLowerCase();
            var dtVal = (document.getElementById('filterDate').value || '').trim();
            var q = (document.getElementById('tableSearch').value || '').toLowerCase().trim();

            document.querySelectorAll('#inquiryTableBody tr').forEach(function (row) {
                var cells = row.querySelectorAll('td');
                if (cells.length < 8) return;
                var rowText = row.textContent.toLowerCase();
                var rowCourse = cells[2].textContent.toLowerCase();
                var rowSource = cells[3].textContent.toLowerCase();
                var rowStatus = cells[4].textContent.toLowerCase().trim();
                var rowDate = cells[7].textContent.trim();

                var okStatus = !st || rowStatus.indexOf(st) !== -1;
                var okCourse = !crs || rowCourse.indexOf(crs) !== -1;
                var okSource = !src || rowSource.indexOf(src) !== -1;
                var okQuery = !q || rowText.indexOf(q) !== -1;
                var okDate = true;
                if (dtVal) {
                    var d = new Date(dtVal);
                    if (!isNaN(d.getTime())) {
                        var months = ['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'];
                        var formatted = ('0' + d.getDate()).slice(-2) + ' ' + months[d.getMonth()] + ' ' + d.getFullYear();
                        okDate = rowDate.toLowerCase().indexOf(formatted) !== -1;
                    }
                }

                row.style.display = (okStatus && okCourse && okSource && okQuery && okDate) ? '' : 'none';
            });
        }

        ['filterStatus', 'filterCourse', 'filterSource', 'filterDate'].forEach(function (id) {
            var el = document.getElementById(id);
            if (el) el.addEventListener('change', applyInquiryFilters);
        });
        var tblSearch = document.getElementById('tableSearch');
        if (tblSearch) tblSearch.addEventListener('input', applyInquiryFilters);

        var resetBtn = document.getElementById('resetFilters');
        if (resetBtn) {
            resetBtn.addEventListener('click', function (e) {
                e.preventDefault();
                document.getElementById('filterStatus').value = '';
                document.getElementById('filterCourse').value = '';
                document.getElementById('filterSource').value = '';
                document.getElementById('filterDate').value = '';
                document.getElementById('tableSearch').value = '';
                document.querySelectorAll('.stats-card').forEach(function (c) { c.style.outline = 'none'; });
                applyInquiryFilters();
            });
        }

        document.querySelectorAll('.stats-card').forEach(function (card, idx) {
            card.style.cursor = 'pointer';
            card.addEventListener('click', function () {
                document.querySelectorAll('.stats-card').forEach(function (c) { c.style.outline = 'none'; });
                card.style.outline = '2px solid var(--primary)';
                document.querySelectorAll('#inquiryTableBody tr').forEach(function (row) {
                    var badge = row.querySelector('.status-badge');
                    var st = badge ? badge.textContent.trim().toLowerCase() : '';
                    if (idx === 0) row.style.display = '';
                    else if (idx === 1) row.style.display = (st === 'new') ? '' : 'none';
                    else if (idx === 2) row.style.display = (st !== 'new' && st !== 'converted' && st !== 'lost') ? '' : 'none';
                    else if (idx === 3) row.style.display = (st === 'converted') ? '' : 'none';
                });
            });
        });
    </script>
    </form>
</asp:Content>
