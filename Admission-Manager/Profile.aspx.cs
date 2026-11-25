
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Page initialization logic, if required.
        }

        protected void cvEditDob_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            DateTime dob;

            args.IsValid =
                DateTime.TryParse(args.Value, out dob)
                && dob >= new DateTime(1900, 1, 1)
                && dob.Date <= DateTime.Today;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            // Run validation for the EditProfile group.
            Page.Validate("EditProfile");

            if (!Page.IsValid)
            {
                return;
            }

            // All validators passed.
            // Add your existing profile update/database logic here.
        }
    }
}
