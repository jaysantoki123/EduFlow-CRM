using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Add_Followup : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                BindDropdowns();

                // Preselect from QueryString if provided (Syllabus: QueryString)
                int inqId = GetQueryId("inquiry_id");
                if (inqId > 0 && studentSelect.Items.FindByValue("inq_" + inqId) != null)
                {
                    studentSelect.SelectedValue = "inq_" + inqId;
                }

                followupDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
                followupTime.Text = "10:00";
            }
        }

        private void BindDropdowns()
        {
            try
            {
                // Populate Student / Inquiry dropdown
                studentSelect.Items.Clear();
                studentSelect.Items.Add(new ListItem("-- Select Student / Lead --", ""));

                DataTable dtInquiries = Repo.GetAllInquiries();
                foreach (DataRow row in dtInquiries.Rows)
                {
                    string text = string.Format("{0} ({1}) - Lead #{2}",
                        row["full_name"], row["course_code"], row["id"]);
                    studentSelect.Items.Add(new ListItem(text, "inq_" + row["id"]));
                }

                // Populate Counselor dropdown
                counselorSelect.Items.Clear();
                counselorSelect.Items.Add(new ListItem("-- Select Counselor --", ""));

                DataTable dtCounselors = Repo.GetAllCounselors();
                foreach (DataRow row in dtCounselors.Rows)
                {
                    counselorSelect.Items.Add(new ListItem(Convert.ToString(row["name"]), Convert.ToString(row["id"])));
                }

                // Default to logged-in user if counselor
                if (CurrentUserId > 0 && counselorSelect.Items.FindByValue(CurrentUserId.ToString()) != null)
                {
                    counselorSelect.SelectedValue = CurrentUserId.ToString();
                }
            }
            catch (Exception ex)
            {
                LogError("Add_Followup.BindDropdowns", ex);
            }
        }

        protected void cvFollowupType_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string value = selectedFollowupType.Value;
            args.IsValid = value == "call" || value == "email" || value == "whatsapp" ||
                           value == "sms" || value == "meeting" || value == "visit";
        }

        protected void cvFollowupDateFuture_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime date;
            args.IsValid = DateTime.TryParse(args.Value, out date) && date.Date >= DateTime.Today;
        }

        protected void cvPriority_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string value = selectedPriority.Value;
            args.IsValid = value == "high" || value == "medium" || value == "low";
        }

        protected void cvReminder_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string value = selectedReminder.Value;
            args.IsValid = value == "15" || value == "30" || value == "60" ||
                           value == "1440" || value == "custom";
        }

        protected void cvNotification_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = notifyEmail.Checked || notifySMS.Checked ||
                           notifyWhatsApp.Checked || notifySystem.Checked;
        }

        protected void cvRecurringOptions_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !isRecurring.Checked ||
                (!string.IsNullOrWhiteSpace(repeatFrequency.SelectedValue) &&
                 !string.IsNullOrWhiteSpace(repeatEnd.SelectedValue));
        }

        protected void btnCreateFollowup_Click(object sender, EventArgs e)
        {
            Page.Validate("AddFollowup");
            if (!Page.IsValid) return;

            try
            {
                FollowupModel followup = new FollowupModel();

                string selectedVal = studentSelect.SelectedValue;
                if (selectedVal.StartsWith("inq_"))
                {
                    followup.InquiryId = Convert.ToInt32(selectedVal.Substring(4));
                }
                else if (int.TryParse(selectedVal, out int parsedId))
                {
                    followup.InquiryId = parsedId;
                }

                followup.CounselorId = Convert.ToInt32(counselorSelect.SelectedValue);
                followup.FollowupType = string.IsNullOrWhiteSpace(selectedFollowupType.Value) ? "Phone Call" : selectedFollowupType.Value;

                DateTime dateVal = DateTime.Today;
                DateTime.TryParse(followupDate.Text, out dateVal);

                TimeSpan timeVal = new TimeSpan(10, 0, 0);
                TimeSpan.TryParse(followupTime.Text, out timeVal);

                followup.FollowupDate = dateVal.Date.Add(timeVal);
                followup.Priority = string.IsNullOrWhiteSpace(selectedPriority.Value) ? "High" : selectedPriority.Value;
                followup.Subject = "Follow-up with " + studentSelect.SelectedItem.Text;
                followup.Description = notes.Text.Trim();
                followup.Status = "Pending";

                int newId = Repo.SaveFollowup(followup);

                // State Management: Set flash message in Session
                Session["FlashMessage"] = "Follow-up created successfully!";
                Response.Redirect("~/Admission-Manager/Followup_List.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                LogError("Add_Followup.btnCreateFollowup_Click", ex);
            }
        }

        protected void btnSaveAnother_Click(object sender, EventArgs e)
        {
            btnCreateFollowup_Click(sender, e);
        }
    }
}
