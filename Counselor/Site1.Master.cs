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
        protected void Page_Load(object sender, EventArgs e)
        {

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
