using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using MySql.Data.MySqlClient;

namespace EduFlow.Counselor.Backend
{
    #region Custom Exceptions (Syllabus: Exception Handling)

    public class CounselorException : Exception
    {
        public string ErrorCode { get; private set; }

        public CounselorException(string message, string errorCode = "COUNSELOR_ERR")
            : base(message)
        {
            ErrorCode = errorCode;
        }
    }

    public class CounselorRecordNotFoundException : CounselorException
    {
        public int RecordId { get; private set; }

        public CounselorRecordNotFoundException(string entityName, int recordId)
            : base(string.Format("{0} record with ID {1} was not found.", entityName, recordId), "RECORD_NOT_FOUND")
        {
            RecordId = recordId;
        }
    }

    #endregion

    #region Delegates, Events & Interfaces (Syllabus: OOP & Advanced C#)

    public class CounselorActionEventArgs : EventArgs
    {
        public int RecordId { get; set; }
        public string ActionType { get; set; }
        public string Summary { get; set; }
        public DateTime Timestamp { get; set; }

        public CounselorActionEventArgs(int recordId, string actionType, string summary)
        {
            RecordId = recordId;
            ActionType = actionType;
            Summary = summary;
            Timestamp = DateTime.Now;
        }
    }

    public delegate void CounselorActionEventHandler(object sender, CounselorActionEventArgs e);
    public delegate bool CounselorFilterPredicate<T>(T item);

    public interface ICounselorAuditable
    {
        void LogAction(string action, string description, string actorName);
        List<string> GetRecentAuditLogs(int count);
    }

    #endregion

    #region Counselor Repository (Syllabus: ADO.NET Connected & Disconnected, Collections, LINQ)

    public class CounselorRepository : ICounselorAuditable
    {
        private readonly string _connectionString;

        // Generic Collections
        private static readonly Stack<string> _auditStack = new Stack<string>();
        private static readonly Queue<int> _followupQueue = new Queue<int>();

        // Non-Generic Collections
        private static readonly Hashtable _statusCache = new Hashtable();
        private static readonly ArrayList _counselorTags = new ArrayList();

        public event CounselorActionEventHandler OnCounselingCompleted;
        public event CounselorActionEventHandler OnFollowupCompleted;

        public CounselorRepository()
        {
            var connSetting = ConfigurationManager.ConnectionStrings["EduCRMConnection"];
            _connectionString = connSetting != null
                ? connSetting.ConnectionString
                : "Server=localhost;Port=3306;Database=educrm;Uid=root;Pwd=;";

            if (_statusCache.Count == 0)
            {
                _statusCache["New"] = "badge-primary";
                _statusCache["Contacted"] = "badge-info";
                _statusCache["Qualified"] = "badge-success";
                _statusCache["Converted"] = "badge-success";
                _statusCache["Scheduled"] = "badge-primary";
                _statusCache["Completed"] = "badge-success";
                _statusCache["Pending"] = "badge-warning";
            }

            if (_counselorTags.Count == 0)
            {
                _counselorTags.Add("Admissions");
                _counselorTags.Add("Counseling");
                _counselorTags.Add("Follow-ups");
            }
        }

        public MySqlConnection GetConnection()
        {
            return new MySqlConnection(_connectionString);
        }

        // ADO.NET Connected Model
        public int ExecuteScalarInt(string query, params MySqlParameter[] parameters)
        {
            using (MySqlConnection conn = GetConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                object result = cmd.ExecuteScalar();
                return (result == null || result == DBNull.Value) ? 0 : Convert.ToInt32(result);
            }
        }

