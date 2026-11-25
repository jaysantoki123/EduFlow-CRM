using System;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class AddCourse : AdminBasePage
    {
        private readonly AdminCourseRepository _courseRepo = new AdminCourseRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvScholarship_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid =
                meritScholarship.Checked ||
                needScholarship.Checked ||
                sportsScholarship.Checked;
        }

        protected void btnSaveCourse_Click(object sender, EventArgs e)
        {
            Page.Validate("AddCourse");
            if (!Page.IsValid)
                return;

            string name = courseName.Text.Trim();
            string code = courseCode.Text.Trim();
            string courseDuration = duration.SelectedValue;
            string courseDescription = description.Text.Trim();
            string courseStatus = string.Equals(status.SelectedValue, "inactive", StringComparison.OrdinalIgnoreCase)
                ? "Inactive"
                : "Active";

            try
            {
                _courseRepo.InsertCourse(name, code, courseDuration, courseDescription, courseStatus);
                ShowAlert("Course saved successfully to the database.");

                courseName.Text = "";
                courseCode.Text = "";
                description.Text = "";
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1062)
                    ShowAlert("A course with this course code already exists.");
                else
                    ShowAlert("Database error: " + ex.Message);
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving course: " + ex.Message);
            }
        }
    }
}
