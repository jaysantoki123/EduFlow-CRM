using System;
using System.Data;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Inquiry_Details : CounselorBasePage
    {
        public int CurrentInquiryId { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            CurrentInquiryId = GetQueryId("id");
            if (CurrentInquiryId <= 0)
            {
                DataTable dt = Repo.GetAssignedInquiries(CurrentCounselorId);
                if (dt.Rows.Count > 0)
                    CurrentInquiryId = Convert.ToInt32(dt.Rows[0]["id"]);
            }

            if (!IsPostBack && CurrentInquiryId > 0)
            {
                BindInquiryDetails();
            }
        }

        private void BindInquiryDetails()
        {
            try
            {
                DataRow row = Repo.GetInquiryById(CurrentInquiryId);
                string fullName = Convert.ToString(row["full_name"]);

                litInquiryNo.Text = Convert.ToString(row["inquiry_no"]);
                litAvatar.Text = GetInitials(fullName);
                litFullName.Text = Server.HtmlEncode(fullName);
                litInfoFullName.Text = Server.HtmlEncode(fullName);
                litEmail.Text = Server.HtmlEncode(Convert.ToString(row["email"]));
                litInfoEmail.Text = Server.HtmlEncode(Convert.ToString(row["email"]));
                litPhone.Text = Server.HtmlEncode(Convert.ToString(row["phone"]));
                litInfoPhone.Text = Server.HtmlEncode(Convert.ToString(row["phone"]));
                litCreatedDate.Text = FormatDate(row["created_at"]);
                litStatusBadge.Text = Convert.ToString(row["status"]);

                litDob.Text = FormatDate(row["date_of_birth"]);
                litGender.Text = Convert.ToString(row["gender"] ?? "—");
                litCity.Text = Convert.ToString(row["city"] ?? "—");
                litAddress.Text = Convert.ToString(row["address"] ?? "—");
                litQualification.Text = Convert.ToString(row["previous_qualification"] ?? "—");
                litInstitution.Text = Convert.ToString(row["previous_institution"] ?? "—");
                litCourseName.Text = Convert.ToString(row["course_name"] ?? "—");
                litSource.Text = Convert.ToString(row["inquiry_source"] ?? "—");

                string cName = row["counselor_name"] != DBNull.Value ? Convert.ToString(row["counselor_name"]) : CurrentCounselorName;
                litCounselorAvatar.Text = GetInitials(cName);
                litCounselorName.Text = Server.HtmlEncode(cName);
                litCounselorEmail.Text = Server.HtmlEncode(Convert.ToString(row["counselor_email"] ?? Session["UserEmail"] ?? "—"));
                litCounselorPhone.Text = Server.HtmlEncode(Convert.ToString(row["counselor_phone"] ?? "—"));

                string st = Convert.ToString(row["status"]);
                if (ddlStatus.Items.FindByValue(st) != null) ddlStatus.SelectedValue = st;
                string pr = Convert.ToString(row["priority"]);
                if (ddlPriority.Items.FindByValue(pr) != null) ddlPriority.SelectedValue = pr;
                txtNotes.Text = Convert.ToString(row["notes"] ?? "");

                DataRow existingApp = Repo.GetApplicationByInquiryId(CurrentInquiryId);
                if (existingApp != null)
                {
                    lnkConvertOrViewApp.NavigateUrl = "~/Counselor/Application_Details.aspx?id=" + existingApp["id"];
                    litConvertActionText.Text = "View Application (" + existingApp["application_no"] + ")";
                }
                else
                {
                    lnkConvertOrViewApp.NavigateUrl = "~/Counselor/Convert_Application.aspx?inquiry_id=" + CurrentInquiryId;
                    litConvertActionText.Text = "Convert to Application";
                }
            }
            catch (Exception ex)
            {
                LogError("Counselor.Inquiry_Details.BindInquiryDetails", ex);
            }
        }

        protected void btnUpdateInquiry_Click(object sender, EventArgs e)
        {
            if (CurrentInquiryId <= 0) return;
            try
            {
                Repo.UpdateInquiryProgress(CurrentInquiryId, ddlStatus.SelectedValue, ddlPriority.SelectedValue, txtNotes.Text.Trim(), CurrentCounselorName);
                ShowAlert("Inquiry progress updated successfully!");
                BindInquiryDetails();
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating inquiry: " + ex.Message, false);
            }
        }
    }
}
