using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Document_Verification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Load the selected application's document from the database here.
        }

        protected void cvVerificationAction_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string action = verificationAction.Value;
            args.IsValid = action == "approve" || action == "reject" || action == "reupload";
        }

        protected void cvChecklist_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkLegible.Checked && chkNameMatches.Checked &&
                           chkNoTampering.Checked && chkOfficialSeal.Checked;
        }

        protected void cvRejectionReason_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (verificationAction.Value != "reject")
            {
                args.IsValid = true;
                return;
            }

            args.IsValid = !string.IsNullOrWhiteSpace(rejectionReason.SelectedValue);
        }

        protected void saveVerifyBtn_Click(object sender, EventArgs e)
        {
            Page.Validate("verifyGroup");
            if (!Page.IsValid) return;

            string action = verificationAction.Value;
            string reason = rejectionReason.SelectedValue;
            string comments = verificationComments.Text.Trim();

            // TODO: Save action, reason, checklist values, comments, and document ID
            // to your database before moving to the next document.
        }

        protected void skipBtn_Click(object sender, EventArgs e)
        {
            // TODO: Load the next document without saving the current decision.
        }
    }
}