using System;
using System.Collections.Generic;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Reports : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        public Dictionary<string, int> ReportStats { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    ReportStats = _crmRepo.GetDashboardStats();
                }
                catch (Exception)
                {
                    ReportStats = new Dictionary<string, int>();
                }
            }
        }
    }
}
