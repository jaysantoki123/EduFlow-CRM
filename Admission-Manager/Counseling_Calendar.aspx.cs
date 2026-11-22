using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using EduFlow.Admission_Manager.Backend;
using Newtonsoft.Json;

namespace EduFlow.Admission_Manager
{
    public partial class Counseling_Calendar : AdmissionManagerBasePage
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
                // Disconnected Model: Retrieve all counseling sessions and follow-ups
                List<CalendarEventDto> events = Repo.GetUnifiedCalendarEvents();
                EventsJson = JsonConvert.SerializeObject(events);

                int totalEvents = events.Count;
                int totalCounseling = events.Count(ev => ev.EventType == "counseling");
                int totalFollowups = events.Count(ev => ev.EventType == "followup");

                litTotalEvents.Text = totalEvents.ToString();
                litTotalEventsSidebar.Text = totalEvents.ToString();
                litTotalCounseling.Text = totalCounseling.ToString();
                litTotalFollowups.Text = totalFollowups.ToString();

                // Today's events (both counseling & follow-ups)
                DateTime today = DateTime.Today;
                string todayStr = today.ToString("yyyy-MM-dd");
                var todayEvents = events.Where(ev => ev.EventDate == todayStr)
                                        .OrderBy(ev => ev.EventTime)
                                        .ToList();

                litTodayCount.Text = todayEvents.Count.ToString();
                rptTodaySessions.DataSource = todayEvents;
                rptTodaySessions.DataBind();

                // Counselor statistics with both counseling & follow-up counts
                DataTable dtCounselors = Repo.GetAllCounselors();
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
                LogError("Counseling_Calendar.LoadCalendarData", ex);
                if (string.IsNullOrEmpty(EventsJson))
                {
                    EventsJson = "[]";
                }
            }
        }
    }
}
