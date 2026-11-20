using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Inquiry_Timeline : AdmissionManagerBasePage
    {
        public int InquiryId { get; set; }
        public string InquiryNo { get; set; }
        public string FullName { get; set; }
        public string AvatarInitials { get; set; }
        public string CreatedDate { get; set; }
        public int TotalActivities { get; set; }
        public int TotalFollowups { get; set; }
        public int TotalSessions { get; set; }
        public string CurrentStatus { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            InquiryId = GetQueryId();
            if (InquiryId <= 0) InquiryId = GetQueryId("inquiry_id");
            if (InquiryId <= 0) InquiryId = Repo.ExecuteScalarInt("SELECT COALESCE(MAX(id), 1) FROM inquiries");

            if (!IsPostBack)
            {
                LoadInquiryData();
            }
        }

        private void LoadInquiryData()
        {
            try
            {
                DataRow inq = Repo.GetInquiryById(InquiryId);
                if (inq != null)
                {
                    InquiryNo = Convert.ToString(inq["inquiry_no"]);
                    FullName = Convert.ToString(inq["full_name"]);
                    AvatarInitials = GetInitials(FullName);
                    CreatedDate = FormatDate(inq["created_at"]);
                    CurrentStatus = Convert.ToString(inq["status"]);

                    TotalFollowups = Repo.ExecuteScalarInt(
                        "SELECT COUNT(*) FROM followups WHERE inquiry_id = @id",
                        new MySqlParameter("@id", InquiryId));

                    TotalSessions = Repo.ExecuteScalarInt(
                        "SELECT COUNT(*) FROM counseling_sessions WHERE inquiry_id = @id",
                        new MySqlParameter("@id", InquiryId));

                    TotalActivities = TotalFollowups + TotalSessions + 2; // Inquiry + Counselor Assignment
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to load timeline: " + ex.Message, false);
            }
        }
    }
}
