using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Couseling_History : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindHistory();
            }
        }

        private void BindHistory()
        {
            try
            {
                DataTable dt = Repo.GetAssignedCounselingSessions(CurrentCounselorId);
                var rows = dt.AsEnumerable().ToList();

                int total = rows.Count;
                int completed = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Completed", StringComparison.OrdinalIgnoreCase));
                int scheduled = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Scheduled", StringComparison.OrdinalIgnoreCase));
                int cancelled = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Cancelled", StringComparison.OrdinalIgnoreCase));

                litTotalSessions.Text = total.ToString();
                litCompleted.Text = completed.ToString();
                litScheduled.Text = scheduled.ToString();
                litCancelled.Text = cancelled.ToString();
                litSuccessRate.Text = (total > 0 ? (int)Math.Round((completed * 100.0) / total) : 0) + "%";

                List<string> filters = new List<string>();
                if (!string.IsNullOrEmpty(ddlFilterStatus.SelectedValue))
                    filters.Add("status = '" + ddlFilterStatus.SelectedValue.Replace("'", "''") + "'");

                if (!string.IsNullOrEmpty(ddlFilterMode.SelectedValue))
                    filters.Add("mode LIKE '%" + ddlFilterMode.SelectedValue.Replace("'", "''") + "%'");

                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                {
                    string q = txtSearch.Text.Trim().Replace("'", "''");
                    filters.Add(string.Format("(student_name LIKE '%{0}%' OR session_no LIKE '%{0}%')", q));
                }

                DataView dv = Repo.CreateFilteredDataView(dt, string.Join(" AND ", filters), "session_date DESC, id DESC");
                rptHistory.DataSource = dv;
                rptHistory.DataBind();
                pnlEmpty.Visible = dv.Count == 0;
            }
            catch (Exception ex)
            {
                LogError("Counselor.Couseling_History.BindHistory", ex);
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindHistory();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlFilterStatus.SelectedIndex = 0;
            ddlFilterMode.SelectedIndex = 0;
            txtSearch.Text = string.Empty;
            BindHistory();
        }
    }
}
