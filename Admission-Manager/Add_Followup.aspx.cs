using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Followup : Page
    {
        protected void cvFollowupType_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string value = selectedFollowupType.Value;
            args.IsValid = value == "call" || value == "email" || value == "whatsapp" ||
                           value == "sms" || value == "meeting" || value == "visit";
        }

        protected void cvFollowupDateFuture_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            args.IsValid = DateTime.TryParse(args.Value, out date) && date.Date >= DateTime.Today;
        }

        protected void cvPriority_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string value = selectedPriority.Value;
            args.IsValid = value == "high" || value == "medium" || value == "low";
        }

        protected void cvReminder_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string value = selectedReminder.Value;
            args.IsValid = value == "15" || value == "30" || value == "60" ||
                           value == "1440" || value == "custom";
        }

        protected void cvNotification_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = notifyEmail.Checked || notifySMS.Checked ||
                           notifyWhatsApp.Checked || notifySystem.Checked;
        }

        protected void cvRecurringOptions_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !isRecurring.Checked ||
                (!string.IsNullOrWhiteSpace(repeatFrequency.SelectedValue) &&
                 !string.IsNullOrWhiteSpace(repeatEnd.SelectedValue));
        }

        protected void btnCreateFollowup_Click(object sender, EventArgs e)
        {
            Page.Validate("AddFollowup");
            if (!Page.IsValid) return;

            // Add database insert logic here.
        }

        protected void btnSaveAnother_Click(object sender, EventArgs e)
        {
            Page.Validate("AddFollowup");
            if (!Page.IsValid) return;

            // Add database insert logic here, then reset the form if needed.
        }
    }
}