<%@ Page Title="" Language="C#" MasterPageFile="~/Counselor/Site1.Master" AutoEventWireup="true" CodeBehind="Report.aspx.cs" Inherits="EduFlow.Counselor.Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Report Header */
        .report-header {
            background: linear-gradient(135deg, #6366f1 0%, #4f46e5 50%, #0051d5 100%);
            border-radius: var(--radius-xl);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
            color: white;
            position: relative;
            overflow: hidden;
        }

            .report-header::after {
                content: '';
                position: absolute;
                right: -60px;
                top: -60px;
                width: 250px;
                height: 250px;
                background: radial-gradient(circle, rgba(255,255,255,0.08), transparent 70%);
                border-radius: 50%;
            }

        .report-header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
            position: relative;
            z-index: 1;
        }

        .report-header h1 {
            font-size: 28px;
            font-weight: 700;
            margin: 0 0 4px;
        }

        .report-header p {
            font-size: 14px;
            opacity: 0.9;
            margin: 0;
        }

        .header-controls {
            display: flex;
            gap: var(--spacing-sm);
            flex-wrap: wrap;
        }

        .header-btn {
            background: rgba(255,255,255,0.2);
            border: 1px solid rgba(255,255,255,0.3);
            color: white;
            padding: 8px 16px;
            border-radius: var(--radius-md);
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .header-btn:hover {
                background: rgba(255,255,255,0.3);
            }

        .header-select {
            background: rgba(255,255,255,0.2);
            border: 1px solid rgba(255,255,255,0.3);
            color: white;
            padding: 8px 12px;
            border-radius: var(--radius-md);
            font-size: 14px;
            cursor: pointer;
        }

            .header-select option {
                color: var(--on-surface);
                background: white;
            }

        /* Team Summary */
        .team-summary {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .summary-card {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-lg);
            text-align: center;
            transition: all 0.3s;
        }

            .summary-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
            }

        .summary-icon {
            width: 48px;
            height: 48px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto var(--spacing-sm);
        }

        .summary-value {
            font-size: 28px;
            font-weight: 700;
            margin: 0;
        }

        .summary-label {
            font-size: 12px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-top: 4px;
        }

        /* Chart Card */
        .chart-card {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            padding: var(--spacing-xl);
            margin-bottom: var(--spacing-lg);
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-lg);
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .chart-title h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0;
        }

        .chart-title p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .chart-container {
            position: relative;
            height: 320px;
        }

            .chart-container.sm {
                height: 250px;
            }

        /* Leaderboard */
        .leaderboard-section {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            overflow: hidden;
            margin-bottom: var(--spacing-lg);
        }

        .leaderboard-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .leaderboard-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .leaderboard-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, rgba(245,158,11,0.1), rgba(245,158,11,0.2));
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--warning);
            font-size: 18px;
        }

        .leaderboard-title h3 {
            font-size: 18px;
            font-weight: 600;
            margin: 0;
        }

        .leaderboard-title p {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        /* Podium */
        .podium-section {
            display: flex;
            justify-content: center;
            align-items: flex-end;
            gap: var(--spacing-md);
            padding: var(--spacing-xl);
            background: linear-gradient(180deg, rgba(79,70,229,0.03), transparent);
        }

        .podium-item {
            text-align: center;
            width: 180px;
            transition: all 0.3s;
        }

            .podium-item:hover {
                transform: translateY(-4px);
            }

        .podium-avatar {
            width: 72px;
            height: 72px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            font-weight: 700;
            color: white;
            margin: 0 auto var(--spacing-sm);
            position: relative;
        }

        .podium-crown {
            position: absolute;
            top: -14px;
            left: 50%;
            transform: translateX(-50%);
            font-size: 22px;
            color: var(--warning);
        }

        .podium-avatar.first {
            background: linear-gradient(135deg, #F59E0B, #D97706);
            box-shadow: 0 8px 16px rgba(245,158,11,0.3);
            width: 88px;
            height: 88px;
            font-size: 32px;
        }

        .podium-avatar.second {
            background: linear-gradient(135deg, #94A3B8, #64748B);
            box-shadow: 0 4px 12px rgba(100,116,139,0.3);
        }

        .podium-avatar.third {
            background: linear-gradient(135deg, #D97706, #92400E);
            box-shadow: 0 4px 12px rgba(217,119,6,0.3);
        }

        .podium-name {
            font-size: 16px;
            font-weight: 600;
            margin: 0 0 2px;
        }

        .podium-role {
            font-size: 12px;
            color: var(--on-surface-variant);
            margin: 0 0 8px;
        }

        .podium-stats {
            display: flex;
            flex-direction: column;
            gap: 4px;
            background: white;
            border-radius: var(--radius-lg);
            padding: var(--spacing-sm);
            border: 1px solid var(--border-subtle);
        }

        .podium-stat {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
        }

        .podium-stat-label {
            color: var(--on-surface-variant);
        }

        .podium-stat-value {
            font-weight: 600;
            color: var(--on-surface);
        }

        .podium-rank {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 28px;
            height: 28px;
            border-radius: var(--radius-full);
            font-weight: 700;
            font-size: 14px;
            color: white;
            margin-top: var(--spacing-sm);
        }

            .podium-rank.first {
                background: #F59E0B;
            }

            .podium-rank.second {
                background: #94A3B8;
            }

            .podium-rank.third {
                background: #D97706;
            }

        .podium-base {
            height: 8px;
            border-radius: 4px;
            margin-top: var(--spacing-sm);
        }

            .podium-base.first {
                background: linear-gradient(90deg, #F59E0B, #D97706);
            }

            .podium-base.second {
                background: linear-gradient(90deg, #94A3B8, #64748B);
            }

            .podium-base.third {
                background: linear-gradient(90deg, #D97706, #92400E);
            }

        /* Full Ranking Table */
        .ranking-table {
            width: 100%;
            border-collapse: collapse;
        }

            .ranking-table thead {
                background: var(--surface-container-low);
            }

            .ranking-table th {
                padding: 14px 16px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: var(--on-surface-variant);
                text-transform: uppercase;
                letter-spacing: 0.05em;
                border-bottom: 1px solid var(--border-subtle);
                white-space: nowrap;
            }

            .ranking-table td {
                padding: 14px 16px;
                border-bottom: 1px solid var(--border-subtle);
                font-size: 14px;
                vertical-align: middle;
            }

            .ranking-table tbody tr {
                transition: all 0.2s;
            }

                .ranking-table tbody tr:hover {
                    background: var(--surface-container-low);
                }

                .ranking-table tbody tr:last-child td {
                    border-bottom: none;
                }

        .rank-badge {
            width: 32px;
            height: 32px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 14px;
        }

            .rank-badge.gold {
                background: linear-gradient(135deg, #F59E0B, #D97706);
                color: white;
            }

            .rank-badge.silver {
                background: linear-gradient(135deg, #94A3B8, #64748B);
                color: white;
            }

            .rank-badge.bronze {
                background: linear-gradient(135deg, #D97706, #92400E);
                color: white;
            }

            .rank-badge.default {
                background: var(--surface-container-high);
                color: var(--on-surface-variant);
            }

        .table-user {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .table-avatar {
            width: 40px;
            height: 40px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
            flex-shrink: 0;
            color: white;
        }

        .rating-stars {
            display: flex;
            gap: 2px;
        }

            .rating-stars i {
                font-size: 14px;
            }

                .rating-stars i.filled {
                    color: var(--warning);
                }

                .rating-stars i.empty {
                    color: var(--border-subtle);
                }

        .progress-bar-sm {
            width: 80px;
            height: 6px;
            background: var(--border-subtle);
            border-radius: 3px;
            overflow: hidden;
            display: inline-block;
            vertical-align: middle;
            margin-right: 8px;
        }

        .progress-fill-sm {
            height: 100%;
            border-radius: 3px;
        }

        /* Individual Counselor Card */
        .counselor-detail-card {
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(12px);
            border-radius: var(--radius-xl);
            border: 1px solid var(--border-subtle);
            margin-bottom: var(--spacing-lg);
            overflow: hidden;
        }

        .counselor-detail-header {
            padding: var(--spacing-lg);
            border-bottom: 1px solid var(--border-subtle);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: var(--spacing-md);
        }

        .counselor-profile {
            display: flex;
            align-items: center;
            gap: var(--spacing-md);
        }

        .detail-avatar {
            width: 56px;
            height: 56px;
            border-radius: var(--radius-full);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: 700;
            color: white;
            flex-shrink: 0;
        }

        .counselor-name {
            font-size: 20px;
            font-weight: 600;
            margin: 0 0 4px;
        }

        .counselor-role {
            font-size: 13px;
            color: var(--on-surface-variant);
            margin: 0;
        }

        .counselor-detail-body {
            padding: var(--spacing-lg);
        }

        .detail-stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }

        .detail-stat {
            text-align: center;
            padding: var(--spacing-md);
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
        }

        .detail-stat-value {
            font-size: 24px;
            font-weight: 700;
            margin: 0;
        }

        .detail-stat-label {
            font-size: 11px;
            color: var(--on-surface-variant);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-top: 4px;
        }

        .detail-charts {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: var(--spacing-lg);
        }

        .detail-chart-container {
            height: 200px;
            position: relative;
        }

        /* Target Section */
        .target-section {
            padding: var(--spacing-lg);
            border-top: 1px solid var(--border-subtle);
        }

        .target-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: var(--spacing-md);
            display: flex;
            align-items: center;
            gap: 8px;
        }

            .target-title i {
                color: var(--primary);
            }

        .target-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: var(--spacing-md);
        }

        .target-item {
            background: var(--surface-container-low);
            border-radius: var(--radius-lg);
            padding: var(--spacing-md);
        }

        .target-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-sm);
        }

        .target-name {
            font-size: 14px;
            font-weight: 600;
            margin: 0;
        }

        .target-values {
            font-size: 13px;
            color: var(--on-surface-variant);
        }

        .target-bar {
            height: 10px;
            background: var(--border-subtle);
            border-radius: 5px;
            overflow: hidden;
        }

        .target-fill {
            height: 100%;
            border-radius: 5px;
            transition: width 0.5s;
        }

            .target-fill.exceeded {
                background: linear-gradient(90deg, var(--success), #16a34a);
            }

            .target-fill.on-track {
                background: linear-gradient(90deg, var(--primary), var(--info));
            }

            .target-fill.behind {
                background: linear-gradient(90deg, var(--warning), #d97706);
            }

            .target-fill.critical {
                background: linear-gradient(90deg, var(--danger), #dc2626);
            }

        .target-status {
            font-size: 11px;
            font-weight: 600;
            margin-top: 4px;
        }

            .target-status.exceeded {
                color: var(--success);
            }

            .target-status.on-track {
                color: var(--primary);
            }

            .target-status.behind {
                color: var(--warning);
            }

        @media (max-width: 768px) {
            .report-header-content {
                flex-direction: column;
                text-align: center;
            }

            .podium-section {
                flex-direction: column;
                align-items: center;
            }

            .detail-charts {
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
</asp:Content>
