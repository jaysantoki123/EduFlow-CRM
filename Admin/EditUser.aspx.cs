using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class EditUser : AdminBasePage
    {
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userId = GetQueryId("id");
                if (userId > 0)
                {
                    LoadUser(userId);
                }
            }
        }

        private void LoadUser(int userId)
        {
            try
            {
                DataRow row = _userRepo.GetUserById(userId);
                if (row == null)
                {
                    ShowAlert("User not found.");
                    return;
                }

                ViewState["EditUserId"] = userId;

                string fullName = Convert.ToString(row["name"] ?? "").Trim();
                string[] parts = fullName.Split(new[] { ' ' }, 2, StringSplitOptions.RemoveEmptyEntries);
                firstName.Text = parts.Length > 0 ? parts[0] : "";
                lastName.Text = parts.Length > 1 ? parts[1] : "";

                email.Text = Convert.ToString(row["email"] ?? "");
                phone.Text = Convert.ToString(row["phone"] ?? "");

                string dbStatus = Convert.ToString(row["status"] ?? "Active").ToLowerInvariant();
                if (status.Items.FindByValue(dbStatus) != null)
                {
                    status.SelectedValue = dbStatus;
                }

                int roleId = row["role_id"] != DBNull.Value ? Convert.ToInt32(row["role_id"]) : 3;
                switch (roleId)
                {
                    case 1:
                        selectedRole.Value = "admin";
                        break;
                    case 2:
                        selectedRole.Value = "manager";
                        break;
                    case 3:
                        selectedRole.Value = "counselor";
                        break;
                    default:
                        selectedRole.Value = "staff";
                        break;
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading user: " + ex.Message);
            }
        }

        protected void cvRole_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string role = selectedRole.Value;
            args.IsValid =
                role == "admin" ||
                role == "manager" ||
                role == "counselor" ||
                role == "staff";
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
        {
            Page.Validate("EditUser");
            if (!Page.IsValid)
                return;

            int userId = ViewState["EditUserId"] != null ? Convert.ToInt32(ViewState["EditUserId"]) : GetQueryId("id");
            if (userId <= 0)
            {
                ShowAlert("No valid user ID was provided.");
                return;
            }

            string fullName = (firstName.Text.Trim() + " " + lastName.Text.Trim()).Trim();
            string emailAddress = email.Text.Trim();
            string phoneNumber = phone.Text.Trim();
            string accountStatus = string.Equals(status.SelectedValue, "inactive", StringComparison.OrdinalIgnoreCase)
                ? "Inactive"
                : "Active";

            string roleName;
            switch (selectedRole.Value)
            {
                case "admin":
                    roleName = "Admin";
                    break;
                case "manager":
                    roleName = "Admission Manager";
                    break;
                default:
                    roleName = "Counselor";
                    break;
            }

            try
            {
                int roleId = _userRepo.GetRoleIdByName(roleName);
                if (roleId <= 0)
                {
                    roleId = selectedRole.Value == "admin" ? 1 : (selectedRole.Value == "manager" ? 2 : 3);
                }

                int updated = _userRepo.UpdateUser(userId, roleId, fullName, emailAddress, phoneNumber, accountStatus);
                if (updated > 0)
                {
                    ShowAlert("User updated successfully.");
                }
                else
                {
                    ShowAlert("User record was not found.");
                }
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1062)
                    ShowAlert("This email address is already registered to another user.");
                else
                    ShowAlert("Database error: " + ex.Message);
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating user: " + ex.Message);
            }
        }
    }
}
