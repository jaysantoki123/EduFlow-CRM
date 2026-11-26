using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class StudentDetails : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        public DataRow CurrentStudent { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = GetQueryId("id");
                if (id <= 0)
                {
                    DataTable all = _crmRepo.GetStudents();
                    if (all.Rows.Count > 0) id = Convert.ToInt32(all.Rows[0]["id"]);
                }
                if (id > 0) CurrentStudent = _crmRepo.GetStudentById(id);
            }
        }
    }
}
