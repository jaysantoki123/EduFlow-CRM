using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Followups : CounselorBasePage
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

        protected string ActiveFilter
        {
            get { return Convert.ToString(ViewState["FollowupFilter"] ?? ""); }
            set { ViewState["FollowupFilter"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtFollowupDate.Text = DateTime.Today.AddDays(1).ToString("yyyy-MM-dd");
                txtFollowupTime.Text = "11:00";
                BindAssignedStudentsDropdown();
                BindFollowups();

                if (GetQueryId("inquiry_id") > 0)
                {
                    ReopenModal("scheduleFollowupModal", "openFollowupForInquiry");
                }
            }
        }

        private void BindAssignedStudentsDropdown()
        {
            try
            {
                DataTable dt = Repo.GetAssignedInquiries(CurrentCounselorId);
                ddlStudent.Items.Clear();
                ddlStudent.Items.Add(new ListItem("-- Select Assigned Student --", ""));
                foreach (DataRow row in dt.Rows)
                {
                    ddlStudent.Items.Add(new ListItem(
                        string.Format("{0} ({1})", row["full_name"], row["inquiry_no"]),
                        Convert.ToString(row["id"])));
                }

                int qInqId = GetQueryId("inquiry_id");
                if (qInqId > 0 && ddlStudent.Items.FindByValue(qInqId.ToString()) != null)
                {
                    ddlStudent.SelectedValue = qInqId.ToString();
                }
            }
            catch (Exception ex)
            {
                LogError("Followups.BindAssignedStudentsDropdown", ex);
            }
        }

        private void BindFollowups()
        {
            try
            {
                DataTable dt = Repo.GetAssignedFollowups(CurrentCounselorId);
                var rows = dt.AsEnumerable().ToList();

                int total = rows.Count;
                int overdue = rows.Count(r =>
                    string.Equals(Convert.ToString(r["status"]), "Pending", StringComparison.OrdinalIgnoreCase) &&
                    r["followup_date"] != DBNull.Value &&
                    Convert.ToDateTime(r["followup_date"]).Date < DateTime.Today);
                int pending = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Pending", StringComparison.OrdinalIgnoreCase));
                int completed = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Completed", StringComparison.OrdinalIgnoreCase));

                btnTabAll.Text = string.Format("All ({0})", total);
                btnTabOverdue.Text = string.Format("Overdue ({0})", overdue);
                btnTabPending.Text = string.Format("Pending ({0})", pending);
                btnTabCompleted.Text = string.Format("Completed ({0})", completed);

                btnTabAll.CssClass = string.IsNullOrEmpty(ActiveFilter) ? "btn btn-sm btn-primary" : "btn btn-sm btn-outline-secondary";
                btnTabOverdue.CssClass = ActiveFilter == "Overdue" ? "btn btn-sm btn-danger" : "btn btn-sm btn-outline-danger";
                btnTabPending.CssClass = ActiveFilter == "Pending" ? "btn btn-sm btn-primary" : "btn btn-sm btn-outline-secondary";
                btnTabCompleted.CssClass = ActiveFilter == "Completed" ? "btn btn-sm btn-success" : "btn btn-sm btn-outline-success";

                IEnumerable<DataRow> filtered = rows;
                if (ActiveFilter == "Overdue")
                {
                    filtered = rows.Where(r =>
                        string.Equals(Convert.ToString(r["status"]), "Pending", StringComparison.OrdinalIgnoreCase) &&
                        r["followup_date"] != DBNull.Value &&
                        Convert.ToDateTime(r["followup_date"]).Date < DateTime.Today);
                }
                else if (ActiveFilter == "Pending" || ActiveFilter == "Completed")
                {
                    filtered = rows.Where(r => string.Equals(Convert.ToString(r["status"]), ActiveFilter, StringComparison.OrdinalIgnoreCase));
                }

                DataTable dtFiltered = filtered.Any() ? filtered.CopyToDataTable() : dt.Clone();
                rptFollowups.DataSource = dtFiltered;
                rptFollowups.DataBind();
                pnlNoFollowups.Visible = dtFiltered.Rows.Count == 0;
            }
            catch (Exception ex)
            {
                LogError("Followups.BindFollowups", ex);
            }
        }

        protected void FilterTab_Click(object sender, EventArgs e)
        {
            var btn = sender as Button;
            ActiveFilter = btn != null ? btn.CommandArgument : string.Empty;
            BindFollowups();
        }

        protected void rptFollowups_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CompleteFollowup")
            {
                int followupId;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out followupId) && followupId > 0)
                {
                    Repo.UpdateFollowupStatus(followupId, "Completed", "Follow-up completed by counselor.", CurrentCounselorName);
                    ShowAlert("Follow-up marked as Completed!");
                    BindFollowups();
                }
            }
        }

        protected void cvStudent_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && ddlStudent.Items.FindByValue(args.Value) != null;
        }

        protected void cvFollowupDate_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            if (!DateTime.TryParseExact(txtFollowupDate.Text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date))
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

            if (!DateTime.TryParseExact(txtFollowupDate.Text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date)
                || !TimeSpan.TryParseExact(txtFollowupTime.Text, @"hh\:mm", CultureInfo.InvariantCulture, out time))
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

            int inquiryId;
            DateTime followupDate;
            TimeSpan followupTime;

            if (!int.TryParse(ddlStudent.SelectedValue, out inquiryId)
                || !DateTime.TryParseExact(txtFollowupDate.Text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out followupDate)
                || !TimeSpan.TryParseExact(txtFollowupTime.Text, @"hh\:mm", CultureInfo.InvariantCulture, out followupTime))
            {
                ReopenModal("scheduleFollowupModal", "reopenScheduleFollowupModal");
                return;
            }

            DateTime scheduledAt = followupDate.Date.Add(followupTime);
            string fType = !string.IsNullOrWhiteSpace(ddlFollowupType.SelectedValue) ? ddlFollowupType.SelectedValue : "Phone Call";
            string fPriority = !string.IsNullOrWhiteSpace(ddlFollowupPriority.SelectedValue) ? ddlFollowupPriority.SelectedValue : "Medium";
            string fSubject = !string.IsNullOrWhiteSpace(txtFollowupSubject.Text) ? txtFollowupSubject.Text.Trim() : "Counselor Scheduled Follow-up";
            string fNotes = !string.IsNullOrWhiteSpace(txtFollowupNotes.Text) ? txtFollowupNotes.Text.Trim() : "Scheduled via Counselor Follow-ups workspace.";

            Repo.CreateFollowup(
                inquiryId,
                CurrentCounselorId,
                fType,
                fSubject,
                fNotes,
                scheduledAt,
                fPriority,
                CurrentCounselorName);

            txtFollowupSubject.Text = string.Empty;
            txtFollowupNotes.Text = string.Empty;
            ShowAlert("Follow-up scheduled successfully!");
            BindFollowups();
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

            int inquiryId;
            int.TryParse(hfActiveInquiryId.Value, out inquiryId);
            string selectedStage = ddlLeadStage.SelectedValue;

            string mappedStatus = "Contacted";
            if (selectedStage == "Admitted") mappedStatus = "Converted";
            else if (selectedStage == "ApplicationSubmitted" || selectedStage == "DocumentsVerificationPending" || selectedStage == "FeePaymentPending") mappedStatus = "Qualified";

            if (inquiryId > 0)
            {
                Repo.UpdateInquiryProgress(inquiryId, mappedStatus, "High", "Stage updated to: " + selectedStage, CurrentCounselorName);
            }

            int followupId;
            if (int.TryParse(hfActiveFollowupId.Value, out followupId) && followupId > 0)
            {
                Repo.UpdateFollowupStatus(followupId, "Completed", "Lead stage updated to " + selectedStage, CurrentCounselorName);
            }

            ShowAlert("Lead progress stage updated!");
            BindFollowups();
        }

        protected void cvInteractionChannel_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && AllowedChannels.Contains(args.Value);
        }

        protected void cvInteractionOutcome_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string outcome = args.Value ?? string.Empty;
            string trimmedOutcome = outcome.Trim();
            args.IsValid = trimmedOutcome.Length >= 5 && trimmedOutcome.Length <= 1000;
        }

        protected void btnSaveNote_Click(object sender, EventArgs e)
        {
            Page.Validate("AddNote");
            if (!Page.IsValid)
            {
                ReopenModal("addNoteModal", "reopenAddNoteModal");
                return;
            }

            int followupId;
            if (!int.TryParse(hfActiveFollowupId.Value, out followupId) || followupId <= 0)
            {
                ShowAlert("Could not identify the selected follow-up.", false);
                return;
            }

            string channel = ddlInteractionChannel.SelectedValue;
            string outcome = txtInteractionOutcome.Text.Trim();
            string formatted = string.Format("[{0}] {1}", channel, outcome);

            Repo.UpdateFollowupStatus(followupId, "Completed", formatted, CurrentCounselorName);
            txtInteractionOutcome.Text = string.Empty;
            ShowAlert("Follow-up note saved!");
            BindFollowups();
        }

        private void ReopenModal(string modalId, string scriptKey)
        {
            string script =
                "var modalElement = document.getElementById('" + modalId + "');" +
                "if (modalElement && window.bootstrap) {" +
                "bootstrap.Modal.getOrCreateInstance(modalElement).show();" +
                "}";

            ScriptManager.RegisterStartupScript(this, GetType(), scriptKey, script, true);
        }
    }
}
