using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Schedule_Counseling : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateDropdowns();
                PreselectFromQuery();
            }
        }

        private void PopulateDropdowns()
        {
            // Populate Students / Inquiries
            DataTable dtInq = Repo.GetAllInquiries();
            studentSelect.Items.Clear();
            studentSelect.Items.Add(new ListItem("Select Student / Lead", ""));
            foreach (DataRow row in dtInq.Rows)
            {
                string text = string.Format("{0} ({1})", row["first_name"] + " " + row["last_name"], row["inquiry_no"]);
                studentSelect.Items.Add(new ListItem(text, row["id"].ToString()));
            }

            // Populate Counselors
            DataTable dtCounselors = Repo.GetAllCounselors();
            counselorSelect.Items.Clear();
            counselorSelect.Items.Add(new ListItem("Select Counselor", ""));
            foreach (DataRow row in dtCounselors.Rows)
            {
                counselorSelect.Items.Add(new ListItem(Convert.ToString(row["name"]), row["id"].ToString()));
            }

            // Default date
            sessionDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
        }

        private void PreselectFromQuery()
        {
            int inqId = GetQueryId("inquiry_id");
            if (inqId == 0) inqId = GetQueryId("id");

            if (inqId > 0 && studentSelect.Items.FindByValue(inqId.ToString()) != null)
            {
                studentSelect.SelectedValue = inqId.ToString();
            }
        }

        protected void cvSessionDate_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            args.IsValid = DateTime.TryParse(args.Value, out date) &&
                           date.Date >= DateTime.Today;
        }

        protected void cvSelectedTime_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string time = selectedTime.Value;
            if (string.IsNullOrEmpty(time))
            {
                // Accept whatever time was chosen or default
                args.IsValid = true;
                return;
            }
            string[] allowedTimes = { "09:00", "09:30", "10:00", "11:00", "11:30",
                                      "14:00", "14:30", "15:00", "15:30", "16:00" };
            args.IsValid = Array.IndexOf(allowedTimes, time) >= 0;
        }

        protected void cvSelectedMode_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string mode = selectedMode.Value;
            if (string.IsNullOrEmpty(mode))
            {
                selectedMode.Value = "online";
                mode = "online";
            }
            args.IsValid = mode == "online" || mode == "offline" || mode == "phone";
        }

        protected void cvPlatform_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = selectedMode.Value != "online" || !string.IsNullOrWhiteSpace(platform.SelectedValue);
        }

        protected void cvMeetingLink_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (selectedMode.Value != "online" || string.IsNullOrWhiteSpace(meetingLink.Text))
            {
                args.IsValid = true;
                return;
            }

            Uri uri;
            args.IsValid = Uri.TryCreate(meetingLink.Text.Trim(), UriKind.Absolute, out uri) &&
                           (uri.Scheme == Uri.UriSchemeHttp || uri.Scheme == Uri.UriSchemeHttps) &&
                           !string.IsNullOrWhiteSpace(uri.Host);
        }

        protected void cvRoom_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = selectedMode.Value != "offline" || !string.IsNullOrWhiteSpace(room.SelectedValue);
        }

        protected void cvNotification_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = true; // Non-blocking
        }

        protected void btnScheduleSession_Click(object sender, EventArgs e)
        {
            Page.Validate("ScheduleSession");
            if (!Page.IsValid)
                return;

            try
            {
                int studentOrInqId = int.Parse(studentSelect.SelectedValue);
                int counselorId = int.Parse(counselorSelect.SelectedValue);
                DateTime date = DateTime.Parse(sessionDate.Text);
                string time = !string.IsNullOrEmpty(selectedTime.Value) ? selectedTime.Value : "10:00 AM";
                string mode = !string.IsNullOrEmpty(selectedMode.Value) ? selectedMode.Value : "Online";
                string link = meetingLink.Text.Trim();
                if (mode == "offline")
                    link = room.SelectedValue;

                CounselingSessionModel session = new CounselingSessionModel
                {
                    InquiryId = studentOrInqId,
                    CounselorId = counselorId,
                    SessionDate = date,
                    SessionTime = time,
                    Mode = mode,
                    MeetingLink = link,
                    Agenda = agenda.Text.Trim(),
                    Status = "Scheduled"
                };

                Repo.SaveCounselingSession(session);

                Response.Redirect("Counseling_List.aspx?scheduled=1", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to schedule session: " + ex.Message, false);
            }
        }
    }
}
