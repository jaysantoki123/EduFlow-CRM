using System;
using System.Collections.Generic;
using System.Data;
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
            new[] { "primary", "info", "success", "warning", "danger", "tertiary", "purple", "pink", "admin", "manager", "counselor", "staff", "viewer" },
            StringComparer.OrdinalIgnoreCase);

        public string RolesJson { get; set; } = "[]";
        public string RolePermissionsJson { get; set; } = "{}";

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAdmin();

            if (!IsPostBack)
            {
                LoadRolesData();
            }
            else
            {
                // Re-hydrate JSON properties on postback for client-side matrix rendering
                LoadJsonData();
            }
        }

        private void LoadRolesData()
        {
            try
            {
                DataTable dtRoles = _userRepo.GetRolesWithUserCounts();
                rptRoleCards.DataSource = dtRoles;
                rptRoleCards.DataBind();

                LoadJsonData();
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading roles: " + ex.Message);
            }
        }

        private void LoadJsonData()
        {
            try
            {
                DataTable dtRoles = _userRepo.GetRolesWithUserCounts();
                var rolesList = new List<object>();
                foreach (DataRow r in dtRoles.Rows)
                {
                    rolesList.Add(new
                    {
                        id = Convert.ToInt32(r["id"]),
                        role_name = Convert.ToString(r["role_name"]),
                        description = Convert.ToString(r["description"]),
                        color = Convert.ToString(r["color"]),
                        is_system = Convert.ToInt32(r["is_system"]),
                        user_count = Convert.ToInt32(r["user_count"]),
                        permission_count = Convert.ToInt32(r["permission_count"])
                    });
                }

                var allPerms = _userRepo.GetAllRolePermissions();

                var serializer = new JavaScriptSerializer();
                RolesJson = serializer.Serialize(rolesList);
                RolePermissionsJson = serializer.Serialize(allPerms);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[RolesPermissions.LoadJsonData Error] " + ex.Message);
            }
        }

        public string GetRoleIcon(object colorObj, object nameObj)
        {
            string color = Convert.ToString(colorObj).ToLowerInvariant();
            string name = Convert.ToString(nameObj).ToLowerInvariant();

            if (name.Contains("admin") || color == "admin") return "fas fa-shield-alt";
            if (name.Contains("manager") || color == "manager") return "fas fa-user-tie";
            if (name.Contains("counselor") || color == "counselor") return "fas fa-headset";
            if (name.Contains("staff") || color == "staff") return "fas fa-user";
            if (name.Contains("viewer") || color == "viewer") return "fas fa-eye";
            return "fas fa-user-shield";
        }

        protected void cvRoleColor_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(selectedRoleColor.Value)
                && AllowedColors.Contains(selectedRoleColor.Value);
        }

        protected void cvPermissionData_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = true; // Permissions can be empty or populated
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
            string desc = (roleDesc.Text ?? "").Trim();
            string color = (selectedRoleColor.Value ?? "primary").Trim();
            string mode = roleMode.Value == "edit" ? "edit" : "create";

            List<string> permissions = ParsePermissions(permissionData.Value);

            try
            {
                if (mode == "create")
                {
                    int newId = _userRepo.CreateRole(name, desc, color, permissions);
                    ShowAlert("Role '" + name + "' created successfully.");
                }
                else
                {
                    int roleId;
                    if (int.TryParse(hfEditRoleId.Value, out roleId) && roleId > 0)
                    {
                        _userRepo.UpdateRole(roleId, name, desc, color, permissions);
                        ShowAlert("Role '" + name + "' updated successfully.");
                    }
                    else
                    {
                        ShowAlert("Invalid role ID specified for edit.");
                        return;
                    }
                }

                // Reset form fields
                roleName.Text = string.Empty;
                roleDesc.Text = string.Empty;
                selectedRoleColor.Value = "primary";
                hfEditRoleId.Value = "0";
                roleMode.Value = "create";
                permissionData.Value = string.Empty;

                LoadRolesData();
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

        protected void btnConfirmDeleteRole_Click(object sender, EventArgs e)
        {
            int roleId;
            if (!int.TryParse(hfDeleteRoleId.Value, out roleId) || roleId <= 0)
            {
                ShowAlert("Invalid role selected for deletion.");
                return;
            }

            string err;
            bool success = _userRepo.DeleteRole(roleId, out err);
            if (success)
            {
                ShowAlert("Role deleted successfully.");
            }
            else
            {
                ShowAlert(err ?? "Failed to delete role.");
            }

            hfDeleteRoleId.Value = "0";
            LoadRolesData();
        }

        protected void btnSaveMatrix_Click(object sender, EventArgs e)
        {
            string json = matrixData.Value;
            if (string.IsNullOrWhiteSpace(json))
            {
                ShowAlert("No changes to save.");
                return;
            }

            try
            {
                var serializer = new JavaScriptSerializer();
                var rawDict = serializer.Deserialize<Dictionary<string, List<string>>>(json);

                var matrixDict = new Dictionary<int, List<string>>();
                if (rawDict != null)
                {
                    foreach (var kvp in rawDict)
                    {
                        int rId;
                        if (int.TryParse(kvp.Key, out rId))
                        {
                            matrixDict[rId] = kvp.Value ?? new List<string>();
                        }
                    }
                }

                _userRepo.SaveMatrixPermissions(matrixDict);
                ShowAlert("Permission matrix saved successfully.");
                LoadRolesData();
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving permission matrix: " + ex.Message);
            }
        }

        private List<string> ParsePermissions(string raw)
        {
            List<string> list = new List<string>();
            if (string.IsNullOrWhiteSpace(raw)) return list;

            try
            {
                var serializer = new JavaScriptSerializer();
                var items = serializer.Deserialize<List<string>>(raw);
                if (items != null)
                {
                    foreach (var item in items)
                    {
                        string code = NormalizePermissionCode(item);
                        if (!string.IsNullOrWhiteSpace(code))
                        {
                            list.Add(code);
                        }
                    }
                }
            }
            catch
            {
                // Fallback for comma separated
                string[] parts = raw.Split(',');
                foreach (var p in parts)
                {
                    string code = NormalizePermissionCode(p);
                    if (!string.IsNullOrWhiteSpace(code)) list.Add(code);
                }
            }

            return list.Distinct().ToList();
        }

        private string NormalizePermissionCode(string input)
        {
            if (string.IsNullOrWhiteSpace(input)) return string.Empty;
            input = input.Trim();
            if (input.Contains(":"))
            {
                var parts = input.Split(':');
                string module = parts[0].Trim().ToLowerInvariant().Replace("-", "").Replace(" ", "");
                string action = parts.Length > 1 ? parts[1].Trim().ToLowerInvariant() : "";
                if (action == "export") return module + "_export";
                if (action == "full") return module + "_full";
                return module + "_" + action;
            }
            return input.Trim().ToLowerInvariant();
        }
    }
}
