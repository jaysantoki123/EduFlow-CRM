using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Students : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadStudents();
            }
        }

        private void LoadDropdowns()
        {
            ddlStuCourse.DataSource = _crmRepo.GetCoursesDropdown();
            ddlStuCourse.DataTextField = "course_name";
            ddlStuCourse.DataValueField = "id";
            ddlStuCourse.DataBind();
            ddlStuCourse.Items.Insert(0, new ListItem("-- Select Course --", "0"));
        }

        private void LoadStudents()
        {
            try
            {
                DataTable dt = _crmRepo.GetStudents();
                rptStudents.DataSource = dt;
                rptStudents.DataBind();

                rptStudentsGrid.DataSource = dt;
                rptStudentsGrid.DataBind();

                int total = dt.Rows.Count;
                int active = 0;
                int other = 0;

                foreach (DataRow row in dt.Rows)
                {
                    string st = Convert.ToString(row["status"] ?? "").Trim();
                    if (st.Equals("Active", StringComparison.OrdinalIgnoreCase))
                        active++;
                    else
                        other++;
                }

                lblTotalStudents.Text = total.ToString("N0");
                lblActiveStudents.Text = active.ToString("N0");
                lblOtherStudents.Text = other.ToString("N0");
                lblShowingTotal.Text = total.ToString("N0");
            }
            catch (Exception ex)
            {
                ShowAlert("Database error loading students: " + ex.Message);
            }
        }

        protected void btnSaveStudent_Click(object sender, EventArgs e)
        {
            Page.Validate("AddStudent");
            if (!Page.IsValid)
            {
                ClientScript.RegisterStartupScript(
                    GetType(), "reopenStuModal",
                    "new bootstrap.Modal(document.getElementById('addStudentModal')).show();", true);
                return;
            }

            string fn = txtStuFirstName.Text.Trim();
            string ln = txtStuLastName.Text.Trim();

            try
            {
                int courseId = int.TryParse(ddlStuCourse.SelectedValue, out int cid) ? cid : 0;
                string stuNo = "STU-" + DateTime.Now.ToString("yyyyMMdd-HHmmss");
                _crmRepo.InsertStudent(
                    stuNo,
                    courseId > 0 ? (int?)courseId : null,
                    fn, ln,
                    txtStuEmail.Text.Trim(),
                    txtStuPhone.Text.Trim(),
                    DateTime.Today,
                    txtStuBatch.Text.Trim(),
                    "Active");

                txtStuFirstName.Text = "";
                txtStuLastName.Text = "";
                txtStuEmail.Text = "";
                txtStuPhone.Text = "";
                txtStuBatch.Text = "";
                LoadStudents();
                ShowAlert("Student enrolled successfully.");
            }
            catch (Exception ex)
            {
                ShowAlert("Error enrolling student: " + ex.Message);
            }
        }

        protected void btnUpdateStudent_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfStudentId.Value, out int id) || id <= 0) return;
            _crmRepo.UpdateStudentStatus(id, ddlEditStuStatus.SelectedValue);
            LoadStudents();
            ShowAlert("Student status updated.");
        }

        protected void btnDeleteStudent_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(hfStudentId.Value, out int id) || id <= 0) return;
            _crmRepo.DeleteStudent(id);
            LoadStudents();
            ShowAlert("Student deleted.");
        }
    }
}
