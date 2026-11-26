using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Application_List : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindApplicationData();
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            BindApplicationData();
        }

        private void BindApplicationData()
        {
            try
            {
                // Syllabus Section II - Topic 7: ADO.NET Disconnected Model (DataTable & DataView)
                DataTable dt = Repo.GetAllApplications();

                string keyword = txtSearch != null ? txtSearch.Text.Trim() : string.Empty;

                DataView dv = new DataView(dt);
                if (!string.IsNullOrEmpty(keyword))
                {
                    string safeKeyword = keyword.Replace("'", "''");
                    dv.RowFilter = string.Format("applicant_name LIKE '%{0}%' OR application_no LIKE '%{0}%' OR course_name LIKE '%{0}%'", safeKeyword);
                }

                // Calculate Summary Statistics using Syllabus Collection API & Disconnected DataView
                int totalCount = dt.Rows.Count;
                int underReviewCount = dt.Select("status IN ('Under Review', 'Document Pending', 'Document Verification')").Length;
                int approvedCount = dt.Select("status = 'Approved'").Length;
                int enrolledCount = dt.Select("status = 'Enrolled'").Length;

                litTotalApps.Text = totalCount.ToString();
                litUnderReview.Text = underReviewCount.ToString();
                litApproved.Text = approvedCount.ToString();
                litEnrolled.Text = enrolledCount.ToString();

                // Bind Stage 1: Submitted
                DataView dvSubmitted = new DataView(dt);
                dvSubmitted.RowFilter = "status IN ('Submitted', 'Draft')";
                litCountSubmitted.Text = dvSubmitted.Count.ToString();
                rptStageSubmitted.DataSource = dvSubmitted;
                rptStageSubmitted.DataBind();

                // Bind Stage 2: Under Review / Docs Pending
                DataView dvReview = new DataView(dt);
                dvReview.RowFilter = "status IN ('Under Review', 'Document Pending', 'Document Verification')";
                litCountReview.Text = dvReview.Count.ToString();
                rptStageReview.DataSource = dvReview;
                rptStageReview.DataBind();

                // Bind Stage 3: Doc Verified
                DataView dvVerified = new DataView(dt);
                dvVerified.RowFilter = "status IN ('Verified', 'Documents Verified')";
                litCountVerified.Text = dvVerified.Count.ToString();
                rptStageVerified.DataSource = dvVerified;
                rptStageVerified.DataBind();

                // Bind Stage 4: Approved
                DataView dvApproved = new DataView(dt);
                dvApproved.RowFilter = "status = 'Approved'";
                litCountApproved.Text = dvApproved.Count.ToString();
                rptStageApproved.DataSource = dvApproved;
                rptStageApproved.DataBind();

                // Bind Stage 5: Enrolled
                DataView dvEnrolled = new DataView(dt);
                dvEnrolled.RowFilter = "status = 'Enrolled'";
                litCountEnrolled.Text = dvEnrolled.Count.ToString();
                rptStageEnrolled.DataSource = dvEnrolled;
                rptStageEnrolled.DataBind();

                // Bind Stage 6: Rejected
                DataView dvRejected = new DataView(dt);
                dvRejected.RowFilter = "status = 'Rejected'";
                litCountRejected.Text = dvRejected.Count.ToString();
                rptStageRejected.DataSource = dvRejected;
                rptStageRejected.DataBind();

                // Bind Table View
                rptApplicationsTable.DataSource = dv;
                rptApplicationsTable.DataBind();

                litTableInfo.Text = string.Format("Showing <strong>{0}</strong> applications {1}",
                    dv.Count,
                    string.IsNullOrEmpty(keyword) ? "" : ("matching '" + Server.HtmlEncode(keyword) + "'"));
            }
            catch (Exception ex)
            {
                litTableInfo.Text = "Error loading applications: " + Server.HtmlEncode(ex.Message);
            }
        }

        protected void rptApplicationsTable_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteApp")
            {
                int appId = Convert.ToInt32(e.CommandArgument);
                try
                {
                    Repo.DeleteApplication(appId);
                    BindApplicationData();
                }
                catch (Exception ex)
                {
                    litTableInfo.Text = "Unable to delete application: " + Server.HtmlEncode(ex.Message);
                }
            }
        }

        public string GetStatusChipClass(object statusObj)
        {
            string status = Convert.ToString(statusObj);
            switch (status)
            {
                case "Submitted": return "submitted";
                case "Under Review": return "review";
                case "Verified": return "verified";
                case "Approved": return "approved";
                case "Enrolled": return "enrolled";
                case "Rejected": return "rejected";
                default: return "submitted";
            }
        }

        public int GetProgressPercent(object statusObj)
        {
            string status = Convert.ToString(statusObj);
            switch (status)
            {
                case "Submitted": return 25;
                case "Under Review": return 50;
                case "Verified": return 75;
                case "Approved": return 90;
                case "Enrolled": return 100;
                case "Rejected": return 10;
                default: return 20;
            }
        }

        public string GetProgressColor(object statusObj)
        {
            string status = Convert.ToString(statusObj);
            switch (status)
            {
                case "Submitted": return "var(--primary)";
                case "Under Review": return "var(--warning)";
                case "Verified": return "var(--info)";
                case "Approved": return "var(--success)";
                case "Enrolled": return "var(--tertiary)";
                case "Rejected": return "var(--danger)";
                default: return "var(--primary)";
            }
        }
    }
}
