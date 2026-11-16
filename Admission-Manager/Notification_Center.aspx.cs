using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public class NotificationItemModel
    {
        public string Title { get; set; }
        public string Description { get; set; }
        public string TimeAgo { get; set; }
        public string Tag { get; set; }
        public string CategoryClass { get; set; }
        public string IconClass { get; set; }
        public bool IsUnread { get; set; }
        public DateTime Timestamp { get; set; }
    }

    public partial class Notification_Center : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                LoadNotifications();
            }
        }

        private void LoadNotifications()
        {
            try
            {
                // Syllabus: Generics - List<T>
                List<NotificationItemModel> list = new List<NotificationItemModel>();

                // Pull latest inquiries
                DataTable dtInquiries = Repo.GetAllInquiries();
                foreach (DataRow r in dtInquiries.Rows.Cast<DataRow>().Take(5))
                {
                    string name = Convert.ToString(r["first_name"]) + " " + Convert.ToString(r["last_name"]);
                    string course = Convert.ToString(r["course_name"]);
                    DateTime dt = Convert.ToDateTime(r["created_at"] != DBNull.Value ? r["created_at"] : DateTime.Now);

                    list.Add(new NotificationItemModel
                    {
                        Title = "New Lead Inquiry Received",
                        Description = string.Format("{0} inquired about program {1} via {2}.", name, course, r["inquiry_source"]),
                        TimeAgo = FormatDate(dt),
                        Tag = "Inquiry",
                        CategoryClass = "inquiry",
                        IconClass = "fas fa-user-plus",
                        IsUnread = Convert.ToString(r["status"]) == "New",
                        Timestamp = dt
                    });
                }

                // Pull latest applications
                DataTable dtApps = Repo.GetAllApplications();
                foreach (DataRow r in dtApps.Rows.Cast<DataRow>().Take(6))
                {
                    string name = Convert.ToString(r["applicant_name"]);
                    string appNo = Convert.ToString(r["application_no"]);
                    string status = Convert.ToString(r["status"]);
                    DateTime dt = Convert.ToDateTime(r["application_date"] != DBNull.Value ? r["application_date"] : DateTime.Now);

                    bool isAction = (status == "Submitted" || status == "Under Review" || status == "Document Pending" || status == "Document Verification");
                    list.Add(new NotificationItemModel
                    {
                        Title = isAction ? "Application Pending Review" : "Application " + status,
                        Description = string.Format("Application #{0} for {1} is currently in {2} stage.", appNo, name, status),
                        TimeAgo = FormatDate(dt),
                        Tag = isAction ? "Action Needed" : "Application",
                        CategoryClass = isAction ? "alert" : "application",
                        IconClass = isAction ? "fas fa-exclamation-circle" : "fas fa-file-check",
                        IsUnread = isAction,
                        Timestamp = dt
                    });
                }

                // Add system notifications
                list.Add(new NotificationItemModel
                {
                    Title = "Automatic Daily Database Backup",
                    Description = "Daily MySQL database backup of 'educrm' completed successfully.",
                    TimeAgo = "Today, 02:00 AM",
                    Tag = "System",
                    CategoryClass = "system",
                    IconClass = "fas fa-database",
                    IsUnread = false,
                    Timestamp = DateTime.Now.Date.AddHours(2)
                });

                // Syllabus: LINQ to Objects querying Generic Collections
                int total = list.Count;
                int unread = list.Count(n => n.IsUnread);
                int read = total - unread;
                int actionNeeded = list.Count(n => n.Tag == "Action Needed");

                litTotalNotifCount.Text = total.ToString();
                litUnreadNotifCount.Text = unread.ToString();
                litReadNotifCount.Text = read.ToString();
                litActionNeededCount.Text = actionNeeded.ToString();

                string filter = Request.QueryString["filter"];
                var query = list.AsEnumerable();

                if (!string.IsNullOrWhiteSpace(filter))
                {
                    if (filter == "unread") query = query.Where(n => n.IsUnread);
                    else if (filter == "inquiry") query = query.Where(n => n.CategoryClass == "inquiry");
                    else if (filter == "application") query = query.Where(n => n.CategoryClass == "application" || n.Tag == "Action Needed");
                    else if (filter == "system") query = query.Where(n => n.CategoryClass == "system");
                }

                var sortedList = query.OrderByDescending(n => n.Timestamp).ToList();

                rptNotificationList.DataSource = sortedList;
                rptNotificationList.DataBind();
            }
            catch (Exception ex)
            {
                LogError("Notification_Center.LoadNotifications", ex);
            }
        }
    }
}
