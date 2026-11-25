using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using EduFlow.Counselor.Backend;
using Newtonsoft.Json;

namespace EduFlow.Counselor
{
    public partial class Counseling_Calendar : CounselorBasePage
    {
        public string EventsJson { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                litCurrentMonth.Text = DateTime.Now.ToString("MMMM yyyy");
                litMiniMonth.Text = DateTime.Now.ToString("MMMM yyyy");
                LoadCalendarData();
            }
        }

        private void LoadCalendarData()
        {
            try
            {
                // Scoped to current counselor by default or retrieve all team events
                List<CounselorCalendarEventDto> events = Repo.GetUnifiedCalendarEvents();
                EventsJson = JsonConvert.SerializeObject(events);

                int myId = CurrentCounselorId;
                var myEvents = events.Where(ev => ev.CounselorId == myId).ToList();

                litTotalEvents.Text = myEvents.Count.ToString();
                litTotalCounseling.Text = myEvents.Count(ev => ev.EventType == "counseling").ToString();
                litTotalFollowups.Text = myEvents.Count(ev => ev.EventType == "followup").ToString();
                litTotalEventsSidebar.Text = events.Count.ToString();

                // Today's events
                DateTime today = DateTime.Today;
                string todayStr = today.ToString("yyyy-MM-dd");
                var todayEvents = myEvents.Where(ev => ev.EventDate == todayStr)
                                          .OrderBy(ev => ev.EventTime)
                                          .ToList();

                litTodayCount.Text = todayEvents.Count.ToString();
                rptTodaySessions.DataSource = todayEvents;
                rptTodaySessions.DataBind();

                // Counselor statistics
                DataTable dtCounselors = Repo.ExecuteDataTable("SELECT id, name FROM users WHERE role_id = 3 ORDER BY name ASC");
                if (!dtCounselors.Columns.Contains("session_count"))
                {
                    dtCounselors.Columns.Add("session_count", typeof(int));
                }

                foreach (DataRow row in dtCounselors.Rows)
                {
                    int cId = Convert.ToInt32(row["id"]);
                    int count = events.Count(ev => ev.CounselorId == cId);
                    row["session_count"] = count;
                }

                rptCounselorFilter.DataSource = dtCounselors;
                rptCounselorFilter.DataBind();
            }
            catch (Exception ex)
            {
                if (string.IsNullOrEmpty(EventsJson))
                {
                    EventsJson = "[]";
                }
            }
        }
    }
}
