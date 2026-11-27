using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admin
{
    public partial class Inquiries : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadInquiries();
            }
        }

        private void LoadDropdowns()
        {
            ddlInqCourse.DataSource = _crmRepo.GetCoursesDropdown();
            ddlInqCourse.DataTextField = "course_name";
            ddlInqCourse.DataValueField = "id";
            ddlInqCourse.DataBind();
            ddlInqCourse.Items.Insert(0, new ListItem("-- Select Course --", "0"));

            ddlInqCounselor.DataSource = _crmRepo.GetCounselorsDropdown();
            ddlInqCounselor.DataTextField = "name";
            ddlInqCounselor.DataValueField = "id";
            ddlInqCounselor.DataBind();
            ddlInqCounselor.Items.Insert(0, new ListItem("-- Unassigned --", "0"));
        }

        private void LoadInquiries()
        {
            try
            {
                DataTable dt = _crmRepo.GetInquiries();
                rptInquiries.DataSource = dt;
                rptInquiries.DataBind();

                int total = dt.Rows.Count;
                int newCount = 0;
                int pendingCount = 0;
                int convertedCount = 0;

                foreach (DataRow row in dt.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("New", StringComparison.OrdinalIgnoreCase))
                        newCount++;
                    else if (st.Equals("Converted", StringComparison.OrdinalIgnoreCase))
                        convertedCount++;
                    else if (!st.Equals("Lost", StringComparison.OrdinalIgnoreCase))
                        pendingCount++;
                }

                lblTotalInquiries.Text = total.ToString("N0");
                lblNewInquiries.Text = newCount.ToString("N0");
                lblPendingInquiries.Text = pendingCount.ToString("N0");
                lblConvertedInquiries.Text = convertedCount.ToString("N0");
                lblShowingTotal.Text = total.ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading inquiries: " + ex.Message);
            }
        }

        protected void btnSaveInquiry_Click(object sender, EventArgs e)
        {
            Page.Validate("AddInquiry");
            if (!Page.IsValid)
            {
                ClientScript.RegisterStartupScript(
                    GetType(), "reopenInqModal",
                    "new bootstrap.Modal(document.getElementById('addInquiryModal')).show();", true);
                return;
            }

            string fn = txtInqFirstName.Text.Trim();
            string ln = txtInqLastName.Text.Trim();
            string ph = txtInqPhone.Text.Trim();

            try
            {
                string inqNo = "INQ-" + DateTime.Now.ToString("yyyyMMdd-HHmmss");
                int courseId = int.TryParse(ddlInqCourse.SelectedValue, out int cid) ? cid : 0;
                int counselorId = int.TryParse(ddlInqCounselor.SelectedValue, out int uid) ? uid : 0;

                _crmRepo.InsertInquiry(
                    inqNo, fn, ln, txtInqEmail.Text.Trim(), ph,
                    courseId > 0 ? (int?)courseId : null,
                    ddlInqSource.SelectedValue,
                    ddlInqPriority.SelectedValue,
                    "New",
                    counselorId > 0 ? (int?)counselorId : null,
                    txtInqNotes.Text.Trim());

                txtInqFirstName.Text = "";
                txtInqLastName.Text = "";
                txtInqPhone.Text = "";
                txtInqEmail.Text = "";
                txtInqNotes.Text = "";

                LoadInquiries();
                ShowAlert("Inquiry added successfully.");
            }
            catch (Exception ex)
            {
                ShowAlert("Error adding inquiry: " + ex.Message);
            }
        }

        protected void btnUpdateInquiry_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfInquiryId.Value, out int id) || id <= 0)
            {
                ShowAlert("Invalid inquiry selected.");
                return;
            }

            try
            {
                _crmRepo.UpdateInquiryStatus(id, ddlEditInqStatus.SelectedValue, ddlEditInqPriority.SelectedValue);
                LoadInquiries();
                ShowAlert("Inquiry updated successfully.");
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating inquiry: " + ex.Message);
            }
        }

        protected void btnDeleteInquiry_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfInquiryId.Value, out int id) || id <= 0)
            {
                ShowAlert("Invalid inquiry selected.");
                return;
            }

            try
            {
                _crmRepo.DeleteInquiry(id);
                LoadInquiries();
                ShowAlert("Inquiry deleted successfully.");
            }
            catch (MySqlException ex)
            {
                if (ex.Number == 1451)
                    ShowAlert("Cannot delete this inquiry because an application is linked to it.");
                else
                    ShowAlert("Database error: " + ex.Message);
            }
        }
    }
}
