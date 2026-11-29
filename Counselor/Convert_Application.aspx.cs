using System;
using System.Data;
using System.IO;
using System.Linq;
using System.Web.UI.WebControls;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Convert_Application : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDropdowns();
                int qInqId = GetQueryId("inquiry_id");
                if (qInqId <= 0) qInqId = GetQueryId("id");

                if (qInqId > 0 && ddlInquiry.Items.FindByValue(qInqId.ToString()) != null)
                {
                    ddlInquiry.SelectedValue = qInqId.ToString();
                }

                LoadSelectedInquiryDetails();
            }
        }

        private void BindDropdowns()
        {
            try
            {
                DataTable dtInq = Repo.GetAssignedInquiries(CurrentCounselorId);
                ddlInquiry.Items.Clear();
                ddlInquiry.Items.Add(new ListItem("-- Select Assigned Inquiry --", ""));
                foreach (DataRow row in dtInq.Rows)
                {
                    string label = string.Format("{0} ({1} - {2})", row["full_name"], row["inquiry_no"], row["status"]);
                    ddlInquiry.Items.Add(new ListItem(label, Convert.ToString(row["id"])));
                }

                DataTable dtCourses = Repo.GetCoursesDropdown();
                ddlCourse.Items.Clear();
                ddlCourse.Items.Add(new ListItem("-- Select Course --", ""));
                foreach (DataRow row in dtCourses.Rows)
                {
                    ddlCourse.Items.Add(new ListItem(Convert.ToString(row["course_name"]), Convert.ToString(row["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Convert_Application.BindDropdowns", ex);
            }
        }

        protected void ddlInquiry_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadSelectedInquiryDetails();
        }

        private void LoadSelectedInquiryDetails()
        {
            pnlAlreadyConverted.Visible = false;
            btnSubmitApplication.Enabled = true;

            int inqId;
            if (!int.TryParse(ddlInquiry.SelectedValue, out inqId) || inqId <= 0)
            {
                litStudentName.Text = "Select an inquiry";
                litEmail.Text = "—";
                litPhone.Text = "—";
                litCity.Text = "—";
                litQualification.Text = "—";
                litStatus.Text = "—";
                return;
            }

            try
            {
                DataRow inq = Repo.GetInquiryById(inqId);
                litStudentName.Text = Server.HtmlEncode(Convert.ToString(inq["full_name"]));
                litEmail.Text = Server.HtmlEncode(Convert.ToString(inq["email"]));
                litPhone.Text = Server.HtmlEncode(Convert.ToString(inq["phone"]));
                litCity.Text = Server.HtmlEncode(Convert.ToString(inq["city"] ?? "—"));
                litQualification.Text = Server.HtmlEncode(Convert.ToString(inq["previous_qualification"] ?? "—"));
                litStatus.Text = Server.HtmlEncode(Convert.ToString(inq["status"]));

                string cId = Convert.ToString(inq["course_id"]);
                if (!string.IsNullOrEmpty(cId) && ddlCourse.Items.FindByValue(cId) != null)
                {
                    ddlCourse.SelectedValue = cId;
                }

                DataRow existingApp = Repo.GetApplicationByInquiryId(inqId);
                if (existingApp != null)
                {
                    pnlAlreadyConverted.Visible = true;
                    litExistingAppNo.Text = Convert.ToString(existingApp["application_no"]);
                    litExistingAppStatus.Text = Convert.ToString(existingApp["status"]);
                    lnkViewExistingApp.NavigateUrl = "Application_Details.aspx?id=" + existingApp["id"];
                    btnSubmitApplication.Enabled = false;
                }
            }
            catch (Exception ex)
            {
                LogError("Convert_Application.LoadSelectedInquiryDetails", ex);
            }
        }

        protected void btnSubmitApplication_Click(object sender, EventArgs e)
        {
            Page.Validate("ConvertGroup");
            if (!Page.IsValid) return;

            int inqId, courseId;
            if (!int.TryParse(ddlInquiry.SelectedValue, out inqId) || inqId <= 0)
            {
                ShowAlert("Please select a valid inquiry.", false);
                return;
            }
            if (!int.TryParse(ddlCourse.SelectedValue, out courseId) || courseId <= 0)
            {
                ShowAlert("Please select a valid course.", false);
                return;
            }

            try
            {
                DataRow existing = Repo.GetApplicationByInquiryId(inqId);
                if (existing != null)
                {
                    Response.Redirect("Application_Details.aspx?id=" + existing["id"], false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                int newAppId = Repo.CreateApplicationFromInquiry(inqId, courseId, CurrentCounselorId, txtRemarks.Text.Trim(), CurrentCounselorName);

                SaveDocumentItem(newAppId, "10th Marksheet", chkDoc10th, fuDoc10th);
                SaveDocumentItem(newAppId, "12th Marksheet", chkDoc12th, fuDoc12th);
                SaveDocumentItem(newAppId, "Identity Proof (Aadhaar)", chkDocId, fuDocId);
                SaveDocumentItem(newAppId, "Transfer Certificate", chkDocTC, fuDocTC);
                SaveDocumentItem(newAppId, "Passport Size Photograph", chkDocPhoto, fuDocPhoto);

                Response.Redirect("Application_Details.aspx?id=" + newAppId + "&converted=1", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("Conversion failed: " + ex.Message, false);
            }
        }

        private void SaveDocumentItem(int appId, string docName, CheckBox chk, FileUpload fu)
        {
            if (fu != null && fu.HasFile)
            {
                string ext = Path.GetExtension(fu.FileName);
                string[] allowed = { ".pdf", ".jpg", ".jpeg", ".png" };
                if (allowed.Any(a => string.Equals(a, ext, StringComparison.OrdinalIgnoreCase)) &&
                    fu.PostedFile != null && fu.PostedFile.ContentLength > 0 && fu.PostedFile.ContentLength <= 10 * 1024 * 1024)
                {
                    string folder = Server.MapPath("~/Uploads/Documents");
                    if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                    string fileName = Guid.NewGuid().ToString("N") + ext;
                    fu.SaveAs(Path.Combine(folder, fileName));
                    Repo.InsertApplicationDocument(appId, docName, "~/Uploads/Documents/" + fileName, "Pending", "Digital file uploaded by counselor");
                    return;
                }
            }

            if (chk != null && chk.Checked)
            {
                Repo.InsertApplicationDocument(appId, docName, "~/Uploads/Documents/" + docName.Replace(" ", "_") + ".pdf", "Pending", "Submitted for Admission Manager verification");
            }
        }
    }
}
