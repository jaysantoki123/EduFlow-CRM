using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using MySql.Data.MySqlClient;

namespace EduFlow.Authentication
{
    public static class EmailService
    {
        public static string SmtpUser
        {
            get
            {
                string val = ConfigurationManager.AppSettings["EmailUser"];
                return !string.IsNullOrWhiteSpace(val) ? val.Trim() : "jaysantoki786@gmail.com";
            }
        }

        public static string SmtpPass
        {
            get
            {
                string val = ConfigurationManager.AppSettings["EmailPass"];
                return !string.IsNullOrWhiteSpace(val) ? val.Trim() : "xoiufsrdvoqzsctk";
            }
        }

        public static string SmtpHost
        {
            get
            {
                string val = ConfigurationManager.AppSettings["SmtpHost"];
                return !string.IsNullOrWhiteSpace(val) ? val.Trim() : "smtp.gmail.com";
            }
        }

        public static int SmtpPort
        {
            get
            {
                string val = ConfigurationManager.AppSettings["SmtpPort"];
                int port;
                return int.TryParse(val, out port) && port > 0 ? port : 587;
            }
        }

        /// <summary>
        /// Generates a cryptographically secure 6-digit numeric OTP.
        /// </summary>
        public static string GenerateOTP()
        {
            using (RandomNumberGenerator rng = RandomNumberGenerator.Create())
            {
                byte[] bytes = new byte[4];
                rng.GetBytes(bytes);
                uint random = BitConverter.ToUInt32(bytes, 0);
                int otp = (int)(random % 900000) + 100000;
                return otp.ToString();
            }
        }

        /// <summary>
        /// Stores the generated OTP in MySQL password_reset_otps table.
        /// </summary>
        public static bool StoreOtp(string email, string otp, int expiryMinutes = 15)
        {
            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(otp))
                return false;

            try
            {
                using (MySqlConnection conn = AdminDatabase.GetConnection())
                {
                    conn.Open();

                    // Invalidate previous unused OTPs for this email address
                    using (MySqlCommand invalidateCmd = new MySqlCommand(
                        "UPDATE password_reset_otps SET is_used = 1 WHERE email = @email AND is_used = 0", conn))
                    {
                        invalidateCmd.Parameters.AddWithValue("@email", email.Trim());
                        invalidateCmd.ExecuteNonQuery();
                    }

                    // Insert the newly generated OTP
                    using (MySqlCommand insertCmd = new MySqlCommand(
                        "INSERT INTO password_reset_otps (email, otp, expiry, is_used) VALUES (@email, @otp, @exp, 0)", conn))
                    {
                        insertCmd.Parameters.AddWithValue("@email", email.Trim());
                        insertCmd.Parameters.AddWithValue("@otp", otp.Trim());
                        insertCmd.Parameters.AddWithValue("@exp", DateTime.Now.AddMinutes(expiryMinutes));
                        insertCmd.ExecuteNonQuery();
                    }
                }
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[EmailService.StoreOtp Error] " + ex.Message);
                return false;
            }
        }

        /// <summary>
        /// Validates if an OTP matches the unexpired record for this email.
        /// </summary>
        public static bool ValidateOtp(string email, string otp)
        {
            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(otp))
                return false;

