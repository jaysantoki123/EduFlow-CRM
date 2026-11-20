using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Inquiry_Details : AdmissionManagerBasePage
    {
        public int InquiryId { get; set; }
        public string InquiryNo { get; set; }
        public string FullName { get; set; }
        public string AvatarInitials { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Gender { get; set; }
        public string City { get; set; }
        public string Address { get; set; }
        public string Qualification { get; set; }
        public string Institution { get; set; }
        public string CourseName { get; set; }
        public string Source { get; set; }
        public string Priority { get; set; }
        public string Status { get; set; }
        public string CounselorName { get; set; }
        public string CounselorEmail { get; set; }
        public string CounselorPhone { get; set; }
        public string Notes { get; set; }
        public string CreatedDate { get; set; }
        public string Dob { get; set; }

        public string NextFollowupDate { get; set; }
        public string NextFollowupType { get; set; }
        public string NextFollowupNotes { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadInquiry();
            }
        }

        private void LoadInquiry()
        {
            InquiryId = GetQueryId();
            if (InquiryId <= 0)
            {
                // Default to latest inquiry if none passed
                InquiryId = Repo.ExecuteScalarInt("SELECT COALESCE(MAX(id), 1) FROM inquiries");
            }

            try
            {
                DataRow row = Repo.GetInquiryById(InquiryId);
                if (row == null)
                {
                    Response.Redirect("Inquiry_List.aspx", false);
                    return;
                }

                InquiryNo = Convert.ToString(row["inquiry_no"]);
                FullName = Convert.ToString(row["full_name"]);
                AvatarInitials = GetInitials(FullName);
                Email = Convert.ToString(row["email"]);
                Phone = Convert.ToString(row["phone"]);
                Gender = Convert.ToString(row["gender"]);
                City = Convert.ToString(row["city"]);
                Address = Convert.ToString(row["address"]);
                Qualification = Convert.ToString(row["previous_qualification"]);
                Institution = Convert.ToString(row["previous_institution"]);
                CourseName = Convert.ToString(row["course_name"]);
                Source = Convert.ToString(row["inquiry_source"]);
                Priority = Convert.ToString(row["priority"]);
                Status = Convert.ToString(row["status"]);
                CounselorName = Convert.ToString(row["counselor_name"]) ?? "Unassigned";
                Notes = Convert.ToString(row["notes"]);
                CreatedDate = FormatDate(row["created_at"]);
                Dob = (row["date_of_birth"] != DBNull.Value) ? FormatDate(row["date_of_birth"]) : "Not Provided";

                // Counselor contact
                if (row["counselor_id"] != DBNull.Value)
                {
                    DataRow cRow = Repo.GetUserById(Convert.ToInt32(row["counselor_id"]));
                    if (cRow != null)
                    {
                        CounselorEmail = Convert.ToString(cRow["email"]);
                        CounselorPhone = Convert.ToString(cRow["phone"]);
                    }
                }
                if (string.IsNullOrEmpty(CounselorEmail)) CounselorEmail = "counselor@educrm.com";
                if (string.IsNullOrEmpty(CounselorPhone)) CounselorPhone = "+91 98111 22334";

                // Next followup
                DataRow fRow = Repo.ExecuteSingleRow(@"
                    SELECT followup_date, followup_type, description
                    FROM followups
                    WHERE inquiry_id = @id AND status = 'Pending'
                    ORDER BY followup_date ASC LIMIT 1",
                    new MySql.Data.MySqlClient.MySqlParameter("@id", InquiryId));

                if (fRow != null)
                {
                    NextFollowupDate = FormatDateTime(fRow["followup_date"]);
                    NextFollowupType = Convert.ToString(fRow["followup_type"]);
                    NextFollowupNotes = Convert.ToString(fRow["description"]);
                }
                else
                {
                    NextFollowupDate = "No pending follow-up scheduled";
                    NextFollowupType = "None";
                    NextFollowupNotes = "All follow-ups completed or none scheduled.";
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading details: " + ex.Message, false);
            }
        }
    }
}