        public int ExecuteNonQuery(string query, params MySqlParameter[] parameters)
        {
            using (MySqlConnection conn = GetConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        // ADO.NET Disconnected Model
        public DataTable ExecuteDataTable(string query, params MySqlParameter[] parameters)
        {
            DataTable dt = new DataTable();
            using (MySqlConnection conn = GetConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                using (MySqlDataAdapter adapter = new MySqlDataAdapter(cmd))
                {
                    adapter.Fill(dt);
                }
            }
            return dt;
        }

        public DataSet ExecuteDataSet(string query, params MySqlParameter[] parameters)
        {
            DataSet ds = new DataSet();
            using (MySqlConnection conn = GetConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                using (MySqlDataAdapter adapter = new MySqlDataAdapter(cmd))
                {
                    adapter.Fill(ds);
                }
            }
            return ds;
        }

        public DataRow ExecuteSingleRow(string query, params MySqlParameter[] parameters)
        {
            DataTable dt = ExecuteDataTable(query, parameters);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        public DataView CreateFilteredDataView(DataTable table, string rowFilter, string sortExpression = "")
        {
            DataView dv = new DataView(table);
            if (!string.IsNullOrWhiteSpace(rowFilter))
                dv.RowFilter = rowFilter;
            if (!string.IsNullOrWhiteSpace(sortExpression))
                dv.Sort = sortExpression;
            return dv;
        }

        #region ICounselorAuditable Implementation

        public void LogAction(string action, string description, string actorName)
        {
            string entry = string.Format("[{0:HH:mm}] {1}: {2} ({3})", DateTime.Now, action, description, actorName);
            _auditStack.Push(entry);

            try
            {
                ExecuteNonQuery(
                    "INSERT INTO activity_logs (action, description, actor_name, actor_role) VALUES (@act, @desc, @actor, 'Counselor')",
                    new MySqlParameter("@act", action),
                    new MySqlParameter("@desc", description),
                    new MySqlParameter("@actor", actorName ?? "Counselor"));
            }
            catch
            {
                // Keep Stack<string> entry even if activity_logs table is unavailable
            }
        }

        public List<string> GetRecentAuditLogs(int count)
        {
            return _auditStack.Take(count).ToList();
        }

        #endregion

        #region Dashboard & Statistics (Dictionary<string, int>)

        public Dictionary<string, int> GetCounselorDashboardStats(int counselorId)
        {
            var stats = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);

            stats["AssignedInquiries"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM inquiries WHERE counselor_id = @cId",
                new MySqlParameter("@cId", counselorId));

            stats["ConvertedInquiries"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM inquiries WHERE counselor_id = @cId AND status = 'Converted'",
                new MySqlParameter("@cId", counselorId));

            stats["ScheduledCounseling"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM counseling_sessions WHERE counselor_id = @cId AND status = 'Scheduled'",
                new MySqlParameter("@cId", counselorId));

            stats["CompletedCounseling"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM counseling_sessions WHERE counselor_id = @cId AND status = 'Completed'",
                new MySqlParameter("@cId", counselorId));

            stats["PendingFollowups"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM followups WHERE counselor_id = @cId AND status = 'Pending'",
                new MySqlParameter("@cId", counselorId));

            stats["OverdueFollowups"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM followups WHERE counselor_id = @cId AND status = 'Pending' AND DATE(followup_date) < CURDATE()",
                new MySqlParameter("@cId", counselorId));

            stats["AssignedApplications"] = ExecuteScalarInt(
                "SELECT COUNT(*) FROM applications WHERE counselor_id = @cId",
                new MySqlParameter("@cId", counselorId));

            return stats;
        }

        #endregion

        #region Inquiries (Assigned to Counselor)

        public DataTable GetAssignedInquiries(int counselorId)
        {
            string sql = @"
                SELECT i.*,
                       CONCAT(i.first_name, ' ', i.last_name) AS full_name,
                       c.course_name,
                       c.course_code,
                       u.name AS counselor_name
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                WHERE i.counselor_id = @cId
                ORDER BY i.id DESC";

            return ExecuteDataTable(sql, new MySqlParameter("@cId", counselorId));
        }

        public DataRow GetInquiryById(int id)
        {
            string sql = @"
                SELECT i.*,
                       CONCAT(i.first_name, ' ', i.last_name) AS full_name,
                       c.course_name,
                       c.course_code,
                       u.name AS counselor_name,
                       u.email AS counselor_email,
                       u.phone AS counselor_phone
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                WHERE i.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(sql, new MySqlParameter("@id", id));
            if (row == null)
                throw new CounselorRecordNotFoundException("Inquiry", id);
            return row;
        }

        public int UpdateInquiryProgress(int inquiryId, string status, string priority, string notes, string actorName)
        {
            int rows = ExecuteNonQuery(
                "UPDATE inquiries SET status = @st, priority = @pr, notes = @notes WHERE id = @id",
                new MySqlParameter("@st", status),
                new MySqlParameter("@pr", priority),
                new MySqlParameter("@notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes),
                new MySqlParameter("@id", inquiryId));

            LogAction("Updated Inquiry", string.Format("Inquiry ID {0} status set to {1}.", inquiryId, status), actorName);
            return rows;
        }

        #endregion

        #region Counseling Sessions

        public DataTable GetAssignedCounselingSessions(int counselorId)
        {
            string sql = @"
                SELECT cs.*,
                       COALESCE(CONCAT(i.first_name, ' ', i.last_name), CONCAT(s.first_name, ' ', s.last_name), 'Student') AS student_name,
                       COALESCE(i.phone, s.phone, '') AS student_phone,
                       COALESCE(i.email, s.email, '') AS student_email,
                       COALESCE(c.course_name, 'General') AS course_name,
                       u.name AS counselor_name
                FROM counseling_sessions cs
                LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                LEFT JOIN students s ON cs.student_id = s.id
                LEFT JOIN courses c ON COALESCE(i.course_id, s.course_id) = c.id
                LEFT JOIN users u ON cs.counselor_id = u.id
                WHERE cs.counselor_id = @cId
                ORDER BY cs.session_date DESC, cs.id DESC";

            return ExecuteDataTable(sql, new MySqlParameter("@cId", counselorId));
        }

        public DataRow GetCounselingById(int id)
        {
            string sql = @"
                SELECT cs.*,
                       COALESCE(CONCAT(i.first_name, ' ', i.last_name), CONCAT(s.first_name, ' ', s.last_name), 'Student') AS student_name,
                       COALESCE(i.phone, s.phone, '') AS student_phone,
                       COALESCE(i.email, s.email, '') AS student_email,
                       COALESCE(c.course_name, 'General') AS course_name,
                       u.name AS counselor_name
                FROM counseling_sessions cs
                LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                LEFT JOIN students s ON cs.student_id = s.id
                LEFT JOIN courses c ON COALESCE(i.course_id, s.course_id) = c.id
                LEFT JOIN users u ON cs.counselor_id = u.id
                WHERE cs.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(sql, new MySqlParameter("@id", id));
            if (row == null)
                throw new CounselorRecordNotFoundException("Counseling Session", id);
            return row;
        }

        public static string NormalizeMode(string mode)
        {
            if (string.IsNullOrWhiteSpace(mode)) return "In Person";
            string m = mode.Trim();
            if (m.Equals("In-Person", StringComparison.OrdinalIgnoreCase) ||
                m.Equals("In Person", StringComparison.OrdinalIgnoreCase) ||
                m.Equals("Offline", StringComparison.OrdinalIgnoreCase))
                return "In Person";
            if (m.Equals("Online", StringComparison.OrdinalIgnoreCase))
                return "Online";
            if (m.Equals("Phone", StringComparison.OrdinalIgnoreCase) ||
                m.Equals("Phone Call", StringComparison.OrdinalIgnoreCase))
                return "Phone";
            if (m.Equals("Zoom", StringComparison.OrdinalIgnoreCase))
                return "Zoom";
            return m;
        }

        public int CreateCounselingSession(int inquiryId, int counselorId, DateTime sessionDate, string sessionTime, string mode, string meetingLink, string agenda, string actorName)
        {
            int nextId = ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) + 1 FROM counseling_sessions");
            string sessionNo = string.Format("COU-2026-{0:D3}", nextId);
            string safeMode = NormalizeMode(mode);

            int newId = ExecuteScalarInt(@"
                INSERT INTO counseling_sessions
                (session_no, inquiry_id, counselor_id, session_date, session_time, mode, meeting_link, agenda, status)
                VALUES (@no, @inqId, @cId, @sDate, @sTime, @mode, @link, @agenda, 'Scheduled');
                SELECT LAST_INSERT_ID();",
                new MySqlParameter("@no", sessionNo),
                new MySqlParameter("@inqId", inquiryId > 0 ? (object)inquiryId : DBNull.Value),
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@sDate", sessionDate.Date),
                new MySqlParameter("@sTime", string.IsNullOrWhiteSpace(sessionTime) ? "10:00:00" : sessionTime),
                new MySqlParameter("@mode", safeMode),
                new MySqlParameter("@link", string.IsNullOrWhiteSpace(meetingLink) ? (object)DBNull.Value : meetingLink),
                new MySqlParameter("@agenda", string.IsNullOrWhiteSpace(agenda) ? "Admission Counseling" : agenda));

            LogAction("Scheduled Counseling", string.Format("Session {0} scheduled for {1:dd MMM yyyy}.", sessionNo, sessionDate), actorName);
            return newId;
        }

        public int SaveCounselingNotes(int sessionId, string outcome, string status, string actorName)
        {
            int rows = ExecuteNonQuery(
                "UPDATE counseling_sessions SET outcome = @outcome, status = @status WHERE id = @id",
                new MySqlParameter("@outcome", outcome ?? string.Empty),
                new MySqlParameter("@status", string.IsNullOrWhiteSpace(status) ? "Completed" : status),
                new MySqlParameter("@id", sessionId));

            if (string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase) && OnCounselingCompleted != null)
            {
                OnCounselingCompleted(this, new CounselorActionEventArgs(sessionId, "CounselingCompleted", outcome));
            }

            LogAction("Updated Counseling Session", string.Format("Session ID {0} marked {1}.", sessionId, status), actorName);
            return rows;
        }

        #endregion

        #region Follow-ups (FIFO Queue<int> & ADO.NET)

        public DataTable GetAssignedFollowups(int counselorId)
        {
            string sql = @"
                SELECT f.*,
                       COALESCE(CONCAT(i.first_name, ' ', i.last_name), CONCAT(s.first_name, ' ', s.last_name), 'Student') AS contact_name,
                       COALESCE(i.phone, s.phone, '') AS contact_phone,
                       COALESCE(i.email, s.email, '') AS contact_email,
                       COALESCE(c.course_name, 'General') AS course_name,
                       u.name AS counselor_name
                FROM followups f
                LEFT JOIN inquiries i ON f.inquiry_id = i.id
                LEFT JOIN students s ON f.student_id = s.id
                LEFT JOIN courses c ON COALESCE(i.course_id, s.course_id) = c.id
                LEFT JOIN users u ON f.counselor_id = u.id
                WHERE f.counselor_id = @cId
                ORDER BY f.followup_date ASC, f.id DESC";

            DataTable dt = ExecuteDataTable(sql, new MySqlParameter("@cId", counselorId));

            _followupQueue.Clear();
            foreach (DataRow r in dt.Rows)
            {
                if (string.Equals(Convert.ToString(r["status"]), "Pending", StringComparison.OrdinalIgnoreCase))
                    _followupQueue.Enqueue(Convert.ToInt32(r["id"]));
            }

            return dt;
        }

        public DataRow GetFollowupById(int id)
        {
            string sql = @"
                SELECT f.*,
                       COALESCE(CONCAT(i.first_name, ' ', i.last_name), CONCAT(s.first_name, ' ', s.last_name), 'Student') AS student_name,
                       COALESCE(i.phone, s.phone, '') AS student_phone,
                       COALESCE(i.email, s.email, '') AS student_email,
                       COALESCE(c.course_name, 'General') AS course_name,
                       u.name AS counselor_name
                FROM followups f
                LEFT JOIN inquiries i ON f.inquiry_id = i.id
                LEFT JOIN students s ON f.student_id = s.id
                LEFT JOIN courses c ON COALESCE(i.course_id, s.course_id) = c.id
                LEFT JOIN users u ON f.counselor_id = u.id
                WHERE f.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(sql, new MySqlParameter("@id", id));
            if (row == null)
                throw new CounselorRecordNotFoundException("Follow-up", id);
            return row;
        }

        public int CreateFollowup(int inquiryId, int counselorId, string followupType, string subject, string description, DateTime followupDate, string priority, string actorName)
        {
            int newId = ExecuteScalarInt(@"
                INSERT INTO followups
                (inquiry_id, counselor_id, followup_type, subject, description, followup_date, priority, status)
                VALUES (@inqId, @cId, @fType, @subj, @desc, @fDate, @prio, 'Pending');
                SELECT LAST_INSERT_ID();",
                new MySqlParameter("@inqId", inquiryId > 0 ? (object)inquiryId : DBNull.Value),
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@fType", string.IsNullOrWhiteSpace(followupType) ? "Phone Call" : followupType),
                new MySqlParameter("@subj", subject),
                new MySqlParameter("@desc", description ?? string.Empty),
                new MySqlParameter("@fDate", followupDate),
                new MySqlParameter("@prio", string.IsNullOrWhiteSpace(priority) ? "Medium" : priority));

            _followupQueue.Enqueue(newId);
            LogAction("Scheduled Follow-up", string.Format("Follow-up '{0}' scheduled for {1:dd MMM yyyy}.", subject, followupDate), actorName);
            return newId;
        }

        public int UpdateFollowupStatus(int followupId, string status, string outcome, string actorName)
        {
            int rows = ExecuteNonQuery(
                "UPDATE followups SET status = @st, outcome = @out WHERE id = @id",
                new MySqlParameter("@st", status),
                new MySqlParameter("@out", string.IsNullOrWhiteSpace(outcome) ? (object)DBNull.Value : outcome),
                new MySqlParameter("@id", followupId));

            if (string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase) && OnFollowupCompleted != null)
            {
                OnFollowupCompleted(this, new CounselorActionEventArgs(followupId, "FollowupCompleted", outcome));
            }

            LogAction("Updated Follow-up", string.Format("Follow-up ID {0} marked {1}.", followupId, status), actorName);
            return rows;
        }

