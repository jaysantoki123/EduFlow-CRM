using System;
using System.Collections.Generic;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Counselor
{
    public partial class Followups : System.Web.UI.Page
    {
        private static readonly HashSet<string> AllowedLeadStages =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "Interested",
                "ApplicationSubmitted",
                "DocumentsVerificationPending",
                "FeePaymentPending",
                "Admitted"
            };

        private static readonly HashSet<string> AllowedChannels =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "PhoneCall",
                "WhatsApp",
                "Email",
                "InPerson"
            };

        protected void cvStudent_ServerValidate(object source, ServerValidateEventArgs args)
        {
            // Only accept student IDs present in the server-side dropdown.
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && ddlStudent.Items.FindByValue(args.Value) != null;
        }

        protected void cvFollowupDate_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;

            if (!DateTime.TryParseExact(
                    txtFollowupDate.Text,
                    "yyyy-MM-dd",
                    CultureInfo.InvariantCulture,
                    DateTimeStyles.None,
                    out date))
            {
                args.IsValid = false;
                return;
            }

            args.IsValid = date.Date >= DateTime.Today;
        }

        protected void cvFollowupDateTime_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            TimeSpan time;

            if (!DateTime.TryParseExact(
                    txtFollowupDate.Text,
                    "yyyy-MM-dd",
                    CultureInfo.InvariantCulture,
                    DateTimeStyles.None,
                    out date)
                || !TimeSpan.TryParseExact(
                    txtFollowupTime.Text,
                    @"hh\:mm",
                    CultureInfo.InvariantCulture,
                    out time))
            {
                args.IsValid = false;
                return;
            }

            DateTime scheduledAt = date.Date.Add(time);
            args.IsValid = scheduledAt > DateTime.Now;
        }

        protected void btnSaveFollowup_Click(object sender, EventArgs e)
        {
            Page.Validate("ScheduleFollowup");

            if (!Page.IsValid)
            {
                ReopenModal("scheduleFollowupModal", "reopenScheduleFollowupModal");
                return;
            }

            int studentId;
            DateTime followupDate;
            TimeSpan followupTime;

            if (!int.TryParse(ddlStudent.SelectedValue, out studentId)
                || !DateTime.TryParseExact(
                    txtFollowupDate.Text,
                    "yyyy-MM-dd",
                    CultureInfo.InvariantCulture,
                    DateTimeStyles.None,
                    out followupDate)
                || !TimeSpan.TryParseExact(
                    txtFollowupTime.Text,
                    @"hh\:mm",
                    CultureInfo.InvariantCulture,
                    out followupTime))
            {
                ReopenModal("scheduleFollowupModal", "reopenScheduleFollowupModal");
                return;
            }

            DateTime scheduledAt = followupDate.Date.Add(followupTime);

            // TODO: Save studentId and scheduledAt to your database here.
            // Example values are now validated and available:
            // int studentId; DateTime scheduledAt;
        }

        protected void cvLeadStage_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && AllowedLeadStages.Contains(args.Value);
        }

        protected void btnUpdateStage_Click(object sender, EventArgs e)
        {
            Page.Validate("UpdateProgress");

            if (!Page.IsValid)
            {
                ReopenModal("updateProgressModal", "reopenUpdateProgressModal");
                return;
            }

            string selectedStage = ddlLeadStage.SelectedValue;

            // TODO: Save selectedStage for the relevant student/lead in your database.
        }

        protected void cvInteractionChannel_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && AllowedChannels.Contains(args.Value);
        }

        protected void cvInteractionOutcome_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            string outcome = args.Value ?? string.Empty;
            string trimmedOutcome = outcome.Trim();

            args.IsValid = trimmedOutcome.Length >= 5
                && trimmedOutcome.Length <= 1000;
        }

        protected void btnSaveNote_Click(object sender, EventArgs e)
        {
            Page.Validate("AddNote");

            if (!Page.IsValid)
            {
                ReopenModal("addNoteModal", "reopenAddNoteModal");
                return;
            }

            string channel = ddlInteractionChannel.SelectedValue;
            string outcome = txtInteractionOutcome.Text.Trim();

            // TODO: Save channel and outcome against the relevant student/lead.
        }

        private void ReopenModal(string modalId, string scriptKey)
        {
            string script =
                "var modalElement = document.getElementById('" + modalId + "');" +
                "if (modalElement && window.bootstrap) {" +
                "bootstrap.Modal.getOrCreateInstance(modalElement).show();" +
                "}";

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                scriptKey,
                script,
                true);
        }
    }
}