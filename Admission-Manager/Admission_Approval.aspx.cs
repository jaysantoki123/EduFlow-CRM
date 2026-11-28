using System;
using System.Data;
using System.Globalization;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Admission_Approval : AdmissionManagerBasePage
    {
        public bool DocsAllVerified { get; set; }
        public bool IsApprovedOrEnrolled { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadApplicationDetails();
            }
        }

        private void LoadApplicationDetails()
        {
            int appId = GetQueryId();
            if (appId == 0)
            {
                DataTable apps = Repo.GetAllApplications();
                if (apps.Rows.Count > 0)
                    appId = Convert.ToInt32(apps.Rows[0]["id"]);
            }

            if (appId == 0)
            {
                Response.Redirect("Application_List.aspx");
                return;
            }

            try
            {
                DataRow row = Repo.GetApplicationById(appId);
                if (row != null)
                {
                    ViewState["ApplicationId"] = appId;
                    string status = Convert.ToString(row["status"]);
                    string name = Convert.ToString(row["applicant_name"]);
                    int inquiryId = row["inquiry_id"] != DBNull.Value ? Convert.ToInt32(row["inquiry_id"]) : 0;

                    lnkBackToApp.NavigateUrl = "Application-Details.aspx?id=" + appId;
                    lnkViewDetailsTop.NavigateUrl = "Application-Details.aspx?id=" + appId;
                    lnkVerifyDocsChecklist.NavigateUrl = "Document_Verification.aspx?id=" + appId;
                    lnkCancelApp.NavigateUrl = "Application-Details.aspx?id=" + appId;

                    litAppNo.Text = Convert.ToString(row["application_no"]);
                    litAppStatus.Text = status;
                    litAvatar.Text = GetInitials(name);
                    litStudentName.Text = name;
                    litStudentEmail.Text = Convert.ToString(row["applicant_email"]);
                    litStudentPhone.Text = Convert.ToString(row["applicant_phone"]);
                    litCourseName.Text = Convert.ToString(row["course_name"]);
                    litCourseCode.Text = Convert.ToString(row["course_code"] ?? "CRM");
                    litCourseDuration.Text = Convert.ToString(row["duration"] ?? "Full-Time Program");
                    litCounselorHeader.Text = Convert.ToString(row["counselor_name"] ?? "Assigned");
                    litAppliedDateHeader.Text = FormatDate(row["application_date"]);

                    string qual = row["previous_qualification"] != DBNull.Value ? Convert.ToString(row["previous_qualification"]) : "On File";
                    string city = row["applicant_city"] != DBNull.Value ? Convert.ToString(row["applicant_city"]) : "India";
                    litAcademicScore.Text = string.Format("{0} ({1})", qual, city);
                    litChecklistEligibility.Text = string.Format("{0} — City: {1}", qual, city);
                    litChecklistAppDesc.Text = string.Format("Submitted on {0}", FormatDate(row["application_date"]));

                    DataTable dtDocs = Repo.GetDocumentsByApplication(appId);
                    int totalDocs = dtDocs.Rows.Count;
                    int verifiedDocs = 0;
                    foreach (DataRow d in dtDocs.Rows)
                    {
                        if (string.Equals(Convert.ToString(d["verification_status"]), "Verified", StringComparison.OrdinalIgnoreCase))
                            verifiedDocs++;
                    }
                    DocsAllVerified = totalDocs > 0 && verifiedDocs == totalDocs;
                    IsApprovedOrEnrolled = string.Equals(status, "Approved", StringComparison.OrdinalIgnoreCase) || string.Equals(status, "Enrolled", StringComparison.OrdinalIgnoreCase);

                    litReadinessDocs.Text = string.Format("{0}/{1} Verified", verifiedDocs, totalDocs);
                    litChecklistDocs.Text = string.Format("{0} of {1} documents verified ({2} pending)", verifiedDocs, totalDocs, totalDocs - verifiedDocs);
                    litReadinessDecision.Text = status;

                    int sessionCount = inquiryId > 0
                        ? Repo.ExecuteScalarInt("SELECT COUNT(*) FROM counseling_sessions WHERE inquiry_id = @id", new MySqlParameter("@id", inquiryId))
                        : 0;
                    int followupCount = inquiryId > 0
                        ? Repo.ExecuteScalarInt("SELECT COUNT(*) FROM followups WHERE inquiry_id = @id", new MySqlParameter("@id", inquiryId))
                        : 0;
                    litReadinessCounseling.Text = string.Format("{0} session(s)", sessionCount);
                    litChecklistCounseling.Text = string.Format("{0} counseling session(s), {1} follow-up(s) with {2}",
                        sessionCount, followupCount, Convert.ToString(row["counselor_name"] ?? "Counselor"));

                    decimal tuition = row["tuition_fee"] != DBNull.Value ? Convert.ToDecimal(row["tuition_fee"]) : 0m;
                    litTuitionFee.Text = FormatCurrency(tuition);
                    litTotalFee.Text = FormatCurrency(tuition + 50000m);

                    rptApprovalTimeline.DataSource = Repo.GetApplicationActivityTimeline(appId);
                    rptApprovalTimeline.DataBind();
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading application: " + ex.Message, false);
            }
        }

        protected void cvDecisionChoice_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string decision = decisionChoice.SelectedValue;
            args.IsValid = decision == "approve" ||
                           decision == "conditional" ||
                           decision == "reject";
        }

        protected void cvConditionInput_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (decisionChoice.SelectedValue != "conditional")
            {
                args.IsValid = true;
                return;
            }
            args.IsValid = !string.IsNullOrWhiteSpace(conditionInput.Text) && conditionInput.Text.Trim().Length <= 500;
        }

        protected void cvConditionDeadline_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (decisionChoice.SelectedValue != "conditional")
            {
                args.IsValid = true;
                return;
            }

            DateTime deadline;
            args.IsValid = DateTime.TryParseExact(
                conditionDeadline.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out deadline) && deadline.Date >= DateTime.Today;
        }

        protected void cvAdmissionRejectionReason_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (decisionChoice.SelectedValue != "reject")
            {
                args.IsValid = true;
                return;
            }

            args.IsValid = !string.IsNullOrWhiteSpace(admissionRejectionReason.SelectedValue);
        }

        protected void submitDecision_Click(object sender, EventArgs e)
        {
            Page.Validate("AdmissionDecision");
            if (!Page.IsValid)
                return;

            int appId = ViewState["ApplicationId"] != null ? Convert.ToInt32(ViewState["ApplicationId"]) : GetQueryId();
            if (appId == 0)
            {
                ShowAlert("No active application selected.", false);
                return;
            }

            string decision = decisionChoice.SelectedValue;
            string conditions = conditionInput.Text.Trim();
            string remarks = decisionRemarks.Text.Trim();

            string fullRemarks = remarks;
            if (decision == "conditional" && !string.IsNullOrEmpty(conditions))
            {
                fullRemarks += (string.IsNullOrEmpty(fullRemarks) ? "" : " | ") + "Conditions: " + conditions;
            }
            if (decision == "reject" && !string.IsNullOrEmpty(admissionRejectionReason.SelectedValue))
            {
                fullRemarks = "Rejection Reason: " + admissionRejectionReason.SelectedValue + (string.IsNullOrEmpty(fullRemarks) ? "" : " | " + fullRemarks);
            }
            if (!string.IsNullOrEmpty(scholarshipType.SelectedValue) && scholarshipType.SelectedValue != "none")
            {
                fullRemarks += string.Format(" | Scholarship: {0} ({1}%)", scholarshipType.SelectedValue, scholarshipPercent.SelectedValue);
            }

            string errorMessage;
            bool success = Repo.ApproveApplication(appId, decision, fullRemarks, CurrentUserId, out errorMessage);

            if (success)
            {
                if (string.Equals(decision, "approve", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("Admission_Letter.aspx?id=" + appId + "&approved=1", false);
                }
                else
                {
                    Response.Redirect("Application_List.aspx?status=" + decision, false);
                }
                Context.ApplicationInstance.CompleteRequest();
            }
            else
            {
                ShowAlert("Approval failed: " + errorMessage, false);
            }
        }
    }
}