        #endregion

        #region Applications (Assigned to Counselor)

        public DataTable GetAssignedApplications(int counselorId)
        {
            string sql = @"
                SELECT a.*,
                       CONCAT(i.first_name, ' ', i.last_name) AS applicant_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       c.course_name,
                       c.course_code,
                       c.tuition_fee,
                       u.name AS counselor_name,
                       (SELECT COUNT(*) FROM documents d WHERE d.application_id = a.id AND d.verification_status = 'Verified') AS verified_docs,
                       (SELECT COUNT(*) FROM documents d WHERE d.application_id = a.id) AS total_docs
                FROM applications a
                INNER JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                WHERE a.counselor_id = @cId OR i.counselor_id = @cId
                ORDER BY a.id DESC";

            return ExecuteDataTable(sql, new MySqlParameter("@cId", counselorId));
        }

        public DataRow GetApplicationByInquiryId(int inquiryId)
        {
            return ExecuteSingleRow(
                "SELECT id, application_no, status FROM applications WHERE inquiry_id = @inqId ORDER BY id DESC LIMIT 1",
                new MySqlParameter("@inqId", inquiryId));
        }

        public DataRow GetApplicationById(int id)
        {
            string sql = @"
                SELECT a.*,
                       CONCAT(i.first_name, ' ', i.last_name) AS applicant_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       i.city AS applicant_city,
                       i.previous_qualification,
                       i.created_at AS inquiry_created_at,
                       c.course_name,
                       c.course_code,
                       c.tuition_fee,
                       c.duration,
                       u.name AS counselor_name
                FROM applications a
                INNER JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                WHERE a.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(sql, new MySqlParameter("@id", id));
            if (row == null)
                throw new CounselorRecordNotFoundException("Application", id);
            return row;
        }

