using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Report : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                litGeneratedDate.Text = DateTime.Now.ToString("MMM dd, yyyy");
                LoadDropdowns();
                LoadReportData();
            }
        }

        private void LoadDropdowns()
        {
            try
            {
                // Disconnected ADO.NET DataTable for Courses
                DataTable dtCourses = Repo.GetAllCourses();
                ddlCourseFilter.Items.Clear();
                ddlCourseFilter.Items.Add(new ListItem("All Departments / Courses", "all"));
                foreach (DataRow r in dtCourses.Rows)
                {
                    ddlCourseFilter.Items.Add(new ListItem(Convert.ToString(r["course_name"]), Convert.ToString(r["id"])));
                }

                // Counselors
                DataTable dtCounselors = Repo.GetAllCounselors();
                ddlCounselorFilter.Items.Clear();
                ddlCounselorFilter.Items.Add(new ListItem("All Counselors", "all"));
                foreach (DataRow r in dtCounselors.Rows)
                {
                    ddlCounselorFilter.Items.Add(new ListItem(Convert.ToString(r["name"]), Convert.ToString(r["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Report.LoadDropdowns", ex);
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            LoadReportData();
        }

        private void LoadReportData()
        {
            try
            {
                DateTime? fromDate = null;
                DateTime? toDate = null;
                string range = ddlDateRange.SelectedValue;

                DateTime now = DateTime.Now;
                if (range == "month")
                {
                    fromDate = new DateTime(now.Year, now.Month, 1);
                    toDate = fromDate.Value.AddMonths(1).AddDays(-1);
                }
                else if (range == "last30")
                {
                    fromDate = now.AddDays(-30);
                    toDate = now;
                }
                else if (range == "quarter")
                {
                    fromDate = now.AddMonths(-3);
                    toDate = now;
                }
                else if (range == "year")
                {
                    fromDate = new DateTime(now.Year, 1, 1);
                    toDate = new DateTime(now.Year, 12, 31);
                }

                string courseId = ddlCourseFilter.SelectedValue;
                string status = ddlStatusFilter.SelectedValue;

                // Syllabus: Disconnected Model - ADO.NET DataTable & DataView
                DataTable dtInquiries = Repo.GetInquiriesReport(fromDate, toDate, courseId, status);

                // Optional counselor filter via DataView.RowFilter
                DataView dv = dtInquiries.DefaultView;
                if (ddlCounselorFilter.SelectedValue != "all")
                {
                    int counselorId;
                    if (int.TryParse(ddlCounselorFilter.SelectedValue, out counselorId))
                    {
                        dv.RowFilter = "counselor_id = " + counselorId;
                    }
                }

                DataTable filteredTable = dv.ToTable();

                // Syllabus: LINQ to Objects over DataRow Collection
                var rows = filteredTable.AsEnumerable();

                int totalCount = rows.Count();
                int newThisMonth = rows.Count(r => {
                    DateTime created;
                    return DateTime.TryParse(Convert.ToString(r["created_at"]), out created) &&
                           created.Month == now.Month && created.Year == now.Year;
                });

                int convertedCount = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase));
                double conversionRate = totalCount > 0 ? ((double)convertedCount / totalCount) * 100.0 : 0.0;

                litTotalInquiries.Text = totalCount.ToString("N0");
                litNewThisMonth.Text = newThisMonth.ToString("N0");
                litConvertedLeads.Text = convertedCount.ToString("N0");
                litConversionRate.Text = conversionRate.ToString("F1") + "%";

                // LINQ Grouping for Performance Matrix
                var matrixData = rows
                    .GroupBy(r => {
                        string cName = Convert.ToString(r["course_name"]);
                        return string.IsNullOrWhiteSpace(cName) ? "General / Unassigned" : cName;
                    })
                    .Select(g => new {
                        CourseName = g.Key,
                        TotalCount = g.Count(),
                        InProgress = g.Count(r => {
                            string s = Convert.ToString(r["status"]);
                            return s == "New" || s == "Contacted" || s == "Qualified" || s == "In Progress";
                        }),
                        Converted = g.Count(r => string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase)),
                        SuccessRate = g.Count() > 0 ? ((double)g.Count(r => string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase)) / g.Count()) * 100.0 : 0.0
                    })
                    .OrderByDescending(x => x.TotalCount)
                    .ToList();

                rptReportMatrix.DataSource = matrixData;
                rptReportMatrix.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Report.LoadReportData", ex);
            }
        }
    }
}
