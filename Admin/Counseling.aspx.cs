using System;
using System.Data;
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
                LoadSessions();
            }
        }

        private void LoadSessions()
        {
            try
            {
                DataTable dt = _crmRepo.GetCounselingSessions();
                rptCounseling.DataSource = dt;
                rptCounseling.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading counseling sessions: " + ex.Message);
            }
        }
    }
}
