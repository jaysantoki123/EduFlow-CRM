
using System;
using System.Security.Cryptography;
using MySql.Data.MySqlClient;
using System.Web.UI;

namespace EduFlow.Admin
{
    public partial class AddUsers : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvRole_ServerValidate(
            object source,
            System.Web.UI.WebControls.ServerValidateEventArgs args)
        {
            args.IsValid =
                !string.IsNullOrWhiteSpace(selectedRole.Value) &&
                (selectedRole.Value == "admin" ||
                 selectedRole.Value == "manager" ||
                 selectedRole.Value == "counselor");
        }

        protected void btnCreateUser_Click(object sender, EventArgs e)
        {
            Page.Validate("CreateUser");

            if (!Page.IsValid)
                return;

            string first = firstName.Text.Trim();
            string last = lastName.Text.Trim();
            string fullName = (first + " " + last).Trim();

            string emailAddress = email.Text.Trim();
            string phoneNumber = phone.Text.Trim();
            string plainPassword = password.Text;

            string accountStatus =
                status.SelectedValue == "inactive"
                ? "Inactive"
                : "Active";

            if (fullName.Length > 100)
            {
                ShowMessage(
                    "The combined name must not exceed 100 characters.",
                    false);
                return;
            }

            string roleName;

            switch (selectedRole.Value)
            {
                case "admin":
                    roleName = "Admin";
                    break;

                case "manager":
                    roleName = "Admission Manager";
                    break;

                case "counselor":
                    roleName = "Counselor";
                    break;

                default:
                    ShowMessage("Please select a valid role.", false);
                    return;
            }

            try
            {
                string passwordHash =
                    CreatePasswordHash(plainPassword);

                using (MySqlConnection connection =
                    AdminDatabase.GetConnection())
                {
                    connection.Open();

                    int roleId;

                    // Find the selected role ID
                    using (MySqlCommand roleCommand =
                        new MySqlCommand(
                            "SELECT id FROM roles " +
                            "WHERE role_name = @roleName LIMIT 1",
                            connection))
                    {
                        roleCommand.Parameters.AddWithValue(
                            "@roleName", roleName);

                        object roleResult =
                            roleCommand.ExecuteScalar();

                        if (roleResult == null ||
                            roleResult == DBNull.Value)
                        {
                            ShowMessage(
                                "Selected role was not found in the database.",
                                false);
                            return;
                        }

                        roleId = Convert.ToInt32(roleResult);
                    }

                    // Insert user into database
                    string insertSql =
                        "INSERT INTO users " +
                        "(role_id, name, email, phone, password, status) " +
                        "VALUES " +
                        "(@roleId, @name, @email, @phone, @password, @status)";

                    using (MySqlCommand insertCommand =
                        new MySqlCommand(insertSql, connection))
                    {
                        insertCommand.Parameters.AddWithValue(
                            "@roleId", roleId);

                        insertCommand.Parameters.AddWithValue(
                            "@name", fullName);

                        insertCommand.Parameters.AddWithValue(
                            "@email", emailAddress);

                        insertCommand.Parameters.AddWithValue(
                            "@phone", phoneNumber);

                        insertCommand.Parameters.AddWithValue(
                            "@password", passwordHash);

                        insertCommand.Parameters.AddWithValue(
                            "@status", accountStatus);

                        insertCommand.ExecuteNonQuery();
                    }
                }

                ShowMessage(
                    "User created successfully and saved to the database.",
                    true);

                password.Text = "";
                confirmPassword.Text = "";
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1062)
                {
                    ShowMessage(
                        "This email address is already registered.",
                        false);
                }
                else
                {
                    ShowMessage(
                        "Database error: " + ex.Message,
                        false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage(
                    "Error creating user: " + ex.Message,
                    false);
            }
        }

        // Secure password hashing
        private static string CreatePasswordHash(
            string plainPassword)
        {
            const int iterations = 100000;

            byte[] salt = new byte[16];

            using (RandomNumberGenerator random =
                RandomNumberGenerator.Create())
            {
                random.GetBytes(salt);
            }

            byte[] hash;

            using (Rfc2898DeriveBytes pbkdf2 =
                new Rfc2898DeriveBytes(
                    plainPassword,
                    salt,
                    iterations,
                    HashAlgorithmName.SHA256))
            {
                hash = pbkdf2.GetBytes(32);
            }

            return "PBKDF2-SHA256$" +
                   iterations + "$" +
                   Convert.ToBase64String(salt) + "$" +
                   Convert.ToBase64String(hash);
        }

        // Display success or error message
        private void ShowMessage(
            string message,
            bool success)
        {
            lblMessage.Text = Server.HtmlEncode(message);

            lblMessage.ForeColor = success
                ? System.Drawing.Color.Green
                : System.Drawing.Color.Red;

            lblMessage.Style["display"] = "block";
            lblMessage.Style["margin-bottom"] = "15px";
        }
    }
}
