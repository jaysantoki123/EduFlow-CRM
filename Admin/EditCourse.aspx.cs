using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class EditCourse : AdminBasePage
    {
        private readonly AdminCourseRepository _courseRepo = new AdminCourseRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int courseId = GetQueryId("id");
                if (courseId > 0)
                {
                    LoadCourse(courseId);
                }
            }
        }

        private void LoadCourse(int courseId)
        {
            try
            {
                DataRow row = _courseRepo.GetCourseById(courseId);
                if (row == null)
                {
                    ShowAlert("Course not found.");
                    return;
                }

                ViewState["EditCourseId"] = courseId;
                courseName.Text = Convert.ToString(row["course_name"] ?? "");
                courseCode.Text = Convert.ToString(row["course_code"] ?? "");
                description.Text = Convert.ToString(row["description"] ?? "");

                string dur = Convert.ToString(row["duration"] ?? "");
                if (duration.Items.FindByValue(dur) != null)
                    duration.SelectedValue = dur;
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading course: " + ex.Message);
            }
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
            Page.Validate("EditCourse");
            if (!Page.IsValid)
                return;

            int courseId = ViewState["EditCourseId"] != null ? Convert.ToInt32(ViewState["EditCourseId"]) : GetQueryId("id");
            if (courseId <= 0)
            {
                ShowAlert("No valid course ID was provided.");
                return;
            }

            try
            {
                int updated = _courseRepo.UpdateCourse(
                    courseId,
                    courseName.Text.Trim(),
                    courseCode.Text.Trim(),
                    duration.SelectedValue,
                    description.Text.Trim(),
                    "Active");

                if (updated > 0)
                    ShowAlert("Course updated successfully.");
                else
                    ShowAlert("Course record was not found.");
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
                ShowAlert("Error updating course: " + ex.Message);
            }
        }
    }
}
