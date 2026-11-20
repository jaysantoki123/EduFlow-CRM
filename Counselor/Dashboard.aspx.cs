using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Dashboard : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDashboard();
            }
        }

        private void BindDashboard()
        {
            try
            {
                litCounselorName.Text = Server.HtmlEncode(CurrentCounselorName);
                litTodayDate.Text = DateTime.Now.ToString("MMMM dd, yyyy");

                int cId = CurrentCounselorId;
                Dictionary<string, int> stats = Repo.GetCounselorDashboardStats(cId);

                int scheduled = stats["ScheduledCounseling"];
                int assignedInq = stats["AssignedInquiries"];
                int converted = stats["ConvertedInquiries"];
                int pendingFollowups = stats["PendingFollowups"];
                int convRate = assignedInq > 0 ? (int)Math.Round((converted * 100.0) / assignedInq) : 0;

                litScheduledSessions.Text = scheduled.ToString();
                litAssignedInquiries.Text = assignedInq.ToString();
                litConversionRate.Text = convRate + "%";
                litPendingFollowups.Text = pendingFollowups.ToString();
                litDashboardSummary.Text = string.Format("You have {0} scheduled counseling session(s) and {1} pending follow-up(s).", scheduled, pendingFollowups);
                litFollowupCountText.Text = string.Format("{0} lead(s) require follow-up", pendingFollowups);

                litTotalApplications.Text = stats["AssignedApplications"].ToString();
                litConversionsCount.Text = converted.ToString();
                litCompletedSessions.Text = stats["CompletedCounseling"].ToString();

                // Upcoming Counseling Sessions (Disconnected DataView)
                DataTable dtSessions = Repo.GetAssignedCounselingSessions(cId);
                DataView dvSessions = Repo.CreateFilteredDataView(dtSessions, "status = 'Scheduled'", "session_date ASC");
                DataTable topSessions = dvSessions.ToTable().AsEnumerable().Take(5).Any()
                    ? dvSessions.ToTable().AsEnumerable().Take(5).CopyToDataTable()
                    : dvSessions.ToTable().Clone();

                rptUpcomingSessions.DataSource = topSessions;
                rptUpcomingSessions.DataBind();
                pnlNoSessions.Visible = topSessions.Rows.Count == 0;

                // Pending Follow-ups (Disconnected DataView)
                DataTable dtFollowups = Repo.GetAssignedFollowups(cId);
                DataView dvFollowups = Repo.CreateFilteredDataView(dtFollowups, "status = 'Pending'", "followup_date ASC");
                DataTable topFollowups = dvFollowups.ToTable().AsEnumerable().Take(5).Any()
                    ? dvFollowups.ToTable().AsEnumerable().Take(5).CopyToDataTable()
                    : dvFollowups.ToTable().Clone();

                rptPendingFollowups.DataSource = topFollowups;
                rptPendingFollowups.DataBind();
                pnlNoFollowups.Visible = topFollowups.Rows.Count == 0;

                // High Priority Inquiries (LINQ over DataTable)
                DataTable dtInq = Repo.GetAssignedInquiries(cId);
                var hotRows = dtInq.AsEnumerable()
                    .Where(r => string.Equals(Convert.ToString(r["priority"]), "High", StringComparison.OrdinalIgnoreCase))
                    .Take(4)
                    .ToList();
                DataTable dtHot = hotRows.Any() ? hotRows.CopyToDataTable() : dtInq.Clone();

                rptHotLeads.DataSource = dtHot;
                rptHotLeads.DataBind();
                pnlNoHotLeads.Visible = dtHot.Rows.Count == 0;
            }
            catch (Exception ex)
            {
                LogError("Counselor.Dashboard.BindDashboard", ex);
            }
        }
    }
}
