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
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-search">
                <i class="fas fa-search"></i>
                <input type="text" placeholder="Search applications, students...">
            </div>
        </header>

        <div class="content-area">
            <div class="report-header">
                <div>
                    <h1><i class="fas fa-user-graduate" style="margin-right: 10px"></i>Admission Report</h1>
                    <p>Complete admission pipeline analysis and enrollment statistics</p>
                </div>
                <div class="header-controls">
                    <button class="header-btn">
                        <i class="fas fa-download"></i>Export
                            PDF</button>
                    <button class="header-btn">
                                <i class="fas fa-file-excel"></i>
                                Excel</button>
                    <button class="header-btn"><i class="fas fa-print"></i>Print</button>
                </div>
            </div>

            <!-- Filters -->
            <div class="filter-bar">
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Academic Year</label><select
                            class="filter-select">
                            <option>2024-2025</option>
                            <option>2023-2024</option>
                            <option>2022-2023</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Course</label><select
                            class="filter-select">
                            <option>All Courses</option>
                            <option>B.Tech</option>
                            <option>MBA</option>
                            <option>BCA</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Category</label><select
                            class="filter-select">
                            <option>All Categories</option>
                            <option>General</option>
                            <option>OBC</option>
                            <option>SC/ST</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Status</label><select
                            class="filter-select">
                            <option>All Status</option>
                            <option>Submitted</option>
                            <option>Approved</option>
                            <option>Enrolled</option>
                            <option>Rejected</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- KPIs -->
            <div class="kpi-row">
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(79,70,229,.1); color: var(--primary)">
                        <i
                            class="fas fa-file-import"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--primary)">720</p>
                    <p class="kpi-mini-label">Applications</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(34,197,94,.1); color: var(--success)">
                        <i
                            class="fas fa-check-double"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--success)">612</p>
                    <p class="kpi-mini-label">Approved</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,109,98,.1); color: var(--tertiary)">
                        <i
                            class="fas fa-user-graduate"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--tertiary)">456</p>
                    <p class="kpi-mini-label">Enrolled</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(239,68,68,.1); color: var(--danger)">
                        <i
                            class="fas fa-times-circle"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--danger)">48</p>
                    <p class="kpi-mini-label">Rejected</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(245,158,11,.1); color: var(--warning)">
                        <i
                            class="fas fa-rupee-sign"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--warning)">₹3.2Cr</p>
                    <p class="kpi-mini-label">Revenue</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,81,213,.1); color: var(--info)">
                        <i
                            class="fas fa-chair"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--info)">78%</p>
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
                        <div class="pipeline-circle" style="background: var(--primary)">720</div>
                        <p class="pipeline-name">Applications</p>
                        <p class="pipeline-percent">100%</p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--info)">680</div>
                        <p class="pipeline-name">Reviewed</p>
                        <p class="pipeline-percent">94.4%</p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--success)">612</div>
                        <p class="pipeline-name">Approved</p>
                        <p class="pipeline-percent">85%</p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--warning)">520</div>
                        <p class="pipeline-name">Fee Paid</p>
                        <p class="pipeline-percent">72.2%</p>
                    </div>
                    <div class="pipeline-connector"><i class="fas fa-chevron-right"></i></div>
                    <div class="pipeline-stage">
                        <div class="pipeline-circle" style="background: var(--tertiary)">456</div>
                        <p class="pipeline-name">Enrolled</p>
                        <p class="pipeline-percent">63.3%</p>
                    </div>
                </div>
            </div>

            <!-- Year-over-Year Comparison -->
            <div class="comparison-grid">
                <div class="comparison-card">
                    <div class="comparison-header">
                        <p class="comparison-title">Applications</p>
                        <span
                            style="font-size: 12px; color: var(--success); font-weight: 600"><i
                                class="fas fa-arrow-up"></i>18%</span>
                    </div>
                    <div class="comparison-values">
                        <span class="comparison-current"
                            style="color: var(--primary)">720</span><span class="comparison-prev">vs 610 last
                                year</span>
                    </div>
                    <div class="comparison-bar">
                        <div class="comparison-fill" style="width: 85%; background: var(--primary)"></div>
                    </div>
                </div>
                <div class="comparison-card">
                    <div class="comparison-header">
                        <p class="comparison-title">Enrollment</p>
                        <span
                            style="font-size: 12px; color: var(--success); font-weight: 600"><i
                                class="fas fa-arrow-up"></i>22%</span>
                    </div>
                    <div class="comparison-values">
                        <span class="comparison-current"
                            style="color: var(--success)">456</span><span class="comparison-prev">vs 374 last
                                year</span>
                    </div>
                    <div class="comparison-bar">
                        <div class="comparison-fill" style="width: 78%; background: var(--success)"></div>
                    </div>
                </div>
                <div class="comparison-card">
                    <div class="comparison-header">
                        <p class="comparison-title">Revenue</p>
                        <span
                            style="font-size: 12px; color: var(--success); font-weight: 600"><i
                                class="fas fa-arrow-up"></i>15%</span>
                    </div>
                    <div class="comparison-values">
                        <span class="comparison-current"
                            style="color: var(--warning)">₹3.2Cr</span><span class="comparison-prev">vs ₹2.78Cr last
                                year</span>
                    </div>
                    <div class="comparison-bar">
                        <div class="comparison-fill" style="width: 82%; background: var(--warning)"></div>
                    </div>
                </div>
            </div>

            <!-- Charts -->
            <div class="row g-3 mb-3">
                <div class="col-lg-8">
                    <div class="chart-card">
                        <div class="chart-header">
                            <div class="chart-title">
                                <h3>Monthly Admission Trend</h3>
                                <p>Applications vs Enrollments</p>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="admissionTrend"></canvas>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="chart-card">
                        <div class="chart-header">
                            <div class="chart-title">
                                <h3>Course Distribution</h3>
                                <p>Enrollment by program</p>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="courseDist"></canvas>
                        </div>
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
                            <tr>
                                <td style="font-weight: 600">B.Tech CSE</td>
                                <td>120</td>
                                <td>180</td>
                                <td>145</td>
                                <td>98</td>
                                <td>22</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 82%; background: var(--success)">
                                        </div>
                                    </div>
                                    82%
                                </td>
                                <td style="font-weight: 600">₹72,00,000</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">MBA Finance</td>
                                <td>60</td>
                                <td>125</td>
                                <td>95</td>
                                <td>52</td>
                                <td>8</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 87%; background: var(--success)">
                                        </div>
                                    </div>
                                    87%
                                </td>
                                <td style="font-weight: 600">₹1,04,00,000</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">BCA</td>
                                <td>90</td>
                                <td>140</td>
                                <td>112</td>
                                <td>75</td>
                                <td>15</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 83%; background: var(--success)">
                                        </div>
                                    </div>
                                    83%
                                </td>
                                <td style="font-weight: 600">₹31,50,000</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">B.Sc Physics</td>
                                <td>40</td>
                                <td>68</td>
                                <td>52</td>
                                <td>32</td>
                                <td>8</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 80%; background: var(--success)">
                                        </div>
                                    </div>
                                    80%
                                </td>
                                <td style="font-weight: 600">₹9,60,000</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">M.Tech AI</td>
                                <td>30</td>
                                <td>65</td>
                                <td>48</td>
                                <td>24</td>
                                <td>6</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 80%; background: var(--success)">
                                        </div>
                                    </div>
                                    80%
                                </td>
                                <td style="font-weight: 600">₹21,60,000</td>
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr>
                                <td>Total</td>
                                <td>340</td>
                                <td>578</td>
                                <td>452</td>
                                <td>281</td>
                                <td>59</td>
                                <td>82.6%</td>
                                <td style="font-weight: 700; color: var(--primary)">₹2,38,70,000</td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
    </main>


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
