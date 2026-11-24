using System;
using System.Data;
using System.Linq;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Followup_Calendar : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                litTodayDateBadge.Text = DateTime.Today.ToString("MMM dd");
                LoadCalendarData();
            }
        }

        private void LoadCalendarData()
        {
            try
            {
                DataTable dt = Repo.GetAllFollowups();
                DateTime today = DateTime.Today;

                int scheduled = dt.AsEnumerable().Count(r => r.Field<DateTime>("followup_date").Date == today);
                int completed = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase) && r.Field<DateTime>("followup_date").Date == today);
                int overdue = dt.AsEnumerable().Count(r => !string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase) && r.Field<DateTime>("followup_date") < today);
                int remaining = Math.Max(0, scheduled - completed);

                litScheduled.Text = scheduled.ToString();
                litCompleted.Text = completed.ToString();
                litOverdue.Text = overdue.ToString();
                litRemaining.Text = remaining.ToString();

                // Today's agenda
                DataView dvToday = new DataView(dt);
                dvToday.RowFilter = string.Format("followup_date >= #{0:yyyy-MM-dd}# AND followup_date < #{1:yyyy-MM-dd}#", today, today.AddDays(1));
                dvToday.Sort = "followup_date ASC";
                rptTodayAgenda.DataSource = dvToday;
                rptTodayAgenda.DataBind();

                // Overdue agenda
                DataView dvOverdue = new DataView(dt);
                dvOverdue.RowFilter = string.Format("status <> 'Completed' AND followup_date < #{0:yyyy-MM-dd}#", today);
                dvOverdue.Sort = "followup_date DESC";
                litOverdueCount.Text = dvOverdue.Count.ToString();
                rptOverdueAgenda.DataSource = dvOverdue;
                rptOverdueAgenda.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Followup_Calendar.LoadCalendarData", ex);
            }
        }
    }
}
