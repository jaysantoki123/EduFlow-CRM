using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class ApplicationDetails : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        public DataRow CurrentApplication { get; private set; }
        public DataTable ApplicationDocuments { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = GetQueryId("id");
                if (id > 0)
                {
                    CurrentApplication = _crmRepo.GetApplicationById(id);
                    ApplicationDocuments = _crmRepo.GetDocumentsByApplication(id);
                }
            }
        }
    }
}
