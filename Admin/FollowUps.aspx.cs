using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class FollowUps : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadFollowups();
            }
        }

        private void LoadDropdowns()
        {
            ddlFupInquiry.DataSource = _crmRepo.GetInquiriesDropdown();
            ddlFupInquiry.DataTextField = "label";
            ddlFupInquiry.DataValueField = "id";
            ddlFupInquiry.DataBind();

            ddlFupCounselor.DataSource = _crmRepo.GetCounselorsDropdown();
            ddlFupCounselor.DataTextField = "name";
            ddlFupCounselor.DataValueField = "id";
            ddlFupCounselor.DataBind();
        }

        private void LoadFollowups()
        {
            try
            {
                DataTable dt = _crmRepo.GetFollowups();
                rptFollowups.DataSource = dt;
                rptFollowups.DataBind();

                int total = dt.Rows.Count;
                int pending = 0;
                int overdue = 0;
                int completed = 0;
                DateTime now = DateTime.Now;

                foreach (DataRow row in dt.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("Completed", StringComparison.OrdinalIgnoreCase))
                    {
                        completed++;
                    }
                    else if (st.Equals("Pending", StringComparison.OrdinalIgnoreCase))
                    {
                        pending++;
                        DateTime dtFollowup;
                        if (row["followup_date"] != DBNull.Value &&
                            DateTime.TryParse(row["followup_date"].ToString(), out dtFollowup) &&
                            dtFollowup < now)
                        {
                            overdue++;
                        }
                    }
                }

                lblTotalFollowups.Text = total.ToString("N0");
                lblPendingFollowups.Text = pending.ToString("N0");
                lblOverdueFollowups.Text = overdue.ToString("N0");
                lblCompletedFollowups.Text = completed.ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading follow-ups: " + ex.Message);
            }
        }

        protected void btnSaveFollowup_Click(object sender, EventArgs e)
        {
            Page.Validate("AddFollowup");
            if (!Page.IsValid ||
                !int.TryParse(ddlFupCounselor.SelectedValue, out int counselorId) || counselorId <= 0 ||
                !DateTime.TryParse(txtFupDate.Text, out DateTime fupDate))
            {
                ClientScript.RegisterStartupScript(
                    GetType(), "reopenFupModal",
                    "new bootstrap.Modal(document.getElementById('addFollowupModal')).show();", true);
                return;
            }

            try
            {
                int? inqId = int.TryParse(ddlFupInquiry.SelectedValue, out int iid) && iid > 0 ? (int?)iid : null;
                _crmRepo.InsertFollowup(
                    inqId, counselorId, ddlFupType.SelectedValue,
                    txtFupSubject.Text.Trim(), txtFupDesc.Text.Trim(),
                    fupDate, ddlFupPriority.SelectedValue, "Pending");

                txtFupSubject.Text = "";
                txtFupDesc.Text = "";
                LoadFollowups();
                ShowAlert("Follow-up added successfully.");
            }
            catch (Exception ex)
            {
                ShowAlert("Error adding follow-up: " + ex.Message);
            }
        }

        protected void btnUpdateFollowup_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfFollowupId.Value, out int id) || id <= 0) return;
            _crmRepo.UpdateFollowupStatus(id, ddlEditFupStatus.SelectedValue);
            LoadFollowups();
            ShowAlert("Follow-up status updated.");
        }

        protected void btnDeleteFollowup_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfFollowupId.Value, out int id) || id <= 0) return;
            _crmRepo.DeleteFollowup(id);
            LoadFollowups();
            ShowAlert("Follow-up deleted.");
        }

        public string GetRowFilterStatus(object status, object followupDate)
        {
            string st = Convert.ToString(status ?? "").Trim().ToLowerInvariant();
            if (st == "pending" && followupDate != null && followupDate != DBNull.Value)
            {
                DateTime dt;
                if (DateTime.TryParse(followupDate.ToString(), out dt) && dt < DateTime.Now)
                    return "overdue";
            }
            return st;
        }
    }
}
