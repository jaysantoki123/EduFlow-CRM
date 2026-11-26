using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Application : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateCoursesDropdown();
                LoadInquiryDetails();
            }
        }

        private void PopulateCoursesDropdown()
        {
            try
            {
                DataTable dtCourses = Repo.GetCoursesDropdown();
                appliedCourse.Items.Clear();
                appliedCourse.Items.Add(new ListItem("Select Course", ""));
                foreach (DataRow row in dtCourses.Rows)
                {
                    appliedCourse.Items.Add(new ListItem(Convert.ToString(row["course_name"]), Convert.ToString(row["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Add_Application.PopulateCoursesDropdown", ex);
            }
        }

        private void LoadInquiryDetails()
        {
            int inqId = GetQueryId("inquiry_id");
            if (inqId == 0) inqId = GetQueryId("id");

            if (inqId > 0)
            {
                DataRow inq = Repo.GetInquiryById(inqId);
                if (inq != null)
                {
                    firstName.Text = Convert.ToString(inq["first_name"]);
                    lastName.Text = Convert.ToString(inq["last_name"]);
                    email.Text = Convert.ToString(inq["email"]);
                    mobile.Text = Convert.ToString(inq["phone"]);
                    if (inq["gender"] != DBNull.Value && gender.Items.FindByValue(inq["gender"].ToString()) != null)
                        gender.SelectedValue = inq["gender"].ToString();
                    if (inq["date_of_birth"] != DBNull.Value)
                    {
                        DateTime dt;
                        if (DateTime.TryParse(inq["date_of_birth"].ToString(), out dt))
                            dob.Text = dt.ToString("yyyy-MM-dd");
                    }
                    address.Text = Convert.ToString(inq["address"]);
                    city.Text = Convert.ToString(inq["city"]);
                    string cId = Convert.ToString(inq["course_id"]);
                    if (!string.IsNullOrEmpty(cId) && appliedCourse.Items.FindByValue(cId) != null)
                        appliedCourse.SelectedValue = cId;
                    ViewState["InquiryId"] = inqId;
                    if (inq["counselor_id"] != DBNull.Value)
                        ViewState["CounselorId"] = Convert.ToInt32(inq["counselor_id"]);
                }
            }
        }

        protected void cvDeclaration_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkDeclaration.Checked;
        }

        protected void btnSubmitApplication_Click(object sender, EventArgs e)
        {
            Page.Validate("ConvertApp");
            if (!Page.IsValid) return;

            try
            {
                int inqId = ViewState["InquiryId"] != null ? Convert.ToInt32(ViewState["InquiryId"]) : 0;
                
                // If no inquiry exists, create one from the application details
                if (inqId == 0)
                {
                    InquiryModel newInq = new InquiryModel
                    {
                        FirstName = firstName.Text.Trim(),
                        LastName = lastName.Text.Trim(),
                        Email = email.Text.Trim(),
                        Phone = mobile.Text.Trim(),
                        Gender = gender.SelectedValue,
                        Address = address.Text.Trim(),
                        City = city.Text.Trim(),
                        Status = "Converted",
                        Priority = "High",
                        InquirySource = "Application Form"
                    };
                    DateTime dtDob;
                    if (DateTime.TryParse(dob.Text.Trim(), out dtDob))
                        newInq.DateOfBirth = dtDob;

                    inqId = Repo.SaveInquiry(newInq);
                }

                // Resolve Course ID directly from appliedCourse dropdown
                int courseId;
                if (!int.TryParse(appliedCourse.SelectedValue, out courseId) || courseId <= 0)
                    courseId = 1;

                int? counselorId = ViewState["CounselorId"] != null ? (int?)Convert.ToInt32(ViewState["CounselorId"]) : null;

                // Create Application Model
                ApplicationModel app = new ApplicationModel
                {
                    InquiryId = inqId,
                    CourseId = courseId,
                    CounselorId = counselorId,
                    ApplicationDate = DateTime.Today,
                    Status = "Submitted",
                    Remarks = additionalRemarks.Text.Trim()
                };

                int newAppId = Repo.SaveApplication(app);

                // Add default documents to verify for this application
                CreateDefaultDocuments(newAppId);

                Response.Redirect("Application_List.aspx?created=1", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to save application: " + ex.Message, false);
            }
        }

        private void CreateDefaultDocuments(int appId)
        {
            string[] docs = new string[] { "10th Marksheet", "12th Marksheet", "Transfer Certificate", "Identity Proof (Aadhaar)", "Passport Size Photograph" };
            foreach (string docName in docs)
            {
                Repo.InsertDocument(appId, docName, "~/Uploads/Documents/" + docName.Replace(" ", "_") + ".pdf", "Pending", null, "Submitted with application");
            }
        }
    }
}
