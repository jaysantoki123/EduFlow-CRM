using System;
using System.Collections.Generic;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Counselor
{
    public partial class Counseling : Page
    {
        private static readonly HashSet<string> AllowedRatings =
            new HashSet<string>(StringComparer.Ordinal) { "5", "4", "3", "2" };

        private static readonly HashSet<string> AllowedCourses =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "BTechComputerScience",
                "MBAFinance",
                "BCACLoudComputing"
            };

        private static readonly HashSet<string> AllowedDocumentCategories =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "AcademicTranscript",
                "IdentityProof",
                "EntranceExamScorecard"
            };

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
                && AllowedCourses.Contains(args.Value);
        }

        protected void btnSaveNotes_Click(object sender, EventArgs e)
        {
            Page.Validate("SaveNotes");

            if (!Page.IsValid)
            {
                ReopenModal("notesModal", "reopenNotesModal");
                return;
            }

            string notes = txtCounselingNotes.Text.Trim();
            int readinessRating;
            if (!int.TryParse(ddlReadinessRating.SelectedValue, out readinessRating))
            {
                ReopenModal("notesModal", "reopenNotesModal");
                return;
            }

            string recommendedCourse = ddlRecommendedCourse.SelectedValue;

            // TODO: Persist notes, readinessRating, and recommendedCourse in your database.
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

            bool validExtension = false;
            foreach (string allowed in allowedExtensions)
            {
                if (string.Equals(extension, allowed, StringComparison.OrdinalIgnoreCase))
                {
                    validExtension = true;
                    break;
                }
            }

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

            string category = ddlDocumentCategory.SelectedValue;
            string originalFileName = Path.GetFileName(fuStudentDocument.FileName);

            // TODO: Save the file to a controlled server location and persist its metadata.
            // Do not trust originalFileName as a storage path. Generate a server-side file name,
            // validate access permissions, and store uploads outside a publicly executable folder.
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