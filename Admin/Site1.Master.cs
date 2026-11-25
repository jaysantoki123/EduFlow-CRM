using System;

namespace EduFlow
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        public string AdminName
        {
            get
            {
                if (Session["AdminName"] != null)
                    return Session["AdminName"].ToString();

                return "Admin User";
            }
        }

        public string AdminRole
        {
            get
            {
                if (Session["AdminRole"] != null)
                    return Session["AdminRole"].ToString();

                return "System Administrator";
            }
        }

        public string AdminInitials
        {
            get
            {
                string name = AdminName.Trim();

                if (string.IsNullOrEmpty(name))
                    return "AD";

                string[] parts = name.Split(' ');

                if (parts.Length >= 2)
                {
                    return (
                        parts[0].Substring(0, 1) +
                        parts[parts.Length - 1].Substring(0, 1)
                    ).ToUpper();
                }

                return name.Substring(
                    0,
                    Math.Min(2, name.Length)
                ).ToUpper();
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

            // Set display-name defaults from login session if not already set
            if (Session["AdminName"] == null)
                Session["AdminName"] = Session["UserName"] ?? "Admin User";

            if (Session["AdminRole"] == null)
                Session["AdminRole"] = Session["UserRole"] ?? "System Administrator";

            if (Session["AdminEmail"] == null)
                Session["AdminEmail"] = Session["UserEmail"] ?? "admin@educrm.com";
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
