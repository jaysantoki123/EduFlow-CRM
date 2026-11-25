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
                if (id > 0)
                {
                    CurrentCourse = _courseRepo.GetCourseById(id);
                }
            }
        }
    }
}
