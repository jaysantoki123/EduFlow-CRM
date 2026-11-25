using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class ChangePassword : AdminBasePage
    {
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvDifferentPassword_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string current = currentPassword.Text;
            string newPass = newPassword.Text;

            args.IsValid =
                !string.IsNullOrEmpty(current) &&
                !string.IsNullOrEmpty(newPass) &&
                !string.Equals(current, newPass, StringComparison.Ordinal);
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            Page.Validate("ChangePassword");
            if (!Page.IsValid)
                return;

            string currentPass = currentPassword.Text;
            string newPass = newPassword.Text;
            bool logOutOtherDevices = logoutAll.Checked;

            try
            {
                string adminEmail = Convert.ToString(Session["AdminEmail"] ?? "");
                DataRow userRow = !string.IsNullOrWhiteSpace(adminEmail) ? _userRepo.GetUserByEmail(adminEmail) : null;

                if (userRow == null)
                {
                    ShowAlert("Admin account was not found in the database.");
                    return;
                }

                int userId = Convert.ToInt32(userRow["id"]);
                string error;
                if (_userRepo.ChangePassword(userId, currentPass, newPass, out error))
                {
                    currentPassword.Text = "";
                    newPassword.Text = "";
                    confirmPassword.Text = "";
                    if (logOutOtherDevices)
                    {
                        Session.Clear();
                    }
                    ShowAlert("Password updated successfully.");
                }
                else
                {
                    ShowAlert(error ?? "Unable to update password.");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Database error: " + ex.Message);
            }
        }
    }
}
