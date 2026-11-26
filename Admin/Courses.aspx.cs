using System;
using System.Data;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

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

                int total = courses.Rows.Count;
                int active = 0;
                int inactive = 0;
                int enrolled = 0;

                foreach (DataRow row in courses.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("Active", StringComparison.OrdinalIgnoreCase))
                        active++;
                    else
                        inactive++;

                    if (row["student_count"] != DBNull.Value)
                        enrolled += Convert.ToInt32(row["student_count"]);
                }

                lblTotalCourses.Text = total.ToString("N0");
                lblActiveCourses.Text = active.ToString("N0");
                lblInactiveCourses.Text = inactive.ToString("N0");
                lblEnrolledStudents.Text = enrolled.ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading courses: " + ex.Message);
            }
        }

        protected void btnConfirmDeleteCourse_Click(object sender, EventArgs e)
        {
            int courseId;
            if (!int.TryParse(hfDeleteCourseId.Value, out courseId) || courseId <= 0)
            {
                ShowAlert("Invalid course selected.");
                return;
            }

            try
            {
                int affected = _courseRepo.DeleteCourse(courseId);
                LoadCourses();
                ShowAlert(affected > 0 ? "Course deleted successfully." : "Course not found.");
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1451)
                    ShowAlert("This course cannot be deleted because inquiries, applications, or students are linked to it.");
                else
                    ShowAlert("Database error: " + ex.Message);
            }
        }
    }
}
