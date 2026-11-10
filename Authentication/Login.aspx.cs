using System;
using System.Data;
using System.Web;
using System.Web.UI;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Authentication
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if already logged in
                if (Session["UserId"] != null)
                {
                    RedirectBasedOnRole(Session["UserRole"] != null ? Session["UserRole"].ToString() : "");
                }

                if (Request.QueryString["reset"] == "success")
                {
                    ClientScript.RegisterStartupScript(GetType(), "resetSuccessAlert",
                        "alert('Your password has been reset successfully! Please sign in with your new credentials.');", true);
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Page.Validate("LoginGroup");
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                using (MySqlConnection conn = AdminDatabase.GetConnection())
                using (MySqlCommand cmd = new MySqlCommand(@"
                    SELECT u.id, u.role_id, r.role_name, u.name, u.email, u.password, u.status
                    FROM users u
                    LEFT JOIN roles r ON u.role_id = r.id
                    WHERE u.email = @email AND u.status = 'Active' LIMIT 1", conn))
                {
                    cmd.Parameters.AddWithValue("@email", email);
                    conn.Open();

                    using (MySqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string storedPassword = reader["password"].ToString();
                            if (AdminDatabase.VerifyPasswordHash(password, storedPassword))
                            {
                                int userId = Convert.ToInt32(reader["id"]);
                                string name = reader["name"].ToString();
                                string roleName = reader["role_name"] != DBNull.Value ? reader["role_name"].ToString() : "Admission Manager";

                                Session["UserId"] = userId;
                                Session["UserName"] = name;
                                Session["UserRole"] = roleName;
                                Session["UserEmail"] = reader["email"].ToString();

                                if (chkRememberMe.Checked)
                                {
                                    HttpCookie cookie = new HttpCookie("EduCRM_User", email);
                                    cookie.Expires = DateTime.Now.AddDays(14);
                                    Response.Cookies.Add(cookie);
                                }

                                RedirectBasedOnRole(roleName);
                                return;
                            }
                        }
                    }
                }

                // If not found or password mismatch
                ClientScript.RegisterStartupScript(GetType(), "loginFail",
                    "alert('Invalid email address or password. Please try again.');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(GetType(), "loginErr",
                    string.Format("alert('Database error: {0}');", HttpUtility.JavaScriptStringEncode(ex.Message)), true);
            }
        }

        private void RedirectBasedOnRole(string roleName)
        {
            if (string.Equals(roleName, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Admin/Dashboard.aspx", false);
            }
            else if (string.Equals(roleName, "Counselor", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Counselor/Dashboard.aspx", false);
            }
            else
            {
                Response.Redirect("~/Admission-Manager/Dashboard.aspx", false);
            }
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
