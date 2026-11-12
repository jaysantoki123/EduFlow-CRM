using System;
using System.Web;
using System.Web.UI;
using MySql.Data.MySqlClient;

namespace EduFlow.Authentication
{
    public partial class forgot_password : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                litAlert.Text = string.Empty;
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            Page.Validate("ForgotGroup");
            if (!Page.IsValid) return;

            string email = (txtEmail.Text ?? "").Trim();
            if (string.IsNullOrEmpty(email))
            {
                ShowAlert("Please enter a valid email address.", false);
                return;
            }

            try
            {
                string userName = null;
                bool userExists = false;

                using (MySqlConnection conn = AdminDatabase.GetConnection())
                {
                    conn.Open();
                    using (MySqlCommand cmd = new MySqlCommand(
                        "SELECT id, name FROM users WHERE email = @email AND status = 'Active' LIMIT 1", conn))
                    {
                        cmd.Parameters.AddWithValue("@email", email);
                        using (MySqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                userExists = true;
                                userName = reader["name"] != DBNull.Value ? reader["name"].ToString() : "User";
                            }
                        }
                    }
                }

                if (!userExists)
                {
                    ShowAlert("No active account was found with the email address: <strong>" + Server.HtmlEncode(email) + "</strong>. Please check and try again.", false);
                    return;
                }

                // Generate 6-digit secure OTP
                string otp = EmailService.GenerateOTP();

                // Store in DB and Session
                EmailService.StoreOtp(email, otp, 15);
                Session["ResetEmail"] = email;
                Session["ResetOTP"] = otp;
                Session["ResetOTPExpiry"] = DateTime.UtcNow.AddMinutes(15);

                // Build direct verification link
                string verifyUrl = Request.Url.GetLeftPart(UriPartial.Authority) +
                                  ResolveUrl("~/Authentication/Verify-Otp.aspx?email=" + HttpUtility.UrlEncode(email) + "&otp=" + otp);

                // Send email via Gmail SMTP
                string sendErr;
                bool sent = EmailService.SendPasswordResetEmail(email, userName, otp, verifyUrl, out sendErr);

                if (!sent)
                {
                    ShowAlert("Failed to send OTP email: " + Server.HtmlEncode(sendErr) + "<br><small class='text-muted'>For testing, your generated OTP is: <strong>" + otp + "</strong></small>", false);
                    return;
                }

                // Redirect to Verify-Otp.aspx with email pre-populated
                Response.Redirect("~/Authentication/Verify-Otp.aspx?email=" + HttpUtility.UrlEncode(email) + "&sent=1", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("An error occurred: " + Server.HtmlEncode(ex.Message), false);
            }
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            string alertClass = isSuccess ? "alert-success" : "alert-danger";
            string iconClass = isSuccess ? "fa-check-circle" : "fa-exclamation-triangle";
            litAlert.Text = string.Format(
                "<div class='alert {0} alert-dismissible fade show mb-4' role='alert'>" +
                "<i class='fas {1} me-2'></i>{2}" +
                "<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button>" +
                "</div>",
                alertClass, iconClass, message);
        }
    }
}
