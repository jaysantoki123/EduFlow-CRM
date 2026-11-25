using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Admission_Approval : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Load the selected application and its existing values here.
        }

        protected void cvDecisionChoice_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string decision = decisionChoice.SelectedValue;
            args.IsValid = decision == "approve" ||
                           decision == "conditional" ||
                           decision == "reject";
        }

        protected void cvConditionDeadline_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (decisionChoice.SelectedValue != "conditional")
            {
                args.IsValid = true;
                return;
            }

            DateTime deadline;
            args.IsValid = DateTime.TryParseExact(
                conditionDeadline.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out deadline) && deadline.Date >= DateTime.Today;
        }

        protected void cvAdmissionRejectionReason_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (decisionChoice.SelectedValue != "reject")
            {
                args.IsValid = true;
                return;
            }

            args.IsValid = !string.IsNullOrWhiteSpace(admissionRejectionReason.SelectedValue);
        }

        protected void submitDecision_Click(object sender, EventArgs e)
        {
            Page.Validate("AdmissionDecision");
            if (!Page.IsValid)
                return;

            string decision = decisionChoice.SelectedValue;
            string conditions = conditionInput.Text.Trim();
            string deadline = conditionDeadline.Text;
            string rejectionReason = admissionRejectionReason.SelectedValue;
            string scholarship = scholarshipType.SelectedValue;
            string scholarshipPercentage = scholarshipPercent.SelectedValue;
            string remarks = decisionRemarks.Text.Trim();

            // TODO: Save the decision and related fields to your database.
            // Notification checkboxes remain optional preferences.
        }
    }
}
