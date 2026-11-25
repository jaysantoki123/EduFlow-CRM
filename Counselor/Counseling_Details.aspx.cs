using System;
using System.Data;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Counseling_Details : CounselorBasePage
    {
        public int CurrentSessionId { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            CurrentSessionId = GetQueryId("id");
            if (CurrentSessionId <= 0)
            {
                DataTable dt = Repo.GetAssignedCounselingSessions(CurrentCounselorId);
                if (dt.Rows.Count > 0)
                    CurrentSessionId = Convert.ToInt32(dt.Rows[0]["id"]);
            }

            if (!IsPostBack && CurrentSessionId > 0)
            {
                BindDetails();
            }
        }

        private void BindDetails()
        {
            try
            {
                DataRow row = Repo.GetCounselingById(CurrentSessionId);
                string sName = Convert.ToString(row["student_name"]);
                string cName = Convert.ToString(row["counselor_name"] ?? CurrentCounselorName);

                litSessionNo.Text = Convert.ToString(row["session_no"]);
                litStudentAvatar.Text = GetInitials(sName);
                litStudentName.Text = Server.HtmlEncode(sName);
                litCourseName.Text = Server.HtmlEncode(Convert.ToString(row["course_name"]));
                litCounselorAvatar.Text = GetInitials(cName);
                litCounselorName.Text = Server.HtmlEncode(cName);
                litSessionDate.Text = FormatDate(row["session_date"], "MMMM dd, yyyy");
                litSessionTime.Text = Convert.ToString(row["session_time"]);
                litMode.Text = Convert.ToString(row["mode"]);
                litAgenda.Text = Server.HtmlEncode(Convert.ToString(row["agenda"] ?? "—"));
                litStatus.Text = Convert.ToString(row["status"]);
                litStudentPhone.Text = Server.HtmlEncode(Convert.ToString(row["student_phone"] ?? "—"));
                litMeetingLink.Text = Server.HtmlEncode(Convert.ToString(row["meeting_link"] ?? "In-Person / Not Specified"));
                litOutcome.Text = Server.HtmlEncode(Convert.ToString(row["outcome"] ?? "Pending"));

                string st = Convert.ToString(row["status"]);
                if (ddlSessionStatus.Items.FindByValue(st) != null) ddlSessionStatus.SelectedValue = st;
                txtOutcome.Text = Convert.ToString(row["outcome"] ?? "");
            }
            catch (Exception ex)
            {
                LogError("Counselor.Counseling_Details.BindDetails", ex);
            }
        }

        protected void btnSaveOutcome_Click(object sender, EventArgs e)
        {
            if (CurrentSessionId <= 0) return;
            try
            {
                Repo.SaveCounselingNotes(CurrentSessionId, txtOutcome.Text.Trim(), ddlSessionStatus.SelectedValue, CurrentCounselorName);
                ShowAlert("Counseling session outcome saved!");
                BindDetails();
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving outcome: " + ex.Message, false);
            }
        }
    }
}
