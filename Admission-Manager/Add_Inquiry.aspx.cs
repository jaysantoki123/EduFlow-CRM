using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Inquiry : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        



        protected void cvPriority_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid = priorityHigh.Checked
                        || priorityMedium.Checked
                        || priorityLow.Checked;
        }

        protected void cvDob_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            DateTime dobValue;

            args.IsValid = DateTime.TryParse(args.Value, out dobValue)
                        && dobValue.Date < DateTime.Today;
        }

        protected void btnCreateInquiry_Click(
            object sender,
            EventArgs e)
        {
            Page.Validate("AddInquiry");

            if (!Page.IsValid)
            {
                return;
            }

            // Keep your existing database insert logic here.
        }

    }
}
