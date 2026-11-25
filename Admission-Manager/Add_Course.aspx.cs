
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Course : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvScholarship_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid =
                meritScholarship.Checked ||
                needScholarship.Checked ||
                sportsScholarship.Checked;
        }

        protected void btnSaveCourse_Click(
            object sender,
            EventArgs e)
        {
            Page.Validate("AddCourse");

            if (!Page.IsValid)
            {
                return;
            }

            // Put your existing database insert logic here.
        }
    }
}
