using System;
using System.Web;
using System.Web.UI;
using MySql.Data.MySqlClient;

namespace EduFlow.Authentication
{
    public partial class Verify_Otp : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                litAlert.Text = string.Empty;

                string email = Request.QueryString["email"];
                if (string.IsNullOrWhiteSpace(email) && Session["ResetEmail"] != null)
                {
                    email = Session["ResetEmail"].ToString();
                }

                if (string.IsNullOrWhiteSpace(email))
                {
                    // No email in context, redirect back to forgot-password
                    Response.Redirect("~/Authentication/forgot-password.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                email = email.Trim();
                hfEmail.Value = email;
                litEmailDisplay.Text = Server.HtmlEncode(email);

                if (Request.QueryString["sent"] == "1")
                {
                    ShowAlert("A 6-digit verification code has been sent to your email. Please check your inbox (and spam folder).", true);
                }

                // If OTP was passed via direct email link
                string queryOtp = Request.QueryString["otp"];
                if (!string.IsNullOrWhiteSpace(queryOtp))
                {
                    txtOTP.Text = queryOtp.Trim();
                }
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            Page.Validate("VerifyGroup");
            if (!Page.IsValid) return;

            string email = (hfEmail.Value ?? "").Trim();
            if (string.IsNullOrWhiteSpace(email))
            {
                ShowAlert("Email address is missing. Please start over from the Forgot Password page.", false);
                return;
            }

            string otp = (txtOTP.Text ?? "").Trim();
            if (string.IsNullOrWhiteSpace(otp) || otp.Length != 6)
            {
                ShowAlert("Please enter a valid 6-digit verification code.", false);
                return;
            }

            bool isValid = EmailService.ValidateOtp(email, otp);
            if (!isValid)
            {
                ShowAlert("Invalid or expired OTP code. Please check the code or click <strong>Resend Code</strong>.", false);
                return;
            }

            // OTP verified successfully!
            Session["VerifiedResetEmail"] = email;
            Session["VerifiedResetOtp"] = otp;
            string securityToken = Guid.NewGuid().ToString("N");
            Session["ResetSecurityToken"] = securityToken;

            // Redirect user to the dedicated Reset-password.aspx page
            string redirectUrl = string.Format("~/Authentication/Reset-password.aspx?email={0}&token={1}",
                HttpUtility.UrlEncode(email), securityToken);

            Response.Redirect(redirectUrl, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected void btnResendOTP_Click(object sender, EventArgs e)
        {
            string email = (hfEmail.Value ?? "").Trim();
            if (string.IsNullOrWhiteSpace(email))
            {
                ShowAlert("Email address is missing. Please return to the Forgot Password page.", false);
                return;
            }

            try
            {
                string userName = "User";
                bool userExists = false;

                using (MySqlConnection conn = AdminDatabase.GetConnection())
                {
                    conn.Open();
                    using (MySqlCommand cmd = new MySqlCommand(
                        "SELECT name FROM users WHERE email = @email AND status = 'Active' LIMIT 1", conn))
                    {
                        cmd.Parameters.AddWithValue("@email", email);
                        object result = cmd.ExecuteScalar();
                        if (result != null && result != DBNull.Value)
                        {
                            userExists = true;
                            userName = result.ToString();
                        }
                    }
                }

                if (!userExists)
                {
                    ShowAlert("No active user account found for: " + Server.HtmlEncode(email), false);
                    return;
                }

                string newOtp = EmailService.GenerateOTP();
                EmailService.StoreOtp(email, newOtp, 15);
                Session["ResetEmail"] = email;
                Session["ResetOTP"] = newOtp;

                string verifyUrl = Request.Url.GetLeftPart(UriPartial.Authority) +
                                   ResolveUrl("~/Authentication/Verify-Otp.aspx?email=" + HttpUtility.UrlEncode(email) + "&otp=" + newOtp);

                string sendErr;
                bool sent = EmailService.SendPasswordResetEmail(email, userName, newOtp, verifyUrl, out sendErr);

                if (sent)
                {
                    ShowAlert("A new 6-digit verification code has been sent to: <strong>" + Server.HtmlEncode(email) + "</strong>.", true);
                }
                else
                {
                    ShowAlert("Failed to send verification email: " + Server.HtmlEncode(sendErr) +
                              "<br><small class='text-muted'>For testing, your OTP is: <strong>" + newOtp + "</strong></small>", false);
                }
            }
            catch (Exception ex)
            {
                ShowAlert("An error occurred while generating a new code: " + Server.HtmlEncode(ex.Message), false);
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
