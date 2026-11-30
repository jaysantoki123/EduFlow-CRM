using System;
using System.Data;
using System.IO;
using System.Linq;
using EduFlow.Counselor.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Counselor
{
    public partial class Application_Details : CounselorBasePage
    {
        public int CurrentAppId
        {
            get { return ViewState["CurrentAppId"] != null ? Convert.ToInt32(ViewState["CurrentAppId"]) : 0; }
            set { ViewState["CurrentAppId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int appId = GetQueryId("id");
                if (appId <= 0)
                {
                    DataTable dt = Repo.GetAssignedApplications(CurrentCounselorId);
                    if (dt.Rows.Count > 0)
                        appId = Convert.ToInt32(dt.Rows[0]["id"]);
                }

                if (appId > 0)
                {
                    CurrentAppId = appId;
                    BindApplication(appId);
                }
            }
        }

        private void BindApplication(int appId)
        {
            try
            {
                DataRow row = Repo.GetApplicationById(appId);
                string appNo = Convert.ToString(row["application_no"]);
                string status = Convert.ToString(row["status"]);
                int inquiryId = Convert.ToInt32(row["inquiry_id"]);

                litHeaderAppNo.Text = Server.HtmlEncode(appNo);
                litHeaderStatus.Text = Server.HtmlEncode(status);
                lnkScheduleCounseling.NavigateUrl = "~/Counselor/Counseling.aspx?inquiry_id=" + inquiryId;
                lnkScheduleFollowup.NavigateUrl = "~/Counselor/Followups.aspx?inquiry_id=" + inquiryId;

                litApplicantName.Text = Server.HtmlEncode(Convert.ToString(row["applicant_name"]));
                litCourseName.Text = Server.HtmlEncode(Convert.ToString(row["course_name"]));
                litPhone.Text = Server.HtmlEncode(Convert.ToString(row["applicant_phone"]));
                litEmail.Text = Server.HtmlEncode(Convert.ToString(row["applicant_email"]));
                litAppNo.Text = Server.HtmlEncode(appNo);
                litStatus.Text = Server.HtmlEncode(status);
                litCounselorName.Text = Server.HtmlEncode(Convert.ToString(row["counselor_name"] ?? CurrentCounselorName));
                litQualification.Text = Server.HtmlEncode(Convert.ToString(row["previous_qualification"] ?? "—"));
                litCity.Text = Server.HtmlEncode(Convert.ToString(row["applicant_city"] ?? "—"));
                litAppDate.Text = FormatDate(row["application_date"]);
                litRemarks.Text = Server.HtmlEncode(Convert.ToString(row["remarks"] ?? "—"));

                decimal tuition = row["tuition_fee"] != DBNull.Value ? Convert.ToDecimal(row["tuition_fee"]) : 0m;
                litTuitionFee.Text = "₹" + tuition.ToString("N0");
                litTotalFee.Text = "₹" + (tuition + 50000m).ToString("N0");
                litFeeStatus.Text = status == "Enrolled" ? "Full Fee Paid" : (status == "Approved" ? "Offer Issued - Fee Pending" : status);

                DataTable docs = Repo.GetApplicationDocuments(appId);
                rptDocuments.DataSource = docs;
                rptDocuments.DataBind();
                pnlNoDocs.Visible = docs.Rows.Count == 0;

                rptTimeline.DataSource = Repo.GetApplicationActivityTimeline(appId);
                rptTimeline.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Counselor.Application_Details.BindApplication", ex);
            }
        }

        protected void btnUploadAppDoc_Click(object sender, EventArgs e)
        {
            if (CurrentAppId <= 0) return;
            if (!fuApplicationDoc.HasFile)
            {
                ShowAlert("Please choose a file to upload.", false);
                return;
            }

            string ext = Path.GetExtension(fuApplicationDoc.FileName);
            string[] allowed = { ".pdf", ".jpg", ".jpeg", ".png" };
            if (!allowed.Any(a => string.Equals(a, ext, StringComparison.OrdinalIgnoreCase)) ||
                fuApplicationDoc.PostedFile.ContentLength > 10 * 1024 * 1024)
            {
                ShowAlert("Upload a valid PDF, JPG, or PNG file under 10 MB.", false);
                return;
            }

            try
            {
                string folder = Server.MapPath("~/Uploads/Documents");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                string safeName = Guid.NewGuid().ToString("N") + ext;
                fuApplicationDoc.SaveAs(Path.Combine(folder, safeName));

                Repo.InsertApplicationDocument(CurrentAppId, ddlNewDocType.SelectedValue, "~/Uploads/Documents/" + safeName, "Pending", "Uploaded by " + CurrentCounselorName);
                ShowAlert("Document uploaded and attached for verification!");
                BindApplication(CurrentAppId);
            }
            catch (Exception ex)
            {
                ShowAlert("Upload failed: " + ex.Message, false);
            }
        }

        protected void btnForwardForReview_Click(object sender, EventArgs e)
        {
            if (CurrentAppId <= 0) return;
            try
            {
                string rem = string.IsNullOrWhiteSpace(txtRecommendRemarks.Text)
                    ? "Counselor recommended application for Admission Manager verification."
                    : txtRecommendRemarks.Text.Trim();

                Repo.ExecuteNonQuery(
                    "UPDATE applications SET status = CASE WHEN status IN ('Submitted', 'Draft') THEN 'Under Review' ELSE status END, remarks = @rm WHERE id = @id",
                    new MySqlParameter("@rm", rem),
                    new MySqlParameter("@id", CurrentAppId));
                Repo.LogAction("Forwarded Application", string.Format("Application ID {0} forwarded for review.", CurrentAppId), CurrentCounselorName);

                ShowAlert("Application forwarded to Admission Manager for verification & decision!");
                BindApplication(CurrentAppId);
            }
            catch (Exception ex)
            {
                ShowAlert("Error forwarding application: " + ex.Message, false);
            }
        }

        protected void btnSendDocRequest_Click(object sender, EventArgs e)
        {
            if (CurrentAppId <= 0) return;
            try
            {
                Repo.RequestMissingDocument(CurrentAppId, CurrentCounselorId, ddlMissingDocName.SelectedValue, txtMissingDocNote.Text.Trim(), CurrentCounselorName);
                ShowAlert("Missing document request follow-up created!");
                BindApplication(CurrentAppId);
            }
            catch (Exception ex)
            {
                ShowAlert("Error requesting document: " + ex.Message, false);
            }
        }
    }
}
