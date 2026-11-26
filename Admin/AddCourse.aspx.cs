using System;
using System.Collections.Generic;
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

            var scholarships = new List<string>();
            if (meritScholarship.Checked) scholarships.Add("Merit-Based");
            if (needScholarship.Checked) scholarships.Add("Need-Based");
            if (sportsScholarship.Checked) scholarships.Add("Sports");

            int? totalSemesters = int.TryParse(semesters.Text.Trim(), out int semVal) ? (int?)semVal : null;
            int? totalSeats = int.TryParse(seats.Text.Trim(), out int seatVal) ? (int?)seatVal : null;
            decimal? tuition = decimal.TryParse(tuitionFee.Text.Trim(), out decimal tVal) ? (decimal?)tVal : null;
            decimal? regFee = decimal.TryParse(registrationFee.Text.Trim(), out decimal rVal) ? (decimal?)rVal : null;
            decimal? other = decimal.TryParse(otherCharges.Text.Trim(), out decimal oVal) ? (decimal?)oVal : null;
            decimal? minPct = decimal.TryParse(minPercentage.Text.Trim(), out decimal pVal) ? (decimal?)pVal : null;

            string courseStatus = string.Equals(status.SelectedValue, "inactive", StringComparison.OrdinalIgnoreCase)
                ? "Inactive"
                : "Active";

            try
            {
                _courseRepo.InsertCourse(
                    courseName.Text.Trim(),
                    courseCode.Text.Trim(),
                    department.SelectedValue,
                    level.SelectedValue,
                    mode.SelectedValue,
                    duration.SelectedValue,
                    totalSemesters,
                    totalSeats,
                    tuition,
                    regFee,
                    other,
                    string.Join(", ", scholarships),
                    minQualification.SelectedValue,
                    minPct,
                    entranceExam.SelectedValue,
                    accreditation.Text.Trim(),
                    highlights.Text.Trim(),
                    description.Text.Trim(),
                    courseStatus);

                ClientScript.RegisterStartupScript(
                    GetType(),
                    "courseSaved",
                    "alert('Course saved successfully to the database.'); window.location.href='" + ResolveUrl("~/Admin/Courses.aspx") + "';",
                    true);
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
