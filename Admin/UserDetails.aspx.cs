using System;
using System.Data;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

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

                ViewState["DetailUserId"] = id;
                if (id > 0) CurrentUser = _userRepo.GetUserById(id);
            }
            else
            {
                int id = ViewState["DetailUserId"] != null ? Convert.ToInt32(ViewState["DetailUserId"]) : GetQueryId("id");
                if (id > 0) CurrentUser = _userRepo.GetUserById(id);
            }
        }

        protected void btnToggleStatus_Click(object sender, EventArgs e)
        {
            int id = ViewState["DetailUserId"] != null ? Convert.ToInt32(ViewState["DetailUserId"]) : GetQueryId("id");
            if (id <= 0) return;

            DataRow row = _userRepo.GetUserById(id);
            if (row == null) return;

            string currentStatus = Convert.ToString(row["status"] ?? "Active");
            string newStatus = currentStatus.Equals("Active", StringComparison.OrdinalIgnoreCase) ? "Inactive" : "Active";

            _userRepo.UpdateUser(
                id,
                Convert.ToInt32(row["role_id"]),
                Convert.ToString(row["name"]),
                Convert.ToString(row["email"]),
                Convert.ToString(row["phone"] ?? ""),
                newStatus);

            CurrentUser = _userRepo.GetUserById(id);
            ShowAlert("User status updated to " + newStatus + ".");
        }

        protected void btnDeleteUserPerm_Click(object sender, EventArgs e)
        {
            int id = ViewState["DetailUserId"] != null ? Convert.ToInt32(ViewState["DetailUserId"]) : GetQueryId("id");
            if (id <= 0) return;

            try
            {
                int affected = _userRepo.DeleteUser(id);
                if (affected > 0)
                {
                    ClientScript.RegisterStartupScript(
                        GetType(),
                        "userDeleted",
                        "alert('User deleted successfully.'); window.location.href='" + ResolveUrl("~/Admin/Users.aspx") + "';",
                        true);
                }
                else
                {
                    ShowAlert("User not found.");
                }
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1451)
                    ShowAlert("This user cannot be deleted because other records (inquiries/counseling/follow-ups) are linked to this account.");
                else
                    ShowAlert("Database error: " + ex.Message);
            }
        }
    }
}
