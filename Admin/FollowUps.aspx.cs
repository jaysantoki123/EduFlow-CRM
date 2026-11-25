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
                LoadFollowups();
            }
        }

        private void LoadFollowups()
        {
            try
            {
                DataTable dt = _crmRepo.GetFollowups();
                rptFollowups.DataSource = dt;
                rptFollowups.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading follow-ups: " + ex.Message);
            }
        }
    }
}
