using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class inquiry_list : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                PopulateCoursesDropdown();
                BindInquiries();
            }
        }

        private void LoadStats()
        {
            try
            {
                var stats = Repo.GetDashboardStats();
                litTotalInquiries.Text = stats["TotalInquiries"].ToString("N0");
                litNewToday.Text = stats["NewInquiries"].ToString("N0");

                int pendingCounseling = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM inquiries WHERE counselor_id IS NULL OR status = 'Pending'");
                litCounselingPending.Text = pendingCounseling.ToString("N0");

                int converted = Repo.ExecuteScalarInt("SELECT COUNT(*) FROM inquiries WHERE status = 'Converted'");
                litConverted.Text = converted.ToString("N0");
            }
            catch (Exception)
            {
                litTotalInquiries.Text = "0";
                litNewToday.Text = "0";
                litCounselingPending.Text = "0";
                litConverted.Text = "0";
            }
        }

        private void PopulateCoursesDropdown()
        {
            try
            {
                DataTable dt = Repo.GetCoursesDropdown();
                ddlCourse.Items.Clear();
                ddlCourse.Items.Add(new ListItem("All Courses", ""));
                foreach (DataRow row in dt.Rows)
                {
                    ddlCourse.Items.Add(new ListItem(row["course_name"].ToString(), row["id"].ToString()));
                }
            }
            catch (Exception)
            {
                // Fallback
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindInquiries();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlStatus.SelectedIndex = 0;
            ddlCourse.SelectedIndex = 0;
            ddlSource.SelectedIndex = 0;
            txtKeyword.Text = string.Empty;
            txtTableSearch.Text = string.Empty;
            BindInquiries();
        }

        private void BindInquiries()
        {
            try
            {
                // ADO.NET Disconnected Model: DataTable & DataView
                DataTable dt = Repo.GetAllInquiries();
                string filterExp = "1=1";

                string selectedStatus = ddlStatus.SelectedValue;
                if (!string.IsNullOrWhiteSpace(selectedStatus))
                {
                    filterExp += string.Format(" AND status = '{0}'", selectedStatus.Replace("'", "''"));
                }

                string selectedCourse = ddlCourse.SelectedValue;
                if (!string.IsNullOrWhiteSpace(selectedCourse))
                {
                    filterExp += string.Format(" AND course_id = {0}", Convert.ToInt32(selectedCourse));
                }

                string selectedSource = ddlSource.SelectedValue;
                if (!string.IsNullOrWhiteSpace(selectedSource))
                {
                    filterExp += string.Format(" AND inquiry_source = '{0}'", selectedSource.Replace("'", "''"));
                }

                string keyword = !string.IsNullOrWhiteSpace(txtKeyword.Text) ? txtKeyword.Text.Trim() : txtTableSearch.Text.Trim();
                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    string safeKw = keyword.Replace("'", "''");
                    filterExp += string.Format(" AND (full_name LIKE '%{0}%' OR email LIKE '%{0}%' OR phone LIKE '%{0}%' OR inquiry_no LIKE '%{0}%')", safeKw);
                }

                DataView dv = Repo.CreateFilteredDataView(dt, filterExp, "id DESC");

                if (dv != null && dv.Count > 0)
                {
                    rptInquiries.DataSource = dv;
                    rptInquiries.DataBind();
                    pnlNoInquiries.Visible = false;
                    litRecordCount.Text = string.Format("Showing <strong>{0}</strong> inquiries", dv.Count);
                }
                else
                {
                    rptInquiries.DataSource = null;
                    rptInquiries.DataBind();
                    pnlNoInquiries.Visible = true;
                    litRecordCount.Text = "Showing <strong>0</strong> inquiries";
                }
            }
            catch (Exception)
            {
                pnlNoInquiries.Visible = true;
                litRecordCount.Text = "Error loading inquiries";
            }
        }

        protected void rptInquiries_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteInquiry")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                try
                {
                    Repo.DeleteInquiry(id);
                    ShowAlert("Inquiry deleted successfully.");
                    LoadStats();
                    BindInquiries();
                }
                catch (Exception ex)
                {
                    ShowAlert("Error deleting inquiry: " + ex.Message, false);
                }
            }
        }
    }
}
