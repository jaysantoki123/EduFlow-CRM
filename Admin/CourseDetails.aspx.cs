using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class CourseDetails : AdminBasePage
    {
        private readonly AdminCourseRepository _courseRepo = new AdminCourseRepository();
        public DataRow CurrentCourse { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = GetQueryId("id");
                if (id <= 0)
                {
                    DataTable all = _courseRepo.GetAllCourses();
                    if (all.Rows.Count > 0) id = Convert.ToInt32(all.Rows[0]["id"]);
                }
                if (id > 0) CurrentCourse = _courseRepo.GetCourseById(id);
            }
        }
    }
}
