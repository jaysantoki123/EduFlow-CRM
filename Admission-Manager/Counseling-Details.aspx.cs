using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Counseling_Details : AdmissionManagerBasePage
    {
        public int CurrentSessionId { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindSessionDetails();
            }
        }

        private void BindSessionDetails()
        {
            int sessionId = GetQueryId();
            if (sessionId == 0)
            {
                DataTable dt = Repo.GetAllCounselingSessions();
                if (dt.Rows.Count > 0)
                    sessionId = Convert.ToInt32(dt.Rows[0]["id"]);
            }
            CurrentSessionId = sessionId;

            if (sessionId == 0)
            {
                Response.Redirect("Counseling_List.aspx");
                return;
            }

            try
            {
                DataRow session = Repo.GetCounselingById(sessionId);
                if (session == null)
                {
                    Response.Redirect("Counseling_List.aspx");
                    return;
                }

                string studentName = Convert.ToString(session["student_name"]);
                string counselorName = Convert.ToString(session["counselor_name"]);
                string sessionNo = Convert.ToString(session["session_no"]);
                string mode = Convert.ToString(session["mode"]);
                string status = Convert.ToString(session["status"]);
                string link = Convert.ToString(session["meeting_link"]);
                string agenda = Convert.ToString(session["agenda"]);
                string email = Convert.ToString(session["student_email"]);
                string phone = Convert.ToString(session["student_phone"]);

                litStudentAvatar.Text = GetInitials(studentName);
                litStudentName.Text = studentName;
                litCourse.Text = "Lead / Applicant";

                litCounselorAvatar.Text = GetInitials(counselorName);
                litCounselorName.Text = counselorName;

                litDate.Text = FormatDate(session["session_date"]);
                litTime.Text = Convert.ToString(session["session_time"]);
                litMode.Text = mode;

                litSessionNo.Text = "#" + sessionNo;
                litSessionMode.Text = mode;
                litStatus.Text = status;
                litInquiryRef.Text = (session["inquiry_id"] != DBNull.Value) ? ("#INQ-" + session["inquiry_id"]) : "—";
                litMeetingLink.Text = !string.IsNullOrEmpty(link) ? link : "Office / On-campus";
                litScheduledOn.Text = FormatDate(session["session_date"]);

                litAgenda.Text = !string.IsNullOrEmpty(agenda) ? agenda : "General admission counseling session covering course structure and options.";

                litSideAvatar.Text = GetInitials(studentName);
                litSideName.Text = studentName;
                litSideCourse.Text = "Admission Candidate";
                litSideEmail.Text = email;
                litSidePhone.Text = phone;
                litSideCity.Text = "Maharashtra";
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading session: " + ex.Message, false);
            }
        }
    }
}
