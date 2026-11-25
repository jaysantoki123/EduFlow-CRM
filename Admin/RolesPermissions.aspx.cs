using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class RolesPermissions : AdminBasePage
    {
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();

        private static readonly HashSet<string> AllowedColors = new HashSet<string>(
            new[] { "primary", "info", "success", "warning", "danger", "tertiary", "purple", "pink" },
            StringComparer.OrdinalIgnoreCase);

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvRoleColor_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(selectedRoleColor.Value)
                && AllowedColors.Contains(selectedRoleColor.Value);
        }

        protected void cvPermissionData_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = false;
            if (string.IsNullOrWhiteSpace(permissionData.Value))
                return;

            try
            {
                var serializer = new JavaScriptSerializer();
                var values = serializer.Deserialize<List<string>>(permissionData.Value);
                args.IsValid = values != null && values.Count > 0
                    && values.All(v => !string.IsNullOrWhiteSpace(v) && v.Length <= 100);
            }
            catch
            {
                args.IsValid = false;
            }
        }

        protected void btnSaveRole_Click(object sender, EventArgs e)
        {
            Page.Validate("RoleValidation");
            if (!Page.IsValid)
            {
                ClientScript.RegisterStartupScript(
                    GetType(), "reopenRoleModal",
                    "document.getElementById('roleModal').classList.add('show');", true);
                return;
            }

            string name = roleName.Text.Trim();
            string mode = roleMode.Value == "edit" ? "edit" : "create";

            try
            {
                if (mode == "create")
                {
                    _userRepo.CreateRole(name);
                    ShowAlert("Role '" + name + "' created successfully.");
                }
                else
                {
                    ShowAlert("Role permissions updated.");
                }
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1062)
                    ShowAlert("A role with this name already exists.");
                else
                    ShowAlert("Database error: " + ex.Message);
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving role: " + ex.Message);
            }
        }
    }
}
