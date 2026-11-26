using System;
using System.Collections.Generic;
using System.Data;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Reports : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        private readonly AdminCourseRepository _courseRepo = new AdminCourseRepository();
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();

        public string ReportsDataJson { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BuildLiveReports();
            }
        }

        private void BuildLiveReports()
        {
            try
            {
                DataTable inquiries = _crmRepo.GetInquiries();
                DataTable sessions = _crmRepo.GetCounselingSessions();
                DataTable followups = _crmRepo.GetFollowups();
                DataTable applications = _crmRepo.GetApplications();
                DataTable students = _crmRepo.GetStudents();
                DataTable courses = _courseRepo.GetAllCourses();
                DataTable users = _userRepo.GetAllUsers();

                // 1. Inquiry Analytics
                int totalInq = inquiries.Rows.Count;
                int newInq = 0;
                int convertedInq = 0;
                var inqBySource = new Dictionary<string, int[]>(StringComparer.OrdinalIgnoreCase);

                foreach (DataRow r in inquiries.Rows)
                {
                    string st = Convert.ToString(r["status"] ?? "").Trim();
                    string src = string.IsNullOrWhiteSpace(Convert.ToString(r["inquiry_source"]))
                        ? "Direct"
                        : Convert.ToString(r["inquiry_source"]).Trim();

                    if (!inqBySource.ContainsKey(src))
                        inqBySource[src] = new int[3]; // total, active, converted

                    inqBySource[src][0]++;
                    if (st.Equals("New", StringComparison.OrdinalIgnoreCase))
                        newInq++;
                    else if (st.Equals("Converted", StringComparison.OrdinalIgnoreCase))
                    {
                        convertedInq++;
                        inqBySource[src][2]++;
                    }
                    else
                    {
                        inqBySource[src][1]++;
                    }
                }

                string inqConvRate = totalInq > 0 ? ((convertedInq * 100.0) / totalInq).ToString("0.0") + "%" : "0.0%";
                var inqRows = new StringBuilder();
                foreach (var kv in inqBySource)
                {
                    double rate = kv.Value[0] > 0 ? (kv.Value[2] * 100.0) / kv.Value[0] : 0;
                    inqRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td><td><span class=\"badge bg-success\">{4:0.0}%</span></td></tr>",
                        HttpUtility.HtmlEncode(kv.Key), kv.Value[0], kv.Value[1], kv.Value[2], rate);
                }

                // 2. Counseling Report
                int totalSess = sessions.Rows.Count;
                int compSess = 0;
                int schedSess = 0;
                var sessByCounselor = new Dictionary<string, int[]>(StringComparer.OrdinalIgnoreCase);

                foreach (DataRow r in sessions.Rows)
                {
                    string st = Convert.ToString(r["status"] ?? "").Trim();
                    string cName = string.IsNullOrWhiteSpace(Convert.ToString(r["counselor_name"]))
                        ? "Unassigned"
                        : Convert.ToString(r["counselor_name"]).Trim();

                    if (!sessByCounselor.ContainsKey(cName))
                        sessByCounselor[cName] = new int[3]; // total, completed, scheduled

                    sessByCounselor[cName][0]++;
                    if (st.Equals("Completed", StringComparison.OrdinalIgnoreCase))
                    {
                        compSess++;
                        sessByCounselor[cName][1]++;
                    }
                    else if (st.Equals("Scheduled", StringComparison.OrdinalIgnoreCase))
                    {
                        schedSess++;
                        sessByCounselor[cName][2]++;
                    }
                }

                string sessRate = totalSess > 0 ? ((compSess * 100.0) / totalSess).ToString("0.0") + "%" : "0.0%";
                var sessRows = new StringBuilder();
                foreach (var kv in sessByCounselor)
                {
                    double rate = kv.Value[0] > 0 ? (kv.Value[1] * 100.0) / kv.Value[0] : 0;
                    sessRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2:0.0}%</td><td>{3}</td><td>{4}</td></tr>",
                        HttpUtility.HtmlEncode(kv.Key), kv.Value[0], rate, kv.Value[1], kv.Value[2]);
                }

                // 3. Follow-up Report
                int totalFup = followups.Rows.Count;
                int compFup = 0;
                int pendFup = 0;
                int overFup = 0;
                var fupByType = new Dictionary<string, int[]>(StringComparer.OrdinalIgnoreCase);
                DateTime now = DateTime.Now;

                foreach (DataRow r in followups.Rows)
                {
                    string st = Convert.ToString(r["status"] ?? "").Trim();
                    string fType = string.IsNullOrWhiteSpace(Convert.ToString(r["followup_type"]))
                        ? "Other"
                        : Convert.ToString(r["followup_type"]).Trim();

                    if (!fupByType.ContainsKey(fType))
                        fupByType[fType] = new int[3]; // total, completed, overdue

                    fupByType[fType][0]++;
                    if (st.Equals("Completed", StringComparison.OrdinalIgnoreCase))
                    {
                        compFup++;
                        fupByType[fType][1]++;
                    }
                    else if (st.Equals("Pending", StringComparison.OrdinalIgnoreCase))
                    {
                        pendFup++;
                        DateTime dtF;
                        if (r["followup_date"] != DBNull.Value && DateTime.TryParse(r["followup_date"].ToString(), out dtF) && dtF < now)
                        {
                            overFup++;
                            fupByType[fType][2]++;
                        }
                    }
                }

                string fupRate = totalFup > 0 ? ((compFup * 100.0) / totalFup).ToString("0.0") + "%" : "0.0%";
                var fupRows = new StringBuilder();
                foreach (var kv in fupByType)
                {
                    double rate = kv.Value[0] > 0 ? (kv.Value[1] * 100.0) / kv.Value[0] : 0;
                    fupRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td><td><span class=\"badge bg-success\">{4:0.0}%</span></td></tr>",
                        HttpUtility.HtmlEncode(kv.Key), kv.Value[0], kv.Value[1], kv.Value[2], rate);
                }

                // 4. Application & Admission Reports
                int totalApp = applications.Rows.Count;
                int reviewApp = 0;
                int approvedApp = 0;
                int enrolledApp = 0;
                var appByCourse = new Dictionary<string, int[]>(StringComparer.OrdinalIgnoreCase);

                foreach (DataRow r in applications.Rows)
                {
                    string st = Convert.ToString(r["status"] ?? "").Trim();
                    string cName = string.IsNullOrWhiteSpace(Convert.ToString(r["course_name"]))
                        ? "General"
                        : Convert.ToString(r["course_name"]).Trim();

                    if (!appByCourse.ContainsKey(cName))
                        appByCourse[cName] = new int[4]; // submitted/total, verified/review, approved, enrolled

                    appByCourse[cName][0]++;
                    if (st.Equals("Under Review", StringComparison.OrdinalIgnoreCase) || st.Equals("Document Verification", StringComparison.OrdinalIgnoreCase))
                    {
                        reviewApp++;
                        appByCourse[cName][1]++;
                    }
                    else if (st.Equals("Approved", StringComparison.OrdinalIgnoreCase))
                    {
                        approvedApp++;
                        appByCourse[cName][2]++;
                    }
                    else if (st.Equals("Enrolled", StringComparison.OrdinalIgnoreCase))
                    {
                        enrolledApp++;
                        appByCourse[cName][3]++;
                    }
                }

                var appRows = new StringBuilder();
                var admRows = new StringBuilder();
                foreach (var kv in appByCourse)
                {
                    appRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td><td>{4}</td></tr>",
                        HttpUtility.HtmlEncode(kv.Key), kv.Value[0], kv.Value[1], kv.Value[2], kv.Value[3]);

                    int offered = kv.Value[2] + kv.Value[3];
                    admRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td></tr>",
                        HttpUtility.HtmlEncode(kv.Key), kv.Value[0], offered, kv.Value[3]);
                }

                string admYield = totalApp > 0 ? (((approvedApp + enrolledApp) * 100.0) / totalApp).ToString("0.0") + "%" : "0.0%";

                // 5. Student Report
                int totalStu = students.Rows.Count;
                int activeStu = 0;
                int gradStu = 0;
                var stuByBatch = new Dictionary<string, int[]>(StringComparer.OrdinalIgnoreCase);

                foreach (DataRow r in students.Rows)
                {
                    string st = Convert.ToString(r["status"] ?? "").Trim();
                    string batch = string.IsNullOrWhiteSpace(Convert.ToString(r["batch_name"]))
                        ? "Unassigned"
                        : Convert.ToString(r["batch_name"]).Trim();

                    if (!stuByBatch.ContainsKey(batch))
                        stuByBatch[batch] = new int[3]; // total, active, graduated

                    stuByBatch[batch][0]++;
                    if (st.Equals("Active", StringComparison.OrdinalIgnoreCase))
                    {
                        activeStu++;
                        stuByBatch[batch][1]++;
                    }
                    else if (st.Equals("Graduated", StringComparison.OrdinalIgnoreCase))
                    {
                        gradStu++;
                        stuByBatch[batch][2]++;
                    }
                }

                string retention = totalStu > 0 ? ((activeStu * 100.0) / totalStu).ToString("0.0") + "%" : "0.0%";
                var stuRows = new StringBuilder();
                foreach (var kv in stuByBatch)
                {
                    stuRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td></tr>",
                        HttpUtility.HtmlEncode(kv.Key), kv.Value[0], kv.Value[1], kv.Value[2]);
                }

                // 6. Course Report
                int totalCourses = courses.Rows.Count;
                int activeCourses = 0;
                int inactiveCourses = 0;
                var courseRows = new StringBuilder();
                foreach (DataRow r in courses.Rows)
                {
                    string st = Convert.ToString(r["status"] ?? "").Trim();
                    if (st.Equals("Active", StringComparison.OrdinalIgnoreCase)) activeCourses++;
                    else inactiveCourses++;

                    courseRows.AppendFormat(
                        "<tr><td class=\"fw-semibold text-primary\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td><td><span class=\"badge bg-{4}\">{5}</span></td></tr>",
                        HttpUtility.HtmlEncode(Convert.ToString(r["course_code"] ?? "")),
                        HttpUtility.HtmlEncode(Convert.ToString(r["course_name"] ?? "")),
                        r["inquiry_count"],
                        r["student_count"],
                        st.Equals("Active", StringComparison.OrdinalIgnoreCase) ? "success" : "secondary",
                        HttpUtility.HtmlEncode(st));
                }

                // 7. Counselor Performance
                int counselorCount = 0;
                string topCounselor = "—";
                int topLeads = -1;
                var perfRows = new StringBuilder();

                foreach (DataRow u in users.Rows)
                {
                    int roleId = u["role_id"] != DBNull.Value ? Convert.ToInt32(u["role_id"]) : 0;
                    if (roleId != 3) continue;

                    counselorCount++;
                    string cName = Convert.ToString(u["name"] ?? "");
                    int leads = 0;
                    foreach (DataRow inq in inquiries.Rows)
                    {
                        if (string.Equals(Convert.ToString(inq["counselor_name"]), cName, StringComparison.OrdinalIgnoreCase))
                            leads++;
                    }
                    int held = sessByCounselor.ContainsKey(cName) ? sessByCounselor[cName][0] : 0;
                    if (leads > topLeads)
                    {
                        topLeads = leads;
                        topCounselor = cName;
                    }

                    perfRows.AppendFormat(
                        "<tr><td class=\"fw-semibold\">{0}</td><td>{1}</td><td>{2}</td><td>{3}</td></tr>",
                        HttpUtility.HtmlEncode(cName),
                        leads,
                        held,
                        HttpUtility.HtmlEncode(Convert.ToString(u["status"] ?? "Active")));
                }

                var reports = new Dictionary<string, object>
                {
                    ["inquiry"] = new
                    {
                        title = "<i class=\"fas fa-clipboard-list me-2\"></i>Inquiry Analytics Report",
                        sub = "Live breakdown of lead generation channels, conversion rates, and inquiry statuses",
                        kpis = new[]
                        {
                            new { label = "Total Inquiries", val = totalInq.ToString("N0"), icon = "fas fa-inbox", color = "var(--primary)" },
                            new { label = "New Inquiries", val = newInq.ToString("N0"), icon = "fas fa-star", color = "var(--info)" },
                            new { label = "Converted Leads", val = convertedInq.ToString("N0"), icon = "fas fa-check-circle", color = "var(--success)" },
                            new { label = "Conversion Rate", val = inqConvRate, icon = "fas fa-percentage", color = "var(--tertiary)" }
                        },
                        tableHead = "<tr><th>Channel / Source</th><th>Inquiries Received</th><th>In Progress</th><th>Converted</th><th>Conversion Rate</th></tr>",
                        tableBody = inqRows.ToString()
                    },
                    ["counseling"] = new
                    {
                        title = "<i class=\"fas fa-user-tie me-2\"></i>Counseling Performance Report",
                        sub = "Live analysis of scheduled sessions, completion rates, and counselor activity",
                        kpis = new[]
                        {
                            new { label = "Total Sessions", val = totalSess.ToString("N0"), icon = "fas fa-calendar-check", color = "var(--primary)" },
                            new { label = "Completion Rate", val = sessRate, icon = "fas fa-check-double", color = "var(--success)" },
                            new { label = "Scheduled", val = schedSess.ToString("N0"), icon = "fas fa-clock", color = "var(--warning)" },
                            new { label = "Active Counselors", val = counselorCount.ToString("N0"), icon = "fas fa-user-tie", color = "var(--info)" }
                        },
                        tableHead = "<tr><th>Counselor Name</th><th>Total Sessions</th><th>Completion Rate</th><th>Completed</th><th>Scheduled</th></tr>",
                        tableBody = sessRows.ToString()
                    },
                    ["followup"] = new
                    {
                        title = "<i class=\"fas fa-phone-alt me-2\"></i>Follow-up Efficiency Report",
                        sub = "Live metrics on follow-up tasks, pending items, and overdue counts",
                        kpis = new[]
                        {
                            new { label = "Follow-ups Logged", val = totalFup.ToString("N0"), icon = "fas fa-tasks", color = "var(--primary)" },
                            new { label = "Completed", val = compFup.ToString("N0"), icon = "fas fa-check-circle", color = "var(--success)" },
                            new { label = "Overdue Count", val = overFup.ToString("N0"), icon = "fas fa-exclamation-triangle", color = "var(--danger)" },
                            new { label = "Completion Rate", val = fupRate, icon = "fas fa-clock", color = "var(--info)" }
                        },
                        tableHead = "<tr><th>Follow-up Channel</th><th>Total Logged</th><th>Completed</th><th>Overdue</th><th>Completion Rate</th></tr>",
                        tableBody = fupRows.ToString()
                    },
                    ["application"] = new
                    {
                        title = "<i class=\"fas fa-file-alt me-2\"></i>Application Pipeline Report",
                        sub = "Live audit of application submissions, reviews, approvals, and enrollments",
                        kpis = new[]
                        {
                            new { label = "Total Applications", val = totalApp.ToString("N0"), icon = "fas fa-file-import", color = "var(--primary)" },
                            new { label = "Under Review", val = reviewApp.ToString("N0"), icon = "fas fa-search", color = "var(--warning)" },
                            new { label = "Approved", val = approvedApp.ToString("N0"), icon = "fas fa-check-circle", color = "var(--success)" },
                            new { label = "Enrolled Students", val = enrolledApp.ToString("N0"), icon = "fas fa-user-graduate", color = "var(--tertiary)" }
                        },
                        tableHead = "<tr><th>Course Program</th><th>Total Applications</th><th>Under Review</th><th>Approved</th><th>Enrolled</th></tr>",
                        tableBody = appRows.ToString()
                    },
                    ["admission"] = new
                    {
                        title = "<i class=\"fas fa-user-check me-2\"></i>Admission Yield & Conversion Report",
                        sub = "Live analysis of approved applications and confirmed enrollments",
                        kpis = new[]
                        {
                            new { label = "Total Admissions", val = (approvedApp + enrolledApp).ToString("N0"), icon = "fas fa-award", color = "var(--primary)" },
                            new { label = "Enrolled", val = enrolledApp.ToString("N0"), icon = "fas fa-user-graduate", color = "var(--info)" },
                            new { label = "Approved Pending", val = approvedApp.ToString("N0"), icon = "fas fa-check-circle", color = "var(--success)" },
                            new { label = "Admission Yield", val = admYield, icon = "fas fa-chart-pie", color = "var(--tertiary)" }
                        },
                        tableHead = "<tr><th>Course Program</th><th>Applications</th><th>Admissions Offered</th><th>Confirmed Enrolled</th></tr>",
                        tableBody = admRows.ToString()
                    },
                    ["student"] = new
                    {
                        title = "<i class=\"fas fa-user-graduate me-2\"></i>Student Demographics & Directory Report",
                        sub = "Live enrolled student breakdown by batch and status",
                        kpis = new[]
                        {
                            new { label = "Total Students", val = totalStu.ToString("N0"), icon = "fas fa-users", color = "var(--primary)" },
                            new { label = "Active Students", val = activeStu.ToString("N0"), icon = "fas fa-user-check", color = "var(--info)" },
                            new { label = "Graduated", val = gradStu.ToString("N0"), icon = "fas fa-graduation-cap", color = "var(--warning)" },
                            new { label = "Active Rate", val = retention, icon = "fas fa-shield-alt", color = "var(--success)" }
                        },
                        tableHead = "<tr><th>Batch Name</th><th>Total Students</th><th>Active</th><th>Graduated</th></tr>",
                        tableBody = stuRows.ToString()
                    },
                    ["course"] = new
                    {
                        title = "<i class=\"fas fa-book me-2\"></i>Course Performance & Enrollment Report",
                        sub = "Live breakdown of courses, inquiries, and enrolled students",
                        kpis = new[]
                        {
                            new { label = "Total Programs", val = totalCourses.ToString("N0"), icon = "fas fa-book-open", color = "var(--primary)" },
                            new { label = "Active Courses", val = activeCourses.ToString("N0"), icon = "fas fa-check-circle", color = "var(--success)" },
                            new { label = "Inactive Courses", val = inactiveCourses.ToString("N0"), icon = "fas fa-pause-circle", color = "var(--warning)" },
                            new { label = "Total Enrolled", val = totalStu.ToString("N0"), icon = "fas fa-users", color = "var(--info)" }
                        },
                        tableHead = "<tr><th>Course Code</th><th>Program Name</th><th>Inquiries</th><th>Enrolled Students</th><th>Status</th></tr>",
                        tableBody = courseRows.ToString()
                    },
                    ["counselor-performance"] = new
                    {
                        title = "<i class=\"fas fa-award me-2\"></i>Counselor Performance & Productivity Report",
                        sub = "Live audit of counselor lead assignments and session counts",
                        kpis = new[]
                        {
                            new { label = "Active Counselors", val = counselorCount.ToString("N0"), icon = "fas fa-user-tie", color = "var(--primary)" },
                            new { label = "Leads Handled", val = totalInq.ToString("N0"), icon = "fas fa-clipboard-list", color = "var(--info)" },
                            new { label = "Top Performer", val = topCounselor, icon = "fas fa-crown", color = "var(--warning)" },
                            new { label = "Inquiry Conversion", val = inqConvRate, icon = "fas fa-chart-bar", color = "var(--success)" }
                        },
                        tableHead = "<tr><th>Counselor Name</th><th>Leads Assigned</th><th>Sessions Held</th><th>Status</th></tr>",
                        tableBody = perfRows.ToString()
                    }
                };

                ReportsDataJson = new JavaScriptSerializer().Serialize(reports);
            }
            catch (Exception)
            {
                ReportsDataJson = "{}";
            }
        }
    }
}
