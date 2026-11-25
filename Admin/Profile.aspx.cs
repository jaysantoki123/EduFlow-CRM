using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class Profile : AdminBasePage
    {
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAdminProfile();
            }
        }

        private void LoadAdminProfile()
        {
            try
            {
                string adminEmail = Convert.ToString(Session["AdminEmail"] ?? "");
                DataRow row = !string.IsNullOrWhiteSpace(adminEmail) ? _userRepo.GetUserByEmail(adminEmail) : null;

                if (row != null)
                {
                    ViewState["ProfileUserId"] = Convert.ToInt32(row["id"]);
                    string fullName = Convert.ToString(row["name"] ?? "").Trim();
                    string[] parts = fullName.Split(new[] { ' ' }, 2, StringSplitOptions.RemoveEmptyEntries);
                    editFirstName.Text = parts.Length > 0 ? parts[0] : "";
                    editLastName.Text = parts.Length > 1 ? parts[1] : "";
                    editEmail.Text = Convert.ToString(row["email"] ?? "");
                    editPhone.Text = Convert.ToString(row["phone"] ?? "");
                }
                else
                {
                    string name = Convert.ToString(Session["AdminName"] ?? "Admin User").Trim();
                    string[] parts = name.Split(new[] { ' ' }, 2, StringSplitOptions.RemoveEmptyEntries);
                    editFirstName.Text = parts.Length > 0 ? parts[0] : "";
                    editLastName.Text = parts.Length > 1 ? parts[1] : "";
                    editEmail.Text = adminEmail;
                    editPhone.Text = Convert.ToString(Session["AdminPhone"] ?? "");
                }
            }
            catch (Exception)
            {
                // Keep existing UI defaults if database is unreachable
            }
        }

        protected void cvEditDob_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime dob;
            args.IsValid =
                DateTime.TryParse(args.Value, out dob)
                && dob >= new DateTime(1900, 1, 1)
                && dob.Date <= DateTime.Today;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            Page.Validate("EditProfile");
            if (!Page.IsValid)
                return;

            string fullName = (editFirstName.Text.Trim() + " " + editLastName.Text.Trim()).Trim();
            string emailAddress = editEmail.Text.Trim();
            string phoneNumber = editPhone.Text.Trim();

            try
            {
                int userId = ViewState["ProfileUserId"] != null ? Convert.ToInt32(ViewState["ProfileUserId"]) : 0;
                if (userId > 0)
                {
                    _userRepo.UpdateProfile(userId, fullName, emailAddress, phoneNumber);
                }

                Session["AdminName"] = fullName;
                Session["AdminEmail"] = emailAddress;
                Session["AdminPhone"] = phoneNumber;

                ShowAlert("Profile updated successfully.");
            }
            catch (MySqlException ex)
            {
                ShowAlert("Database error: " + ex.Message);
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating profile: " + ex.Message);
            }
        }
    }
}
