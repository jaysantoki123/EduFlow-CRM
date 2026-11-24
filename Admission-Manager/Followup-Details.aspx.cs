using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Followup_Details : AdmissionManagerBasePage
    {
        public int CurrentFollowupId { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            int followupId = GetQueryId("id");
            if (followupId <= 0)
            {
                DataTable dtAll = Repo.GetAllFollowups();
                if (dtAll.Rows.Count > 0)
                    followupId = Convert.ToInt32(dtAll.Rows[0]["id"]);
            }
            CurrentFollowupId = followupId;

            if (!IsPostBack && followupId > 0)
            {
                LoadFollowupDetails(followupId);
            }
        }

        private void LoadFollowupDetails(int id)
        {
            try
            {
                DataRow row = Repo.GetFollowupById(id);
                if (row == null) return;

                string contactName = Convert.ToString(row["contact_name"]);
                string fType = Convert.ToString(row["followup_type"]);
                string priority = Convert.ToString(row["priority"]);
                string status = Convert.ToString(row["status"]);
                string counselor = Convert.ToString(row["counselor_name"]);
                string subject = Convert.ToString(row["subject"]);
                string desc = Convert.ToString(row["description"]);
                DateTime fDate = row["followup_date"] != DBNull.Value ? Convert.ToDateTime(row["followup_date"]) : DateTime.Today;

                litBadgeType.Text = fType;
                litBadgePriority.Text = priority;
                litStudentAvatar.Text = GetInitials(contactName);
                litStudentName.Text = contactName;
                litStudentCourse.Text = subject;
                litStudentPhone.Text = Convert.ToString(row["contact_phone"]);
                litStudentEmail.Text = Convert.ToString(row["contact_email"]);

                litScheduledDate.Text = fDate.ToString("MMMM dd, yyyy");
                litScheduledTime.Text = fDate.ToString("hh:mm tt - dddd");

                litFollowupNo.Text = string.Format("#FU-2026-{0:D4}", id);
                litStatus.Text = status;
                litAssignedTo.Text = counselor;
                litSubjectStrip.Text = subject;

                litType.Text = fType;
                litPriority.Text = priority;
                litRelatedInq.Text = row["inquiry_id"] != DBNull.Value ? ("#INQ-" + row["inquiry_id"]) : "N/A";
                litCourse.Text = subject;
                litSubject.Text = subject;
                litNotes.Text = string.IsNullOrWhiteSpace(desc) ? "No notes recorded for this follow-up." : desc;
            }
            catch (Exception ex)
            {
                LogError("Followup_Details.LoadFollowupDetails", ex);
            }
        }
    }
}
