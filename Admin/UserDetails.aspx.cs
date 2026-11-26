using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class UserDetails : AdminBasePage
    {
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();
        public DataRow CurrentUser { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = GetQueryId("id");
                if (id <= 0)
                {
                    DataTable all = _userRepo.GetAllUsers();
                    if (all.Rows.Count > 0) id = Convert.ToInt32(all.Rows[0]["id"]);
                }
                if (id > 0) CurrentUser = _userRepo.GetUserById(id);
            }
        }
    }
}