        public int CreateApplicationFromInquiry(int inquiryId, int courseId, int counselorId, string remarks, string actorName)
        {
            DataRow existing = GetApplicationByInquiryId(inquiryId);
            if (existing != null)
            {
                return Convert.ToInt32(existing["id"]);
            }

            int nextId = ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) + 1 FROM applications");
            string appNo = string.Format("APP-2026-{0:D3}", nextId);

            int newAppId = ExecuteScalarInt(@"
                INSERT INTO applications
                (application_no, inquiry_id, course_id, counselor_id, application_date, status, remarks)
                VALUES (@no, @inqId, @courseId, @cId, @appDate, 'Submitted', @remarks);
                SELECT LAST_INSERT_ID();",
                new MySqlParameter("@no", appNo),
                new MySqlParameter("@inqId", inquiryId),
                new MySqlParameter("@courseId", courseId),
                new MySqlParameter("@cId", counselorId > 0 ? (object)counselorId : DBNull.Value),
                new MySqlParameter("@appDate", DateTime.Today.ToString("yyyy-MM-dd")),
                new MySqlParameter("@remarks", string.IsNullOrWhiteSpace(remarks) ? "Converted by counselor after counseling." : remarks));

            ExecuteNonQuery(
                "UPDATE inquiries SET status = 'Converted', course_id = @courseId WHERE id = @inqId",
                new MySqlParameter("@courseId", courseId),
                new MySqlParameter("@inqId", inquiryId));

