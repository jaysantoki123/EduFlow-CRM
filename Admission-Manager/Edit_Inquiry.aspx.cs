using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Edit_Inquiry : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cvPriority_ServerValidate(
    object source,
    ServerValidateEventArgs args)
        {
            args.IsValid =
                priorityHigh.Checked ||
                priorityMedium.Checked ||
                priorityLow.Checked;
        }
    }
}
