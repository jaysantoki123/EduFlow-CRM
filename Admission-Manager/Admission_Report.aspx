<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admission_Report.aspx.cs" Inherits="EduFlow.Admission_Manager.Admission_Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admission Reports | EduFlow CRM
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .report-header {
            background: linear-gradient(135deg, var(--success), #16a34a);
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

        .filter-select {
            height: 40px;
            border: 1px solid var(--border-subtle);
            border-radius: var(--radius-md);
            padding: 0 12px;
            font-size: 13px;
            background: white
        }

            .filter-select:focus {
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
                font-size: 14px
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

        .pipeline-visual {
            display: flex;
            align-items: center;
            margin-bottom: var(--spacing-lg)
        }

        .pipeline-stage {
            flex: 1;
            text-align: center;
            padding: var(--spacing-lg);
            position: relative;
            transition: all .3s
        }

            .pipeline-stage:hover {
                transform: translateY(-4px)
            }

        .pipeline-connector {
            width: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--outline-variant)
        }

        .pipeline-circle {
            width: 64px;
            height: 64px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: 700;
            margin: 0 auto var(--spacing-sm);
            color: white
        }

        .pipeline-name {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0 0 4px
        }

        .pipeline-count {
            font-size: 20px;
            font-weight: 700;
            margin: 0
        }

        .pipeline-percent {
            font-size: 12px;
            color: var(--on-surface-variant)
        }

        /* Comparison Cards */
        .comparison-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg)
        }

        .comparison-card {
            background: rgba(255, 255, 255, .8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg)
        }

        .comparison-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-md)
        }

        .comparison-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--on-surface);
            margin: 0
        }

        .comparison-values {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: var(--spacing-sm)
        }

        .comparison-current {
            font-size: 28px;
            font-weight: 700
        }

        .comparison-prev {
            font-size: 14px;
            color: var(--on-surface-variant)
        }

        .comparison-bar {
            height: 8px;
            background: var(--border-subtle);
            border-radius: 4px;
            overflow: hidden;
            display: flex
        }

        .comparison-fill {
            height: 100%;
            border-radius: 4px;
            transition: width .5s
        }

        @media(max-width:768px) {
            .report-header {
                flex-direction: column;
                text-align: center
            }

            .pipeline-visual {
                flex-direction: column
            }

            .pipeline-connector {
                width: auto;
                height: 30px;
                transform: rotate(90deg)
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
    <form id="formAdmissionReport" runat="server">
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
                    <h1><i class="fas fa-user-graduate" style="margin-right: 10px"></i>Admission Report</h1>
                    <p>Complete admission pipeline analysis and enrollment statistics</p>
                </div>
                <div class="header-controls">
                    <button type="button" class="header-btn" onclick="window.print()">
                        <i class="fas fa-download"></i>Export PDF</button>
                    <a href="Inquiry_Report.aspx" class="header-btn" style="text-decoration:none;">
                        <i class="fas fa-clipboard-list"></i>Inquiry Report</a>
                    <button type="button" class="header-btn" onclick="window.print()"><i class="fas fa-print"></i>Print</button>
                </div>
            </div>

            <!-- Filters -->
            <div class="filter-bar">
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Academic Year</label>
                        <asp:DropDownList ID="ddlAcademicYear" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="2024" Selected="True">2024-2025</asp:ListItem>
                            <asp:ListItem Value="2023">2023-2024</asp:ListItem>
                            <asp:ListItem Value="2022">2022-2023</asp:ListItem>
                            <asp:ListItem Value="all">All Years</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course</label>
                        <asp:DropDownList ID="ddlCourse" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Courses</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Categories</asp:ListItem>
                            <asp:ListItem Value="General">General</asp:ListItem>
                            <asp:ListItem Value="OBC">OBC</asp:ListItem>
                            <asp:ListItem Value="SC/ST">SC/ST</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                            <asp:ListItem Value="all">All Status</asp:ListItem>
                            <asp:ListItem Value="Submitted">Submitted</asp:ListItem>
                            <asp:ListItem Value="Under Review">Under Review</asp:ListItem>
                            <asp:ListItem Value="Verified">Verified</asp:ListItem>
                            <asp:ListItem Value="Approved">Approved</asp:ListItem>
                            <asp:ListItem Value="Enrolled">Enrolled</asp:ListItem>
                            <asp:ListItem Value="Rejected">Rejected</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
            </div>

            <!-- KPIs -->
            <div class="kpi-row">
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(79,70,229,.1); color: var(--primary)">
                        <i class="fas fa-file-import"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--primary)"><asp:Literal ID="litApplications" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Applications</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(34,197,94,.1); color: var(--success)">
                        <i class="fas fa-check-double"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--success)"><asp:Literal ID="litApproved" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Approved</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,109,98,.1); color: var(--tertiary)">
                        <i class="fas fa-user-graduate"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--tertiary)"><asp:Literal ID="litEnrolled" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Enrolled</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(239,68,68,.1); color: var(--danger)">
                        <i class="fas fa-times-circle"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--danger)"><asp:Literal ID="litRejected" runat="server">0</asp:Literal></p>
                    <p class="kpi-mini-label">Rejected</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(245,158,11,.1); color: var(--warning)">
                        <i class="fas fa-rupee-sign"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--warning)"><asp:Literal ID="litRevenue" runat="server">₹0</asp:Literal></p>
                    <p class="kpi-mini-label">Revenue</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,81,213,.1); color: var(--info)">
                        <i class="fas fa-chair"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--info)"><asp:Literal ID="litSeatUtilization" runat="server">0%</asp:Literal></p>
                    <p class="kpi-mini-label">Seat Utilization</p>
                </div>
            </div>

            <!-- Pipeline Visual -->
            <div class="chart-card">
                <div class="chart-header">
                    <div class="chart-title">
                        <h3>Admission Pipeline</h3>
                        <p>Application to enrollment journey</p>
                    </div>
                </div>
                <div class="pipeline-visual">
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--primary)"><asp:Literal ID="litPipeApp" runat="server">0</asp:Literal></div>
                        <p class="pipeline-name">Applications</p>
                        <p class="pipeline-percent">100%</p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--info)"><asp:Literal ID="litPipeReview" runat="server">0</asp:Literal></div>
                        <p class="pipeline-name">Reviewed</p>
                        <p class="pipeline-percent"><asp:Literal ID="litPipeReviewPercent" runat="server">0%</asp:Literal></p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--success)"><asp:Literal ID="litPipeApproved" runat="server">0</asp:Literal></div>
                        <p class="pipeline-name">Approved</p>
                        <p class="pipeline-percent"><asp:Literal ID="litPipeApprovedPercent" runat="server">0%</asp:Literal></p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--warning)"><asp:Literal ID="litPipeFeePaid" runat="server">0</asp:Literal></div>
                        <p class="pipeline-name">Fee Paid</p>
                        <p class="pipeline-percent"><asp:Literal ID="litPipeFeePaidPercent" runat="server">0%</asp:Literal></p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--tertiary)"><asp:Literal ID="litPipeEnrolled" runat="server">0</asp:Literal></div>
                        <p class="pipeline-name">Enrolled</p>
                        <p class="pipeline-percent"><asp:Literal ID="litPipeEnrolledPercent" runat="server">0%</asp:Literal></p>
                    </div>
                </div>
            </div>

            <!-- Detailed Table -->
            <div class="report-table-card">
                <div style="padding: var(--spacing-lg); border-bottom: 1px solid var(--border-subtle)">
                    <h3 style="font-size: 18px; font-weight: 600; margin: 0">Course-wise Admission Summary</h3>
                </div>
                <div style="overflow-x: auto">
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Course</th>
                                <th>Total Seats</th>
                                <th>Applications</th>
                                <th>Approved</th>
                                <th>Enrolled</th>
                                <th>Vacant</th>
                                <th>Seat %</th>
                                <th>Revenue (₹)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptCourseWiseAdmission" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td style="font-weight: 600"><%# Eval("CourseName") %></td>
                                        <td><%# Eval("TotalSeats") %></td>
                                        <td><%# Eval("Applications") %></td>
                                        <td><%# Eval("Approved") %></td>
                                        <td><%# Eval("Enrolled") %></td>
                                        <td><%# Eval("Vacant") %></td>
                                        <td>
                                            <div class="progress-bar-thin">
                                                <div class="progress-fill-thin" style='width: <%# Math.Min(100, Math.Max(5, Convert.ToDouble(Eval("SeatPercent")))) %>%; background: <%# Convert.ToDouble(Eval("SeatPercent")) >= 70 ? "var(--success)" : "var(--warning)" %>'>
                                                </div>
                                            </div>
                                            <%# string.Format("{0:F1}%", Eval("SeatPercent")) %>
                                        </td>
                                        <td style="font-weight: 600"><%# FormatCurrency(Eval("Revenue")) %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                        <tfoot>
                            <tr>
                                <td>Total</td>
                                <td><asp:Literal ID="litFootTotalSeats" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootTotalApplications" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootTotalApproved" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootTotalEnrolled" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootTotalVacant" runat="server">0</asp:Literal></td>
                                <td><asp:Literal ID="litFootSeatPercent" runat="server">0%</asp:Literal></td>
                                <td style="font-weight: 700; color: var(--primary)"><asp:Literal ID="litFootTotalRevenue" runat="server">₹0</asp:Literal></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
    </main>
    </form>


    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        new Chart(document.getElementById('courseDist'), {
            type: 'doughnut',
            data: {
                labels: ['B.Tech CSE', 'MBA', 'BCA', 'B.Sc', 'M.Tech AI'],
                datasets: [{
                    data: [98, 52, 75, 32, 24],
                    backgroundColor: ['#4f46e5', '#0051d5', '#006d62', '#22C55E', '#F59E0B'],
                    borderWidth: 0,
                    borderRadius: 5,
                    spacing: 3
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '65%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            padding: 12,
                            usePointStyle: true,
                            pointStyle: 'circle',
                            font: { size: 11 }
                        }
                    }
                }
            }
        });
    </script>
</asp:Content>
