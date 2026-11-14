using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Dashboard : AdmissionManagerBasePage
    {
        public class DashboardTaskItem
        {
            public string TaskTitle { get; set; }
            public string TaskSubtitle { get; set; }
            public string TaskUrl { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardMetrics();
                LoadPendingApplications();
                LoadActionTasks();
                LoadDocumentStats();
            }
        }

        private void LoadDashboardMetrics()
        {
            try
            {
                // Syllabus: Generics Dictionary<string, int>
                Dictionary<string, int> stats = Repo.GetDashboardStats();

                int pendingReview = stats["PendingReviewApplications"];
                int approved = stats["ApprovedApplications"];
                int totalInq = stats["TotalInquiries"];
                int totalAdm = stats["ApprovedApplications"] + stats["EnrolledStudents"];

                litPendingReview.Text = pendingReview.ToString("N0");
                litApproved.Text = approved.ToString("N0");

                // Connected Model quick query for pending docs
                int docPending = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM documents WHERE verification_status = 'Pending'");
                litDocVerification.Text = docPending.ToString("N0");

                // Conversion Rate calculation
                double rate = (totalInq > 0) ? ((double)totalAdm / totalInq) * 100.0 : 0.0;
                litConversionRate.Text = string.Format("{0:0}%", rate);

                // Syllabus: State Management - Session caching
                Session["DashboardStats"] = stats;
            }
            catch (Exception)
            {
                litPendingReview.Text = "0";
                litApproved.Text = "0";
                litDocVerification.Text = "0";
                litConversionRate.Text = "0%";
            }
        }

        private void LoadPendingApplications()
        {
            try
            {
                // Disconnected Model: DataTable filtered via DataView
                DataTable dt = Repo.GetAllApplications();
                DataView dv = Repo.CreateFilteredDataView(dt, "status IN ('Submitted', 'Under Review', 'Document Verification')", "id DESC");

                if (dv != null && dv.Count > 0)
                {
                    rptApplications.DataSource = dv;
                    rptApplications.DataBind();
                    pnlNoApps.Visible = false;
                }
                else
                {
                    rptApplications.DataSource = null;
                    rptApplications.DataBind();
                    pnlNoApps.Visible = true;
                }
            }
            catch (Exception)
            {
                pnlNoApps.Visible = true;
            }
        }

        private void LoadActionTasks()
        {
            try
            {
                // Syllabus: Generics List<T> + LINQ Basics
                List<DashboardTaskItem> tasks = new List<DashboardTaskItem>();

                // 1. Pending follow-ups
                DataTable dtFollowups = Repo.GetAllFollowups();
                DataView dvFollowups = Repo.CreateFilteredDataView(dtFollowups, "status = 'Pending'", "followup_date ASC");
                for (int i = 0; i < Math.Min(3, dvFollowups.Count); i++)
                {
                    DataRowView row = dvFollowups[i];
                    tasks.Add(new DashboardTaskItem
                    {
                        TaskTitle = string.Format("Follow-up with {0} ({1})", row["contact_name"], row["followup_type"]),
                        TaskSubtitle = string.Format("Subject: {0} | Due: {1}", row["subject"], FormatDate(row["followup_date"])),
                        TaskUrl = "Followup_List.aspx"
                    });
                }

                // 2. Pending verifications
                int pendingDocs = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM documents WHERE verification_status = 'Pending'");
                if (pendingDocs > 0)
                {
                    tasks.Add(new DashboardTaskItem
                    {
                        TaskTitle = string.Format("Verify {0} applicant document(s)", pendingDocs),
                        TaskSubtitle = "Documents uploaded by recent candidates",
                        TaskUrl = "Application_List.aspx"
                    });
                }

                // 3. New Inquiries
                int newInquiries = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM inquiries WHERE status = 'New'");
                if (newInquiries > 0)
                {
                    tasks.Add(new DashboardTaskItem
                    {
                        TaskTitle = string.Format("Review {0} newly received inquiries", newInquiries),
                        TaskSubtitle = "Assign counselors or qualify leads",
                        TaskUrl = "Inquiry_List.aspx"
                    });
                }

                litPendingTasksCount.Text = string.Format("{0} tasks remaining", tasks.Count);

                rptTasks.DataSource = tasks;
                rptTasks.DataBind();
            }
            catch (Exception)
            {
                litPendingTasksCount.Text = "0 tasks remaining";
            }
        }

        private void LoadDocumentStats()
        {
            try
            {
                int verified = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM documents WHERE verification_status = 'Verified'");
                int pending = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM documents WHERE verification_status = 'Pending'");
                int rejected = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM documents WHERE verification_status = 'Rejected'");

                litVerifiedDocs.Text = verified.ToString("N0");
                litPendingDocs.Text = pending.ToString("N0");
                litRejectedDocs.Text = rejected.ToString("N0");
            }
            catch (Exception)
            {
                litVerifiedDocs.Text = "0";
                litPendingDocs.Text = "0";
                litRejectedDocs.Text = "0";
            }
        }

        public string GetProgressPercent(object status)
        {
            string s = Convert.ToString(status ?? "").Trim().ToLowerInvariant();
            if (s == "enrolled") return "100%";
            if (s == "approved") return "90%";
            if (s == "document verification") return "70%";
            if (s == "under review") return "50%";
            if (s == "submitted") return "30%";
            if (s == "draft") return "15%";
            return "10%";
        }
    }
}
