using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Edit_Inquiry : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateDropdowns();
                LoadInquiryData();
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
                ShowAlert("Error loading dropdowns: " + ex.Message, false);
            }
        }

        private void LoadInquiryData()
        {
            int id = GetQueryId();
            if (id <= 0)
            {
                Response.Redirect("Inquiry_List.aspx", false);
                return;
            }

            try
            {
                DataRow row = Repo.GetInquiryById(id);
                if (row == null)
                {
                    Response.Redirect("Inquiry_List.aspx", false);
                    return;
                }

                firstName.Text = Convert.ToString(row["first_name"]);
                lastName.Text = Convert.ToString(row["last_name"]);
                email.Text = Convert.ToString(row["email"]);
                phone.Text = Convert.ToString(row["phone"]);

                if (row["date_of_birth"] != DBNull.Value)
                {
                    DateTime dt;
                    if (DateTime.TryParse(row["date_of_birth"].ToString(), out dt))
                        dob.Text = dt.ToString("yyyy-MM-dd");
                }

                string g = Convert.ToString(row["gender"]);
                if (gender.Items.FindByValue(g) != null) gender.SelectedValue = g;

                address.Text = Convert.ToString(row["address"]);
                city.Text = Convert.ToString(row["city"]);

                string cId = Convert.ToString(row["course_id"]);
                if (courseInterest.Items.FindByValue(cId) != null) courseInterest.SelectedValue = cId;

                string src = Convert.ToString(row["inquiry_source"]);
                if (source.Items.FindByValue(src) != null) source.SelectedValue = src;

                string p = Convert.ToString(row["priority"]).ToLowerInvariant();
                priorityHigh.Checked = (p == "high");
                priorityMedium.Checked = (p == "medium");
                priorityLow.Checked = (p == "low");

                string st = Convert.ToString(row["status"]);
                if (status.Items.FindByValue(st) != null) status.SelectedValue = st;

                string cnId = Convert.ToString(row["counselor_id"]);
                if (assignCounselor.Items.FindByValue(cnId) != null) assignCounselor.SelectedValue = cnId;

                notes.Text = Convert.ToString(row["notes"]);
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to load inquiry: " + ex.Message, false);
            }
        }

        protected void cvPriority_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = priorityHigh.Checked || priorityMedium.Checked || priorityLow.Checked;
        }

        protected void btnUpdateInquiry_Click(object sender, EventArgs e)
        {
            Page.Validate("EditInquiry");
            if (!Page.IsValid) return;

            int id = GetQueryId();
            if (id <= 0) return;

            try
            {
                InquiryModel inq = new InquiryModel();
                inq.Id = id;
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

                inq.Status = !string.IsNullOrWhiteSpace(status.SelectedValue) ? status.SelectedValue : "Contacted";

                int counselorIdVal;
                if (int.TryParse(assignCounselor.SelectedValue, out counselorIdVal) && counselorIdVal > 0)
                    inq.CounselorId = counselorIdVal;

                inq.Notes = notes.Text.Trim();

                Repo.SaveInquiry(inq);

                Response.Redirect("Inquiry_List.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to update inquiry: " + ex.Message, false);
            }
        }
    }
}
