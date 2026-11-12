using System;
using System.Web;
using System.Web.UI;

namespace EduFlow.Authentication
{
    public partial class Reset_password : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                litAlert.Text = string.Empty;

                string email = Request.QueryString["email"];
                if (string.IsNullOrWhiteSpace(email) && Session["VerifiedResetEmail"] != null)
                {
                    email = Session["VerifiedResetEmail"].ToString();
                }
                else if (string.IsNullOrWhiteSpace(email) && Session["ResetEmail"] != null)
                {
                    email = Session["ResetEmail"].ToString();
                }

                string otp = Request.QueryString["otp"];
                if (string.IsNullOrWhiteSpace(otp) && Session["VerifiedResetOtp"] != null)
                {
                    otp = Session["VerifiedResetOtp"].ToString();
                }

                string token = Request.QueryString["token"];
                bool isSessionTokenValid = !string.IsNullOrWhiteSpace(token) &&
                                           Session["ResetSecurityToken"] != null &&
                                           string.Equals(token, Session["ResetSecurityToken"].ToString(), StringComparison.OrdinalIgnoreCase);

                // Verify that the user came through OTP verification
                bool isOtpValid = !string.IsNullOrWhiteSpace(email) &&
                                  !string.IsNullOrWhiteSpace(otp) &&
                                  EmailService.ValidateOtp(email, otp);

                if (!isSessionTokenValid && !isOtpValid)
                {
                    // If not verified, redirect back to OTP verification page
                    string redirectUrl = string.IsNullOrWhiteSpace(email)
                        ? "~/Authentication/forgot-password.aspx"
                        : "~/Authentication/Verify-Otp.aspx?email=" + HttpUtility.UrlEncode(email);

                    Response.Redirect(redirectUrl, false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                email = (email ?? "").Trim();
                otp = (otp ?? "").Trim();

                hfEmail.Value = email;
                hfOtp.Value = otp;
                litEmailDisplay.Text = Server.HtmlEncode(email);
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            Page.Validate("ResetGroup");
            if (!Page.IsValid) return;

            string email = (hfEmail.Value ?? "").Trim();
            string otp = (hfOtp.Value ?? "").Trim();

            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(otp))
            {
                // Try reading from session
                if (Session["VerifiedResetEmail"] != null) email = Session["VerifiedResetEmail"].ToString();
                if (Session["VerifiedResetOtp"] != null) otp = Session["VerifiedResetOtp"].ToString();
            }

            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(otp))
            {
                ShowAlert("Session verification expired. Please verify your OTP again.", false);
                return;
            }

            string newPassword = txtNewPassword.Text;

            string errorMessage;
            bool success = EmailService.ResetPasswordWithOtp(email, otp, newPassword, out errorMessage);

            if (success)
            {
                // Clear all reset session variables
                Session.Remove("ResetEmail");
                Session.Remove("ResetOTP");
                Session.Remove("ResetOTPExpiry");
                Session.Remove("VerifiedResetEmail");
                Session.Remove("VerifiedResetOtp");
                Session.Remove("ResetSecurityToken");

                ShowAlert("<strong>Success!</strong> Your password has been successfully reset. Redirecting you to login...", true);

                // Redirect to Login.aspx with success query string
                ClientScript.RegisterStartupScript(GetType(), "redirectLogin",
                    "setTimeout(function() { window.location.href = 'Login.aspx?reset=success'; }, 1500);", true);
            }
            else
            {
                ShowAlert(errorMessage ?? "Failed to reset password. Please try again.", false);
            }
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            string alertClass = isSuccess ? "alert-success" : "alert-danger";
            string iconClass = isSuccess ? "fa-check-circle" : "fa-exclamation-triangle";
            litAlert.Text = string.Format(
                "<div class='alert {0} alert-dismissible fade show mb-3' role='alert'>" +
                "<i class='fas {1} me-2'></i>{2}" +
                "<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button>" +
                "</div>",
                alertClass, iconClass, message);
        }
    }
}
