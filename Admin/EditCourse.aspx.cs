using System;
using System.Collections.Generic;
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

                SelectDropdownIfPresent(department, row["department"]);
                SelectDropdownIfPresent(level, row["level"]);
                SelectDropdownIfPresent(mode, row["mode"]);
                SelectDropdownIfPresent(duration, row["duration"]);
                SelectDropdownIfPresent(minQualification, row["min_qualification"]);
                SelectDropdownIfPresent(entranceExam, row["entrance_exam"]);

                semesters.Text = row["total_semesters"] != DBNull.Value ? Convert.ToString(row["total_semesters"]) : "";
                seats.Text = row["total_seats"] != DBNull.Value ? Convert.ToString(row["total_seats"]) : "";
                tuitionFee.Text = row["tuition_fee"] != DBNull.Value ? Convert.ToString(row["tuition_fee"]) : "";
                registrationFee.Text = row["registration_fee"] != DBNull.Value ? Convert.ToString(row["registration_fee"]) : "";
                otherCharges.Text = row["other_charges"] != DBNull.Value ? Convert.ToString(row["other_charges"]) : "";
                minPercentage.Text = row["min_percentage"] != DBNull.Value ? Convert.ToString(row["min_percentage"]) : "";

                string schol = Convert.ToString(row["scholarship_types"] ?? "");
                meritScholarship.Checked = schol.IndexOf("Merit", StringComparison.OrdinalIgnoreCase) >= 0;
                needScholarship.Checked = schol.IndexOf("Need", StringComparison.OrdinalIgnoreCase) >= 0;
                sportsScholarship.Checked = schol.IndexOf("Sports", StringComparison.OrdinalIgnoreCase) >= 0;
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading course: " + ex.Message);
            }
        }

        private static void SelectDropdownIfPresent(DropDownList ddl, object val)
        {
            if (val == null || val == DBNull.Value) return;
            string s = val.ToString().Trim();
            if (string.IsNullOrEmpty(s)) return;
            ListItem item = ddl.Items.FindByValue(s) ?? ddl.Items.FindByText(s);
            if (item == null)
            {
                item = new ListItem(s, s);
                ddl.Items.Add(item);
            }
            ddl.ClearSelection();
            item.Selected = true;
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
            if (string.IsNullOrWhiteSpace(courseName.Text))
            {
                ShowAlert("Course Name is required.");
                return;
            }

            int courseId = ViewState["EditCourseId"] != null ? Convert.ToInt32(ViewState["EditCourseId"]) : GetQueryId("id");
            if (courseId <= 0)
            {
                ShowAlert("No valid course ID was provided.");
                return;
            }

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

            try
            {
                int updated = _courseRepo.UpdateCourse(
                    courseId,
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
                    description.Text.Trim(),
                    "Active");

                if (updated > 0)
                {
                    ClientScript.RegisterStartupScript(
                        GetType(),
                        "courseUpdated",
                        "alert('Course updated successfully.'); window.location.href='" + ResolveUrl("~/Admin/Courses.aspx") + "';",
                        true);
                }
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