            LogAction("Converted Inquiry to Application", string.Format("Application {0} submitted for Inquiry ID {1}.", appNo, inquiryId), actorName);
            return newAppId;
        }

        public DataTable GetApplicationDocuments(int appId)
        {
            return ExecuteDataTable(@"
                SELECT d.*, u.name AS verified_by_name
                FROM documents d
                LEFT JOIN users u ON d.verified_by = u.id
                WHERE d.application_id = @appId
                ORDER BY d.id ASC",
                new MySqlParameter("@appId", appId));
        }

        public int InsertApplicationDocument(int appId, string docName, string filePath, string status, string remarks)
        {
            return ExecuteNonQuery(@"
                INSERT INTO documents (application_id, document_name, file_path, verification_status, verified_by, remarks)
                VALUES (@appId, @name, @path, @status, NULL, @remarks)",
                new MySqlParameter("@appId", appId),
                new MySqlParameter("@name", docName),
                new MySqlParameter("@path", string.IsNullOrWhiteSpace(filePath) ? "~/Uploads/Documents/" + docName.Replace(" ", "_") + ".pdf" : filePath),
                new MySqlParameter("@status", string.IsNullOrWhiteSpace(status) ? "Pending" : status),
                new MySqlParameter("@remarks", string.IsNullOrWhiteSpace(remarks) ? "Uploaded by Counselor" : remarks));
        }

        public int RequestMissingDocument(int appId, int counselorId, string docName, string note, string actorName)
        {
            DataRow app = GetApplicationById(appId);
            int inquiryId = Convert.ToInt32(app["inquiry_id"]);
            string msg = string.IsNullOrWhiteSpace(note)
                ? string.Format("Requested missing document: {0}", docName)
                : string.Format("Missing document ({0}): {1}", docName, note);

            int fId = CreateFollowup(inquiryId, counselorId, "Email", "Document Request: " + docName, msg, DateTime.Now.AddDays(1), "High", actorName);
            ExecuteNonQuery("UPDATE applications SET status = 'Document Verification', remarks = @rm WHERE id = @id AND status IN ('Submitted', 'Under Review')",
                new MySqlParameter("@rm", msg),
                new MySqlParameter("@id", appId));

            return fId;
        }

