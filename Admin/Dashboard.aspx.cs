using System;
using System.Collections.Generic;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Dashboard : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            try
            {
                Dictionary<string, int> stats = _crmRepo.GetDashboardStats();
                lblTotalInquiries.Text = stats["TotalInquiries"].ToString("N0");
                lblTotalApplications.Text = stats["TotalApplications"].ToString("N0");
                lblTotalAdmissions.Text = stats["TotalAdmissions"].ToString("N0");
                lblTotalStudents.Text = stats["TotalStudents"].ToString("N0");
                lblTotalUsers.Text = stats["TotalUsers"].ToString("N0");
                lblTotalCounselors.Text = stats["TotalCounselors"].ToString("N0");
                lblPendingFollowups.Text = stats["PendingFollowups"].ToString("N0");

                rptRecentApplications.DataSource = _crmRepo.GetRecentApplications(5);
                rptRecentApplications.DataBind();

                Session["DashboardStats"] = stats;
            }
            catch (Exception)
            {
                lblTotalInquiries.Text = "Error";
            }
        }

        public string GetAppBadgeClass(object status)
        {
            string s = Convert.ToString(status ?? "").Trim().ToLowerInvariant();
            if (s == "approved" || s == "enrolled")
                return "badge-success";
            if (s == "rejected")
                return "badge-danger";
            if (s == "under review" || s == "document verification")
                return "badge-info";
            return "badge-warning";
        }
    }
}
