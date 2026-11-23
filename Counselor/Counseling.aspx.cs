using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Counseling : CounselorBasePage
    {
        private static readonly HashSet<string> AllowedRatings =
            new HashSet<string>(StringComparer.Ordinal) { "5", "4", "3", "2" };

        private static readonly HashSet<string> AllowedDocumentCategories =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "AcademicTranscript",
                "IdentityProof",
                "EntranceExamScorecard"
            };

        protected string ActiveStatusFilter
        {
            get { return Convert.ToString(ViewState["CounselingStatusFilter"] ?? ""); }
            set { ViewState["CounselingStatusFilter"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtNewSessionDate.Text = DateTime.Today.AddDays(1).ToString("yyyy-MM-dd");
                BindAssignedInquiriesDropdown();
                BindRecommendedCoursesDropdown();
                BindSessions();

                if (GetQueryId("inquiry_id") > 0)
                {
                    ReopenModal("newSessionModal", "openNewSessionForInquiry");
                }
            }
        }

        private void BindRecommendedCoursesDropdown()
        {
            try
            {
                DataTable dt = Repo.GetCoursesDropdown();
                ddlRecommendedCourse.Items.Clear();
                ddlRecommendedCourse.Items.Add(new ListItem("-- Select recommended course --", ""));
                foreach (DataRow row in dt.Rows)
                {
                    ddlRecommendedCourse.Items.Add(new ListItem(
                        Convert.ToString(row["course_name"]),
                        Convert.ToString(row["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Counseling.BindRecommendedCoursesDropdown", ex);
            }
        }

        private void BindAssignedInquiriesDropdown()
        {
            try
            {
                DataTable dt = Repo.GetAssignedInquiries(CurrentCounselorId);
                ddlNewSessionInquiry.Items.Clear();
                ddlNewSessionInquiry.Items.Add(new ListItem("-- Select Assigned Student --", ""));
                foreach (DataRow r in dt.Rows)
                {
                    ddlNewSessionInquiry.Items.Add(new ListItem(
                        string.Format("{0} ({1})", r["full_name"], r["inquiry_no"]),
                        Convert.ToString(r["id"])));
                }

                int qInqId = GetQueryId("inquiry_id");
                if (qInqId > 0 && ddlNewSessionInquiry.Items.FindByValue(qInqId.ToString()) != null)
                {
                    ddlNewSessionInquiry.SelectedValue = qInqId.ToString();
                }
            }
            catch (Exception ex)
            {
                LogError("Counseling.BindAssignedInquiriesDropdown", ex);
            }
        }

        private void BindSessions()
        {
            try
            {
                DataTable dt = Repo.GetAssignedCounselingSessions(CurrentCounselorId);
                var rows = dt.AsEnumerable().ToList();
                int total = rows.Count;
                int scheduled = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Scheduled", StringComparison.OrdinalIgnoreCase));
                int completed = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Completed", StringComparison.OrdinalIgnoreCase));

                btnTabAll.Text = string.Format("All Sessions ({0})", total);
                btnTabScheduled.Text = string.Format("Scheduled ({0})", scheduled);
                btnTabCompleted.Text = string.Format("Completed ({0})", completed);

                btnTabAll.CssClass = string.IsNullOrEmpty(ActiveStatusFilter) ? "btn btn-sm btn-primary" : "btn btn-sm btn-outline-secondary";
                btnTabScheduled.CssClass = ActiveStatusFilter == "Scheduled" ? "btn btn-sm btn-primary" : "btn btn-sm btn-outline-secondary";
                btnTabCompleted.CssClass = ActiveStatusFilter == "Completed" ? "btn btn-sm btn-primary" : "btn btn-sm btn-outline-secondary";

                string filterExp = string.IsNullOrEmpty(ActiveStatusFilter)
                    ? string.Empty
                    : string.Format("status = '{0}'", ActiveStatusFilter);

                DataView dv = Repo.CreateFilteredDataView(dt, filterExp, "session_date DESC, id DESC");
                rptSessions.DataSource = dv;
                rptSessions.DataBind();
                pnlNoSessions.Visible = dv.Count == 0;
            }
            catch (Exception ex)
            {
                LogError("Counseling.BindSessions", ex);
            }
        }

        protected void FilterTab_Click(object sender, EventArgs e)
        {
            var btn = sender as Button;
            ActiveStatusFilter = btn != null ? btn.CommandArgument : string.Empty;
            BindSessions();
        }

        protected void rptSessions_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CompleteSession")
            {
                int sessionId;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out sessionId) && sessionId > 0)
                {
                    Repo.SaveCounselingNotes(sessionId, "Session marked completed by counselor.", "Completed", CurrentCounselorName);
                    ShowAlert("Counseling session marked as Completed!");
                    BindSessions();
                }
            }
        }

        protected void btnScheduleSession_Click(object sender, EventArgs e)
        {
            int inqId;
            if (!int.TryParse(ddlNewSessionInquiry.SelectedValue, out inqId) || inqId <= 0)
            {
                ShowAlert("Please select an assigned student/inquiry.", false);
                return;
            }

            DateTime sDate;
            if (!DateTime.TryParse(txtNewSessionDate.Text, out sDate))
            {
                ShowAlert("Please select a valid session date.", false);
                return;
            }

            try
            {
                Repo.CreateCounselingSession(
                    inqId,
                    CurrentCounselorId,
                    sDate,
                    txtNewSessionTime.Text,
                    ddlNewSessionMode.SelectedValue,
                    txtNewSessionMeetingLink.Text.Trim(),
                    txtNewSessionAgenda.Text.Trim(),
                    CurrentCounselorName);

                txtNewSessionAgenda.Text = string.Empty;
                txtNewSessionMeetingLink.Text = string.Empty;
                ShowAlert("Counseling session scheduled successfully!");
                BindSessions();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to schedule session: " + ex.Message, false);
            }
        }

        protected void cvCounselingNotes_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string notes = args.Value ?? string.Empty;
            args.IsValid = notes.Trim().Length >= 10 && notes.Trim().Length <= 2000;
        }

        protected void cvReadinessRating_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && AllowedRatings.Contains(args.Value);
        }

        protected void cvRecommendedCourse_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && ddlRecommendedCourse.Items.FindByValue(args.Value) != null;
        }

        protected void btnSaveNotes_Click(object sender, EventArgs e)
        {
            Page.Validate("SaveNotes");
            if (!Page.IsValid)
            {
                ReopenModal("notesModal", "reopenNotesModal");
                return;
            }

            int sessionId;
            if (!int.TryParse(hfActiveSessionId.Value, out sessionId) || sessionId <= 0)
            {
                ShowAlert("Could not identify the selected counseling session.", false);
                return;
            }

            string notes = txtCounselingNotes.Text.Trim();
            string rating = ddlReadinessRating.SelectedValue;
            string recommendedCourse = ddlRecommendedCourse.SelectedItem != null
                ? ddlRecommendedCourse.SelectedItem.Text
                : ddlRecommendedCourse.SelectedValue;

            string fullOutcome = string.Format("Readiness: {0}/5 | Recommended: {1} | Notes: {2}", rating, recommendedCourse, notes);
            Repo.SaveCounselingNotes(sessionId, fullOutcome, "Completed", CurrentCounselorName);

            txtCounselingNotes.Text = string.Empty;
            ShowAlert("Counseling notes saved and session updated!");
            BindSessions();
        }

        protected void cvDocumentCategory_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrWhiteSpace(args.Value)
                && AllowedDocumentCategories.Contains(args.Value);
        }

        protected void cvStudentDocument_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (!fuStudentDocument.HasFile)
            {
                args.IsValid = false;
                return;
            }

            string extension = Path.GetExtension(fuStudentDocument.FileName);
            string[] allowedExtensions = { ".pdf", ".png", ".jpg", ".jpeg" };
            bool validExtension = allowedExtensions.Any(a => string.Equals(extension, a, StringComparison.OrdinalIgnoreCase));

            const int maxBytes = 10 * 1024 * 1024;
            args.IsValid = validExtension
                && fuStudentDocument.PostedFile != null
                && fuStudentDocument.PostedFile.ContentLength > 0
                && fuStudentDocument.PostedFile.ContentLength <= maxBytes;
        }

        protected void btnUploadDocument_Click(object sender, EventArgs e)
        {
            Page.Validate("UploadDocument");
            if (!Page.IsValid)
            {
                ReopenModal("uploadDocModal", "reopenUploadDocModal");
                return;
            }

            try
            {
                string folder = Server.MapPath("~/Uploads/Documents");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);

                string ext = Path.GetExtension(fuStudentDocument.FileName);
                string safeName = Guid.NewGuid().ToString("N") + ext;
                fuStudentDocument.SaveAs(Path.Combine(folder, safeName));
                string virtualPath = "~/Uploads/Documents/" + safeName;
                string docTitle = ddlDocumentCategory.SelectedItem != null ? ddlDocumentCategory.SelectedItem.Text : ddlDocumentCategory.SelectedValue;

                int sessionId;
                int linkedAppId = 0;
                if (int.TryParse(hfActiveSessionId.Value, out sessionId) && sessionId > 0)
                {
                    DataRow sess = Repo.GetCounselingById(sessionId);
                    if (sess != null && sess["inquiry_id"] != DBNull.Value)
                    {
                        int inqId = Convert.ToInt32(sess["inquiry_id"]);
                        DataRow app = Repo.GetApplicationByInquiryId(inqId);
                        if (app != null)
                        {
                            linkedAppId = Convert.ToInt32(app["id"]);
                            Repo.InsertApplicationDocument(linkedAppId, docTitle, virtualPath, "Pending", "Uploaded during counseling by " + CurrentCounselorName);
                        }
                    }
                }

                Repo.LogAction("Uploaded Document", string.Format("Category: {0}, File: {1}, AppId: {2}", docTitle, safeName, linkedAppId), CurrentCounselorName);
                ShowAlert(linkedAppId > 0
                    ? "Document uploaded and attached to student's application for verification!"
                    : "Document uploaded! Convert the inquiry to an application so Admission Manager can verify it.");
            }
            catch (Exception ex)
            {
                ShowAlert("Upload failed: " + ex.Message, false);
            }
        }

        private void ReopenModal(string modalId, string scriptKey)
        {
            string script = string.Format(
                "window.addEventListener('DOMContentLoaded', function() {{ " +
                "var el = document.getElementById('{0}'); " +
                "if (el && window.bootstrap && bootstrap.Modal) {{ bootstrap.Modal.getOrCreateInstance(el).show(); }} " +
                "}});",
                modalId);

            ClientScript.RegisterStartupScript(GetType(), scriptKey, script, true);
        }
    }
}
