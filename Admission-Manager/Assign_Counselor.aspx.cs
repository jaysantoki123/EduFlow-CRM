using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Assign_Counselor : AdmissionManagerBasePage
    {
        public string TargetType { get; set; }
        public int TargetId { get; set; }
        public int CurrentCounselorId { get; set; }
        public string PageHeading { get; set; }
        public string RecordNo { get; set; }
        public string FullName { get; set; }
        public string MetaLabel1 { get; set; }
        public string MetaLabel2 { get; set; }
        public string CurrentCounselorName { get; set; }
        public string AvatarInitials { get; set; }
        public string BackUrl { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            TargetType = (Request.QueryString["type"] ?? string.Empty).Trim().ToLowerInvariant();
            if (string.IsNullOrEmpty(TargetType))
            {
                if (GetQueryId("session_id") > 0) TargetType = "counseling";
                else if (GetQueryId("followup_id") > 0) TargetType = "followup";
                else TargetType = "inquiry";
            }

            if (TargetType == "counseling")
            {
                TargetId = GetQueryId("session_id");
                if (TargetId <= 0) TargetId = GetQueryId("id");
                if (TargetId <= 0) TargetId = Repo.ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) FROM counseling_sessions");
            }
            else if (TargetType == "followup")
            {
                TargetId = GetQueryId("followup_id");
                if (TargetId <= 0) TargetId = GetQueryId("id");
                if (TargetId <= 0) TargetId = Repo.ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) FROM followups");
            }
            else
            {
                TargetType = "inquiry";
                TargetId = GetQueryId("inquiry_id");
                if (TargetId <= 0) TargetId = GetQueryId("id");
                if (TargetId <= 0) TargetId = Repo.ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) FROM inquiries");
            }

            bool returnToList = string.Equals(Request.QueryString["return"], "list", StringComparison.OrdinalIgnoreCase);
            if (TargetType == "counseling")
                BackUrl = returnToList ? "Counseling_List.aspx" : ("Counseling-Details.aspx?id=" + TargetId);
            else if (TargetType == "followup")
                BackUrl = returnToList ? "Followup_List.aspx" : ("Followup-Details.aspx?id=" + TargetId);
            else
                BackUrl = returnToList ? "Inquiry_List.aspx" : ("Inquiry-Details.aspx?id=" + TargetId);

            LoadTargetSummary();

            if (!IsPostBack)
            {
                if (CurrentCounselorId > 0)
                    hfSelectedCounselorId.Value = CurrentCounselorId.ToString();

                LoadCounselors();
            }
        }

        private void LoadTargetSummary()
        {
            try
            {
                if (TargetId <= 0)
                {
                    PageHeading = "Assign Counselor";
                    FullName = "No Record Found";
                    RecordNo = "N/A";
                    MetaLabel1 = "—";
                    MetaLabel2 = "—";
                    CurrentCounselorName = "Unassigned";
                    AvatarInitials = "NA";
                    return;
                }

                if (TargetType == "counseling")
                {
                    DataRow row = Repo.GetCounselingById(TargetId);
                    PageHeading = "Assign Counselor to Counseling Session";
                    RecordNo = Convert.ToString(row["session_no"]);
                    FullName = Convert.ToString(row["student_name"]);
                    MetaLabel1 = Convert.ToString(row["mode"]) + " • " + FormatDate(row["session_date"]);
                    MetaLabel2 = Convert.ToString(row["status"]) + " Session";
                    CurrentCounselorId = row["counselor_id"] != DBNull.Value ? Convert.ToInt32(row["counselor_id"]) : 0;
                    CurrentCounselorName = row["counselor_name"] != DBNull.Value ? Convert.ToString(row["counselor_name"]) : "Unassigned";
                    AvatarInitials = GetInitials(FullName);
                }
                else if (TargetType == "followup")
                {
                    DataRow row = Repo.GetFollowupById(TargetId);
                    PageHeading = "Assign Counselor to Follow-up";
                    RecordNo = "FLW-" + TargetId.ToString("D3");
                    FullName = Convert.ToString(row["student_name"]);
                    MetaLabel1 = Convert.ToString(row["followup_type"]) + " • " + Convert.ToString(row["subject"]);
                    MetaLabel2 = Convert.ToString(row["priority"]) + " Priority (" + Convert.ToString(row["status"]) + ")";
                    CurrentCounselorId = row["counselor_id"] != DBNull.Value ? Convert.ToInt32(row["counselor_id"]) : 0;
                    CurrentCounselorName = row["counselor_name"] != DBNull.Value ? Convert.ToString(row["counselor_name"]) : "Unassigned";
                    AvatarInitials = GetInitials(FullName);
                }
                else
                {
                    DataRow row = Repo.GetInquiryById(TargetId);
                    PageHeading = "Assign Counselor to Inquiry";
                    RecordNo = Convert.ToString(row["inquiry_no"]);
                    FullName = Convert.ToString(row["full_name"]);
                    MetaLabel1 = Convert.ToString(row["course_name"]);
                    MetaLabel2 = Convert.ToString(row["priority"]) + " Priority";
                    CurrentCounselorId = row["counselor_id"] != DBNull.Value ? Convert.ToInt32(row["counselor_id"]) : 0;
                    CurrentCounselorName = row["counselor_name"] != DBNull.Value ? Convert.ToString(row["counselor_name"]) : "Unassigned";
                    AvatarInitials = GetInitials(FullName);
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to load record details: " + ex.Message, false);
            }
        }

        private void LoadCounselors()
        {
            try
            {
                // Disconnected Model: Get counselors and their active workloads across inquiries, counseling & follow-ups
                string sql = @"
                    SELECT u.id, u.name, u.email, u.phone,
                           (SELECT COUNT(*) FROM inquiries i WHERE i.counselor_id = u.id) AS total_inquiries,
                           (SELECT COUNT(*) FROM inquiries i WHERE i.counselor_id = u.id AND i.status = 'Converted') AS conversions,
                           (SELECT COUNT(*) FROM counseling_sessions cs WHERE cs.counselor_id = u.id AND cs.status = 'Scheduled') AS scheduled_counseling,
                           (SELECT COUNT(*) FROM followups f WHERE f.counselor_id = u.id AND f.status = 'Pending') AS pending_followups
                    FROM users u
                    WHERE u.role_id = 3 AND u.status = 'Active'
                    ORDER BY u.name ASC";

                DataTable dt = Repo.ExecuteDataTable(sql);
                rptCounselors.DataSource = dt;
                rptCounselors.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to load counselors: " + ex.Message, false);
            }
        }

        protected void btnAssign_Click(object sender, EventArgs e)
        {
            int counselorId;
            if (!int.TryParse(hfSelectedCounselorId.Value, out counselorId) || counselorId <= 0)
            {
                ShowAlert("Please select a counselor to assign.", false);
                return;
            }

            if (TargetId <= 0)
            {
                ShowAlert("Invalid record selected for assignment.", false);
                return;
            }

            try
            {
                if (TargetType == "counseling")
                {
                    Repo.AssignCounselorToCounseling(TargetId, counselorId);
                }
                else if (TargetType == "followup")
                {
                    Repo.AssignCounselorToFollowup(TargetId, counselorId);
                }
                else
                {
                    Repo.AssignCounselorToInquiry(TargetId, counselorId);

                    // Auto-create initial followup if none exists for this inquiry
                    int existingFollowups = Repo.ExecuteScalarInt(
                        "SELECT COUNT(*) FROM followups WHERE inquiry_id = @id",
                        new MySqlParameter("@id", TargetId));
                    if (existingFollowups == 0)
                    {
                        FollowupModel followup = new FollowupModel
                        {
                            InquiryId = TargetId,
                            CounselorId = counselorId,
                            FollowupType = "Phone Call",
                            Subject = "Counselor Assigned - Initial Call",
                            Description = "Reach out to student regarding course overview and application steps.",
                            FollowupDate = DateTime.Now.AddDays(1),
                            Priority = "High",
                            Status = "Pending"
                        };
                        Repo.SaveFollowup(followup);
                    }
                }

                Response.Redirect(BackUrl, false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to assign counselor: " + ex.Message, false);
            }
        }
    }
}
