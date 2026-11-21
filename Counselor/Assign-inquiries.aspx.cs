using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Assign_inquiries : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCourses();
                BindInquiries();
            }
        }

        private void BindCourses()
        {
            try
            {
                DataTable dtCourses = Repo.GetCoursesDropdown();
                ddlFilterCourse.Items.Clear();
                ddlFilterCourse.Items.Add(new ListItem("All Courses", ""));
                foreach (DataRow row in dtCourses.Rows)
                {
                    ddlFilterCourse.Items.Add(new ListItem(Convert.ToString(row["course_name"]), Convert.ToString(row["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Assign_inquiries.BindCourses", ex);
            }
        }

        private void BindInquiries()
        {
            try
            {
                DataTable dt = Repo.GetAssignedInquiries(CurrentCounselorId);

                // KPI counts using LINQ
                var rows = dt.AsEnumerable().ToList();
                litTotalAssigned.Text = rows.Count.ToString();
                litNewInquiries.Text = rows.Count(r =>
                    string.Equals(Convert.ToString(r["status"]), "New", StringComparison.OrdinalIgnoreCase) ||
                    string.Equals(Convert.ToString(r["status"]), "Contacted", StringComparison.OrdinalIgnoreCase)).ToString();
                litQualifiedInquiries.Text = rows.Count(r =>
                    string.Equals(Convert.ToString(r["status"]), "Qualified", StringComparison.OrdinalIgnoreCase)).ToString();
                litConvertedInquiries.Text = rows.Count(r =>
                    string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase)).ToString();

                // Disconnected DataView filtering
                List<string> filters = new List<string>();
                if (!string.IsNullOrEmpty(ddlFilterStatus.SelectedValue))
                    filters.Add("status = '" + ddlFilterStatus.SelectedValue.Replace("'", "''") + "'");

                if (!string.IsNullOrEmpty(ddlFilterCourse.SelectedValue))
                    filters.Add("course_id = " + ddlFilterCourse.SelectedValue);

                if (!string.IsNullOrEmpty(ddlFilterPriority.SelectedValue))
                    filters.Add("priority = '" + ddlFilterPriority.SelectedValue.Replace("'", "''") + "'");

                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                {
                    string q = txtSearch.Text.Trim().Replace("'", "''");
                    filters.Add(string.Format("(full_name LIKE '%{0}%' OR email LIKE '%{0}%' OR phone LIKE '%{0}%' OR inquiry_no LIKE '%{0}%')", q));
                }

                string filterExp = string.Join(" AND ", filters);
                DataView dv = Repo.CreateFilteredDataView(dt, filterExp, "id DESC");

                rptInquiries.DataSource = dv;
                rptInquiries.DataBind();

                pnlEmpty.Visible = dv.Count == 0;
                litCountInfo.Text = string.Format("Showing <strong>{0}</strong> of <strong>{1}</strong> assigned inquiries", dv.Count, rows.Count);
            }
            catch (Exception ex)
            {
                LogError("Assign_inquiries.BindInquiries", ex);
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindInquiries();
        }

        protected void btnResetFilters_Click(object sender, EventArgs e)
        {
            ddlFilterStatus.SelectedIndex = 0;
            ddlFilterCourse.SelectedIndex = 0;
            ddlFilterPriority.SelectedIndex = 0;
            txtSearch.Text = string.Empty;
            BindInquiries();
        }
    }
}
