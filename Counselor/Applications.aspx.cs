using System;
using System.Data;
using System.Linq;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Applications : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindPipeline();
            }
        }

        private void BindPipeline()
        {
            try
            {
                DataTable dt = Repo.GetAssignedApplications(CurrentCounselorId);
                BindStage(dt, new[] { "Submitted", "Draft" }, rptSubmitted, litCountSubmitted);
                BindStage(dt, new[] { "Under Review" }, rptReview, litCountReview);
                BindStage(dt, new[] { "Document Pending", "Document Verification" }, rptPendingDocs, litCountPendingDocs);
                BindStage(dt, new[] { "Verified", "Documents Verified", "Waitlisted" }, rptVerified, litCountVerified);
                BindStage(dt, new[] { "Approved", "Enrolled" }, rptApproved, litCountApproved);

                var rows = dt.AsEnumerable().ToList();
                litStatTotal.Text = rows.Count.ToString();
                litStatPending.Text = rows.Count(r =>
                {
                    string st = Convert.ToString(r["status"]);
                    return string.Equals(st, "Document Pending", StringComparison.OrdinalIgnoreCase)
                        || string.Equals(st, "Document Verification", StringComparison.OrdinalIgnoreCase)
                        || string.Equals(st, "Under Review", StringComparison.OrdinalIgnoreCase)
                        || string.Equals(st, "Submitted", StringComparison.OrdinalIgnoreCase);
                }).ToString();
                litStatVerified.Text = rows.Count(r =>
                {
                    string st = Convert.ToString(r["status"]);
                    return string.Equals(st, "Verified", StringComparison.OrdinalIgnoreCase)
                        || string.Equals(st, "Documents Verified", StringComparison.OrdinalIgnoreCase);
                }).ToString();
                litStatApproved.Text = rows.Count(r =>
                {
                    string st = Convert.ToString(r["status"]);
                    return string.Equals(st, "Approved", StringComparison.OrdinalIgnoreCase)
                        || string.Equals(st, "Enrolled", StringComparison.OrdinalIgnoreCase);
                }).ToString();
            }
            catch (Exception ex)
            {
                LogError("Counselor.Applications.BindPipeline", ex);
            }
        }

        protected void btnSendDocRequest_Click(object sender, EventArgs e)
        {
            int appId;
            if (!int.TryParse(hfRequestDocAppId.Value, out appId) || appId <= 0)
            {
                ShowAlert("Could not identify the selected application.", false);
                return;
            }

            try
            {
                Repo.RequestMissingDocument(appId, CurrentCounselorId, ddlMissingDoc.SelectedValue, txtMissingDocNote.Text.Trim(), CurrentCounselorName);
                ShowAlert("Document request follow-up created!");
                BindPipeline();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to send document request: " + ex.Message, false);
            }
        }

        private void BindStage(DataTable dt, string[] statuses, System.Web.UI.WebControls.Repeater rpt, System.Web.UI.WebControls.Literal litCount)
        {
            var matched = dt.AsEnumerable()
                .Where(r => statuses.Any(s => string.Equals(Convert.ToString(r["status"]), s, StringComparison.OrdinalIgnoreCase)))
                .ToList();

            DataTable stageDt = matched.Any() ? matched.CopyToDataTable() : dt.Clone();
            rpt.DataSource = stageDt;
            rpt.DataBind();
            litCount.Text = matched.Count.ToString();
        }
    }
}
