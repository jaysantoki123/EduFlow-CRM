using System;
using System.Web;

namespace EduFlow.Authentication
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear all session data
            Session.Clear();
            Session.Abandon();

            // Remove the remember-me cookie if it exists
            if (Request.Cookies["EduCRM_User"] != null)
            {
                HttpCookie cookie = new HttpCookie("EduCRM_User");
                cookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(cookie);
            }

            // Redirect to login page
            Response.Redirect("~/Authentication/Login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
