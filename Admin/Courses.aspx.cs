using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Courses : AdminBasePage
    {
        private readonly AdminCourseRepository _courseRepo = new AdminCourseRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourses();
            }
        }

        private void LoadCourses()
        {
            try
            {
                DataTable courses = _courseRepo.GetAllCourses();
                rptCoursesGrid.DataSource = courses;
                rptCoursesGrid.DataBind();

                rptCoursesTable.DataSource = courses;
                rptCoursesTable.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading courses: " + ex.Message);
            }
        }
    }
}
