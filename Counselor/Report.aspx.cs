using System;
using System.Collections.Generic;
using System.Data;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Report : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindReport();
            }
        }

        private void BindReport()
        {
            try
            {
                litCounselorName.Text = Server.HtmlEncode(CurrentCounselorName);
                Dictionary<string, int> stats = Repo.GetCounselorDashboardStats(CurrentCounselorId);

                int assigned = stats["AssignedInquiries"];
                int converted = stats["ConvertedInquiries"];
                int completedSessions = stats["CompletedCounseling"];
                int scheduledSessions = stats["ScheduledCounseling"];
                int applications = stats["AssignedApplications"];
                int pendingFollowups = stats["PendingFollowups"];

                int convRate = assigned > 0 ? (int)Math.Round((converted * 100.0) / assigned) : 0;

                litAssignedInquiries.Text = assigned.ToString();
                litCompletedSessions.Text = completedSessions.ToString();
                litApplications.Text = applications.ToString();
                litConversionRate.Text = convRate + "%";

                litCounselingRatio.Text = string.Format("{0} completed / {1} total", completedSessions, completedSessions + scheduledSessions);
                litConvertedRatio.Text = string.Format("{0} converted / {1} assigned", converted, assigned);
                litPendingFollowups.Text = pendingFollowups + " pending";

                DataTable dtCourses = Repo.GetCourseWiseSummary(CurrentCounselorId);
                rptCourseBreakdown.DataSource = dtCourses;
                rptCourseBreakdown.DataBind();
                pnlNoData.Visible = dtCourses.Rows.Count == 0;
            }
            catch (Exception ex)
            {
                LogError("Counselor.Report.BindReport", ex);
            }
        }
    }
}
