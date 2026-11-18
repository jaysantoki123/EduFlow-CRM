using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Course : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();
        }

        protected void cvScholarship_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = meritScholarship.Checked || needScholarship.Checked || sportsScholarship.Checked;
        }

        protected void btnSaveCourse_Click(object sender, EventArgs e)
        {
            Page.Validate("AddCourse");
            if (!Page.IsValid) return;

            try
            {
                CourseModel course = new CourseModel();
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

                course.EntranceExam = entranceExam.Text.Trim();
                course.Accreditation = accreditation.Text.Trim();
                course.Highlights = highlights.Text.Trim();
                course.Description = description.Text.Trim();
                course.Status = status.SelectedValue;

                Repo.SaveCourse(course);

                Session["FlashMessage"] = "Course added successfully!";
                Response.Redirect("~/Admission-Manager/Course_List.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                LogError("Add_Course.btnSaveCourse_Click", ex);
            }
        }
    }
}
