using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Inquiry : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateDropdowns();
            }
        }

        private void PopulateDropdowns()
        {
            try
            {
                // Populate Courses
                DataTable dtCourses = Repo.GetCoursesDropdown();
                courseInterest.Items.Clear();
                courseInterest.Items.Add(new ListItem("-- Select Course --", ""));
                foreach (DataRow row in dtCourses.Rows)
                {
                    courseInterest.Items.Add(new ListItem(row["course_name"].ToString(), row["id"].ToString()));
                }

                // Populate Counselors
                DataTable dtCounselors = Repo.GetCounselorsDropdown();
                assignCounselor.Items.Clear();
                assignCounselor.Items.Add(new ListItem("-- Select Counselor --", ""));
                foreach (DataRow row in dtCounselors.Rows)
                {
                    assignCounselor.Items.Add(new ListItem(row["name"].ToString(), row["id"].ToString()));
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error populating dropdowns: " + ex.Message, false);
            }
        }

        protected void cvPriority_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = priorityHigh.Checked || priorityMedium.Checked || priorityLow.Checked;
        }

        protected void cvDob_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime dobValue;
            args.IsValid = DateTime.TryParse(args.Value, out dobValue) && dobValue.Date < DateTime.Today;
        }

        protected void btnCreateInquiry_Click(object sender, EventArgs e)
        {
            Page.Validate("AddInquiry");
            if (!Page.IsValid) return;

            try
            {
                // Syllabus: Classes, Objects, Properties & Methods
                InquiryModel inq = new InquiryModel();
                inq.FirstName = firstName.Text.Trim();
                inq.LastName = (!string.IsNullOrWhiteSpace(middleName.Text) ? middleName.Text.Trim() + " " : "") + lastName.Text.Trim();
                inq.Email = email.Text.Trim();
                inq.Phone = phone.Text.Trim();

                DateTime parsedDob;
                if (DateTime.TryParse(dob.Text.Trim(), out parsedDob))
                    inq.DateOfBirth = parsedDob;

                inq.Gender = gender.SelectedValue;
                inq.Address = address.Text.Trim() + ", " + state.Text.Trim() + " - " + pincode.Text.Trim();
                inq.City = city.Text.Trim();

                string qual = qualification.SelectedValue;
                if (!string.IsNullOrWhiteSpace(marks.Text))
                    qual += " (" + marks.Text.Trim() + "%)";
                inq.PreviousQualification = qual;
                inq.PreviousInstitution = lastInstitution.Text.Trim();

                int courseIdVal;
                if (int.TryParse(courseInterest.SelectedValue, out courseIdVal) && courseIdVal > 0)
                    inq.CourseId = courseIdVal;

                inq.InquirySource = !string.IsNullOrWhiteSpace(source.SelectedValue) ? source.SelectedValue : "Website";

                if (priorityHigh.Checked) inq.Priority = "High";
                else if (priorityLow.Checked) inq.Priority = "Low";
                else inq.Priority = "Medium";

                inq.Status = !string.IsNullOrWhiteSpace(status.SelectedValue) ? status.SelectedValue : "New";

                int counselorIdVal;
                if (int.TryParse(assignCounselor.SelectedValue, out counselorIdVal) && counselorIdVal > 0)
                    inq.CounselorId = counselorIdVal;

                inq.Notes = notes.Text.Trim();

                // Save to database via ADO.NET
                int newInquiryId = Repo.SaveInquiry(inq);

                // Auto-create initial follow-up if counselor assigned
                if (inq.CounselorId.HasValue && inq.CounselorId.Value > 0)
                {
                    FollowupModel followup = new FollowupModel
                    {
                        InquiryId = newInquiryId,
                        CounselorId = inq.CounselorId.Value,
                        FollowupType = "Phone Call",
                        Subject = "Initial Counseling Call",
                        Description = "Contact applicant regarding course curriculum and admission details.",
                        FollowupDate = DateTime.Now.AddDays(1),
                        Priority = inq.Priority,
                        Status = "Pending"
                    };
                    Repo.SaveFollowup(followup);
                }

                // Redirect to list with success
                Response.Redirect("Inquiry_List.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to save inquiry: " + ex.Message, false);
            }
        }
    }
}
