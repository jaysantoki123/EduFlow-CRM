using System;
using System.Data;
using System.Linq;
using System.Web.UI;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Counseling_History : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                LoadHistoryData();
            }
        }

        private void LoadHistoryData()
        {
            try
            {
                DataTable dt = Repo.GetAllCounselingSessions();

                int total = dt.Rows.Count;
                int completed = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Completed", StringComparison.OrdinalIgnoreCase));
                int cancelled = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Cancelled", StringComparison.OrdinalIgnoreCase));
                int noShow = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "No-Show", StringComparison.OrdinalIgnoreCase));

                litTotalSessions.Text = total.ToString();
                litCompletedSessions.Text = completed.ToString();
                litCancelledSessions.Text = cancelled.ToString();
                litNoShowSessions.Text = noShow.ToString();
                litSuccessRate.Text = total > 0 ? string.Format("{0:0}%", ((double)completed / total) * 100) : "100%";
                litAvgRating.Text = "4.8";

                // Bind past counseling sessions
                DataView dv = new DataView(dt);
                dv.Sort = "session_date DESC, id DESC";
                rptHistoryCards.DataSource = dv;
                rptHistoryCards.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Counseling_History.LoadHistoryData", ex);
            }
        }
    }
}