        public DataTable GetApplicationActivityTimeline(int appId)
        {
            DataTable timeline = new DataTable();
            timeline.Columns.Add("Title", typeof(string));
            timeline.Columns.Add("Description", typeof(string));
            timeline.Columns.Add("DateLabel", typeof(string));
            timeline.Columns.Add("BadgeClass", typeof(string));
            timeline.Columns.Add("IconClass", typeof(string));
            timeline.Columns.Add("EventDate", typeof(DateTime));

            DataRow app = GetApplicationById(appId);
            int inquiryId = Convert.ToInt32(app["inquiry_id"]);

            DateTime inqDate = app["inquiry_created_at"] != DBNull.Value ? Convert.ToDateTime(app["inquiry_created_at"]) : DateTime.Today;
            timeline.Rows.Add("Inquiry Created",
                string.Format("Inquiry recorded for {0}", app["course_name"]),
                inqDate.ToString("dd MMM yyyy"), "bg-primary text-white", "fas fa-file-alt", inqDate);

            if (app["counselor_name"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(app["counselor_name"])))
            {
                timeline.Rows.Add("Counselor Assigned",
                    string.Format("Assigned to {0}", app["counselor_name"]),
                    inqDate.ToString("dd MMM yyyy"), "bg-info text-white", "fas fa-user-check", inqDate.AddMinutes(1));
            }

            DataTable sessions = ExecuteDataTable(
                "SELECT session_date, mode, status, outcome FROM counseling_sessions WHERE inquiry_id = @id ORDER BY session_date ASC",
                new MySqlParameter("@id", inquiryId));
            foreach (DataRow cs in sessions.Rows)
            {
                DateTime sd = cs["session_date"] != DBNull.Value ? Convert.ToDateTime(cs["session_date"]) : DateTime.Today;
                string st = Convert.ToString(cs["status"]);
                timeline.Rows.Add("Counseling: " + st,
                    string.Format("{0} session — {1}", cs["mode"], string.IsNullOrWhiteSpace(Convert.ToString(cs["outcome"])) ? "Scheduled" : cs["outcome"]),
                    sd.ToString("dd MMM yyyy"), st == "Completed" ? "bg-success text-white" : "bg-warning text-dark", "fas fa-user-tie", sd);
            }

            DataTable fups = ExecuteDataTable(
                "SELECT followup_date, followup_type, subject, status FROM followups WHERE inquiry_id = @id ORDER BY followup_date ASC",
                new MySqlParameter("@id", inquiryId));
            foreach (DataRow f in fups.Rows)
            {
                DateTime fd = f["followup_date"] != DBNull.Value ? Convert.ToDateTime(f["followup_date"]) : DateTime.Today;
                string fst = Convert.ToString(f["status"]);
                timeline.Rows.Add("Follow-up (" + fst + ")",
                    string.Format("{0}: {1}", f["followup_type"], f["subject"]),
                    fd.ToString("dd MMM yyyy"), fst == "Completed" ? "bg-primary text-white" : "bg-secondary text-white", "fas fa-phone-alt", fd);
            }

            DateTime appDate = app["application_date"] != DBNull.Value ? Convert.ToDateTime(app["application_date"]) : DateTime.Today;
            timeline.Rows.Add("Application Submitted",
                string.Format("#{0} — Status: {1}", app["application_no"], app["status"]),
                appDate.ToString("dd MMM yyyy"), "bg-success text-white", "fas fa-paper-plane", appDate.AddHours(12));

            DataTable docs = GetApplicationDocuments(appId);
            if (docs.Rows.Count > 0)
            {
                int verified = 0;
                foreach (DataRow d in docs.Rows)
                    if (string.Equals(Convert.ToString(d["verification_status"]), "Verified", StringComparison.OrdinalIgnoreCase)) verified++;

                timeline.Rows.Add("Documents Status",
                    string.Format("{0} of {1} documents verified", verified, docs.Rows.Count),
                    appDate.ToString("dd MMM yyyy"), verified == docs.Rows.Count ? "bg-success text-white" : "bg-warning text-dark", "fas fa-check-double", appDate.AddHours(13));
            }

            DataView dv = timeline.DefaultView;
            dv.Sort = "EventDate ASC";
            return dv.ToTable();
        }

        public DataTable GetCourseWiseSummary(int counselorId)
        {
            return ExecuteDataTable(@"
                SELECT COALESCE(c.course_name, 'Unassigned Course') AS course_name,
                       COUNT(DISTINCT i.id) AS total_inquiries,
                       SUM(CASE WHEN i.status = 'Converted' THEN 1 ELSE 0 END) AS converted_inquiries,
                       (SELECT COUNT(*) FROM applications a WHERE a.course_id = c.id AND a.counselor_id = @cId) AS total_applications
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                WHERE i.counselor_id = @cId
                GROUP BY c.id, c.course_name
                ORDER BY total_inquiries DESC",
                new MySqlParameter("@cId", counselorId));
        }

        #endregion

        #region Courses & Profile

        public DataTable GetCoursesDropdown()
        {
            return ExecuteDataTable("SELECT id, course_name, course_code, tuition_fee FROM courses ORDER BY course_name ASC");
        }

        private static bool _userColumnsEnsured = false;
        private void EnsureUserProfileColumns()
        {
            if (_userColumnsEnsured) return;
            try
            {
                string[] cols = new[] {
                    "ALTER TABLE users ADD COLUMN gender VARCHAR(20) NULL",
                    "ALTER TABLE users ADD COLUMN dob DATE NULL",
                    "ALTER TABLE users ADD COLUMN address VARCHAR(255) NULL",
                    "ALTER TABLE users ADD COLUMN bio TEXT NULL"
                };
                foreach (var colSql in cols)
                {
                    try { ExecuteNonQuery(colSql); } catch { }
                }
                _userColumnsEnsured = true;
            }
            catch { }
        }

        public DataRow GetUserById(int userId)
        {
            EnsureUserProfileColumns();
            return ExecuteSingleRow(@"
                SELECT u.*, r.role_name
                FROM users u
                LEFT JOIN roles r ON u.role_id = r.id
                WHERE u.id = @id LIMIT 1",
                new MySqlParameter("@id", userId));
        }

        public int UpdateUserProfile(int userId, string name, string email, string phone, string gender, DateTime? dob, string address, string bio)
        {
            EnsureUserProfileColumns();
            return ExecuteNonQuery(@"
                UPDATE users
                SET name = @name,
                    email = @email,
                    phone = @phone,
                    gender = @gender,
                    dob = @dob,
                    address = @address,
                    bio = @bio
                WHERE id = @id",
                new MySqlParameter("@name", name),
                new MySqlParameter("@email", email),
                new MySqlParameter("@phone", phone ?? string.Empty),
                new MySqlParameter("@gender", (object)gender ?? DBNull.Value),
                new MySqlParameter("@dob", dob.HasValue ? (object)dob.Value.Date : DBNull.Value),
                new MySqlParameter("@address", (object)address ?? DBNull.Value),
                new MySqlParameter("@bio", (object)bio ?? DBNull.Value),
                new MySqlParameter("@id", userId));
        }

