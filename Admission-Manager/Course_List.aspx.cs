using System;
using System.Data;
using System.Linq;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Course_List : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                LoadCoursesData();
            }
        }

        private void LoadCoursesData()
        {
            try
            {
                DataTable dt = Repo.GetAllCourses();

                int total = dt.Rows.Count;
                int active = dt.AsEnumerable().Count(r => string.Equals(r.Field<string>("status"), "Active", StringComparison.OrdinalIgnoreCase));
                int inactive = total - active;
                int depts = dt.AsEnumerable().Select(r => r.Field<string>("department")).Where(d => !string.IsNullOrEmpty(d)).Distinct().Count();

                litTotalCourses.Text = total.ToString();
                litActivePrograms.Text = active.ToString();
                litInactivePrograms.Text = inactive.ToString();
                litDepartments.Text = Math.Max(1, depts).ToString();

                // Bind to Repeaters
                rptCoursesGrid.DataSource = dt;
                rptCoursesGrid.DataBind();

                rptCoursesTable.DataSource = dt;
                rptCoursesTable.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Course_List.LoadCoursesData", ex);
            }
        }
    }
}
