using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Applications : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadApplications();
            }
        }

        private void LoadApplications()
        {
            try
            {
                DataTable dt = _crmRepo.GetApplications();
                rptApplications.DataSource = dt;
                rptApplications.DataBind();

                int total = dt.Rows.Count;
                int review = 0;
                int approved = 0;
                int enrolled = 0;

                foreach (DataRow row in dt.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("Under Review", StringComparison.OrdinalIgnoreCase) ||
                        st.Equals("Document Verification", StringComparison.OrdinalIgnoreCase))
                        review++;
                    else if (st.Equals("Approved", StringComparison.OrdinalIgnoreCase))
                        approved++;
                    else if (st.Equals("Enrolled", StringComparison.OrdinalIgnoreCase))
                        enrolled++;
                }

                lblTotalApplications.Text = total.ToString("N0");
                lblUnderReview.Text = review.ToString("N0");
                lblApproved.Text = approved.ToString("N0");
                lblEnrolled.Text = enrolled.ToString("N0");
                lblShowingTotal.Text = total.ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading applications: " + ex.Message);
            }
        }
    }
}