        #endregion

        #region Unified Calendar Events (Counseling & Follow-ups)

        public List<CounselorCalendarEventDto> GetUnifiedCalendarEvents(int? counselorId = null)
        {
            List<CounselorCalendarEventDto> list = new List<CounselorCalendarEventDto>();

            // 1. Counseling Sessions
            try
            {
                string csSql = @"
                    SELECT cs.id, cs.session_no, cs.session_date, cs.session_time, cs.mode, cs.meeting_link, cs.agenda, cs.outcome, cs.status,
                           cs.counselor_id, u.name AS counselor_name,
                           CONCAT(COALESCE(i.first_name, s.first_name, 'Student'), ' ', COALESCE(i.last_name, s.last_name, '')) AS student_name,
                           COALESCE(i.phone, s.phone, '') AS student_phone,
                           COALESCE(i.email, s.email, '') AS student_email,
                           COALESCE(c.course_name, 'General Counseling') AS course_name
                    FROM counseling_sessions cs
                    LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                    LEFT JOIN students s ON cs.student_id = s.id
                    LEFT JOIN courses c ON COALESCE(i.course_id, s.course_id) = c.id
                    LEFT JOIN users u ON cs.counselor_id = u.id
                    WHERE 1=1";

                if (counselorId.HasValue && counselorId.Value > 0)
                {
                    csSql += " AND cs.counselor_id = " + counselorId.Value;
                }
                csSql += " ORDER BY cs.session_date ASC, cs.session_time ASC";

                DataTable dtCS = ExecuteDataTable(csSql);
                foreach (DataRow r in dtCS.Rows)
                {
                    DateTime sDate = r["session_date"] != DBNull.Value ? Convert.ToDateTime(r["session_date"]) : DateTime.Today;
                    string timeStr = "10:00 AM";
                    if (r["session_time"] != DBNull.Value)
                    {
                        TimeSpan ts = (TimeSpan)r["session_time"];
                        timeStr = DateTime.Today.Add(ts).ToString("hh:mm tt");
                    }

                    string status = Convert.ToString(r["status"]);
                    string colorClass = "counseling";
                    if (string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase))
                        colorClass = "completed";
                    else if (string.Equals(status, "Cancelled", StringComparison.OrdinalIgnoreCase) || string.Equals(status, "No Show", StringComparison.OrdinalIgnoreCase))
                        colorClass = "cancelled";
                    else
                        colorClass = "scheduled";

                    list.Add(new CounselorCalendarEventDto
                    {
                        Id = Convert.ToInt32(r["id"]),
                        EventType = "counseling",
                        EventTypeLabel = "Counseling Session",
                        EventNo = Convert.ToString(r["session_no"]),
                        StudentName = Convert.ToString(r["student_name"]).Trim(),
                        StudentPhone = Convert.ToString(r["student_phone"]),
                        StudentEmail = Convert.ToString(r["student_email"]),
                        CourseName = Convert.ToString(r["course_name"]),
                        CounselorId = r["counselor_id"] != DBNull.Value ? Convert.ToInt32(r["counselor_id"]) : 0,
                        CounselorName = Convert.ToString(r["counselor_name"]),
                        EventDate = sDate.ToString("yyyy-MM-dd"),
                        EventTime = timeStr,
                        Mode = Convert.ToString(r["mode"]),
                        Status = string.IsNullOrWhiteSpace(status) ? "Scheduled" : status,
                        Priority = "Normal",
                        Agenda = Convert.ToString(r["agenda"]),
                        MeetingLink = Convert.ToString(r["meeting_link"]),
                        Outcome = Convert.ToString(r["outcome"]),
                        DetailsUrl = VirtualPathUtility.ToAbsolute("~/Counselor/Counseling_Details.aspx?id=" + r["id"]),
                        ColorClass = colorClass
                    });
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[Error in Counselor GetUnifiedCalendarEvents CS] " + ex.Message);
            }

            // 2. Follow-ups
            try
            {
                string fupSql = @"
                    SELECT f.id, f.subject, f.description, f.followup_date, f.followup_type, f.priority, f.status, f.outcome,
                           f.counselor_id, u.name AS counselor_name,
                           CONCAT(COALESCE(i.first_name, s.first_name, 'Student'), ' ', COALESCE(i.last_name, s.last_name, '')) AS student_name,
                           COALESCE(i.phone, s.phone, '') AS student_phone,
                           COALESCE(i.email, s.email, '') AS student_email,
                           COALESCE(c.course_name, 'General Follow-up') AS course_name
                    FROM followups f
                    LEFT JOIN inquiries i ON f.inquiry_id = i.id
                    LEFT JOIN students s ON f.student_id = s.id
                    LEFT JOIN courses c ON COALESCE(i.course_id, s.course_id) = c.id
                    LEFT JOIN users u ON f.counselor_id = u.id
                    WHERE 1=1";

                if (counselorId.HasValue && counselorId.Value > 0)
                {
                    fupSql += " AND f.counselor_id = " + counselorId.Value;
                }
                fupSql += " ORDER BY f.followup_date ASC";

                DataTable dtFup = ExecuteDataTable(fupSql);
                foreach (DataRow r in dtFup.Rows)
                {
                    DateTime fDate = r["followup_date"] != DBNull.Value ? Convert.ToDateTime(r["followup_date"]) : DateTime.Today;
                    string status = Convert.ToString(r["status"]);
                    string colorClass = "followup";
                    if (string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase))
                        colorClass = "completed";
                    else if (fDate.Date < DateTime.Today && !string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase))
                        colorClass = "overdue";
                    else
                        colorClass = "pending";

                    list.Add(new CounselorCalendarEventDto
                    {
                        Id = Convert.ToInt32(r["id"]),
                        EventType = "followup",
                        EventTypeLabel = "Follow-up",
                        EventNo = "FUP-" + r["id"],
                        StudentName = Convert.ToString(r["student_name"]).Trim(),
                        StudentPhone = Convert.ToString(r["student_phone"]),
                        StudentEmail = Convert.ToString(r["student_email"]),
                        CourseName = Convert.ToString(r["course_name"]),
                        CounselorId = r["counselor_id"] != DBNull.Value ? Convert.ToInt32(r["counselor_id"]) : 0,
                        CounselorName = Convert.ToString(r["counselor_name"]),
                        EventDate = fDate.ToString("yyyy-MM-dd"),
                        EventTime = fDate.ToString("hh:mm tt"),
                        Mode = Convert.ToString(r["followup_type"]),
                        Status = string.IsNullOrWhiteSpace(status) ? "Pending" : status,
                        Priority = Convert.ToString(r["priority"]),
                        Agenda = string.IsNullOrWhiteSpace(Convert.ToString(r["description"])) ? Convert.ToString(r["subject"]) : Convert.ToString(r["description"]),
                        MeetingLink = string.Empty,
                        Outcome = Convert.ToString(r["outcome"]),
                        DetailsUrl = VirtualPathUtility.ToAbsolute("~/Counselor/Followups.aspx"),
                        ColorClass = colorClass
                    });
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[Error in Counselor GetUnifiedCalendarEvents FUP] " + ex.Message);
            }

