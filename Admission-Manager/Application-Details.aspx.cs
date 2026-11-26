using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Application_Details : AdmissionManagerBasePage
    {
        public int CurrentStepOrder
        {
            get { return ViewState["CurrentStepOrder"] != null ? Convert.ToInt32(ViewState["CurrentStepOrder"]) : 1; }
            set { ViewState["CurrentStepOrder"] = value; }
        }

        public int CurrentAppId
        {
            get { return ViewState["CurrentAppId"] != null ? Convert.ToInt32(ViewState["CurrentAppId"]) : 0; }
            set { ViewState["CurrentAppId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindApplicationDetails();
            }
        }

        public string GetStepClass(int step)
        {
            if (CurrentStepOrder == 0) return "";
            if (step < CurrentStepOrder) return "completed";
            if (step == CurrentStepOrder) return (CurrentStepOrder == 5) ? "completed" : "active";
            return "";
        }

        public string GetStepIcon(int step)
        {
            if (CurrentStepOrder > 0 && (step < CurrentStepOrder || (step == 5 && CurrentStepOrder == 5)))
                return "<i class=\"fas fa-check\"></i>";
            return step.ToString();
        }

        private void BindApplicationDetails()
        {
            int appId = CurrentAppId > 0 ? CurrentAppId : GetQueryId();
            if (appId == 0)
            {
                DataTable allApps = Repo.GetAllApplications();
                if (allApps.Rows.Count > 0)
                {
                    appId = Convert.ToInt32(allApps.Rows[0]["id"]);
                }
            }

            if (appId == 0)
            {
                Response.Redirect("Application_List.aspx");
                return;
            }

            try
            {
                CurrentAppId = appId;
                DataRow app = Repo.GetApplicationById(appId);
                if (app == null)
                {
                    Response.Redirect("Application_List.aspx");
                    return;
                }

                string appNo = Convert.ToString(app["application_no"]);
                string status = Convert.ToString(app["status"]);
                string applicantName = Convert.ToString(app["applicant_name"]);
                string email = Convert.ToString(app["applicant_email"]);
                string phone = Convert.ToString(app["applicant_phone"]);
                string courseName = Convert.ToString(app["course_name"]);
                string courseCode = Convert.ToString(app["course_code"]);
                string counselor = Convert.ToString(app["counselor_name"]);
                if (string.IsNullOrWhiteSpace(counselor)) counselor = "Unassigned";

                if (string.Equals(status, "Enrolled", StringComparison.OrdinalIgnoreCase)) CurrentStepOrder = 5;
                else if (string.Equals(status, "Approved", StringComparison.OrdinalIgnoreCase)) CurrentStepOrder = 4;
                else if (string.Equals(status, "Verified", StringComparison.OrdinalIgnoreCase) || string.Equals(status, "Documents Verified", StringComparison.OrdinalIgnoreCase)) CurrentStepOrder = 3;
                else if (string.Equals(status, "Under Review", StringComparison.OrdinalIgnoreCase) || string.Equals(status, "Document Verification", StringComparison.OrdinalIgnoreCase) || string.Equals(status, "Document Pending", StringComparison.OrdinalIgnoreCase)) CurrentStepOrder = 2;
                else if (string.Equals(status, "Rejected", StringComparison.OrdinalIgnoreCase)) CurrentStepOrder = 0;
                else CurrentStepOrder = 1;

                pnlRejectedBanner.Visible = CurrentStepOrder == 0;

                bool canConfirm = string.Equals(status, "Approved", StringComparison.OrdinalIgnoreCase);
                btnConfirmAdmissionTop.Visible = canConfirm;
                btnConfirmAdmissionBottom.Visible = canConfirm;

                int studentId = Repo.ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) FROM students WHERE application_id = @appId",
                    new MySqlParameter("@appId", appId));
                lnkViewEnrolledStudent.Visible = string.Equals(status, "Enrolled", StringComparison.OrdinalIgnoreCase) && studentId > 0;
                if (studentId > 0)
                    lnkViewEnrolledStudent.NavigateUrl = "Student-Details.aspx?id=" + studentId;

                litAppNo.Text = appNo;
                litStatusBadge.Text = status;
                litAvatar.Text = GetInitials(applicantName);
                litStudentName.Text = applicantName;
                litStudentEmail.Text = email;
                litStudentPhone.Text = phone;
                litCourseName.Text = courseName;
                litCourseCode.Text = courseCode;
                litAppliedDate.Text = FormatDate(app["application_date"]);
                litCounselorName.Text = counselor;

                litFullName.Text = applicantName;
                litDob.Text = FormatDate(app["applicant_dob"]);
                litGender.Text = Convert.ToString(app["applicant_gender"]);
                litEmail.Text = email;
                litPhone.Text = phone;
                litAddress.Text = Convert.ToString(app["applicant_address"]);

                litQualification.Text = Convert.ToString(app["previous_qualification"]);
                litInstitution.Text = Convert.ToString(app["previous_institution"]);
                litCity.Text = Convert.ToString(app["applicant_city"]);
                litAppStatusDetail.Text = status;
                litCounselorAssigned.Text = counselor;
                litRemarks.Text = Convert.ToString(app["remarks"]);

                string queryParam = "?id=" + appId;
                lnkVerifyDocs.NavigateUrl = "Document_Verification.aspx" + queryParam;
                lnkApproval.NavigateUrl = "Admission_Approval.aspx" + queryParam;
                lnkLetter.NavigateUrl = "Admission_Letter.aspx" + queryParam;

                lnkVerifyHeader.NavigateUrl = "Document_Verification.aspx" + queryParam;
                lnkActionVerify.NavigateUrl = "Document_Verification.aspx" + queryParam;
                lnkActionApprove.NavigateUrl = "Admission_Approval.aspx" + queryParam;
                lnkActionLetter.NavigateUrl = "Admission_Letter.aspx" + queryParam;

                DataTable dtDocs = Repo.GetDocumentsByApplication(appId);
                rptDocuments.DataSource = dtDocs;
                rptDocuments.DataBind();

                int verifiedDocs = 0;
                foreach (DataRow row in dtDocs.Rows)
                {
                    if (string.Equals(Convert.ToString(row["verification_status"]), "Verified", StringComparison.OrdinalIgnoreCase))
                        verifiedDocs++;
                }
                litDocsSummary.Text = string.Format("{0} of {1} documents verified", verifiedDocs, dtDocs.Rows.Count);

                decimal tuition = 0;
                if (app["tuition_fee"] != DBNull.Value)
                    decimal.TryParse(app["tuition_fee"].ToString(), out tuition);

                litTuitionFee.Text = FormatCurrency(tuition);
                litTotalPayable.Text = FormatCurrency(tuition + 50000);
                litPaymentStatus.Text = (status == "Enrolled") ? "Admission Confirmed & Enrolled" : ((status == "Approved") ? "Approved — Ready to Confirm Enrollment" : status);

                rptAppTimeline.DataSource = Repo.GetApplicationActivityTimeline(appId);
                rptAppTimeline.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading application: " + ex.Message, false);
            }
        }

        protected void btnConfirmAdmission_Click(object sender, EventArgs e)
        {
            if (CurrentAppId <= 0) return;

            string err;
            if (Repo.ConfirmAdmission(CurrentAppId, CurrentUserId, out err))
            {
                ShowAlert("Admission confirmed! Student enrolled and activated.");
                BindApplicationDetails();
            }
            else
            {
                ShowAlert("Could not confirm admission: " + err, false);
            }
        }
    }
}
