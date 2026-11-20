using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Counselor
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        public string CurrentUserName
        {
            get { return Session["UserName"] != null ? Session["UserName"].ToString() : "Counselor"; }
        }

        public string CurrentUserRole
        {
            get { return Session["UserRole"] != null ? Session["UserRole"].ToString() : "Counselor"; }
        }

        public string CurrentUserInitials
        {
            get
            {
                string name = CurrentUserName.Trim();
                if (string.IsNullOrEmpty(name)) return "C";
                string[] parts = name.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (parts.Length == 1) return parts[0].Substring(0, 1).ToUpperInvariant();
                return (parts[0].Substring(0, 1) + parts[parts.Length - 1].Substring(0, 1)).ToUpperInvariant();
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in; if not, redirect to login
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Authentication/Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
        }

        protected string GetSidebarLinkClass(string pageName)
        {
            string currentPage = System.IO.Path.GetFileName(Request.AppRelativeCurrentExecutionFilePath);

            return String.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase)
                ? "nav-link active"
                : "nav-link";
        }
    }
}
