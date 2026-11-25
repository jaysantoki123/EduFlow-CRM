using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EduFlow.Admission_Manager
{
    public partial class Schedule_Counseling : System.Web.UI.Page
    {
        protected void cvSessionDate_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            args.IsValid = DateTime.TryParse(args.Value, out date) &&
                           date.Date >= DateTime.Today;
        }

        protected void cvSelectedTime_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string time = selectedTime.Value;
            string[] allowedTimes = { "09:00", "09:30", "10:00", "11:00", "11:30",
                                      "14:00", "14:30", "15:00", "15:30", "16:00" };
            args.IsValid = Array.IndexOf(allowedTimes, time) >= 0;
        }

        protected void cvSelectedMode_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string mode = selectedMode.Value;
            args.IsValid = mode == "online" || mode == "offline" || mode == "phone";
        }

        protected void cvPlatform_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = selectedMode.Value != "online" || !string.IsNullOrWhiteSpace(platform.SelectedValue);
        }

        protected void cvMeetingLink_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (selectedMode.Value != "online")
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
            args.IsValid = notifyEmail.Checked || notifySMS.Checked || notifyWhatsApp.Checked;
        }

        protected void btnScheduleSession_Click(object sender, EventArgs e)
        {
            Page.Validate("ScheduleSession");
            if (!Page.IsValid)
                return;

            // Add your database insert logic here.
        }
    }
}
