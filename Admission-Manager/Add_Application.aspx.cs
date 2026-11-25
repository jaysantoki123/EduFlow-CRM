using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Application : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

       


        protected void cvDeclaration_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid = chkDeclaration.Checked;
        }

        protected void btnSubmitApplication_Click(
            object sender,
            EventArgs e)
        {
            Page.Validate("ConvertApp");

            if (!Page.IsValid)
            {
                return;
            }

            // Your existing application-saving code goes here.
        }


    }
}