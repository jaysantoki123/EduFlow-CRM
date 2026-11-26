using System;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.UI;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class Users : System.Web.UI.Page
    {
        private string ConnectionString
        {
            get
            {
                ConnectionStringSettings settings =
                    ConfigurationManager.ConnectionStrings["EduCRMConnection"];

                if (settings == null)
                {
                    throw new Exception(
                        "EduCRMConnection was not found in Web.config.");
                }

                return settings.ConnectionString;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        // ==========================================
        // LOAD USERS FROM DATABASE
        // ==========================================

        private void LoadUsers()
        {
            try
            {
                DataTable users = new DataTable();

                using (MySqlConnection con =
                    new MySqlConnection(ConnectionString))
                {
                    string query = @"
                        SELECT
                            u.id,
                            u.role_id,
                            u.name,
                            u.email,
                            u.phone,
                            u.status,
                            u.created_at,
                            (SELECT COUNT(*) FROM inquiries i WHERE i.counselor_id = u.id) AS lead_count,
                            (SELECT COUNT(*) FROM counseling_sessions cs WHERE cs.counselor_id = u.id) AS session_count
                        FROM users u
                        ORDER BY u.id DESC";

                    using (MySqlDataAdapter adapter =
                        new MySqlDataAdapter(query, con))
                    {
                        adapter.Fill(users);
                    }
                }

                // Bind Grid View Repeater
                rptUsersGrid.DataSource = users;
                rptUsersGrid.DataBind();

                // Bind Table View Repeater
                rptUsersTable.DataSource = users;
                rptUsersTable.DataBind();

                // Total users
                lblTotalUsers.Text = users.Rows.Count.ToString();
                lblTableTotal.Text = users.Rows.Count.ToString();

                // Role counts
                int adminCount = 0;
                int managerCount = 0;
                int counselorCount = 0;
                int otherCount = 0;

                foreach (DataRow row in users.Rows)
                {
                    string role = GetRoleCssClass(row["role_id"]);

                    switch (role)
                    {
                        case "admin":
                            adminCount++;
                            break;

                        case "manager":
                            managerCount++;
                            break;

                        case "counselor":
                            counselorCount++;
                            break;

                        default:
                            otherCount++;
                            break;
                    }
                }

                lblAdminCount.Text = adminCount.ToString();
                lblManagerCount.Text = managerCount.ToString();
                lblCounselorCount.Text = counselorCount.ToString();
                lblOtherCount.Text = otherCount.ToString();
            }
            catch (Exception ex)
            {
                ShowMessage("Database Error: " + ex.Message);
            }
        }

        // ==========================================
        // DELETE USER FROM DATABASE
        // ==========================================

        protected void DeleteUser_Click(object sender, EventArgs e)
        {
            try
            {
                int userId;

                if (!int.TryParse(hfDeleteUserId.Value, out userId))
                {
                    ShowMessage("Invalid user selected.");
                    return;
                }

                using (MySqlConnection con =
                    new MySqlConnection(ConnectionString))
                {
                    string query = "DELETE FROM users WHERE id = @UserId";

                    using (MySqlCommand cmd =
                        new MySqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);

                        con.Open();

                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            LoadUsers();
                            ShowMessage("User deleted successfully.");
                        }
                        else
                        {
                            ShowMessage("User not found.");
                        }
                    }
                }
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1451)
                {
                    ShowMessage(
                        "This user cannot be deleted because other records are linked to this account.");
                }
                else
                {
                    ShowMessage("Database Error: " + ex.Message);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // ==========================================
        // DISPLAY MESSAGE
        // ==========================================

        private void ShowMessage(string message)
        {
            string safeMessage =
                HttpUtility.JavaScriptStringEncode(message);

            ClientScript.RegisterStartupScript(
                GetType(),
                Guid.NewGuid().ToString(),
                "alert('" + safeMessage + "');",
                true);
        }

        // ==========================================
        // GET USER INITIALS
        // ==========================================

        public string GetInitials(object name)
        {
            if (name == null || name == DBNull.Value)
                return "U";

            string fullName = name.ToString().Trim();

            if (fullName.Length == 0)
                return "U";

            string[] parts = fullName.Split(
                new char[] { ' ' },
                StringSplitOptions.RemoveEmptyEntries);

            if (parts.Length == 1)
                return parts[0].Substring(0, 1).ToUpperInvariant();

            return (
                parts[0].Substring(0, 1) +
                parts[parts.Length - 1].Substring(0, 1)
            ).ToUpperInvariant();
        }

        // ==========================================
        // GET ROLE NAME
        // ==========================================

        public string GetRoleName(object roleId)
        {
            if (roleId == null || roleId == DBNull.Value)
                return "Unknown";

            int id;

            if (!int.TryParse(roleId.ToString(), out id))
                return "Unknown";

            switch (id)
            {
                case 1:
                    return "Administrator";

                case 2:
                    return "Manager";

                case 3:
                    return "Counselor";

                default:
                    return "Staff";
            }
        }

        // ==========================================
        // GET ROLE CSS CLASS
        // ==========================================

        public string GetRoleCssClass(object roleId)
        {
            if (roleId == null || roleId == DBNull.Value)
                return "staff";

            int id;

            if (!int.TryParse(roleId.ToString(), out id))
                return "staff";

            switch (id)
            {
                case 1:
                    return "admin";

                case 2:
                    return "manager";

                case 3:
                    return "counselor";

                default:
                    return "staff";
            }
        }

        // ==========================================
        // GET ROLE ICON
        // ==========================================

        public string GetRoleIcon(object roleId)
        {
            string role = GetRoleCssClass(roleId);

            switch (role)
            {
                case "admin":
                    return "fas fa-shield-alt";

                case "manager":
                    return "fas fa-user-tie";

                case "counselor":
                    return "fas fa-headset";

                case "staff":
                    return "fas fa-user";

                default:
                    return "fas fa-user";
            }
        }

        // ==========================================
        // GET ACCESS LEVEL
        // ==========================================

        public string GetAccessLevel(object roleId)
        {
            string role = GetRoleCssClass(roleId);

            switch (role)
            {
                case "admin":
                    return "Full";

                case "manager":
                    return "High";

                case "counselor":
                    return "Medium";

                default:
                    return "Limited";
            }
        }

        // ==========================================
        // GET STATUS NAME
        // ==========================================

        public string GetStatusName(object status)
        {
            if (status == null || status == DBNull.Value)
                return "Unknown";

            string value = status.ToString().Trim().ToLowerInvariant();

            switch (value)
            {
                case "1":
                case "active":
                    return "Active";

                case "0":
                case "inactive":
                    return "Inactive";

                case "2":
                case "suspended":
                    return "Suspended";

                default:
                    return "Unknown";
            }
        }

        // ==========================================
        // GET STATUS CSS CLASS
        // ==========================================

        public string GetStatusCssClass(object status)
        {
            if (status == null || status == DBNull.Value)
                return "inactive";

            string value = status.ToString().Trim().ToLowerInvariant();

            switch (value)
            {
                case "1":
                case "active":
                    return "active";

                case "0":
                case "inactive":
                    return "inactive";

                case "2":
                case "suspended":
                    return "suspended";

                default:
                    return "inactive";
            }
        }

        // ==========================================
        // FORMAT DATE
        // ==========================================

        public string FormatDate(object date)
        {
            if (date == null || date == DBNull.Value)
                return "Not available";

            DateTime result;

            if (DateTime.TryParse(date.ToString(), out result))
                return result.ToString("dd MMM yyyy");

            return "Not available";
        }
    }
}