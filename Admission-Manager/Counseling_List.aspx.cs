using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Counseling_list : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindSessionsData();
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            BindSessionsData();
        }

        private void BindSessionsData()
        {
            try
            {
                // Syllabus ADO.NET Disconnected Model (DataTable & DataView)
                DataTable dt = Repo.GetAllCounselingSessions();

                string keyword = txtSearch != null ? txtSearch.Text.Trim() : string.Empty;
                DataView dv = new DataView(dt);

                if (!string.IsNullOrEmpty(keyword))
                {
                    string safe = keyword.Replace("'", "''");
                    dv.RowFilter = string.Format("student_name LIKE '%{0}%' OR session_no LIKE '%{0}%' OR counselor_name LIKE '%{0}%' OR agenda LIKE '%{0}%'", safe);
                }

                // Stats calculation
                int todayCount = 0;
                int completedCount = 0;
                int scheduledCount = 0;
                DateTime today = DateTime.Today;

                foreach (DataRow row in dt.Rows)
                {
                    string status = Convert.ToString(row["status"]);
                    if (row["session_date"] != DBNull.Value)
                    {
                        DateTime sDate;
                        if (DateTime.TryParse(row["session_date"].ToString(), out sDate) && sDate.Date == today)
                            todayCount++;
                    }

                    if (string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase))
                        completedCount++;
                    else if (string.Equals(status, "Scheduled", StringComparison.OrdinalIgnoreCase))
                        scheduledCount++;
                }

                DataTable counselors = Repo.GetAllCounselors();

                litTodaySessions.Text = todayCount.ToString();
                litCompletedSessions.Text = completedCount.ToString();
                litScheduledSessions.Text = scheduledCount.ToString();
                litActiveCounselors.Text = counselors.Rows.Count.ToString();

                litCountAll.Text = dt.Rows.Count.ToString();
                litCountScheduled.Text = scheduledCount.ToString();
                litCountCompleted.Text = completedCount.ToString();

                // Bind Views
                rptSessionCards.DataSource = dv;
                rptSessionCards.DataBind();

                rptSessionsTable.DataSource = dv;
                rptSessionsTable.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading counseling sessions: " + ex.Message, false);
            }
        }
    }
}
