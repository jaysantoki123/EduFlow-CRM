using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public class AuditLogEntry
    {
        public DateTime created_at { get; set; }
        public string user_name { get; set; }
        public string user_role { get; set; }
        public string action { get; set; }
        public string module_name { get; set; }
        public string details { get; set; }
        public string ip_address { get; set; }
    }

    public partial class Activity_Logs : AdmissionManagerBasePage
    {
        // Syllabus: Generics & Collections - Stack<T> representing LIFO audit trail
        private static readonly Stack<AuditLogEntry> _auditLogStack = new Stack<AuditLogEntry>();
        private static bool _initialized = false;

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                InitializeAuditLogs();
                LoadLogs();
            }
        }

        private void InitializeAuditLogs()
        {
            if (_initialized) return;

            lock (_auditLogStack)
            {
                if (_initialized) return;

                // Push initial audit entries in chronological order so newest is at the top of the stack (LIFO)
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddDays(-2).AddHours(4), user_name = "Admin User", user_role = "Admin", action = "login", module_name = "Auth", details = "User logged in successfully.", ip_address = "192.168.1.15" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddDays(-2).AddHours(6), user_name = "Admission Manager", user_role = "Admission Manager", action = "update", module_name = "Assignment", details = "Assigned inquiry INQ2026040 to counselor Rahul Gupta.", ip_address = "192.168.1.10" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddDays(-1).AddHours(2), user_name = "Sarah Patel", user_role = "Counselor", action = "create", module_name = "Inquiry", details = "Added new inquiry for Rajesh Kumar.", ip_address = "192.168.1.28" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddDays(-1).AddHours(5), user_name = "Rahul Gupta", user_role = "Counselor", action = "create", module_name = "Counseling", details = "Scheduled counseling session for student Amit Verma.", ip_address = "192.168.1.42" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddHours(-6), user_name = "Admission Manager", user_role = "Admission Manager", action = "update", module_name = "Verification", details = "Verified 10th and 12th marksheets for applicant.", ip_address = "192.168.1.10" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddHours(-3), user_name = "Admission Manager", user_role = "Admission Manager", action = "approve", module_name = "Admission", details = "Approved application and generated admission offer letter.", ip_address = "192.168.1.10" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddMinutes(-30), user_name = "Sarah Patel", user_role = "Counselor", action = "create", module_name = "Follow-up", details = "Added follow-up notes for student Rahul Kumar.", ip_address = "192.168.1.28" });
                _auditLogStack.Push(new AuditLogEntry { created_at = DateTime.Now.AddMinutes(-5), user_name = "Admin User", user_role = "Admin", action = "login", module_name = "Auth", details = "Admin user logged in to CRM dashboard.", ip_address = "192.168.1.15" });

                _initialized = true;
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            LoadLogs();
        }

        private void LoadLogs()
        {
            try
            {
                // Syllabus: Converting LIFO generic Stack<T> to collection
                List<AuditLogEntry> allLogs;
                lock (_auditLogStack)
                {
                    allLogs = _auditLogStack.ToList();
                }

                string search = txtLogSearch.Text.Trim();
                string role = ddlRoleFilter.SelectedValue;
                string action = ddlActionFilter.SelectedValue;

                // Syllabus: LINQ to Objects querying Generic List<T>
                var query = allLogs.AsEnumerable();

                if (!string.IsNullOrWhiteSpace(search))
                {
                    query = query.Where(l =>
                        (l.user_name != null && l.user_name.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0) ||
                        (l.details != null && l.details.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0) ||
                        (l.module_name != null && l.module_name.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0) ||
                        (l.ip_address != null && l.ip_address.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0));
                }

                if (role != "all")
                {
                    query = query.Where(l => string.Equals(l.user_role, role, StringComparison.OrdinalIgnoreCase));
                }

                if (action != "all")
                {
                    query = query.Where(l => string.Equals(l.action, action, StringComparison.OrdinalIgnoreCase));
                }

                var filteredList = query.OrderByDescending(l => l.created_at).ToList();

                rptActivityLogs.DataSource = filteredList;
                rptActivityLogs.DataBind();

                litTableInfo.Text = string.Format("Showing 1–{0} of {1} logs", filteredList.Count, allLogs.Count);
            }
            catch (Exception ex)
            {
                LogError("Activity_Logs.LoadLogs", ex);
            }
        }
    }
}
