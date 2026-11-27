using System;
using System.Collections.Generic;
using System.Data;
using System.Web.Script.Serialization;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class Followup_Calendar : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        public DataTable FollowupsData { get; private set; }
        public string FollowupsJson { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    FollowupsData = _crmRepo.GetFollowups();
                    var list = new List<object>();
                    foreach (DataRow r in FollowupsData.Rows)
                    {
                        DateTime dt;
                        string dateStr = (r["followup_date"] != DBNull.Value && DateTime.TryParse(r["followup_date"].ToString(), out dt))
                            ? dt.ToString("yyyy-MM-dd")
                            : DateTime.Today.ToString("yyyy-MM-dd");
                        string timeStr = (r["followup_date"] != DBNull.Value && DateTime.TryParse(r["followup_date"].ToString(), out dt))
                            ? dt.ToString("hh:mm tt")
                            : "10:00 AM";

                        list.Add(new
                        {
                            id = r["id"],
                            name = Convert.ToString(r["contact_name"] ?? "Contact").Trim(),
                            type = Convert.ToString(r["followup_type"] ?? "Phone Call"),
                            subject = Convert.ToString(r["subject"] ?? ""),
                            status = Convert.ToString(r["status"] ?? "Pending"),
                            date = dateStr,
                            time = timeStr
                        });
                    }
                    FollowupsJson = new JavaScriptSerializer().Serialize(list);
                }
                catch (Exception)
                {
                    FollowupsData = new DataTable();
                    FollowupsJson = "[]";
                }
            }
        }
    }
}
