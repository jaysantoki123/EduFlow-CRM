using System;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Student_list : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                BindCoursesDropdown();
                LoadStudentsData();
            }
        }

        private void BindCoursesDropdown()
        {
            try
            {
                ddlCourseFilter.Items.Clear();
                ddlCourseFilter.Items.Add(new ListItem("All Courses", ""));

                DataTable dtCourses = Repo.GetAllCourses();
                foreach (DataRow row in dtCourses.Rows)
                {
                    ddlCourseFilter.Items.Add(new ListItem(Convert.ToString(row["course_name"]), Convert.ToString(row["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Student_list.BindCoursesDropdown", ex);
            }
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            LoadStudentsData();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlCourseFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex = 0;
            LoadStudentsData();
        }

        private void LoadStudentsData()
        {
            try
            {
                DataTable dt = Repo.GetAllStudents();

                // Compute KPI metrics using LINQ (Syllabus: LINQ Basics)
                int total = dt.Rows.Count;
                int active = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Active", StringComparison.OrdinalIgnoreCase));
                int newBatch = dt.AsEnumerable().Count(r => (r.Field<string>("batch_name") ?? "").Contains("2026"));
                int alumni = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Alumni", StringComparison.OrdinalIgnoreCase));

                litTotalEnrolled.Text = total.ToString();
                litActiveStudents.Text = active.ToString();
                litNewBatch.Text = newBatch.ToString();
                litAlumni.Text = alumni.ToString();

                // Disconnected Model Filtering (Syllabus: DataView.RowFilter)
                DataView dv = new DataView(dt);
                string filter = "1=1";

                string search = (txtSearch.Text ?? "").Trim().Replace("'", "''");
                if (!string.IsNullOrEmpty(search))
                {
                    filter += string.Format(" AND (full_name LIKE '%{0}%' OR student_no LIKE '%{0}%' OR phone LIKE '%{0}%' OR email LIKE '%{0}%')", search);
                }

                if (!string.IsNullOrEmpty(ddlCourseFilter.SelectedValue))
                {
                    filter += string.Format(" AND course_id = {0}", Convert.ToInt32(ddlCourseFilter.SelectedValue));
                }

                if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                {
                    filter += string.Format(" AND status = '{0}'", ddlStatusFilter.SelectedValue);
                }

                dv.RowFilter = filter;
                dv.Sort = "id DESC";

                // Bind to Table View Repeater
                rptStudentsTable.DataSource = dv;
                rptStudentsTable.DataBind();

                // Bind to Grid View Repeater
                rptStudentsGrid.DataSource = dv;
                rptStudentsGrid.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Student_list.LoadStudentsData", ex);
            }
        }
    }
}
