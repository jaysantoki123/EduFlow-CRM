using System;
using System.Data;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Student_Profile : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();
            int studentId = GetQueryId("id");
            string target = studentId > 0 ? "Student-Details.aspx?id=" + studentId : "Student-Details.aspx";
            Response.Redirect(target, false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
