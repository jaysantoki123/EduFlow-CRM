using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Change_Password : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cvDifferentPassword_ServerValidate(
        object source,
        ServerValidateEventArgs args)
        {
            string current = currentPassword.Text;
            string newPass = newPassword.Text;

            // Do not allow the new password to be the same.
            args.IsValid =
                !string.IsNullOrEmpty(current) &&
                !string.IsNullOrEmpty(newPass) &&
                !string.Equals(current, newPass, StringComparison.Ordinal);
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            Page.Validate("ChangePassword");

            if (!Page.IsValid)
            {
                return;
            }

            string currentPass = currentPassword.Text;
            string newPass = newPassword.Text;
            bool logOutOtherDevices = logoutAll.Checked;

            
        }
    }
}