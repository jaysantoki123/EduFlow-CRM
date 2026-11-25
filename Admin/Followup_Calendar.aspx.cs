using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Followup_Calendar : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        public DataTable FollowupsData { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    FollowupsData = _crmRepo.GetFollowups();
                }
                catch (Exception)
                {
                    FollowupsData = new DataTable();
                }
            }
        }
    }
}
