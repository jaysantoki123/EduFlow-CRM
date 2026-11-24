using System;
using System.Data;
using System.Linq;
using System.Web.UI;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Followup_list : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                LoadFollowupsData();
            }
        }

        private void LoadFollowupsData()
        {
            try
            {
                // Disconnected Model: Fetch all follow-ups into DataTable
                DataTable dt = Repo.GetAllFollowups();

                DateTime today = DateTime.Today;

                // LINQ and DataView filtering
                int total = dt.Rows.Count;
                int completed = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase));
                int overdue = dt.AsEnumerable().Count(r => !string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase) && r.Field<DateTime>("followup_date") < today);
                int pendingToday = dt.AsEnumerable().Count(r => !string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase) && r.Field<DateTime>("followup_date").Date == today);
                int pendingTotal = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Pending", StringComparison.OrdinalIgnoreCase));

                litTotalFollowups.Text = total.ToString();
                litPendingFollowups.Text = pendingToday.ToString();
                litOverdueFollowups.Text = overdue.ToString();
                litCompletedFollowups.Text = completed.ToString();

                litCountAll.Text = total.ToString();
                litCountPending.Text = pendingTotal.ToString();
                litCountOverdue.Text = overdue.ToString();
                litCountCompleted.Text = completed.ToString();

                // Kanban Overdue
                DataView dvOverdue = new DataView(dt);
                dvOverdue.RowFilter = string.Format("status <> 'Completed' AND followup_date < #{0:yyyy-MM-dd}#", today);
                litKanbanOverdueCount.Text = dvOverdue.Count.ToString();
                rptKanbanOverdue.DataSource = dvOverdue;
                rptKanbanOverdue.DataBind();

                // Kanban Today
                DataView dvToday = new DataView(dt);
                dvToday.RowFilter = string.Format("status <> 'Completed' AND followup_date >= #{0:yyyy-MM-dd}# AND followup_date < #{1:yyyy-MM-dd}#", today, today.AddDays(1));
                litKanbanTodayCount.Text = dvToday.Count.ToString();
                rptKanbanToday.DataSource = dvToday;
                rptKanbanToday.DataBind();

                // Kanban Upcoming
                DataView dvUpcoming = new DataView(dt);
                dvUpcoming.RowFilter = string.Format("status <> 'Completed' AND followup_date >= #{0:yyyy-MM-dd}#", today.AddDays(1));
                litKanbanUpcomingCount.Text = dvUpcoming.Count.ToString();
                rptKanbanUpcoming.DataSource = dvUpcoming;
                rptKanbanUpcoming.DataBind();

                // Kanban Completed
                DataView dvCompleted = new DataView(dt);
                dvCompleted.RowFilter = "status = 'Completed'";
                litKanbanCompletedCount.Text = dvCompleted.Count.ToString();
                rptKanbanCompleted.DataSource = dvCompleted;
                rptKanbanCompleted.DataBind();

                // Table List
                rptFollowupsTable.DataSource = dt;
                rptFollowupsTable.DataBind();

                // Counselor Activities Tracker
                DataTable dtCounselors = Repo.GetAllCounselors();
                if (!dtCounselors.Columns.Contains("pending_count")) dtCounselors.Columns.Add("pending_count", typeof(int));
                if (!dtCounselors.Columns.Contains("completed_count")) dtCounselors.Columns.Add("completed_count", typeof(int));
                if (!dtCounselors.Columns.Contains("overdue_count")) dtCounselors.Columns.Add("overdue_count", typeof(int));

                foreach (DataRow row in dtCounselors.Rows)
                {
                    int cId = Convert.ToInt32(row["id"]);
                    row["pending_count"] = dt.AsEnumerable().Count(r => r.Field<int>("counselor_id") == cId && string.Equals(r.Field<string>("status"), "Pending", StringComparison.OrdinalIgnoreCase));
                    row["completed_count"] = dt.AsEnumerable().Count(r => r.Field<int>("counselor_id") == cId && string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase));
                    row["overdue_count"] = dt.AsEnumerable().Count(r => r.Field<int>("counselor_id") == cId && !string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase) && r.Field<DateTime>("followup_date") < today);
                }

                rptCounselorActivities.DataSource = dtCounselors;
                rptCounselorActivities.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Followup_list.LoadFollowupsData", ex);
            }
        }
    }
}
