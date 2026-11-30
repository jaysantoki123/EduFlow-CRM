using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Student_Details : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                int studentId = GetQueryId("id");
                if (studentId <= 0)
                {
                    DataTable dtAll = Repo.GetAllStudents();
                    if (dtAll.Rows.Count > 0)
                        studentId = Convert.ToInt32(dtAll.Rows[0]["id"]);
                }

                if (studentId > 0)
                {
                    LoadStudentDetails(studentId);
                }
            }
        }

        private void LoadStudentDetails(int id)
        {
            try
            {
                DataRow row = Repo.GetStudentById(id);
                if (row == null) return;

                string fullName = Convert.ToString(row["full_name"]);
                string studentNo = Convert.ToString(row["student_no"]);
                string courseName = Convert.ToString(row["course_name"]);
                string email = Convert.ToString(row["email"]);
                string phone = Convert.ToString(row["phone"]);
                string batch = Convert.ToString(row["batch_name"]);
                string status = Convert.ToString(row["status"]);
                string gender = Convert.ToString(row["gender"]);
                string address = row.Table.Columns.Contains("address") ? Convert.ToString(row["address"]) : "Address on file";

                litStudentIdBadge.Text = studentNo;
                litCourseBadge.Text = courseName;
                litAvatar.Text = GetInitials(fullName);
                litFullName.Text = fullName;
                litEmail.Text = email;
                litPhone.Text = phone;
                litBatch.Text = batch;
                litLocation.Text = "Campus Central";
                litStatus.Text = status;

                litFullNameDetail.Text = fullName;
                litDOB.Text = FormatDate(row["admission_date"]);
                litGender.Text = string.IsNullOrWhiteSpace(gender) ? "Not specified" : gender;
                litContactPhone.Text = phone;
                litContactEmail.Text = email;
                litEnrollmentNo.Text = studentNo;
                litAddress.Text = string.IsNullOrWhiteSpace(address) ? "Campus Hostel / Local Address" : address;

                litSideEnrollmentNo.Text = studentNo;
                litAppId.Text = row["application_id"] != DBNull.Value ? ("#APP-" + row["application_id"]) : "#APP-DIRECT";
                litAdmissionDate.Text = FormatDate(row["admission_date"]);
                litSideBatch.Text = batch;

                decimal tuition = row["tuition_fee"] != DBNull.Value ? Convert.ToDecimal(row["tuition_fee"]) : 85000m;
                litTuitionFee.Text = FormatCurrency(tuition);
                litTotalFee.Text = FormatCurrency(tuition + 10000m);
            }
            catch (Exception ex)
            {
                LogError("Student_Details.LoadStudentDetails", ex);
            }
        }
    }
}