            return list;
        }

        #endregion
    }

    [Serializable]
    public class CounselorCalendarEventDto
    {
        public int Id { get; set; }
        public string EventType { get; set; }
        public string EventTypeLabel { get; set; }
        public string EventNo { get; set; }
        public string StudentName { get; set; }
        public string StudentPhone { get; set; }
        public string StudentEmail { get; set; }
        public string CourseName { get; set; }
        public int CounselorId { get; set; }
        public string CounselorName { get; set; }
        public string EventDate { get; set; }
        public string EventTime { get; set; }
        public string Mode { get; set; }
        public string Status { get; set; }
        public string Priority { get; set; }
        public string Agenda { get; set; }
        public string MeetingLink { get; set; }
        public string Outcome { get; set; }
        public string DetailsUrl { get; set; }
        public string ColorClass { get; set; }
    }

    #endregion

    #region Base Page Class (Syllabus: OOP Inheritance & State Management)

    public class CounselorBasePage : Page
    {
        private CounselorRepository _repo;

        protected CounselorRepository Repo
        {
            get
            {
                if (_repo == null)
                    _repo = new CounselorRepository();
                return _repo;
            }
        }

        protected int CurrentCounselorId
        {
            get { return Session["UserId"] != null ? Convert.ToInt32(Session["UserId"]) : 0; }
        }

        protected string CurrentCounselorName
        {
            get { return Session["UserName"] != null ? Session["UserName"].ToString() : "Counselor"; }
        }

        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
            EnsureAuthenticated();
        }

        protected void EnsureAuthenticated()
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Authentication/Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected int GetQueryId(string key = "id")
        {
            int id;
            return int.TryParse(Request.QueryString[key], out id) ? id : 0;
        }

        protected string GetInitials(object nameObj)
        {
            string name = Convert.ToString(nameObj ?? "").Trim();
            if (string.IsNullOrEmpty(name)) return "ST";
            string[] parts = name.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length == 1) return parts[0].Substring(0, 1).ToUpperInvariant();
            return (parts[0].Substring(0, 1) + parts[parts.Length - 1].Substring(0, 1)).ToUpperInvariant();
        }

        protected string FormatDate(object dateObj, string format = "dd MMM yyyy")
        {
            if (dateObj == null || dateObj == DBNull.Value) return "—";
            DateTime dt;
            return DateTime.TryParse(Convert.ToString(dateObj), out dt) ? dt.ToString(format) : "—";
        }

        protected void ShowAlert(string message, bool isSuccess = true)
        {
            string safe = HttpUtility.JavaScriptStringEncode(message ?? string.Empty);
            ClientScript.RegisterStartupScript(GetType(), "alertMsg_" + Guid.NewGuid().ToString("N"),
                string.Format("alert('{0}');", safe), true);
        }

        protected void LogError(string context, Exception ex)
        {
            System.Diagnostics.Trace.WriteLine(string.Format("[Counselor Error - {0}] {1}", context, ex != null ? ex.Message : ""));
        }
    }

    #endregion
}
