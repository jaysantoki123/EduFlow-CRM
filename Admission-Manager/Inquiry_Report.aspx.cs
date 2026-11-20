using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Inquiry_Report : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadReportData();
            }
        }

        private void LoadDropdowns()
        {
            try
            {
                // Disconnected ADO.NET for Courses
                DataTable dtCourses = Repo.GetAllCourses();
                ddlCourse.Items.Clear();
                ddlCourse.Items.Add(new ListItem("All Courses", "all"));
                foreach (DataRow r in dtCourses.Rows)
                {
                    ddlCourse.Items.Add(new ListItem(Convert.ToString(r["course_name"]), Convert.ToString(r["id"])));
                }

                // Counselors
                DataTable dtCounselors = Repo.GetAllCounselors();
                ddlCounselor.Items.Clear();
                ddlCounselor.Items.Add(new ListItem("All Counselors", "all"));
                foreach (DataRow r in dtCounselors.Rows)
                {
                    ddlCounselor.Items.Add(new ListItem(Convert.ToString(r["name"]), Convert.ToString(r["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Inquiry_Report.LoadDropdowns", ex);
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
                if (range == "last30")
                {
                    fromDate = now.AddDays(-30);
                    toDate = now;
                }
                else if (range == "last7")
                {
                    fromDate = now.AddDays(-7);
                    toDate = now;
                }
                else if (range == "last90")
                {
                    fromDate = now.AddDays(-90);
                    toDate = now;
                }
                else if (range == "year")
                {
                    fromDate = new DateTime(now.Year, 1, 1);
                    toDate = new DateTime(now.Year, 12, 31);
                }

                string courseId = ddlCourse.SelectedValue;
                string status = ddlStatus.SelectedValue;

                // Syllabus: Disconnected ADO.NET Data Access
                DataTable dt = Repo.GetInquiriesReport(fromDate, toDate, courseId, status);

                // Syllabus: DataView and RowFilter for disconnected in-memory filtering
                DataView dv = dt.DefaultView;
                List<string> filters = new List<string>();

                if (ddlCounselor.SelectedValue != "all")
                {
                    int counselorId;
                    if (int.TryParse(ddlCounselor.SelectedValue, out counselorId))
                    {
                        filters.Add("counselor_id = " + counselorId);
                    }
                }

                if (ddlSource.SelectedValue != "all")
                {
                    string safeSource = ddlSource.SelectedValue.Replace("'", "''");
                    filters.Add("source LIKE '%" + safeSource + "%'");
                }

                if (filters.Count > 0)
                {
                    dv.RowFilter = string.Join(" AND ", filters);
                }

                DataTable filteredTable = dv.ToTable();

                // Syllabus: LINQ to Objects querying DataRow collections
                var rows = filteredTable.AsEnumerable();

                int total = rows.Count();
                int newThisMonth = rows.Count(r => {
                    DateTime created;
                    return DateTime.TryParse(Convert.ToString(r["created_at"]), out created) &&
                           created.Month == now.Month && created.Year == now.Year;
                });

                int converted = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase));
                int inProgress = rows.Count(r => {
                    string s = Convert.ToString(r["status"]);
                    return s == "New" || s == "Contacted" || s == "Qualified" || s == "In Progress";
                });
                int lost = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Lost", StringComparison.OrdinalIgnoreCase) ||
                                           string.Equals(Convert.ToString(r["status"]), "Cancelled", StringComparison.OrdinalIgnoreCase));

                double convRate = total > 0 ? ((double)converted / total) * 100.0 : 0.0;

                litTotalInquiries.Text = total.ToString("N0");
                litNewThisMonth.Text = newThisMonth.ToString("N0");
                litConverted.Text = converted.ToString("N0");
                litInProgress.Text = inProgress.ToString("N0");
                litLost.Text = lost.ToString("N0");
                litConversionRate.Text = convRate.ToString("F1") + "%";

                // Funnel Calculations
                int contactedCount = rows.Count(r => {
                    string s = Convert.ToString(r["status"]);
                    return s == "Contacted" || s == "Qualified" || s == "Converted";
                });
                int qualifiedCount = rows.Count(r => {
                    string s = Convert.ToString(r["status"]);
                    return s == "Qualified" || s == "Converted";
                });
                int appliedCount = converted; // Converted leads generate applications
                int enrolledCount = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase));

                litFunnelTotal.Text = total.ToString("N0");
                litFunnelContacted.Text = contactedCount.ToString("N0");
                litFunnelContactedRate.Text = total > 0 ? string.Format("{0:F1}%", ((double)contactedCount / total) * 100.0) : "0%";

                litFunnelQualified.Text = qualifiedCount.ToString("N0");
                litFunnelQualifiedRate.Text = total > 0 ? string.Format("{0:F1}%", ((double)qualifiedCount / total) * 100.0) : "0%";

                litFunnelApplied.Text = appliedCount.ToString("N0");
                litFunnelAppliedRate.Text = total > 0 ? string.Format("{0:F1}%", ((double)appliedCount / total) * 100.0) : "0%";

                litFunnelEnrolled.Text = enrolledCount.ToString("N0");
                litFunnelEnrolledRate.Text = total > 0 ? string.Format("{0:F1}%", ((double)enrolledCount / total) * 100.0) : "0%";

                // Syllabus: LINQ Grouping by Program / Course
                var courseBreakdown = rows
                    .GroupBy(r => {
                        string cName = Convert.ToString(r["course_name"]);
                        return string.IsNullOrWhiteSpace(cName) ? "General / Direct" : cName;
                    })
                    .Select(g => {
                        int gTotal = g.Count();
                        int gNew = g.Count(r => Convert.ToString(r["status"]) == "New");
                        int gContacted = g.Count(r => Convert.ToString(r["status"]) == "Contacted");
                        int gQualified = g.Count(r => Convert.ToString(r["status"]) == "Qualified");
                        int gConverted = g.Count(r => string.Equals(Convert.ToString(r["status"]), "Converted", StringComparison.OrdinalIgnoreCase));
                        int gLost = g.Count(r => string.Equals(Convert.ToString(r["status"]), "Lost", StringComparison.OrdinalIgnoreCase));
                        double gRate = gTotal > 0 ? ((double)gConverted / gTotal) * 100.0 : 0.0;

                        return new {
                            CourseName = g.Key,
                            Total = gTotal,
                            NewCount = gNew,
                            Contacted = gContacted,
                            Qualified = gQualified,
                            Converted = gConverted,
                            Lost = gLost,
                            ConversionRate = gRate
                        };
                    })
                    .OrderByDescending(x => x.Total)
                    .ToList();

                rptCourseWiseReport.DataSource = courseBreakdown;
                rptCourseWiseReport.DataBind();

                // Footer totals
                litFootTotal.Text = total.ToString("N0");
                litFootNew.Text = rows.Count(r => Convert.ToString(r["status"]) == "New").ToString("N0");
                litFootContacted.Text = rows.Count(r => Convert.ToString(r["status"]) == "Contacted").ToString("N0");
                litFootQualified.Text = rows.Count(r => Convert.ToString(r["status"]) == "Qualified").ToString("N0");
                litFootConverted.Text = converted.ToString("N0");
                litFootLost.Text = lost.ToString("N0");
                litFootRate.Text = convRate.ToString("F1") + "%";
            }
            catch (Exception ex)
            {
                LogError("Inquiry_Report.LoadReportData", ex);
            }
        }
    }
}
