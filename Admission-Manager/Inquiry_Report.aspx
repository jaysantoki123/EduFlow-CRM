<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inquiry_Report.aspx.cs" Inherits="EduFlow.Admission_Manager.Inquiry_Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Inquiry Reports | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .report-header {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md)
        }

            .report-header h1 {
                font-size: 28px;
                font-weight: 700;
                margin: 0 0 4px
            }

            .report-header p {
                font-size: 14px;
                opacity: .9;
                margin: 0
            }

        .header-controls {
            display: flex;
            gap: var(--spacing-sm);
            flex-wrap: wrap
        }

        .header-btn {
            background: rgba(255, 255, 255, .2);
            border: 1px solid rgba(255, 255, 255, .3);
            color: white;
            padding: 8px 16px;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all .2s;
            display: flex;
            align-items: center;
            gap: 6px
        }

            .header-btn:hover {
                background: rgba(255, 255, 255, .3)
            }

        .filter-bar {
            background: rgba(255, 255, 255, .8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            margin-bottom: var(--spacing-lg)
        }

        .filter-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: var(--spacing-md)
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px
        }

        .filter-label {
            font-size: 11px;
            font-weight: 600;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em
        }

        .filter-select,
        .filter-input {
            height: 40px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 0 12px;
            font-size: 13px;
            background: white
        }

            .filter-select:focus,
            .filter-input:focus {
                outline: none;
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(79, 70, 229, .1)
            }

        .kpi-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg)
        }

        .kpi-mini {
            background: rgba(255, 255, 255, .8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            text-align: center
        }

        .kpi-mini-icon {
            width: 40px;
            height: 40px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            margin: 0 auto var(--spacing-sm)
        }

        .kpi-mini-value {
            font-size: 28px;
            font-weight: 700;
            margin: 0
        }

        .kpi-mini-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: .05em;
            margin-top: 4px
        }

        .chart-card {
            background: rgba(255, 255, 255, .8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg)
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-lg);
            flex-wrap: wrap;
            gap: var(--spacing-md)
        }

        .chart-title h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0
        }

        .chart-title p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0
        }

        .chart-container {
            position: relative;
            height: 300px
        }

        .report-table-card {
            background: rgba(255, 255, 255, .8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            margin-bottom: var(--spacing-lg)
        }

        .report-table {
            width: 100%;
            border-collapse: collapse
        }

            .report-table thead {
                background: var(--surface-container-low)
            }

            .report-table th {
                padding: 14px 16px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                letter-spacing: .05em;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap
            }

            .report-table td {
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                vertical-align: middle
            }

            .report-table tbody tr {
                transition: all .2s
            }

                .report-table tbody tr:hover {
                    background: var(--surface-container-low)
                }

                .report-table tbody tr:last-child td {
                    border-bottom: none
                }

            .report-table tfoot {
                background: var(--surface-container-low);
                font-weight: 700
            }

                .report-table tfoot td {
                    border-top: 2px solid var(--border-subtle);
                    border-bottom: none
                }

        .progress-bar-thin {
            width: 100px;
            height: 6px;
            background: var(--border-subtle);
            border-radius: 3px;
            overflow: hidden;
            display: inline-block;
            vertical-align: middle;
            margin-right: 8px
        }

        .progress-fill-thin {
            height: 100%;
            border-radius: 3px
        }

        .funnel-section {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 4px
        }

        .funnel-stage {
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md) var(--spacing-lg);
            text-align: center;
            transition: all .3s;
            width: 100%;
            max-width: 500px;
            display: flex;
            justify-content: space-between;
            align-items: center
        }

            .funnel-stage:hover {
                transform: scaleX(1.02);
                box-shadow: var(--shadow-md)
            }

        .funnel-name {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface)
        }

        .funnel-count {
            font-size: 20px;
            font-weight: 700
        }

        .funnel-rate {
            font-size: 12px;
            color: var(--on-surface-variant)
        }

        .funnel-arrow {
            color: var(--outline-variant);
            font-size: 18px
        }

        @media(max-width:768px) {
            .report-header {
                flex-direction: column;
                text-align: center
            }

            .filter-row {
                grid-template-columns: 1fr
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

            .table-container,
            .user-table-card,
            .inquiry-table-card,
            .counseling-table-card,
            .followup-table-card,
            .student-table-card,
            .application-table-card {
                overflow-x: auto !important;
                -webkit-overflow-scrolling: touch;
            }

            .table,
            .user-table,
            .matrix-table {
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
    <form id="formInquiryReport" runat="server">
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search applications, students...">
                </div>
            </div>
            <div class="topbar-right">
                <a href="Report.aspx" class="header-btn" style="color:var(--primary); background:var(--surface-container); padding:6px 12px; border-radius:var(--radius-md); text-decoration:none;"><i class="fas fa-arrow-left"></i> Reports Hub</a>
            </div>
        </header>

        <div class="content-area">
            <div class="report-header">
                <div>
                    <h1><i class="fas fa-clipboard-list" style="margin-right: 10px"></i>Inquiry Report</h1>
                    <p>Detailed analysis of student inquiries and lead funnel</p>
                </div>
                <div class="header-controls">
                    <button type="button" class="header-btn" onclick="window.print()">
                        <i class="fas fa-download"></i>Export PDF</button>
                    <a href="Admission_Report.aspx" class="header-btn" style="text-decoration:none;">
                        <i class="fas fa-user-check"></i>Admission Report</a>
                    <button type="button" class="header-btn" onclick="window.print()"><i class="fas fa-print"></i>Print</button>
                </div>
            </div>

            <!-- Filters -->
            <div class="filter-bar">
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Date Range</label>
                        <asp:DropDownList ID="ddlDateRange" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Time</asp:ListItem>
                            <asp:ListItem Value="last30" Selected="True">Last 30 Days</asp:ListItem>
                            <asp:ListItem Value="last7">Last 7 Days</asp:ListItem>
                            <asp:ListItem Value="last90">Last 90 Days</asp:ListItem>
                            <asp:ListItem Value="year">This Year</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Source</label>
                        <asp:DropDownList ID="ddlSource" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Sources</asp:ListItem>
                            <asp:ListItem Value="Website">Website</asp:ListItem>
                            <asp:ListItem Value="Referral">Referral</asp:ListItem>
                            <asp:ListItem Value="Social">Social</asp:ListItem>
                            <asp:ListItem Value="Walk-in">Walk-in</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course</label>
                        <asp:DropDownList ID="ddlCourse" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Courses</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Counselor</label>
                        <asp:DropDownList ID="ddlCounselor" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Counselors</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Status</asp:ListItem>
                            <asp:ListItem Value="New">New</asp:ListItem>
                            <asp:ListItem Value="Contacted">Contacted</asp:ListItem>
                            <asp:ListItem Value="Qualified">Qualified</asp:ListItem>
                            <asp:ListItem Value="In Progress">In Progress</asp:ListItem>
                            <asp:ListItem Value="Converted">Converted</asp:ListItem>
                            <asp:ListItem Value="Lost">Lost</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
            </div>

            <!-- KPIs -->
            <div class="kpi-row">
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(79,70,229,.1); color: var(--primary)">
                        <i class="fas fa-inbox"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--primary)"><asp:Literal ID="litTotalInquiries" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Total Inquiries</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,81,213,.1); color: var(--info)">
                        <i class="fas fa-star"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--info)"><asp:Literal ID="litNewThisMonth" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">New (This Month)</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(34,197,94,.1); color: var(--success)">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--success)"><asp:Literal ID="litConverted" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Converted</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(245,158,11,.1); color: var(--warning)">
                        <i class="fas fa-hourglass-half"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--warning)"><asp:Literal ID="litInProgress" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">In Progress</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(239,68,68,.1); color: var(--danger)">
                        <i class="fas fa-times-circle"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--danger)"><asp:Literal ID="litLost" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Lost</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,109,98,.1); color: var(--tertiary)">
                        <i class="fas fa-percentage"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--tertiary)"><asp:Literal ID="litConversionRate" runat="server">0%</asp:Literal></p>
                    <p class="kpi-mini-label">Conversion Rate</p>
                </div>
            </div>

            <!-- Funnel -->
            <div class="chart-card">
                <div class="chart-header">
                    <div class="chart-title">
                        <h3>Inquiry Funnel</h3>
                        <p>Lead conversion stages</p>
                    </div>
                </div>
                <div class="funnel-section">
                    <div class="funnel-stage" style="background: rgba(79,70,229,.1)">
                        <div>
                            <div class="funnel-name">Total Inquiries</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--primary)"><asp:Literal ID="litFunnelTotal" runat="server">0</asp:Literal></div>
                            <div class="funnel-rate">100%</div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(0,81,213,.1); max-width: 450px">
                        <div>
                            <div class="funnel-name">Contacted</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--info)"><asp:Literal ID="litFunnelContacted" runat="server">0</asp:Literal></div>
                            <div class="funnel-rate"><asp:Literal ID="litFunnelContactedRate" runat="server">0%</asp:Literal></div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(34,197,94,.08); max-width: 400px">
                        <div>
                            <div class="funnel-name">Qualified</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--success)"><asp:Literal ID="litFunnelQualified" runat="server">0</asp:Literal></div>
                            <div class="funnel-rate"><asp:Literal ID="litFunnelQualifiedRate" runat="server">0%</asp:Literal></div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(245,158,11,.08); max-width: 350px">
                        <div>
                            <div class="funnel-name">Applied</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--warning)"><asp:Literal ID="litFunnelApplied" runat="server">0</asp:Literal></div>
                            <div class="funnel-rate"><asp:Literal ID="litFunnelAppliedRate" runat="server">0%</asp:Literal></div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(0,109,98,.08); max-width: 300px">
                        <div>
                            <div class="funnel-name">Enrolled</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--tertiary)"><asp:Literal ID="litFunnelEnrolled" runat="server">0</asp:Literal></div>
                            <div class="funnel-rate"><asp:Literal ID="litFunnelEnrolledRate" runat="server">0%</asp:Literal></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Course-wise Table -->
            <div class="report-table-card">
                <div style="padding: var(--spacing-lg); border-bottom: 1px solid var(--border-subtle); display: flex; justify-content: space-between; align-items: center">
                    <div>
                        <h3 style="font-size: 18px; font-weight: 600; margin: 0">Course-wise Inquiry Breakdown</h3>
                        <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0">
                            Detailed inquiry stats per program
                        </p>
                    </div>
                </div>
                <div style="overflow-x: auto">
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Course</th>
                                <th>Total</th>
                                <th>New</th>
                                <th>Contacted</th>
                                <th>Qualified</th>
                                <th>Converted</th>
                                <th>Lost</th>
                                <th>Conversion Rate</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptCourseWiseReport" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td style="font-weight: 600"><%# Eval("CourseName") %></td>
                                        <td><%# Eval("Total") %></td>
                                        <td><%# Eval("NewCount") %></td>
                                        <td><%# Eval("Contacted") %></td>
                                        <td><%# Eval("Qualified") %></td>
                                        <td><%# Eval("Converted") %></td>
                                        <td><%# Eval("Lost") %></td>
                                        <td>
                                            <div class="progress-bar-thin">
                                                <div class="progress-fill-thin" style='width: <%# Math.Min(100, Math.Max(5, Convert.ToDouble(Eval("ConversionRate")))) %>%; background: <%# Convert.ToDouble(Eval("ConversionRate")) >= 60 ? "var(--success)" : "var(--warning)" %>'>
                                                </div>
                                            </div>
                                            <%# string.Format("{0:F1}%", Eval("ConversionRate")) %>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                        <tfoot>
                            <tr>
                                <td>Total</td>
                                <td><asp:Literal ID="litFootTotal" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootNew" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootContacted" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootQualified" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootConverted" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootLost" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootRate" runat="server">0%</asp:Literal></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
    </main>
    </form>
</asp:Content>