            try
            {
                using (MySqlConnection conn = AdminDatabase.GetConnection())
                {
                    conn.Open();
                    using (MySqlCommand cmd = new MySqlCommand(
                        "SELECT COUNT(*) FROM password_reset_otps WHERE email = @email AND otp = @otp AND is_used = 0 AND expiry >= @now", conn))
                    {
                        cmd.Parameters.AddWithValue("@email", email.Trim());
                        cmd.Parameters.AddWithValue("@otp", otp.Trim());
                        cmd.Parameters.AddWithValue("@now", DateTime.Now);
                        int count = Convert.ToInt32(cmd.ExecuteScalar());
                        return count > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[EmailService.ValidateOtp Error] " + ex.Message);
                return false;
            }
        }

        /// <summary>
        /// Validates OTP and updates password in the users table.
        /// </summary>
        public static bool ResetPasswordWithOtp(string email, string otp, string newPlainPassword, out string errorMessage)
        {
            errorMessage = null;

            if (string.IsNullOrWhiteSpace(email))
            {
                errorMessage = "Email address is missing. Please start over from the Forgot Password page.";
                return false;
            }

            if (string.IsNullOrWhiteSpace(otp))
            {
                errorMessage = "Please enter the 6-digit verification OTP.";
                return false;
            }

            if (string.IsNullOrWhiteSpace(newPlainPassword) || newPlainPassword.Length < 8)
            {
                errorMessage = "Password must be at least 8 characters long.";
                return false;
            }

            if (!ValidateOtp(email, otp))
            {
                errorMessage = "Invalid or expired OTP code. Please check your email or click Resend OTP.";
                return false;
            }

            try
            {
                string hashedPassword = AdminDatabase.CreatePasswordHash(newPlainPassword);

                using (MySqlConnection conn = AdminDatabase.GetConnection())
                {
                    conn.Open();

                    using (MySqlCommand updateCmd = new MySqlCommand(
                        "UPDATE users SET password = @pwd WHERE email = @email AND status = 'Active'", conn))
                    {
                        updateCmd.Parameters.AddWithValue("@pwd", hashedPassword);
                        updateCmd.Parameters.AddWithValue("@email", email.Trim());
                        int rows = updateCmd.ExecuteNonQuery();

                        if (rows <= 0)
                        {
                            errorMessage = "No active user account found with this email address.";
                            return false;
                        }
                    }

                    // Mark OTP as used
                    using (MySqlCommand markUsedCmd = new MySqlCommand(
                        "UPDATE password_reset_otps SET is_used = 1 WHERE email = @email AND otp = @otp", conn))
                    {
                        markUsedCmd.Parameters.AddWithValue("@email", email.Trim());
                        markUsedCmd.Parameters.AddWithValue("@otp", otp.Trim());
                        markUsedCmd.ExecuteNonQuery();
                    }
                }

                return true;
            }
            catch (Exception ex)
            {
                errorMessage = "An error occurred while resetting your password: " + ex.Message;
                return false;
            }
        }

        /// <summary>
        /// Sends a styled HTML email with the 6-digit OTP code using Gmail SMTP.
        /// </summary>
        public static bool SendPasswordResetEmail(string recipientEmail, string recipientName, string otp, string resetUrl, out string errorMessage)
        {
            errorMessage = null;

            try
            {
                using (SmtpClient client = new SmtpClient(SmtpHost, SmtpPort))
                {
                    client.EnableSsl = true;
                    client.UseDefaultCredentials = false;
                    client.Credentials = new NetworkCredential(SmtpUser, SmtpPass);
                    client.DeliveryMethod = SmtpDeliveryMethod.Network;
                    client.Timeout = 25000;

                    using (MailMessage mail = new MailMessage())
                    {
                        mail.From = new MailAddress(SmtpUser, "EduFlow CRM Support");
                        mail.To.Add(recipientEmail);
                        mail.Subject = "EduFlow CRM - Password Reset OTP Code: " + otp;
                        mail.IsBodyHtml = true;

                        string safeName = !string.IsNullOrWhiteSpace(recipientName) ? recipientName : "User";

                        mail.Body = string.Format(@"<!DOCTYPE html>
<html>
<head>
    <meta charset='utf-8'>
    <style>
        body {{ font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8fafc; margin: 0; padding: 20px; color: #1e293b; }}
        .container {{ max-width: 580px; margin: 0 auto; background: #ffffff; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 20px rgba(0,0,0,0.06); border: 1px solid #e2e8f0; }}
        .header {{ background: linear-gradient(135deg, #4f46e5 0%, #3730a3 100%); padding: 32px 24px; text-align: center; color: #ffffff; }}
        .header h1 {{ margin: 0; font-size: 24px; font-weight: 700; letter-spacing: -0.5px; }}
        .header p {{ margin: 8px 0 0 0; opacity: 0.9; font-size: 14px; }}
        .content {{ padding: 32px 28px; }}
        .otp-box {{ background: #f1f5f9; border: 2px dashed #4f46e5; border-radius: 12px; padding: 20px; text-align: center; margin: 24px 0; }}
        .otp-code {{ font-size: 34px; font-weight: 800; letter-spacing: 8px; color: #4f46e5; margin: 0; font-family: 'Courier New', Courier, monospace; }}
        .btn {{ display: inline-block; background: #4f46e5; color: #ffffff !important; padding: 12px 28px; border-radius: 8px; text-decoration: none; font-weight: 600; font-size: 14px; margin-top: 16px; }}
        .footer {{ background: #f8fafc; padding: 20px 24px; text-align: center; font-size: 12px; color: #64748b; border-top: 1px solid #e2e8f0; }}
    </style>
</head>
<body>
    <div class='container'>
        <div class='header'>
            <h1>EduFlow CRM</h1>
            <p>Password Reset Verification Code</p>
        </div>
        <div class='content'>
            <p>Hello <strong>{0}</strong>,</p>
            <p>We received a request to reset the password for your EduFlow CRM account. Please use the verification OTP code below to verify your identity and set a new password:</p>
            
            <div class='otp-box'>
                <p style='margin: 0 0 6px 0; font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #64748b;'>Your Verification OTP</p>
                <div class='otp-code'>{1}</div>
                <p style='margin: 8px 0 0 0; font-size: 12px; color: #94a3b8;'>Valid for 15 minutes</p>
            </div>

            <p style='margin-bottom: 8px;'>You can also directly click the button below to verify your code and continue:</p>
            <p style='text-align: center;'>
                <a href='{2}' class='btn'>Verify Code &amp; Reset Password</a>
            </p>

            <p style='margin-top: 24px; font-size: 13px; color: #64748b;'>If you did not request this password reset, please ignore this email. Your password will remain completely secure and unchanged.</p>
        </div>
        <div class='footer'>
            &copy; 2026 EduFlow CRM. All rights reserved.<br>
            Automated notification system &bull; Do not reply to this email.
        </div>
    </div>
</body>
</html>", safeName, otp, resetUrl);

                        client.Send(mail);
                        return true;
                    }
                }
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
                System.Diagnostics.Trace.WriteLine("[EmailService.SendPasswordResetEmail Error] " + ex.Message);
                return false;
            }
        }
    }
}
