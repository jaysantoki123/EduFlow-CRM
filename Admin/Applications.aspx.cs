using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Applications : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadApplications();
            }
        }

        private void LoadDropdowns()
        {
            ddlAppInquiry.DataSource = _crmRepo.GetInquiriesDropdown();
            ddlAppInquiry.DataTextField = "label";
            ddlAppInquiry.DataValueField = "id";
            ddlAppInquiry.DataBind();

            ddlAppCourse.DataSource = _crmRepo.GetCoursesDropdown();
            ddlAppCourse.DataTextField = "course_name";
            ddlAppCourse.DataValueField = "id";
            ddlAppCourse.DataBind();

            ddlAppCounselor.DataSource = _crmRepo.GetCounselorsDropdown();
            ddlAppCounselor.DataTextField = "name";
            ddlAppCounselor.DataValueField = "id";
            ddlAppCounselor.DataBind();
            ddlAppCounselor.Items.Insert(0, new ListItem("-- Unassigned --", "0"));
        }

        private void LoadApplications()
        {
            try
            {
                DataTable dt = _crmRepo.GetApplications();
                rptApplications.DataSource = dt;
                rptApplications.DataBind();

                int total = dt.Rows.Count;
                int review = 0;
                int approved = 0;
                int enrolled = 0;

                foreach (DataRow row in dt.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("Under Review", StringComparison.OrdinalIgnoreCase) ||
                        st.Equals("Document Verification", StringComparison.OrdinalIgnoreCase))
                        review++;
                    else if (st.Equals("Approved", StringComparison.OrdinalIgnoreCase))
                        approved++;
                    else if (st.Equals("Enrolled", StringComparison.OrdinalIgnoreCase))
                        enrolled++;
                }

                lblTotalApplications.Text = total.ToString("N0");
                lblUnderReview.Text = review.ToString("N0");
                lblApproved.Text = approved.ToString("N0");
                lblEnrolled.Text = enrolled.ToString("N0");
                lblShowingTotal.Text = total.ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading applications: " + ex.Message);
            }
        }

        protected void btnSaveApp_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(ddlAppInquiry.SelectedValue, out int inqId) || inqId <= 0 ||
                !int.TryParse(ddlAppCourse.SelectedValue, out int courseId) || courseId <= 0)
            {
                ShowAlert("Please select an inquiry and a course.");
                return;
            }

            try
            {
                int counselorId = int.TryParse(ddlAppCounselor.SelectedValue, out int cid) ? cid : 0;
                string appNo = "APP-" + DateTime.Now.ToString("yyyyMMdd-HHmmss");
                _crmRepo.InsertApplication(
                    appNo, inqId, courseId,
                    counselorId > 0 ? (int?)counselorId : null,
                    DateTime.Today, "Submitted", txtAppRemarks.Text.Trim());

                txtAppRemarks.Text = "";
                LoadApplications();
                ShowAlert("Application added successfully.");
            }
            catch (Exception ex)
            {
                ShowAlert("Error adding application: " + ex.Message);
            }
        }

        protected void btnUpdateApp_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfAppId.Value, out int id) || id <= 0) return;
            _crmRepo.UpdateApplicationStatus(id, ddlEditAppStatus.SelectedValue);
            LoadApplications();
            ShowAlert("Application status updated.");
        }

        protected void btnDeleteApp_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfAppId.Value, out int id) || id <= 0) return;
            _crmRepo.DeleteApplication(id);
            LoadApplications();
            ShowAlert("Application deleted.");
        }
    }
}
