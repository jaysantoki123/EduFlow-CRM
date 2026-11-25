using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Students : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudents();
            }
        }

        private void LoadStudents()
        {
            try
            {
                DataTable dt = _crmRepo.GetStudents();
                rptStudents.DataSource = dt;
                rptStudents.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading students: " + ex.Message);
            }
        }
    }
}
