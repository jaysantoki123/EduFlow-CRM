using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Counseling : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadSessions();
            }
        }

        private void LoadDropdowns()
        {
            ddlSessInquiry.DataSource = _crmRepo.GetInquiriesDropdown();
            ddlSessInquiry.DataTextField = "label";
            ddlSessInquiry.DataValueField = "id";
            ddlSessInquiry.DataBind();

            ddlSessCounselor.DataSource = _crmRepo.GetCounselorsDropdown();
            ddlSessCounselor.DataTextField = "name";
            ddlSessCounselor.DataValueField = "id";
            ddlSessCounselor.DataBind();
        }

        private void LoadSessions()
        {
            try
            {
                DataTable dt = _crmRepo.GetCounselingSessions();
                rptCounseling.DataSource = dt;
                rptCounseling.DataBind();

                int total = dt.Rows.Count;
                int completed = 0;
                int scheduled = 0;

                foreach (DataRow row in dt.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("Completed", StringComparison.OrdinalIgnoreCase))
                        completed++;
                    else if (st.Equals("Scheduled", StringComparison.OrdinalIgnoreCase))
                        scheduled++;
                }

                Dictionary<string, int> stats = _crmRepo.GetDashboardStats();
                lblTotalSessions.Text = total.ToString("N0");
                lblCompletedSessions.Text = completed.ToString("N0");
                lblScheduledSessions.Text = scheduled.ToString("N0");
                lblActiveCounselors.Text = stats["TotalCounselors"].ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading counseling sessions: " + ex.Message);
            }
        }

        protected void btnSaveSession_Click(object sender, EventArgs e)
        {
            Page.Validate("AddSession");
            if (!Page.IsValid ||
                !int.TryParse(ddlSessCounselor.SelectedValue, out int counselorId) || counselorId <= 0 ||
                !DateTime.TryParse(txtSessDate.Text, out DateTime sessionDate))
            {
                ClientScript.RegisterStartupScript(
                    GetType(), "reopenSessModal",
                    "new bootstrap.Modal(document.getElementById('addSessionModal')).show();", true);
                return;
            }

            try
            {
                int? inqId = int.TryParse(ddlSessInquiry.SelectedValue, out int iid) && iid > 0 ? (int?)iid : null;
                string sessionNo = "COU-" + DateTime.Now.ToString("yyyyMMdd-HHmmss");
                _crmRepo.InsertCounselingSession(
                    sessionNo, inqId, counselorId, sessionDate,
                    txtSessTime.Text.Trim(), ddlSessMode.SelectedValue, txtSessAgenda.Text.Trim(), "Scheduled");

                txtSessAgenda.Text = "";
                LoadSessions();
                ShowAlert("Counseling session scheduled.");
            }
            catch (Exception ex)
            {
                ShowAlert("Error scheduling session: " + ex.Message);
            }
        }

        protected void btnUpdateSession_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfSessionId.Value, out int id) || id <= 0) return;
            _crmRepo.UpdateCounselingStatus(id, ddlEditSessStatus.SelectedValue);
            LoadSessions();
            ShowAlert("Session status updated.");
        }

        protected void btnDeleteSession_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfSessionId.Value, out int id) || id <= 0) return;
            _crmRepo.DeleteCounselingSession(id);
            LoadSessions();
            ShowAlert("Session deleted.");
        }
    }
}
