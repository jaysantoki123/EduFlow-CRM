using System;
using System.Data;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduCRM
{
    public partial class EditProfile : System.Web.UI.Page
    {
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            try
            {
                string adminEmail = Convert.ToString(Session["AdminEmail"] ?? "");
                DataRow row = !string.IsNullOrWhiteSpace(adminEmail) ? _userRepo.GetUserByEmail(adminEmail) : null;

                if (row != null)
                {
                    ViewState["EditProfileUserId"] = Convert.ToInt32(row["id"]);
                    txtFullName.Text = Convert.ToString(row["name"] ?? "");
                    txtUsername.Text = Convert.ToString(Session["AdminUsername"] ?? "admin");
                    txtEmail.Text = Convert.ToString(row["email"] ?? "");
                    txtPhone.Text = Convert.ToString(row["phone"] ?? "");
                    txtRole.Text = Convert.ToString(row["role_name"] ?? "Admin");

                    DateTime created;
                    if (row["created_at"] != DBNull.Value && DateTime.TryParse(row["created_at"].ToString(), out created))
                        txtJoinedDate.Text = created.ToString("dd MMM yyyy");
                }
                else
                {
                    txtFullName.Text = Convert.ToString(Session["AdminName"] ?? "Admin User");
                    txtUsername.Text = Convert.ToString(Session["AdminUsername"] ?? "admin");
                    txtEmail.Text = adminEmail;
                    txtPhone.Text = Convert.ToString(Session["AdminPhone"] ?? "");
                    txtRole.Text = Convert.ToString(Session["AdminRole"] ?? "System Administrator");
                }
            }
            catch (Exception)
            {
                // Keep defaults if DB is unavailable
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFullName.Text))
            {
                lblMessage.Text = "Please enter your full name.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (string.IsNullOrWhiteSpace(txtEmail.Text))
            {
                lblMessage.Text = "Please enter your email address.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (string.IsNullOrWhiteSpace(txtPhone.Text))
            {
                lblMessage.Text = "Please enter your phone number.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                int userId = ViewState["EditProfileUserId"] != null ? Convert.ToInt32(ViewState["EditProfileUserId"]) : 0;
                if (userId > 0)
                {
                    _userRepo.UpdateProfile(userId, txtFullName.Text.Trim(), txtEmail.Text.Trim(), txtPhone.Text.Trim());
                }

                Session["AdminName"] = txtFullName.Text.Trim();
                Session["AdminEmail"] = txtEmail.Text.Trim();
                Session["AdminPhone"] = txtPhone.Text.Trim();
                Session["AdminUsername"] = txtUsername.Text.Trim();

                lblMessage.Text = "Profile updated successfully.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            catch (MySqlException ex)
            {
                lblMessage.Text = "Database error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
