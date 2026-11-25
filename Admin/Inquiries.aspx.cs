using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Inquiries : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadInquiries();
            }
        }

        private void LoadInquiries()
        {
            try
            {
                DataTable dt = _crmRepo.GetInquiries();
                rptInquiries.DataSource = dt;
                rptInquiries.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading inquiries: " + ex.Message);
            }
        }
    }
}
