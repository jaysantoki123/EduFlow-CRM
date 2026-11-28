using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Admission_Letter : AdmissionManagerBasePage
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
                BindLetterDetails();
            }
        }

        private void BindLetterDetails()
        {
            int appId = CurrentAppId > 0 ? CurrentAppId : GetQueryId();
            if (appId == 0)
            {
                // Fallback to first approved or existing application
                DataTable apps = Repo.GetAllApplications();
                if (apps.Rows.Count > 0)
                {
                    DataRow[] approvedRows = apps.Select("status = 'Approved' OR status = 'Enrolled'");
                    if (approvedRows.Length > 0)
                        appId = Convert.ToInt32(approvedRows[0]["id"]);
                    else
                        appId = Convert.ToInt32(apps.Rows[0]["id"]);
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
                string studentName = Convert.ToString(app["applicant_name"]);
                string courseName = Convert.ToString(app["course_name"]);
                string courseCode = Convert.ToString(app["course_code"]);
                string duration = Convert.ToString(app["duration"]);
                decimal tuition = (app["tuition_fee"] != DBNull.Value) ? Convert.ToDecimal(app["tuition_fee"]) : 0;

                lnkBackToApp.NavigateUrl = "Application-Details.aspx?id=" + appId;
                btnConfirmAdmissionLetter.Visible = string.Equals(status, "Approved", StringComparison.OrdinalIgnoreCase);
                litWatermark.Text = string.Equals(status, "Enrolled", StringComparison.OrdinalIgnoreCase) ? "ENROLLED" : status.ToUpperInvariant();

                // Look for student enrollment record
                string studentNo = "Pending Enrollment";
                DataTable dtStudent = Repo.ExecuteDataTable("SELECT * FROM students WHERE application_id = @appId LIMIT 1",
                    new MySqlParameter("@appId", appId));
                if (dtStudent.Rows.Count > 0)
                {
                    studentNo = Convert.ToString(dtStudent.Rows[0]["student_no"]);
                }

                litAppNoHeader.Text = appNo;
                litRefNo.Text = "NITM/ADM/2026/" + appNo.Replace("APP-", "");
                litLetterDate.Text = DateTime.Today.ToString("MMMM dd, yyyy");
                litAcademicYear.Text = "2026-2027";
                litAppId.Text = appNo;
                litGreetingName.Text = studentName;
                litProgramText.Text = courseName;

                litStudentName.Text = studentName;
                litProgram.Text = courseName;
                litCourseCode.Text = !string.IsNullOrEmpty(courseCode) ? courseCode : "CRM";
                litDuration.Text = !string.IsNullOrEmpty(duration) ? duration : "3 Years (Full-Time)";
                litSession.Text = "2026-2027";
                litEnrollmentNo.Text = studentNo;
                litTotalFee.Text = FormatCurrency(tuition);
                litFeeDeadline.Text = DateTime.Today.AddDays(15).ToString("MMMM dd, yyyy");
                litInstrFeeDeadline.Text = DateTime.Today.AddDays(15).ToString("MMMM dd, yyyy");
                litOrientationDate.Text = DateTime.Today.AddDays(25).ToString("MMMM dd, yyyy");
                litProgramStartDate.Text = DateTime.Today.AddDays(30).ToString("MMMM dd, yyyy");
                litVerifyCode.Text = "NITM-ADM-2026-" + appNo.Replace("APP-", "") + "-VRF";
            }
            catch (Exception ex)
            {
                ShowAlert("Error generating admission letter: " + ex.Message, false);
            }
        }

        protected void btnConfirmAdmissionLetter_Click(object sender, EventArgs e)
        {
            if (CurrentAppId <= 0) return;

            string err;
            if (Repo.ConfirmAdmission(CurrentAppId, CurrentUserId, out err))
            {
                ShowAlert("Admission confirmed! Student has been officially enrolled.");
                BindLetterDetails();
            }
            else
            {
                ShowAlert("Failed to confirm admission: " + err, false);
            }
        }
    }
}
