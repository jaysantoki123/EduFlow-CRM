using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Change_Password : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();
        }

        protected void cvDifferentPassword_ServerValidate(
            object source,
            ServerValidateEventArgs args)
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
            {
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserId"] ?? 2);
                string currentPass = currentPassword.Text;
                string newPass = newPassword.Text;

                string errorMessage;
                bool success = Repo.ChangePassword(userId, currentPass, newPass, out errorMessage);

                if (success)
                {
                    litPasswordAlert.Text = "<div class='alert alert-success mb-3' role='alert'><i class='fas fa-check-circle me-2'></i> Password updated successfully! Keep your new credentials safe.</div>";
                    currentPassword.Text = string.Empty;
                    newPassword.Text = string.Empty;
                    confirmPassword.Text = string.Empty;

                    if (logoutAll.Checked)
                    {
                        // Log out of session and redirect to login
                        Session.Clear();
                        Session.Abandon();
                        Response.Redirect("~/Authentication/Login.aspx", false);
                        Context.ApplicationInstance.CompleteRequest();
                    }
                }
                else
                {
                    litPasswordAlert.Text = "<div class='alert alert-danger mb-3' role='alert'><i class='fas fa-times-circle me-2'></i> " + Server.HtmlEncode(errorMessage ?? "Failed to change password.") + "</div>";
                }
            }
            catch (Exception ex)
            {
                LogError("Change_Password.btnUpdatePassword_Click", ex);
                litPasswordAlert.Text = "<div class='alert alert-danger mb-3' role='alert'><i class='fas fa-times-circle me-2'></i> An error occurred: " + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }
    }
}
