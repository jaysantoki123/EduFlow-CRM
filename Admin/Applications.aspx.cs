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
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading applications: " + ex.Message);
            }
        }
    }
}
