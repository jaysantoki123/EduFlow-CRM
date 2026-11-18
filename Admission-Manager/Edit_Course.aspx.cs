using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Edit_Course : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                int courseId = GetQueryId("id");
                if (courseId <= 0)
                {
                    DataTable dt = Repo.GetAllCourses();
                    if (dt.Rows.Count > 0)
                        courseId = Convert.ToInt32(dt.Rows[0]["id"]);
                }

                if (courseId > 0)
                {
                    LoadCourse(courseId);
                }
            }
        }

        private void LoadCourse(int id)
        {
            try
            {
                DataRow row = Repo.GetCourseById(id);
                if (row == null) return;

                courseName.Text = Convert.ToString(row["course_name"]);
                courseCode.Text = Convert.ToString(row["course_code"]);

                string deptVal = Convert.ToString(row["department"]);
                if (department.Items.FindByValue(deptVal) != null) department.SelectedValue = deptVal;

                string levelVal = Convert.ToString(row["level"]);
                if (level.Items.FindByValue(levelVal) != null) level.SelectedValue = levelVal;

                string modeVal = Convert.ToString(row["mode"]);
                if (mode.Items.FindByValue(modeVal) != null) mode.SelectedValue = modeVal;

                string durVal = Convert.ToString(row["duration"]);
                if (duration.Items.FindByValue(durVal) != null) duration.SelectedValue = durVal;

                if (row["total_semesters"] != DBNull.Value) semesters.Text = row["total_semesters"].ToString();
                if (row["total_seats"] != DBNull.Value) seats.Text = row["total_seats"].ToString();
                if (row["tuition_fee"] != DBNull.Value) tuitionFee.Text = row["tuition_fee"].ToString();
                if (row["registration_fee"] != DBNull.Value) registrationFee.Text = row["registration_fee"].ToString();
                if (row["other_charges"] != DBNull.Value) otherCharges.Text = row["other_charges"].ToString();

                string scholarships = Convert.ToString(row["scholarship_types"]);
                if (scholarships.Contains("Merit")) meritScholarship.Checked = true;
                if (scholarships.Contains("Need")) needScholarship.Checked = true;
                if (scholarships.Contains("Sports")) sportsScholarship.Checked = true;

                string minQualVal = Convert.ToString(row["min_qualification"]);
                if (minQualification.Items.FindByValue(minQualVal) != null) minQualification.SelectedValue = minQualVal;

                if (row["min_percentage"] != DBNull.Value) minPercentage.Text = row["min_percentage"].ToString();

                string examVal = Convert.ToString(row["entrance_exam"]);
                if (entranceExam.Items.FindByValue(examVal) != null) entranceExam.SelectedValue = examVal;

                description.Text = Convert.ToString(row["description"]);
            }
            catch (Exception ex)
            {
                LogError("Edit_Course.LoadCourse", ex);
            }
        }

        protected void cvScholarship_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = meritScholarship.Checked || needScholarship.Checked || sportsScholarship.Checked;
        }

        protected void btnSaveCourse_Click(object sender, EventArgs e)
        {
            Page.Validate("EditCourse");
            if (!Page.IsValid) return;

            try
            {
                int courseId = GetQueryId("id");
                if (courseId <= 0)
                {
                    DataTable dt = Repo.GetAllCourses();
                    if (dt.Rows.Count > 0) courseId = Convert.ToInt32(dt.Rows[0]["id"]);
                }

                CourseModel course = new CourseModel();
                course.Id = courseId;
                course.CourseName = courseName.Text.Trim();
                course.CourseCode = courseCode.Text.Trim();
                course.Department = department.SelectedValue;
                course.Level = level.SelectedValue;
                course.Mode = mode.SelectedValue;
                course.Duration = duration.SelectedValue;

                int sems;
                if (int.TryParse(semesters.Text, out sems)) course.TotalSemesters = sems;

                int seatCount;
                if (int.TryParse(seats.Text, out seatCount)) course.TotalSeats = seatCount;

                decimal tuition;
                if (decimal.TryParse(tuitionFee.Text, out tuition)) course.TuitionFee = tuition;

                decimal reg;
                if (decimal.TryParse(registrationFee.Text, out reg)) course.RegistrationFee = reg;

                decimal other;
                if (decimal.TryParse(otherCharges.Text, out other)) course.OtherCharges = other;

                string scholarships = "";
                if (meritScholarship.Checked) scholarships += "Merit,";
                if (needScholarship.Checked) scholarships += "Need-based,";
                if (sportsScholarship.Checked) scholarships += "Sports,";
                course.ScholarshipTypes = scholarships.TrimEnd(',');

                course.MinQualification = minQualification.SelectedValue;

                decimal minP;
                if (decimal.TryParse(minPercentage.Text, out minP)) course.MinPercentage = minP;

                course.EntranceExam = entranceExam.SelectedValue;
                course.Description = description.Text.Trim();
                course.Status = "Active";

                Repo.SaveCourse(course);

                Session["FlashMessage"] = "Course updated successfully!";
                Response.Redirect("~/Admission-Manager/Course_List.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                LogError("Edit_Course.btnSaveCourse_Click", ex);
            }
        }
    }
}
