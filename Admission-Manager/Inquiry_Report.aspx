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
    <main class="main-content" id="mainContent">
        <header class="topbar">
            <div class="topbar-left">
                <div class="topbar-search">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search applications, students...">
                </div>
            </div>

        </header>

        <div class="content-area">
            <div class="report-header">
                <div>
                    <h1><i class="fas fa-clipboard-list" style="margin-right: 10px"></i>Inquiry Report</h1>
                    <p>Detailed analysis of student inquiries and lead funnel</p>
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
                        <label class="filter-label">Date Range</label><select
                            class="filter-select">
                            <option>Last 30 Days</option>
                            <option>Last 7 Days</option>
                            <option>Last 90 Days</option>
                            <option>This Year</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Source</label><select
                            class="filter-select">
                            <option>All Sources</option>
                            <option>Website</option>
                            <option>Referral</option>
                            <option>Social</option>
                            <option>Walk-in</option>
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
                        <label class="filter-label">Counselor</label><select
                            class="filter-select">
                            <option>All Counselors</option>
                            <option>Sarah Patel</option>
                            <option>Rahul Gupta</option>
                            <option>Meera Patil</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Status</label><select
                            class="filter-select">
                            <option>All Status</option>
                            <option>New</option>
                            <option>Contacted</option>
                            <option>Qualified</option>
                            <option>Converted</option>
                            <option>Lost</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- KPIs -->
            <div class="kpi-row">
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(79,70,229,.1); color: var(--primary)">
                        <i
                            class="fas fa-inbox"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--primary)">1,284</p>
                    <p class="kpi-mini-label">Total Inquiries</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,81,213,.1); color: var(--info)">
                        <i
                            class="fas fa-star"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--info)">342</p>
                    <p class="kpi-mini-label">New (This Month)</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(34,197,94,.1); color: var(--success)">
                        <i
                            class="fas fa-check-circle"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--success)">856</p>
                    <p class="kpi-mini-label">Converted</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(245,158,11,.1); color: var(--warning)">
                        <i
                            class="fas fa-hourglass-half"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--warning)">186</p>
                    <p class="kpi-mini-label">In Progress</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(239,68,68,.1); color: var(--danger)">
                        <i
                            class="fas fa-times-circle"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--danger)">242</p>
                    <p class="kpi-mini-label">Lost</p>
                </div>
                <div class="kpi-mini">
                    <div class="kpi-mini-icon" style="background: rgba(0,109,98,.1); color: var(--tertiary)">
                        <i
                            class="fas fa-percentage"></i>
                    </div>
                    <p class="kpi-mini-value" style="color: var(--tertiary)">66.7%</p>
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
                            <div class="funnel-count" style="color: var(--primary)">1,284</div>
                            <div class="funnel-rate">100%</div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(0,81,213,.1); max-width: 450px">
                        <div>
                            <div class="funnel-name">Contacted</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--info)">1,042</div>
                            <div class="funnel-rate">81.2%</div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(34,197,94,.08); max-width: 400px">
                        <div>
                            <div class="funnel-name">Qualified</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--success)">856</div>
                            <div class="funnel-rate">66.7%</div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(245,158,11,.08); max-width: 350px">
                        <div>
                            <div class="funnel-name">Applied</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--warning)">720</div>
                            <div class="funnel-rate">56.1%</div>
                        </div>
                    </div>
                    <div class="funnel-arrow"><i class="fas fa-chevron-down"></i></div>
                    <div class="funnel-stage" style="background: rgba(0,109,98,.08); max-width: 300px">
                        <div>
                            <div class="funnel-name">Enrolled</div>
                        </div>
                        <div>
                            <div class="funnel-count" style="color: var(--tertiary)">612</div>
                            <div class="funnel-rate">47.7%</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Charts -->
            <div class="row g-3 mb-3">
                <div class="col-lg-8">
                    <div class="chart-card">
                        <div class="chart-header">
                            <div class="chart-title">
                                <h3>Monthly Inquiry Trend</h3>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="inquiryTrend"></canvas>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="chart-card">
                        <div class="chart-header">
                            <div class="chart-title">
                                <h3>Status Distribution</h3>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="statusDist"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Course-wise Table -->
            <div class="report-table-card">
                <div
                    style="padding: var(--spacing-lg); border-bottom: 1px solid var(--border-subtle); display: flex; justify-content: space-between; align-items: center">
                    <div>
                        <h3 style="font-size: 18px; font-weight: 600; margin: 0">Course-wise Inquiry Breakdown</h3>
                        <p style="font-size: 12px; color: var(--on-surface-variant); margin: 0">
                            Detailed inquiry stats
                                    per program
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
                            <tr>
                                <td style="font-weight: 600">B.Tech CSE</td>
                                <td>320</td>
                                <td>45</td>
                                <td>68</td>
                                <td>82</td>
                                <td>98</td>
                                <td>27</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 72%; background: var(--success)">
                                        </div>
                                    </div>
                                    72%
                                </td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">MBA Finance</td>
                                <td>245</td>
                                <td>38</td>
                                <td>52</td>
                                <td>65</td>
                                <td>72</td>
                                <td>18</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 68%; background: var(--success)">
                                        </div>
                                    </div>
                                    68%
                                </td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">BCA</td>
                                <td>198</td>
                                <td>32</td>
                                <td>48</td>
                                <td>55</td>
                                <td>50</td>
                                <td>13</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 62%; background: var(--warning)">
                                        </div>
                                    </div>
                                    62%
                                </td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">B.Sc Physics</td>
                                <td>142</td>
                                <td>28</td>
                                <td>35</td>
                                <td>38</td>
                                <td>30</td>
                                <td>11</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 55%; background: var(--warning)">
                                        </div>
                                    </div>
                                    55%
                                </td>
                            </tr>
                            <tr>
                                <td style="font-weight: 600">M.Tech AI</td>
                                <td>125</td>
                                <td>22</td>
                                <td>30</td>
                                <td>35</td>
                                <td>28</td>
                                <td>10</td>
                                <td>
                                    <div class="progress-bar-thin">
                                        <div class="progress-fill-thin" style="width: 58%; background: var(--warning)">
                                        </div>
                                    </div>
                                    58%
                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr>
                                <td>Total</td>
                                <td>1,284</td>
                                <td>342</td>
                                <td>412</td>
                                <td>485</td>
                                <td>856</td>
                                <td>242</td>
                                <td>66.7%</td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
    </main>


</asp:Content>
