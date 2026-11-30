using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Admission_Report : AdmissionManagerBasePage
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
                DataTable dtCourses = Repo.GetAllCourses();
                ddlCourse.Items.Clear();
                ddlCourse.Items.Add(new ListItem("All Courses", "all"));
                foreach (DataRow r in dtCourses.Rows)
                {
                    ddlCourse.Items.Add(new ListItem(Convert.ToString(r["course_name"]), Convert.ToString(r["id"])));
                }
            }
            catch (Exception ex)
            {
                LogError("Admission_Report.LoadDropdowns", ex);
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
                string yearStr = ddlAcademicYear.SelectedValue;

                if (yearStr != "all")
                {
                    int yr;
                    if (int.TryParse(yearStr, out yr))
                    {
                        fromDate = new DateTime(yr, 1, 1);
                        toDate = new DateTime(yr, 12, 31);
                    }
                }

                string courseId = ddlCourse.SelectedValue;
                string status = ddlStatus.SelectedValue;

                // Syllabus: Disconnected Model - ADO.NET DataTable & DataView
                DataTable dt = Repo.GetAdmissionsReport(fromDate, toDate, courseId, status);

                DataView dv = dt.DefaultView;
                if (ddlCategory.SelectedValue != "all")
                {
                    string safeCat = ddlCategory.SelectedValue.Replace("'", "''");
                    // Filter in DataView if column exists
                    if (dt.Columns.Contains("category"))
                    {
                        dv.RowFilter = "category = '" + safeCat + "'";
                    }
                }

                DataTable filteredTable = dv.ToTable();

                // Syllabus: LINQ to Objects querying DataRow collections
                var rows = filteredTable.AsEnumerable();

                int totalApplications = rows.Count();
                int approved = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Approved", StringComparison.OrdinalIgnoreCase) ||
                                               string.Equals(Convert.ToString(r["status"]), "Enrolled", StringComparison.OrdinalIgnoreCase));
                int enrolled = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Enrolled", StringComparison.OrdinalIgnoreCase));
                int rejected = rows.Count(r => string.Equals(Convert.ToString(r["status"]), "Rejected", StringComparison.OrdinalIgnoreCase));

                decimal totalRevenue = rows.Where(r => string.Equals(Convert.ToString(r["status"]), "Enrolled", StringComparison.OrdinalIgnoreCase) ||
                                                       string.Equals(Convert.ToString(r["status"]), "Approved", StringComparison.OrdinalIgnoreCase))
                                           .Sum(r => {
                                               decimal fee = 0;
                                               if (r.Table.Columns.Contains("tuition_fee"))
                                               {
                                                   decimal.TryParse(Convert.ToString(r["tuition_fee"]), out fee);
                                               }
                                               return fee;
                                           });

                // Get courses table to calculate total capacity seats
                DataTable dtAllCourses = Repo.GetAllCourses();
                int totalCapacitySeats = 0;
                foreach (DataRow cr in dtAllCourses.Rows)
                {
                    int intake = 60; // Standard batch default
                    if (dtAllCourses.Columns.Contains("intake"))
                        int.TryParse(Convert.ToString(cr["intake"]), out intake);
                    totalCapacitySeats += (intake > 0 ? intake : 60);
                }

                double seatUtilization = totalCapacitySeats > 0 ? ((double)enrolled / totalCapacitySeats) * 100.0 : 0.0;

                litApplications.Text = totalApplications.ToString("N0");
                litApproved.Text = approved.ToString("N0");
                litEnrolled.Text = enrolled.ToString("N0");
                litRejected.Text = rejected.ToString("N0");
                litRevenue.Text = FormatCurrency(totalRevenue);
                litSeatUtilization.Text = seatUtilization.ToString("F1") + "%";

                // Pipeline counts
                int pipeApp = totalApplications;
                int pipeReview = rows.Count(r => Convert.ToString(r["status"]) != "Submitted");
                int pipeApproved = approved;
                int pipeFeePaid = enrolled;
                int pipeEnrolled = enrolled;

                litPipeApp.Text = pipeApp.ToString("N0");
                litPipeReview.Text = pipeReview.ToString("N0");
                litPipeReviewPercent.Text = pipeApp > 0 ? string.Format("{0:F1}%", ((double)pipeReview / pipeApp) * 100.0) : "0%";

                litPipeApproved.Text = pipeApproved.ToString("N0");
                litPipeApprovedPercent.Text = pipeApp > 0 ? string.Format("{0:F1}%", ((double)pipeApproved / pipeApp) * 100.0) : "0%";

                litPipeFeePaid.Text = pipeFeePaid.ToString("N0");
                litPipeFeePaidPercent.Text = pipeApp > 0 ? string.Format("{0:F1}%", ((double)pipeFeePaid / pipeApp) * 100.0) : "0%";

                litPipeEnrolled.Text = pipeEnrolled.ToString("N0");
                litPipeEnrolledPercent.Text = pipeApp > 0 ? string.Format("{0:F1}%", ((double)pipeEnrolled / pipeApp) * 100.0) : "0%";

                // Course-wise Summary using LINQ
                var courseSummaries = dtAllCourses.AsEnumerable().Select(c => {
                    string cId = Convert.ToString(c["id"]);
                    string cName = Convert.ToString(c["course_name"]);
                    int intake = 60;
                    if (dtAllCourses.Columns.Contains("intake"))
                        int.TryParse(Convert.ToString(c["intake"]), out intake);
                    if (intake <= 0) intake = 60;

                    decimal cFee = 0;
                    if (dtAllCourses.Columns.Contains("tuition_fee"))
                        decimal.TryParse(Convert.ToString(c["tuition_fee"]), out cFee);

                    var cApps = rows.Where(r => Convert.ToString(r["course_id"]) == cId);
                    int appsCount = cApps.Count();
                    int appApproved = cApps.Count(r => string.Equals(Convert.ToString(r["status"]), "Approved", StringComparison.OrdinalIgnoreCase) ||
                                                       string.Equals(Convert.ToString(r["status"]), "Enrolled", StringComparison.OrdinalIgnoreCase));
                    int appEnrolled = cApps.Count(r => string.Equals(Convert.ToString(r["status"]), "Enrolled", StringComparison.OrdinalIgnoreCase));
                    int vacant = Math.Max(0, intake - appEnrolled);
                    double seatPct = intake > 0 ? ((double)appEnrolled / intake) * 100.0 : 0.0;
                    decimal courseRev = appEnrolled * cFee;

                    return new {
                        CourseName = cName,
                        TotalSeats = intake,
                        Applications = appsCount,
                        Approved = appApproved,
                        Enrolled = appEnrolled,
                        Vacant = vacant,
                        SeatPercent = seatPct,
                        Revenue = courseRev
                    };
                }).OrderByDescending(x => x.Applications).ToList();

                rptCourseWiseAdmission.DataSource = courseSummaries;
                rptCourseWiseAdmission.DataBind();

                // Footer totals
                int sumSeats = courseSummaries.Sum(x => x.TotalSeats);
                int sumApps = courseSummaries.Sum(x => x.Applications);
                int sumApproved = courseSummaries.Sum(x => x.Approved);
                int sumEnrolled = courseSummaries.Sum(x => x.Enrolled);
                int sumVacant = courseSummaries.Sum(x => x.Vacant);
                double overallSeatPct = sumSeats > 0 ? ((double)sumEnrolled / sumSeats) * 100.0 : 0.0;
                decimal sumRevenue = courseSummaries.Sum(x => x.Revenue);

                litFootTotalSeats.Text = sumSeats.ToString("N0");
                litFootTotalApplications.Text = sumApps.ToString("N0");
                litFootTotalApproved.Text = sumApproved.ToString("N0");
                litFootTotalEnrolled.Text = sumEnrolled.ToString("N0");
                litFootTotalVacant.Text = sumVacant.ToString("N0");
                litFootSeatPercent.Text = overallSeatPct.ToString("F1") + "%";
                litFootTotalRevenue.Text = FormatCurrency(sumRevenue);
            }
            catch (Exception ex)
            {
                LogError("Admission_Report.LoadReportData", ex);
            }
        }
    }
}
