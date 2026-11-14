using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.UI;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager.Backend
{
    #region Custom Exceptions (Syllabus: Advanced C# - Exception Handling)

    /// <summary>
    /// Base custom exception for Admission Manager module.
    /// Demonstrates custom exception hierarchy and inheritance.
    /// </summary>
    public class AdmissionException : Exception
    {
        public AdmissionException() : base("An error occurred in the Admission Manager module.") { }
        public AdmissionException(string message) : base(message) { }
        public AdmissionException(string message, Exception innerException) : base(message, innerException) { }
    }

    /// <summary>
    /// Thrown when admission or application validation fails.
    /// </summary>
    public class AdmissionValidationException : AdmissionException
    {
        public string FieldName { get; private set; }

        public AdmissionValidationException(string fieldName, string message)
            : base(string.Format("Validation error on '{0}': {1}", fieldName, message))
        {
            this.FieldName = fieldName;
        }
    }

    /// <summary>
    /// Thrown when an expected entity record is not found in the database.
    /// </summary>
    public class AdmissionRecordNotFoundException : AdmissionException
    {
        public int RecordId { get; private set; }
        public string EntityName { get; private set; }

        public AdmissionRecordNotFoundException(string entityName, int recordId)
            : base(string.Format("{0} with ID {1} was not found.", entityName, recordId))
        {
            this.EntityName = entityName;
            this.RecordId = recordId;
        }
    }

    #endregion

    #region Delegates and Event Arguments (Syllabus: Advanced C# - Delegates and Events)

    /// <summary>
    /// Event arguments for admission status changes.
    /// </summary>
    public class AdmissionStatusEventArgs : EventArgs
    {
        public int ApplicationId { get; set; }
        public string ApplicationNo { get; set; }
        public string ApplicantName { get; set; }
        public string OldStatus { get; set; }
        public string NewStatus { get; set; }
        public string Remarks { get; set; }
        public DateTime Timestamp { get; set; }

        public AdmissionStatusEventArgs(int applicationId, string applicationNo, string applicantName, string oldStatus, string newStatus, string remarks)
        {
            this.ApplicationId = applicationId;
            this.ApplicationNo = applicationNo;
            this.ApplicantName = applicantName;
            this.OldStatus = oldStatus;
            this.NewStatus = newStatus;
            this.Remarks = remarks;
            this.Timestamp = DateTime.Now;
        }
    }

    // Custom Delegate declarations
    public delegate void AdmissionStatusChangedEventHandler(object sender, AdmissionStatusEventArgs e);
    public delegate bool AdmissionFilterPredicate<T>(T item);
    public delegate string DataFormatterDelegate(object value);

    #endregion

    #region Entity Models (Syllabus: Language Basics - Classes, Access Specifiers, Properties)

    public class InquiryModel
    {
        public int Id { get; set; }
        public string InquiryNo { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string FullName { get { return string.Format("{0} {1}", FirstName, LastName).Trim(); } }
        public string Email { get; set; }
        public string Phone { get; set; }
        public DateTime? DateOfBirth { get; set; }
        public string Gender { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public string PreviousQualification { get; set; }
        public string PreviousInstitution { get; set; }
        public int? CourseId { get; set; }
        public string CourseName { get; set; }
        public string InquirySource { get; set; }
        public string Priority { get; set; }
        public string Status { get; set; }
        public int? CounselorId { get; set; }
        public string CounselorName { get; set; }
        public string Notes { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class ApplicationModel
    {
        public int Id { get; set; }
        public string ApplicationNo { get; set; }
        public int InquiryId { get; set; }
        public string ApplicantName { get; set; }
        public string ApplicantEmail { get; set; }
        public string ApplicantPhone { get; set; }
        public int CourseId { get; set; }
        public string CourseName { get; set; }
        public int? CounselorId { get; set; }
        public string CounselorName { get; set; }
        public DateTime ApplicationDate { get; set; }
        public string Status { get; set; }
        public string Remarks { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class StudentModel
    {
        public int Id { get; set; }
        public string StudentNo { get; set; }
        public int? ApplicationId { get; set; }
        public int? CourseId { get; set; }
        public string CourseName { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string FullName { get { return string.Format("{0} {1}", FirstName, LastName).Trim(); } }
        public string Email { get; set; }
        public string Phone { get; set; }
        public DateTime? DateOfBirth { get; set; }
        public string Gender { get; set; }
        public string Address { get; set; }
        public DateTime AdmissionDate { get; set; }
        public string BatchName { get; set; }
        public string Status { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CounselingModel
    {
        public int Id { get; set; }
        public string SessionNo { get; set; }
        public int? InquiryId { get; set; }
        public int? StudentId { get; set; }
        public string StudentName { get; set; }
        public string StudentPhone { get; set; }
        public string StudentEmail { get; set; }
        public int CounselorId { get; set; }
        public string CounselorName { get; set; }
        public DateTime SessionDate { get; set; }
        public TimeSpan? SessionTime { get; set; }
        public string Mode { get; set; }
        public string MeetingLink { get; set; }
        public string Agenda { get; set; }
        public string Outcome { get; set; }
        public string Status { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CounselingSessionModel : CounselingModel
    {
        public new string SessionTime { get; set; }
    }

    public class FollowupModel
    {
        public int Id { get; set; }
        public int? InquiryId { get; set; }
        public int? StudentId { get; set; }
        public string ContactName { get; set; }
        public string ContactPhone { get; set; }
        public string ContactEmail { get; set; }
        public int CounselorId { get; set; }
        public string CounselorName { get; set; }
        public string FollowupType { get; set; }
        public string Subject { get; set; }
        public string Description { get; set; }
        public DateTime FollowupDate { get; set; }
        public string Priority { get; set; }
        public string Status { get; set; }
        public string Outcome { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class DocumentModel
    {
        public int Id { get; set; }
        public int ApplicationId { get; set; }
        public string DocumentName { get; set; }
        public string FilePath { get; set; }
        public string VerificationStatus { get; set; }
        public DateTime UploadedAt { get; set; }
        public int? VerifiedBy { get; set; }
        public string VerifiedByName { get; set; }
        public string Remarks { get; set; }
    }

    public class CourseModel
    {
        public int Id { get; set; }
        public string CourseName { get; set; }
        public string CourseCode { get; set; }
        public string Department { get; set; }
        public string Level { get; set; }
        public string Mode { get; set; }
        public string Duration { get; set; }
        public int? TotalSemesters { get; set; }
        public int? TotalSeats { get; set; }
        public decimal? TuitionFee { get; set; }
        public decimal? RegistrationFee { get; set; }
        public decimal? OtherCharges { get; set; }
        public string ScholarshipTypes { get; set; }
        public string MinQualification { get; set; }
        public decimal? MinPercentage { get; set; }
        public string EntranceExam { get; set; }
        public string Accreditation { get; set; }
        public string Highlights { get; set; }
        public string Description { get; set; }
        public string Status { get; set; }
    }

    #endregion

    #region Interfaces & Multiple Interface Inheritance (Syllabus: Advanced C# - Interfaces)

    public interface IAdmissionOperations
    {
        DataTable GetAllInquiries();
        DataRow GetInquiryById(int id);
        int SaveInquiry(InquiryModel inquiry);
        int DeleteInquiry(int id);

        DataTable GetAllApplications();
        DataRow GetApplicationById(int id);
        int SaveApplication(ApplicationModel app);
        bool ApproveApplication(int applicationId, string decision, string remarks, int? counselorId, out string errorMessage);

        DataTable GetAllStudents();
        DataRow GetStudentById(int id);

        DataTable GetAllCourses();
        DataRow GetCourseById(int id);
    }

    public interface IAdmissionReporter
    {
        Dictionary<string, int> GetDashboardStats();
        DataTable GetInquiriesReport(DateTime? fromDate, DateTime? toDate, string courseId, string status);
        DataTable GetAdmissionsReport(DateTime? fromDate, DateTime? toDate, string courseId, string status);
    }

    public interface IAuditable
    {
        void LogAction(string actionTitle, string details, string performedBy);
        List<string> GetRecentAuditLogs(int count);
    }

    /// <summary>
    /// Demonstrates Multiple Interface Inheritance as per syllabus.
    /// </summary>
    public interface IAdmissionManagerService : IAdmissionOperations, IAdmissionReporter, IAuditable
    {
    }

    #endregion

    #region Abstract Base Repository (Syllabus: OOP - Abstraction, Encapsulation, Polymorphism)

    /// <summary>
    /// Base repository for ADO.NET Connected and Disconnected operations.
    /// Demonstrates Keywords: abstract, virtual, override, base, this, static, sealed.
    /// </summary>
    public abstract class AdmissionRepositoryBase
    {
        protected abstract string PrimaryTable { get; }

        private static string _connectionString;

        public static string ConnectionString
        {
            get
            {
                if (string.IsNullOrEmpty(_connectionString))
                {
                    ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings["EduCRMConnection"]
                        ?? ConfigurationManager.ConnectionStrings["EduFlowDB"];

                    if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
                    {
                        throw new InvalidOperationException("Database connection string 'EduCRMConnection' is missing in Web.config.");
                    }
                    _connectionString = settings.ConnectionString;
                }
                return _connectionString;
            }
        }

        public MySqlConnection CreateConnection()
        {
            return new MySqlConnection(ConnectionString);
        }

        // =========================================================================
        // ADO.NET CONNECTED MODEL: Using MySqlCommand and MySqlDataReader
        // (Syllabus: Section II - 7. Data Access using ADO.NET Connected Model)
        // =========================================================================
        public virtual int ExecuteScalarInt(string query, params MySqlParameter[] parameters)
        {
            using (MySqlConnection conn = CreateConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                object val = cmd.ExecuteScalar();
                return (val != null && val != DBNull.Value) ? Convert.ToInt32(val) : 0;
            }
        }

        public virtual int ExecuteNonQuery(string query, params MySqlParameter[] parameters)
        {
            using (MySqlConnection conn = CreateConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        // =========================================================================
        // ADO.NET DISCONNECTED MODEL: Using MySqlDataAdapter, DataSet, DataTable, DataView
        // (Syllabus: Section II - 7. Data Access using ADO.NET Disconnected Model)
        // =========================================================================
        public virtual DataTable ExecuteDataTable(string query, params MySqlParameter[] parameters)
        {
            DataTable dt = new DataTable();
            using (MySqlConnection conn = CreateConnection())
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

        public virtual DataSet ExecuteDataSet(string query, params MySqlParameter[] parameters)
        {
            DataSet ds = new DataSet();
            using (MySqlConnection conn = CreateConnection())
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

        public virtual DataRow ExecuteSingleRow(string query, params MySqlParameter[] parameters)
        {
            DataTable dt = ExecuteDataTable(query, parameters);
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        /// <summary>
        /// Demonstrates Disconnected DataView sorting and filtering as per syllabus.
        /// </summary>
        public virtual DataView CreateFilteredDataView(DataTable table, string rowFilter, string sortExpression)
        {
            if (table == null) return null;
            DataView dv = new DataView(table);
            if (!string.IsNullOrWhiteSpace(rowFilter))
                dv.RowFilter = rowFilter;
            if (!string.IsNullOrWhiteSpace(sortExpression))
                dv.Sort = sortExpression;
            return dv;
        }
    }

    #endregion

    #region Concrete Admission Repository (Syllabus: OOP, Collections, LINQ, Multithreading, ADO.NET)

    /// <summary>
    /// Core Repository implementation for the Admission Manager module.
    /// Implements IAdmissionManagerService with full CRUD, Collections, Delegates, and LINQ.
    /// </summary>
    public sealed class AdmissionManagerRepository : AdmissionRepositoryBase, IAdmissionManagerService
    {
        protected override string PrimaryTable
        {
            get { return "applications"; }
        }

        // Syllabus: Generics & Collections API
        // 1. Stack<T> for LIFO audit actions
        private static readonly Stack<string> _auditStack = new Stack<string>();
        // 2. Queue<T> for FIFO verification processing
        private static readonly Queue<int> _verificationQueue = new Queue<int>();
        // 3. Hashtable for non-generic collection caching
        private static readonly Hashtable _statusBadgeCache = new Hashtable();
        // 4. ArrayList for non-generic heterogeneous collections
        private static readonly ArrayList _systemTags = new ArrayList();

        // Syllabus: Delegates & Events
        public event AdmissionStatusChangedEventHandler OnAdmissionApproved;
        public event AdmissionStatusChangedEventHandler OnInquiryStatusChanged;

        static AdmissionManagerRepository()
        {
            // Initialize Non-Generic Collections (Hashtable & ArrayList)
            _statusBadgeCache["New"] = "badge-primary";
            _statusBadgeCache["Contacted"] = "badge-info";
            _statusBadgeCache["Qualified"] = "badge-success";
            _statusBadgeCache["Converted"] = "badge-dark";
            _statusBadgeCache["Lost"] = "badge-danger";
            _statusBadgeCache["Submitted"] = "badge-secondary";
            _statusBadgeCache["Under Review"] = "badge-warning";
            _statusBadgeCache["Document Verification"] = "badge-info";
            _statusBadgeCache["Approved"] = "badge-success";
            _statusBadgeCache["Enrolled"] = "badge-success";
            _statusBadgeCache["Rejected"] = "badge-danger";

            _systemTags.Add("Spring 2026 Batch");
            _systemTags.Add("Merit Scholarship");
            _systemTags.Add("Hostel Required");
            _systemTags.Add("Sports Quota");
        }

        public AdmissionManagerRepository()
        {
            // Subscribe internal Multicast event handlers
            this.OnAdmissionApproved += LogAdmissionApprovalAudit;
            this.OnAdmissionApproved += DispatchBackgroundNotification;
        }

        #region Event Handlers & Multithreading (Syllabus: Multithreading & Delegates)

        private void LogAdmissionApprovalAudit(object sender, AdmissionStatusEventArgs e)
        {
            string auditMessage = string.Format("[{0:yyyy-MM-dd HH:mm:ss}] Application #{1} for {2} was {3}. Remarks: {4}",
                e.Timestamp, e.ApplicationNo, e.ApplicantName, e.NewStatus, e.Remarks);
            LogAction("Admission " + e.NewStatus, auditMessage, "Admission Manager");
        }

        /// <summary>
        /// Demonstrates Multithreading (System.Threading.Thread) as specified in Syllabus Section I - 3.
        /// Dispatches asynchronous notification without blocking the HTTP request thread.
        /// </summary>
        private void DispatchBackgroundNotification(object sender, AdmissionStatusEventArgs e)
        {
            Thread notificationWorker = new Thread(new ParameterizedThreadStart(WorkerSendNotification));
            notificationWorker.IsBackground = true;
            notificationWorker.Name = "AdmissionNotificationThread-" + e.ApplicationId;
            notificationWorker.Start(e);
        }

        private void WorkerSendNotification(object data)
        {
            try
            {
                AdmissionStatusEventArgs args = data as AdmissionStatusEventArgs;
                if (args == null) return;

                // Simulate non-blocking async notification or email delivery thread
                Thread.Sleep(50); // Short background work
            }
            catch (Exception)
            {
                // Silently absorb in background worker thread
            }
        }

        #endregion

        #region IAuditable Implementation (Syllabus: Stack<T> Collection API)

        public void LogAction(string actionTitle, string details, string performedBy)
        {
            lock (_auditStack)
            {
                string entry = string.Format("{0:dd MMM yyyy HH:mm} | {1} | {2} | By: {3}",
                    DateTime.Now, actionTitle, details, performedBy);
                _auditStack.Push(entry);

                // Keep stack size manageable
                if (_auditStack.Count > 100)
                {
                    List<string> items = _auditStack.Take(50).ToList();
                    _auditStack.Clear();
                    for (int i = items.Count - 1; i >= 0; i--)
                        _auditStack.Push(items[i]);
                }
            }
        }

        public List<string> GetRecentAuditLogs(int count)
        {
            lock (_auditStack)
            {
                // LINQ query over Stack collection
                return _auditStack.Take(count).ToList();
            }
        }

        #endregion

        #region Dashboard Statistics & LINQ Queries (Syllabus: LINQ Basics, Generics List<T>, Dictionary<K,V>)

        public Dictionary<string, int> GetDashboardStats()
        {
            Dictionary<string, int> stats = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);

            stats["TotalInquiries"] = ExecuteScalarInt("SELECT COUNT(*) FROM inquiries");
            stats["NewInquiries"] = ExecuteScalarInt("SELECT COUNT(*) FROM inquiries WHERE status = 'New'");
            stats["TotalApplications"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications");
            stats["PendingReviewApplications"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications WHERE status IN ('Submitted','Under Review','Document Verification')");
            stats["ApprovedApplications"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications WHERE status = 'Approved'");
            stats["EnrolledStudents"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications WHERE status = 'Enrolled'");
            stats["TotalStudents"] = ExecuteScalarInt("SELECT COUNT(*) FROM students");
            stats["ActiveStudents"] = ExecuteScalarInt("SELECT COUNT(*) FROM students WHERE status = 'Active'");
            stats["TotalCourses"] = ExecuteScalarInt("SELECT COUNT(*) FROM courses WHERE status = 'Active'");
            stats["PendingFollowups"] = ExecuteScalarInt("SELECT COUNT(*) FROM followups WHERE status = 'Pending'");
            stats["ScheduledCounseling"] = ExecuteScalarInt("SELECT COUNT(*) FROM counseling_sessions WHERE status = 'Scheduled'");

            return stats;
        }

        public DataTable GetRecentApplications(int limit = 5)
        {
            string query = @"
                SELECT a.id, a.application_no, a.application_date, a.status, a.remarks,
                       CONCAT(COALESCE(i.first_name, ''), ' ', COALESCE(i.last_name, '')) AS applicant_name,
                       i.email AS applicant_email, i.phone AS applicant_phone,
                       c.course_name, c.course_code,
                       u.name AS counselor_name
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                ORDER BY a.id DESC
                LIMIT @limit";

            return ExecuteDataTable(query, new MySqlParameter("@limit", limit));
        }

        #endregion

        #region Inquiries CRUD Operations (Syllabus: ADO.NET CRUD, Parameterized Queries)

        public DataTable GetAllInquiries()
        {
            string query = @"
                SELECT i.*, 
                       CONCAT(i.first_name, ' ', i.last_name) AS full_name,
                       c.course_name, c.course_code,
                       u.name AS counselor_name
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                ORDER BY i.id DESC";

            return ExecuteDataTable(query);
        }

        public DataRow GetInquiryById(int id)
        {
            string query = @"
                SELECT i.*, 
                       CONCAT(i.first_name, ' ', i.last_name) AS full_name,
                       c.course_name, c.course_code,
                       u.name AS counselor_name
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                WHERE i.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(query, new MySqlParameter("@id", id));
            if (row == null)
                throw new AdmissionRecordNotFoundException("Inquiry", id);

            return row;
        }

        public int SaveInquiry(InquiryModel inquiry)
        {
            if (inquiry == null)
                throw new ArgumentNullException("inquiry");

            if (string.IsNullOrWhiteSpace(inquiry.FirstName))
                throw new AdmissionValidationException("FirstName", "First name is mandatory.");

            if (string.IsNullOrWhiteSpace(inquiry.Phone))
                throw new AdmissionValidationException("Phone", "Contact phone number is mandatory.");

            // Generate unique inquiry number if empty
            if (string.IsNullOrWhiteSpace(inquiry.InquiryNo))
            {
                int nextId = ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) + 1 FROM inquiries");
                inquiry.InquiryNo = string.Format("INQ-2026-{0:D3}", nextId);
            }

            if (inquiry.Id > 0)
            {
                // UPDATE
                string updateSql = @"
                    UPDATE inquiries
                    SET first_name = @fn, last_name = @ln, email = @email, phone = @phone,
                        date_of_birth = @dob, gender = @gender, address = @address, city = @city,
                        previous_qualification = @qual, previous_institution = @inst, course_id = @courseId,
                        inquiry_source = @source, priority = @priority, status = @status,
                        counselor_id = @counselorId, notes = @notes
                    WHERE id = @id";

                int rows = ExecuteNonQuery(updateSql,
                    new MySqlParameter("@fn", inquiry.FirstName),
                    new MySqlParameter("@ln", inquiry.LastName ?? string.Empty),
                    new MySqlParameter("@email", string.IsNullOrWhiteSpace(inquiry.Email) ? (object)DBNull.Value : inquiry.Email),
                    new MySqlParameter("@phone", inquiry.Phone),
                    new MySqlParameter("@dob", inquiry.DateOfBirth.HasValue ? (object)inquiry.DateOfBirth.Value.ToString("yyyy-MM-dd") : DBNull.Value),
                    new MySqlParameter("@gender", string.IsNullOrWhiteSpace(inquiry.Gender) ? (object)DBNull.Value : inquiry.Gender),
                    new MySqlParameter("@address", string.IsNullOrWhiteSpace(inquiry.Address) ? (object)DBNull.Value : inquiry.Address),
                    new MySqlParameter("@city", string.IsNullOrWhiteSpace(inquiry.City) ? (object)DBNull.Value : inquiry.City),
                    new MySqlParameter("@qual", string.IsNullOrWhiteSpace(inquiry.PreviousQualification) ? (object)DBNull.Value : inquiry.PreviousQualification),
                    new MySqlParameter("@inst", string.IsNullOrWhiteSpace(inquiry.PreviousInstitution) ? (object)DBNull.Value : inquiry.PreviousInstitution),
                    new MySqlParameter("@courseId", (inquiry.CourseId.HasValue && inquiry.CourseId.Value > 0) ? (object)inquiry.CourseId.Value : DBNull.Value),
                    new MySqlParameter("@source", string.IsNullOrWhiteSpace(inquiry.InquirySource) ? (object)DBNull.Value : inquiry.InquirySource),
                    new MySqlParameter("@priority", string.IsNullOrWhiteSpace(inquiry.Priority) ? "Medium" : inquiry.Priority),
                    new MySqlParameter("@status", string.IsNullOrWhiteSpace(inquiry.Status) ? "New" : inquiry.Status),
                    new MySqlParameter("@counselorId", (inquiry.CounselorId.HasValue && inquiry.CounselorId.Value > 0) ? (object)inquiry.CounselorId.Value : DBNull.Value),
                    new MySqlParameter("@notes", string.IsNullOrWhiteSpace(inquiry.Notes) ? (object)DBNull.Value : inquiry.Notes),
                    new MySqlParameter("@id", inquiry.Id));

                LogAction("Updated Inquiry", string.Format("Inquiry #{0} updated.", inquiry.InquiryNo), "Admission Manager");
                return rows;
            }
            else
            {
                // INSERT
                string insertSql = @"
                    INSERT INTO inquiries
                    (inquiry_no, first_name, last_name, email, phone, date_of_birth, gender, address, city,
                     previous_qualification, previous_institution, course_id, inquiry_source, priority, status, counselor_id, notes)
                    VALUES
                    (@no, @fn, @ln, @email, @phone, @dob, @gender, @address, @city,
                     @qual, @inst, @courseId, @source, @priority, @status, @counselorId, @notes);
                    SELECT LAST_INSERT_ID();";

                int newId = ExecuteScalarInt(insertSql,
                    new MySqlParameter("@no", inquiry.InquiryNo),
                    new MySqlParameter("@fn", inquiry.FirstName),
                    new MySqlParameter("@ln", inquiry.LastName ?? string.Empty),
                    new MySqlParameter("@email", string.IsNullOrWhiteSpace(inquiry.Email) ? (object)DBNull.Value : inquiry.Email),
                    new MySqlParameter("@phone", inquiry.Phone),
                    new MySqlParameter("@dob", inquiry.DateOfBirth.HasValue ? (object)inquiry.DateOfBirth.Value.ToString("yyyy-MM-dd") : DBNull.Value),
                    new MySqlParameter("@gender", string.IsNullOrWhiteSpace(inquiry.Gender) ? (object)DBNull.Value : inquiry.Gender),
                    new MySqlParameter("@address", string.IsNullOrWhiteSpace(inquiry.Address) ? (object)DBNull.Value : inquiry.Address),
                    new MySqlParameter("@city", string.IsNullOrWhiteSpace(inquiry.City) ? (object)DBNull.Value : inquiry.City),
                    new MySqlParameter("@qual", string.IsNullOrWhiteSpace(inquiry.PreviousQualification) ? (object)DBNull.Value : inquiry.PreviousQualification),
                    new MySqlParameter("@inst", string.IsNullOrWhiteSpace(inquiry.PreviousInstitution) ? (object)DBNull.Value : inquiry.PreviousInstitution),
                    new MySqlParameter("@courseId", (inquiry.CourseId.HasValue && inquiry.CourseId.Value > 0) ? (object)inquiry.CourseId.Value : DBNull.Value),
                    new MySqlParameter("@source", string.IsNullOrWhiteSpace(inquiry.InquirySource) ? "Website" : inquiry.InquirySource),
                    new MySqlParameter("@priority", string.IsNullOrWhiteSpace(inquiry.Priority) ? "Medium" : inquiry.Priority),
                    new MySqlParameter("@status", string.IsNullOrWhiteSpace(inquiry.Status) ? "New" : inquiry.Status),
                    new MySqlParameter("@counselorId", (inquiry.CounselorId.HasValue && inquiry.CounselorId.Value > 0) ? (object)inquiry.CounselorId.Value : DBNull.Value),
                    new MySqlParameter("@notes", string.IsNullOrWhiteSpace(inquiry.Notes) ? (object)DBNull.Value : inquiry.Notes));

                LogAction("Created Inquiry", string.Format("New inquiry #{0} ({1}) recorded.", inquiry.InquiryNo, inquiry.FullName), "Admission Manager");
                return newId;
            }
        }

        public int DeleteInquiry(int id)
        {
            // Delete dependent records first to satisfy Foreign Key constraints
            try
            {
                ExecuteNonQuery("DELETE FROM notes WHERE inquiry_id = @id", new MySqlParameter("@id", id));
            }
            catch { }

            try
            {
                ExecuteNonQuery("DELETE FROM followups WHERE inquiry_id = @id", new MySqlParameter("@id", id));
            }
            catch { }

            try
            {
                ExecuteNonQuery("DELETE FROM counseling_sessions WHERE inquiry_id = @id", new MySqlParameter("@id", id));
            }
            catch { }

            // Delete dependent documents and unlink students for any applications referencing this inquiry
            try
            {
                ExecuteNonQuery("DELETE FROM documents WHERE application_id IN (SELECT id FROM applications WHERE inquiry_id = @id)", new MySqlParameter("@id", id));
            }
            catch { }

            try
            {
                ExecuteNonQuery("DELETE FROM application_documents WHERE application_id IN (SELECT id FROM applications WHERE inquiry_id = @id)", new MySqlParameter("@id", id));
            }
            catch { }

            try
            {
                ExecuteNonQuery("UPDATE students SET application_id = NULL WHERE application_id IN (SELECT id FROM applications WHERE inquiry_id = @id)", new MySqlParameter("@id", id));
            }
            catch { }

            try
            {
                ExecuteNonQuery("DELETE FROM applications WHERE inquiry_id = @id", new MySqlParameter("@id", id));
            }
            catch { }

            int rows = ExecuteNonQuery("DELETE FROM inquiries WHERE id = @id", new MySqlParameter("@id", id));
            LogAction("Deleted Inquiry", string.Format("Inquiry ID {0} deleted.", id), "Admission Manager");
            return rows;
        }

        public int UpdateInquiryStatus(int id, string newStatus, string priority)
        {
            int rows = ExecuteNonQuery(
                "UPDATE inquiries SET status = @st, priority = @pr WHERE id = @id",
                new MySqlParameter("@st", newStatus),
                new MySqlParameter("@pr", priority),
                new MySqlParameter("@id", id));

            if (OnInquiryStatusChanged != null)
            {
                OnInquiryStatusChanged(this, new AdmissionStatusEventArgs(id, "", "", "", newStatus, "Status updated"));
            }

            return rows;
        }

        public int AssignCounselorToInquiry(int inquiryId, int counselorId)
        {
            int rows = ExecuteNonQuery(
                "UPDATE inquiries SET counselor_id = @cId, status = CASE WHEN status = 'New' THEN 'Contacted' ELSE status END WHERE id = @id",
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@id", inquiryId));

            if (rows <= 0)
                throw new AdmissionRecordNotFoundException("Inquiry", inquiryId);

            LogAction("Assigned Counselor to Inquiry", string.Format("Inquiry ID {0} assigned to Counselor ID {1}.", inquiryId, counselorId), "Admission Manager");
            return rows;
        }

        public int AssignCounselorToCounseling(int sessionId, int counselorId)
        {
            int rows = ExecuteNonQuery(
                "UPDATE counseling_sessions SET counselor_id = @cId WHERE id = @id",
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@id", sessionId));

            if (rows <= 0)
                throw new AdmissionRecordNotFoundException("Counseling Session", sessionId);

            LogAction("Assigned Counselor to Counseling", string.Format("Counseling Session ID {0} assigned to Counselor ID {1}.", sessionId, counselorId), "Admission Manager");
            return rows;
        }

        public int AssignCounselorToFollowup(int followupId, int counselorId)
        {
            int rows = ExecuteNonQuery(
                "UPDATE followups SET counselor_id = @cId WHERE id = @id",
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@id", followupId));

            if (rows <= 0)
                throw new AdmissionRecordNotFoundException("Follow-up", followupId);

            LogAction("Assigned Counselor to Follow-up", string.Format("Follow-up ID {0} assigned to Counselor ID {1}.", followupId, counselorId), "Admission Manager");
            return rows;
        }

        #endregion

        #region Applications CRUD Operations (Syllabus: Queue<T> FIFO processing, ADO.NET)

        public DataTable GetAllApplications()
        {
            string query = @"
                SELECT a.*,
                       CONCAT(COALESCE(i.first_name, ''), ' ', COALESCE(i.last_name, '')) AS applicant_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       i.gender AS applicant_gender,
                       i.city AS applicant_city,
                       c.course_name, c.course_code,
                       u.name AS counselor_name,
                       (SELECT COUNT(*) FROM documents d WHERE d.application_id = a.id) AS total_docs,
                       (SELECT COUNT(*) FROM documents d WHERE d.application_id = a.id AND d.verification_status = 'Verified') AS verified_docs
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                ORDER BY a.id DESC";

            return ExecuteDataTable(query);
        }

        public DataRow GetApplicationById(int id)
        {
            string query = @"
                SELECT a.*,
                       CONCAT(COALESCE(i.first_name, ''), ' ', COALESCE(i.last_name, '')) AS applicant_name,
                       i.first_name, i.last_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       i.gender AS applicant_gender,
                       i.date_of_birth AS applicant_dob,
                       i.address AS applicant_address,
                       i.city AS applicant_city,
                       i.previous_qualification,
                       i.previous_institution,
                       i.created_at AS inquiry_created_at,
                       c.course_name, c.course_code, c.duration, c.tuition_fee,
                       u.name AS counselor_name
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                WHERE a.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(query, new MySqlParameter("@id", id));
            if (row == null)
                throw new AdmissionRecordNotFoundException("Application", id);

            return row;
        }

        public int SaveApplication(ApplicationModel app)
        {
            if (app == null) throw new ArgumentNullException("app");

            if (string.IsNullOrWhiteSpace(app.ApplicationNo))
            {
                int nextId = ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) + 1 FROM applications");
                app.ApplicationNo = string.Format("APP-2026-{0:D3}", nextId);
            }

            if (app.Id > 0)
            {
                string sql = @"
                    UPDATE applications
                    SET inquiry_id = @inqId, course_id = @courseId, counselor_id = @counselorId,
                        application_date = @appDate, status = @status, remarks = @remarks
                    WHERE id = @id";

                int affected = ExecuteNonQuery(sql,
                    new MySqlParameter("@inqId", app.InquiryId),
                    new MySqlParameter("@courseId", app.CourseId),
                    new MySqlParameter("@counselorId", (app.CounselorId.HasValue && app.CounselorId.Value > 0) ? (object)app.CounselorId.Value : DBNull.Value),
                    new MySqlParameter("@appDate", app.ApplicationDate.ToString("yyyy-MM-dd")),
                    new MySqlParameter("@status", app.Status),
                    new MySqlParameter("@remarks", app.Remarks ?? string.Empty),
                    new MySqlParameter("@id", app.Id));

                LogAction("Updated Application", string.Format("Application #{0} status changed to {1}", app.ApplicationNo, app.Status), "Admission Manager");
                return affected;
            }
            else
            {
                string sql = @"
                    INSERT INTO applications
                    (application_no, inquiry_id, course_id, counselor_id, application_date, status, remarks)
                    VALUES
                    (@no, @inqId, @courseId, @counselorId, @appDate, @status, @remarks);
                    SELECT LAST_INSERT_ID();";

                int newId = ExecuteScalarInt(sql,
                    new MySqlParameter("@no", app.ApplicationNo),
                    new MySqlParameter("@inqId", app.InquiryId),
                    new MySqlParameter("@courseId", app.CourseId),
                    new MySqlParameter("@counselorId", (app.CounselorId.HasValue && app.CounselorId.Value > 0) ? (object)app.CounselorId.Value : DBNull.Value),
                    new MySqlParameter("@appDate", app.ApplicationDate.ToString("yyyy-MM-dd")),
                    new MySqlParameter("@status", string.IsNullOrWhiteSpace(app.Status) ? "Submitted" : app.Status),
                    new MySqlParameter("@remarks", app.Remarks ?? string.Empty));

                // Add to Verification Queue (FIFO)
                lock (_verificationQueue)
                {
                    _verificationQueue.Enqueue(newId);
                }

                // Update inquiry status to Converted
                ExecuteNonQuery("UPDATE inquiries SET status = 'Converted' WHERE id = @id", new MySqlParameter("@id", app.InquiryId));

                LogAction("Created Application", string.Format("New application #{0} created and placed in review queue.", app.ApplicationNo), "Admission Manager");
                return newId;
            }
        }

        public bool ApproveApplication(int applicationId, string decision, string remarks, int? counselorId, out string errorMessage)
        {
            errorMessage = null;
            DataRow appRow = GetApplicationById(applicationId);
            if (appRow == null)
            {
                errorMessage = "Application record not found.";
                return false;
            }

            string appNo = Convert.ToString(appRow["application_no"]);
            string applicantName = Convert.ToString(appRow["applicant_name"]);
            string oldStatus = Convert.ToString(appRow["status"]);
            int courseId = Convert.ToInt32(appRow["course_id"]);

            string newStatus;
            if (string.Equals(decision, "approve", StringComparison.OrdinalIgnoreCase))
                newStatus = "Approved";
            else if (string.Equals(decision, "conditional", StringComparison.OrdinalIgnoreCase))
                newStatus = "Under Review";
            else if (string.Equals(decision, "reject", StringComparison.OrdinalIgnoreCase))
                newStatus = "Rejected";
            else
                newStatus = decision;

            // Update application in database
            ExecuteNonQuery(@"
                UPDATE applications
                SET status = @st, remarks = @rm
                WHERE id = @id",
                new MySqlParameter("@st", newStatus),
                new MySqlParameter("@rm", remarks ?? string.Empty),
                new MySqlParameter("@id", applicationId));

            // Fire Multicast Delegate / Event
            if (OnAdmissionApproved != null)
            {
                AdmissionStatusEventArgs args = new AdmissionStatusEventArgs(
                    applicationId, appNo, applicantName, oldStatus, newStatus, remarks);
                OnAdmissionApproved(this, args);
            }

            LogAction("Admission Decision", string.Format("Application #{0} decision: {1}.", appNo, newStatus), "Admission Manager");
            return true;
        }

        public int UpdateApplicationStatus(int applicationId, string status, string remarks)
        {
            int rows = ExecuteNonQuery(@"
                UPDATE applications
                SET status = @st,
                    remarks = CASE WHEN @rm <> '' THEN @rm ELSE remarks END
                WHERE id = @id",
                new MySqlParameter("@st", status),
                new MySqlParameter("@rm", remarks ?? string.Empty),
                new MySqlParameter("@id", applicationId));

            LogAction("Application Status Updated", string.Format("Application ID {0} status set to {1}.", applicationId, status), "Admission Manager");
            return rows;
        }

        public bool ConfirmAdmission(int applicationId, int managerId, out string errorMessage)
        {
            errorMessage = null;
            DataRow appRow = GetApplicationById(applicationId);
            if (appRow == null)
            {
                errorMessage = "Application record not found.";
                return false;
            }

            string currentStatus = Convert.ToString(appRow["status"]);
            if (string.Equals(currentStatus, "Rejected", StringComparison.OrdinalIgnoreCase))
            {
                errorMessage = "Rejected applications cannot be confirmed for admission.";
                return false;
            }

            string appNo = Convert.ToString(appRow["application_no"]);
            string applicantName = Convert.ToString(appRow["applicant_name"]);
            int courseId = appRow["course_id"] != DBNull.Value ? Convert.ToInt32(appRow["course_id"]) : 1;

            ExecuteNonQuery(
                "UPDATE applications SET status = 'Enrolled' WHERE id = @id",
                new MySqlParameter("@id", applicationId));

            int existingStudent = ExecuteScalarInt(
                "SELECT COUNT(*) FROM students WHERE application_id = @appId",
                new MySqlParameter("@appId", applicationId));

            if (existingStudent == 0)
            {
                int nextStudentSeq = ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) + 1 FROM students");
                string studentNo = string.Format("STU-2026-{0:D3}", nextStudentSeq + 100);
                string fn = Convert.ToString(appRow["first_name"]);
                string ln = Convert.ToString(appRow["last_name"]);
                string email = Convert.ToString(appRow["applicant_email"]);
                string phone = Convert.ToString(appRow["applicant_phone"]);
                string gender = Convert.ToString(appRow["applicant_gender"]);
                string courseCode = Convert.ToString(appRow["course_code"]);
                string batch = string.Format("2026-{0}-A", string.IsNullOrWhiteSpace(courseCode) ? "CRM" : courseCode);

                ExecuteNonQuery(@"
                    INSERT INTO students
                    (student_no, application_id, course_id, first_name, last_name, email, phone, gender, admission_date, batch_name, status)
                    VALUES
                    (@no, @appId, @courseId, @fn, @ln, @email, @phone, @gender, @admDate, @batch, 'Active')",
                    new MySqlParameter("@no", studentNo),
                    new MySqlParameter("@appId", applicationId),
                    new MySqlParameter("@courseId", courseId),
                    new MySqlParameter("@fn", fn),
                    new MySqlParameter("@ln", ln),
                    new MySqlParameter("@email", email),
                    new MySqlParameter("@phone", phone),
                    new MySqlParameter("@gender", gender),
                    new MySqlParameter("@admDate", DateTime.Today.ToString("yyyy-MM-dd")),
                    new MySqlParameter("@batch", batch));
            }
            else
            {
                ExecuteNonQuery(
                    "UPDATE students SET status = 'Active' WHERE application_id = @appId",
                    new MySqlParameter("@appId", applicationId));
            }

            if (OnAdmissionApproved != null)
            {
                AdmissionStatusEventArgs args = new AdmissionStatusEventArgs(
                    applicationId, appNo, applicantName, currentStatus, "Enrolled", "Admission confirmed & student enrolled");
                OnAdmissionApproved(this, args);
            }

            LogAction("Confirmed Admission", string.Format("Application #{0} confirmed as Enrolled and student record activated.", appNo), "Admission Manager");
            return true;
        }

        public int DeleteApplication(int id)
        {
            ExecuteNonQuery("DELETE FROM documents WHERE application_id = @id", new MySqlParameter("@id", id));
            ExecuteNonQuery("DELETE FROM students WHERE application_id = @id", new MySqlParameter("@id", id));
            int rows = ExecuteNonQuery("DELETE FROM applications WHERE id = @id", new MySqlParameter("@id", id));
            LogAction("Deleted Application", string.Format("Application ID {0} deleted.", id), "Admission Manager");
            return rows;
        }

        #endregion

        #region Document Verification Operations

        public DataTable GetDocumentsByApplication(int applicationId)
        {
            string query = @"
                SELECT d.*, u.name AS verified_by_name
                FROM documents d
                LEFT JOIN users u ON d.verified_by = u.id
                WHERE d.application_id = @appId
                ORDER BY d.id ASC";

            return ExecuteDataTable(query, new MySqlParameter("@appId", applicationId));
        }

        public DataRow GetDocumentById(int docId)
        {
            string query = @"
                SELECT d.*, u.name AS verified_by_name
                FROM documents d
                LEFT JOIN users u ON d.verified_by = u.id
                WHERE d.id = @id LIMIT 1";

            return ExecuteSingleRow(query, new MySqlParameter("@id", docId));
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
            int inquiryId = app["inquiry_id"] != DBNull.Value ? Convert.ToInt32(app["inquiry_id"]) : 0;
            DateTime inqDate = app["inquiry_created_at"] != DBNull.Value ? Convert.ToDateTime(app["inquiry_created_at"]) : DateTime.Today;

            timeline.Rows.Add("Inquiry Created",
                string.Format("Lead recorded for {0}", app["course_name"]),
                inqDate.ToString("dd MMM yyyy"), "bg-primary text-white", "fas fa-file-alt", inqDate);

            if (app["counselor_name"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(app["counselor_name"])))
            {
                timeline.Rows.Add("Assigned to Counselor",
                    string.Format("Assigned to {0}", app["counselor_name"]),
                    inqDate.ToString("dd MMM yyyy"), "bg-info text-white", "fas fa-user-check", inqDate.AddMinutes(1));
            }

            if (inquiryId > 0)
            {
                DataTable sessions = ExecuteDataTable(
                    "SELECT session_date, mode, status, outcome FROM counseling_sessions WHERE inquiry_id = @id ORDER BY session_date ASC",
                    new MySqlParameter("@id", inquiryId));
                foreach (DataRow cs in sessions.Rows)
                {
                    DateTime sd = cs["session_date"] != DBNull.Value ? Convert.ToDateTime(cs["session_date"]) : DateTime.Today;
                    string st = Convert.ToString(cs["status"]);
                    timeline.Rows.Add("Counseling: " + st,
                        string.Format("{0} — {1}", cs["mode"], string.IsNullOrWhiteSpace(Convert.ToString(cs["outcome"])) ? "Scheduled" : cs["outcome"]),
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
            }

            DateTime appDate = app["application_date"] != DBNull.Value ? Convert.ToDateTime(app["application_date"]) : DateTime.Today;
            string appStatus = Convert.ToString(app["status"]);
            timeline.Rows.Add("Application Submitted",
                string.Format("#{0} — Current Status: {1}", app["application_no"], appStatus),
                appDate.ToString("dd MMM yyyy"), "bg-info text-white", "fas fa-paper-plane", appDate.AddHours(12));

            DataTable docs = GetDocumentsByApplication(appId);
            if (docs.Rows.Count > 0)
            {
                int verified = 0;
                foreach (DataRow d in docs.Rows)
                    if (string.Equals(Convert.ToString(d["verification_status"]), "Verified", StringComparison.OrdinalIgnoreCase)) verified++;

                timeline.Rows.Add("Documents Review",
                    string.Format("{0} of {1} documents verified", verified, docs.Rows.Count),
                    appDate.ToString("dd MMM yyyy"), verified == docs.Rows.Count ? "bg-success text-white" : "bg-warning text-dark", "fas fa-check-double", appDate.AddHours(13));
            }

            if (appStatus == "Approved" || appStatus == "Enrolled")
            {
                timeline.Rows.Add("Admission " + appStatus,
                    appStatus == "Enrolled" ? "Student confirmed & officially enrolled" : "Offer approved — ready to confirm enrollment",
                    DateTime.Today.ToString("dd MMM yyyy"), "bg-success text-white", "fas fa-graduation-cap", DateTime.Now);
            }
            else if (appStatus == "Rejected")
            {
                timeline.Rows.Add("Application Rejected",
                    Convert.ToString(app["remarks"] ?? "Rejected by Admission Manager"),
                    DateTime.Today.ToString("dd MMM yyyy"), "bg-danger text-white", "fas fa-times-circle", DateTime.Now);
            }

            DataView dv = timeline.DefaultView;
            dv.Sort = "EventDate ASC";
            return dv.ToTable();
        }

        public int UpdateDocumentVerification(int docId, string status, int verifiedBy, string remarks)
        {
            string sql = @"
                UPDATE documents
                SET verification_status = @st, verified_by = @vb, remarks = @rm
                WHERE id = @id";

            int rows = ExecuteNonQuery(sql,
                new MySqlParameter("@st", status),
                new MySqlParameter("@vb", verifiedBy),
                new MySqlParameter("@rm", remarks ?? string.Empty),
                new MySqlParameter("@id", docId));

            LogAction("Document Verification", string.Format("Document ID {0} marked as {1}", docId, status), "Admission Manager");
            return rows;
        }

        public int InsertDocument(int applicationId, string docName, string filePath, string status, int? verifiedBy, string remarks)
        {
            string sql = @"
                INSERT INTO documents (application_id, document_name, file_path, verification_status, verified_by, remarks)
                VALUES (@appId, @name, @path, @status, @vb, @remarks)";

            return ExecuteNonQuery(sql,
                new MySqlParameter("@appId", applicationId),
                new MySqlParameter("@name", docName),
                new MySqlParameter("@path", filePath),
                new MySqlParameter("@status", status),
                new MySqlParameter("@vb", (verifiedBy.HasValue && verifiedBy.Value > 0) ? (object)verifiedBy.Value : DBNull.Value),
                new MySqlParameter("@remarks", remarks ?? string.Empty));
        }

        #endregion

        #region Counseling Sessions CRUD

        public DataTable GetAllCounselingSessions()
        {
            string query = @"
                SELECT cs.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS student_name,
                       COALESCE(i.phone, s.phone) AS student_phone,
                       COALESCE(i.email, s.email) AS student_email,
                       u.name AS counselor_name
                FROM counseling_sessions cs
                LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                LEFT JOIN students s ON cs.student_id = s.id
                LEFT JOIN users u ON cs.counselor_id = u.id
                ORDER BY cs.session_date DESC, cs.id DESC";

            return ExecuteDataTable(query);
        }

        public DataRow GetCounselingById(int id)
        {
            string query = @"
                SELECT cs.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS student_name,
                       COALESCE(i.phone, s.phone) AS student_phone,
                       COALESCE(i.email, s.email) AS student_email,
                       u.name AS counselor_name
                FROM counseling_sessions cs
                LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                LEFT JOIN students s ON cs.student_id = s.id
                LEFT JOIN users u ON cs.counselor_id = u.id
                WHERE cs.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(query, new MySqlParameter("@id", id));
            if (row == null)
                throw new AdmissionRecordNotFoundException("Counseling Session", id);

            return row;
        }

        public int SaveCounselingSession(CounselingModel session)
        {
            if (session == null) throw new ArgumentNullException("session");

            if (string.IsNullOrWhiteSpace(session.SessionNo))
            {
                int nextId = ExecuteScalarInt("SELECT COALESCE(MAX(id), 0) + 1 FROM counseling_sessions");
                session.SessionNo = string.Format("COU-2026-{0:D3}", nextId);
            }

            string timeString = session.SessionTime.HasValue ? session.SessionTime.Value.ToString(@"hh\:mm\:ss") : "10:00:00";
            string safeMode = session.Mode;
            if (string.IsNullOrWhiteSpace(safeMode) || safeMode.Equals("offline", StringComparison.OrdinalIgnoreCase) || safeMode.Equals("In-Person", StringComparison.OrdinalIgnoreCase))
                safeMode = "In Person";
            else if (safeMode.Equals("online", StringComparison.OrdinalIgnoreCase))
                safeMode = "Online";
            else if (safeMode.Equals("phone", StringComparison.OrdinalIgnoreCase))
                safeMode = "Phone";

            if (session.Id > 0)
            {
                string sql = @"
                    UPDATE counseling_sessions
                    SET counselor_id = @cId, session_date = @sDate, session_time = @sTime,
                        mode = @mode, meeting_link = @link, agenda = @agenda, outcome = @outcome, status = @status
                    WHERE id = @id";

                return ExecuteNonQuery(sql,
                    new MySqlParameter("@cId", session.CounselorId),
                    new MySqlParameter("@sDate", session.SessionDate.ToString("yyyy-MM-dd")),
                    new MySqlParameter("@sTime", timeString),
                    new MySqlParameter("@mode", safeMode),
                    new MySqlParameter("@link", session.MeetingLink ?? (object)DBNull.Value),
                    new MySqlParameter("@agenda", session.Agenda ?? string.Empty),
                    new MySqlParameter("@outcome", session.Outcome ?? string.Empty),
                    new MySqlParameter("@status", session.Status ?? "Scheduled"),
                    new MySqlParameter("@id", session.Id));
            }
            else
            {
                string sql = @"
                    INSERT INTO counseling_sessions
                    (session_no, inquiry_id, student_id, counselor_id, session_date, session_time, mode, meeting_link, agenda, outcome, status)
                    VALUES
                    (@no, @inqId, @stuId, @cId, @sDate, @sTime, @mode, @link, @agenda, @outcome, @status);
                    SELECT LAST_INSERT_ID();";

                int newId = ExecuteScalarInt(sql,
                    new MySqlParameter("@no", session.SessionNo),
                    new MySqlParameter("@inqId", (session.InquiryId.HasValue && session.InquiryId.Value > 0) ? (object)session.InquiryId.Value : DBNull.Value),
                    new MySqlParameter("@stuId", (session.StudentId.HasValue && session.StudentId.Value > 0) ? (object)session.StudentId.Value : DBNull.Value),
                    new MySqlParameter("@cId", session.CounselorId),
                    new MySqlParameter("@sDate", session.SessionDate.ToString("yyyy-MM-dd")),
                    new MySqlParameter("@sTime", timeString),
                    new MySqlParameter("@mode", safeMode),
                    new MySqlParameter("@link", session.MeetingLink ?? (object)DBNull.Value),
                    new MySqlParameter("@agenda", session.Agenda ?? string.Empty),
                    new MySqlParameter("@outcome", session.Outcome ?? string.Empty),
                    new MySqlParameter("@status", session.Status ?? "Scheduled"));

                LogAction("Scheduled Counseling", string.Format("Session #{0} booked for {1:dd MMM yyyy}.", session.SessionNo, session.SessionDate), "Admission Manager");
                return newId;
            }
        }

        public int SaveCounselingSession(CounselingSessionModel session)
        {
            if (session == null) throw new ArgumentNullException("session");
            TimeSpan parsedTime = TimeSpan.FromHours(10);
            if (!string.IsNullOrEmpty(session.SessionTime))
            {
                DateTime dt;
                if (DateTime.TryParse(session.SessionTime, out dt))
                    parsedTime = dt.TimeOfDay;
                else
                    TimeSpan.TryParse(session.SessionTime, out parsedTime);
            }

            CounselingModel baseModel = new CounselingModel
            {
                Id = session.Id,
                SessionNo = session.SessionNo,
                InquiryId = session.InquiryId,
                StudentId = session.StudentId,
                CounselorId = session.CounselorId,
                SessionDate = session.SessionDate,
                SessionTime = parsedTime,
                Mode = session.Mode,
                MeetingLink = session.MeetingLink,
                Agenda = session.Agenda,
                Outcome = session.Outcome,
                Status = session.Status
            };
            return SaveCounselingSession(baseModel);
        }

        public DataTable GetAllCounselors()
        {
            string sql = @"
                SELECT u.id, u.name, u.email, r.role_name AS role, u.phone, u.status
                FROM users u
                LEFT JOIN roles r ON u.role_id = r.id
                WHERE u.role_id = 3 OR r.role_name LIKE '%Counselor%'
                ORDER BY u.name ASC";
            return ExecuteDataTable(sql);
        }

        public int DeleteCounselingSession(int id)
        {
            return ExecuteNonQuery("DELETE FROM counseling_sessions WHERE id = @id", new MySqlParameter("@id", id));
        }

        #endregion

        #region Follow-ups CRUD

        public DataTable GetAllFollowups()
        {
            string query = @"
                SELECT f.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS contact_name,
                       COALESCE(i.phone, s.phone) AS contact_phone,
                       COALESCE(i.email, s.email) AS contact_email,
                       u.name AS counselor_name
                FROM followups f
                LEFT JOIN inquiries i ON f.inquiry_id = i.id
                LEFT JOIN students s ON f.student_id = s.id
                LEFT JOIN users u ON f.counselor_id = u.id
                ORDER BY f.followup_date DESC, f.id DESC";

            return ExecuteDataTable(query);
        }

        public DataRow GetFollowupById(int id)
        {
            string query = @"
                SELECT f.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS contact_name,
                       COALESCE(i.phone, s.phone) AS contact_phone,
                       COALESCE(i.email, s.email) AS contact_email,
                       u.name AS counselor_name
                FROM followups f
                LEFT JOIN inquiries i ON f.inquiry_id = i.id
                LEFT JOIN students s ON f.student_id = s.id
                LEFT JOIN users u ON f.counselor_id = u.id
                WHERE f.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(query, new MySqlParameter("@id", id));
            if (row == null)
                throw new AdmissionRecordNotFoundException("Follow-up", id);

            return row;
        }

        public int SaveFollowup(FollowupModel followup)
        {
            if (followup == null) throw new ArgumentNullException("followup");

            if (followup.Id > 0)
            {
                string sql = @"
                    UPDATE followups
                    SET counselor_id = @cId, followup_type = @fType, subject = @subj, description = @desc,
                        followup_date = @fDate, priority = @priority, status = @status, outcome = @outcome
                    WHERE id = @id";

                return ExecuteNonQuery(sql,
                    new MySqlParameter("@cId", followup.CounselorId),
                    new MySqlParameter("@fType", followup.FollowupType ?? "Phone Call"),
                    new MySqlParameter("@subj", followup.Subject ?? string.Empty),
                    new MySqlParameter("@desc", followup.Description ?? string.Empty),
                    new MySqlParameter("@fDate", followup.FollowupDate.ToString("yyyy-MM-dd HH:mm:ss")),
                    new MySqlParameter("@priority", followup.Priority ?? "Medium"),
                    new MySqlParameter("@status", followup.Status ?? "Pending"),
                    new MySqlParameter("@outcome", followup.Outcome ?? string.Empty),
                    new MySqlParameter("@id", followup.Id));
            }
            else
            {
                string sql = @"
                    INSERT INTO followups
                    (inquiry_id, student_id, counselor_id, followup_type, subject, description, followup_date, priority, status, outcome)
                    VALUES
                    (@inqId, @stuId, @cId, @fType, @subj, @desc, @fDate, @priority, @status, @outcome);
                    SELECT LAST_INSERT_ID();";

                int newId = ExecuteScalarInt(sql,
                    new MySqlParameter("@inqId", (followup.InquiryId.HasValue && followup.InquiryId.Value > 0) ? (object)followup.InquiryId.Value : DBNull.Value),
                    new MySqlParameter("@stuId", (followup.StudentId.HasValue && followup.StudentId.Value > 0) ? (object)followup.StudentId.Value : DBNull.Value),
                    new MySqlParameter("@cId", followup.CounselorId),
                    new MySqlParameter("@fType", followup.FollowupType ?? "Phone Call"),
                    new MySqlParameter("@subj", followup.Subject ?? string.Empty),
                    new MySqlParameter("@desc", followup.Description ?? string.Empty),
                    new MySqlParameter("@fDate", followup.FollowupDate.ToString("yyyy-MM-dd HH:mm:ss")),
                    new MySqlParameter("@priority", followup.Priority ?? "Medium"),
                    new MySqlParameter("@status", followup.Status ?? "Pending"),
                    new MySqlParameter("@outcome", followup.Outcome ?? string.Empty));

                LogAction("Scheduled Followup", string.Format("Follow-up created for {0:dd MMM yyyy}.", followup.FollowupDate), "Admission Manager");
                return newId;
            }
        }

        public int DeleteFollowup(int id)
        {
            return ExecuteNonQuery("DELETE FROM followups WHERE id = @id", new MySqlParameter("@id", id));
        }

        #endregion

        #region Students CRUD Operations

        public DataTable GetAllStudents()
        {
            string query = @"
                SELECT s.*,
                       CONCAT(s.first_name, ' ', s.last_name) AS full_name,
                       c.course_name, c.course_code,
                       a.application_no
                FROM students s
                LEFT JOIN courses c ON s.course_id = c.id
                LEFT JOIN applications a ON s.application_id = a.id
                ORDER BY s.id DESC";

            return ExecuteDataTable(query);
        }

        public DataRow GetStudentById(int id)
        {
            string query = @"
                SELECT s.*,
                       CONCAT(s.first_name, ' ', s.last_name) AS full_name,
                       c.course_name, c.course_code, c.duration, c.tuition_fee,
                       a.application_no
                FROM students s
                LEFT JOIN courses c ON s.course_id = c.id
                LEFT JOIN applications a ON s.application_id = a.id
                WHERE s.id = @id LIMIT 1";

            DataRow row = ExecuteSingleRow(query, new MySqlParameter("@id", id));
            if (row == null)
                throw new AdmissionRecordNotFoundException("Student", id);

            return row;
        }

        public int UpdateStudentStatus(int id, string status)
        {
            return ExecuteNonQuery(
                "UPDATE students SET status = @st WHERE id = @id",
                new MySqlParameter("@st", status),
                new MySqlParameter("@id", id));
        }

        #endregion

        #region Courses CRUD Operations

        public DataTable GetAllCourses()
        {
            string query = @"
                SELECT c.*,
                       (SELECT COUNT(*) FROM inquiries i WHERE i.course_id = c.id) AS inquiry_count,
                       (SELECT COUNT(*) FROM applications a WHERE a.course_id = c.id) AS app_count,
                       (SELECT COUNT(*) FROM students s WHERE s.course_id = c.id) AS student_count
                FROM courses c
                ORDER BY c.id DESC";

            return ExecuteDataTable(query);
        }

        public DataRow GetCourseById(int id)
        {
            string query = "SELECT * FROM courses WHERE id = @id LIMIT 1";
            DataRow row = ExecuteSingleRow(query, new MySqlParameter("@id", id));
            if (row == null)
                throw new AdmissionRecordNotFoundException("Course", id);
            return row;
        }

        public int SaveCourse(CourseModel course)
        {
            if (course == null) throw new ArgumentNullException("course");

            if (course.Id > 0)
            {
                string sql = @"
                    UPDATE courses
                    SET course_name = @name, course_code = @code, department = @dept, level = @level,
                        mode = @mode, duration = @duration, total_semesters = @semesters, total_seats = @seats,
                        tuition_fee = @tuition, registration_fee = @regFee, other_charges = @other,
                        scholarship_types = @scholarship, min_qualification = @minQual, min_percentage = @minPct,
                        entrance_exam = @exam, accreditation = @accred, highlights = @highlights,
                        description = @desc, status = @status
                    WHERE id = @id";

                return ExecuteNonQuery(sql,
                    new MySqlParameter("@name", course.CourseName),
                    new MySqlParameter("@code", course.CourseCode ?? string.Empty),
                    new MySqlParameter("@dept", course.Department ?? (object)DBNull.Value),
                    new MySqlParameter("@level", course.Level ?? (object)DBNull.Value),
                    new MySqlParameter("@mode", course.Mode ?? (object)DBNull.Value),
                    new MySqlParameter("@duration", course.Duration ?? "3 Years"),
                    new MySqlParameter("@semesters", course.TotalSemesters.HasValue ? (object)course.TotalSemesters.Value : DBNull.Value),
                    new MySqlParameter("@seats", course.TotalSeats.HasValue ? (object)course.TotalSeats.Value : DBNull.Value),
                    new MySqlParameter("@tuition", course.TuitionFee.HasValue ? (object)course.TuitionFee.Value : DBNull.Value),
                    new MySqlParameter("@regFee", course.RegistrationFee.HasValue ? (object)course.RegistrationFee.Value : DBNull.Value),
                    new MySqlParameter("@other", course.OtherCharges.HasValue ? (object)course.OtherCharges.Value : DBNull.Value),
                    new MySqlParameter("@scholarship", course.ScholarshipTypes ?? (object)DBNull.Value),
                    new MySqlParameter("@minQual", course.MinQualification ?? (object)DBNull.Value),
                    new MySqlParameter("@minPct", course.MinPercentage.HasValue ? (object)course.MinPercentage.Value : DBNull.Value),
                    new MySqlParameter("@exam", course.EntranceExam ?? (object)DBNull.Value),
                    new MySqlParameter("@accred", course.Accreditation ?? (object)DBNull.Value),
                    new MySqlParameter("@highlights", course.Highlights ?? (object)DBNull.Value),
                    new MySqlParameter("@desc", course.Description ?? string.Empty),
                    new MySqlParameter("@status", course.Status ?? "Active"),
                    new MySqlParameter("@id", course.Id));
            }
            else
            {
                string sql = @"
                    INSERT INTO courses
                    (course_name, course_code, department, level, mode, duration, total_semesters, total_seats,
                     tuition_fee, registration_fee, other_charges, scholarship_types, min_qualification,
                     min_percentage, entrance_exam, accreditation, highlights, description, status)
                    VALUES
                    (@name, @code, @dept, @level, @mode, @duration, @semesters, @seats,
                     @tuition, @regFee, @other, @scholarship, @minQual,
                     @minPct, @exam, @accred, @highlights, @desc, @status);
                    SELECT LAST_INSERT_ID();";

                return ExecuteScalarInt(sql,
                    new MySqlParameter("@name", course.CourseName),
                    new MySqlParameter("@code", course.CourseCode ?? string.Empty),
                    new MySqlParameter("@dept", course.Department ?? (object)DBNull.Value),
                    new MySqlParameter("@level", course.Level ?? (object)DBNull.Value),
                    new MySqlParameter("@mode", course.Mode ?? (object)DBNull.Value),
                    new MySqlParameter("@duration", course.Duration ?? "3 Years"),
                    new MySqlParameter("@semesters", course.TotalSemesters.HasValue ? (object)course.TotalSemesters.Value : DBNull.Value),
                    new MySqlParameter("@seats", course.TotalSeats.HasValue ? (object)course.TotalSeats.Value : DBNull.Value),
                    new MySqlParameter("@tuition", course.TuitionFee.HasValue ? (object)course.TuitionFee.Value : DBNull.Value),
                    new MySqlParameter("@regFee", course.RegistrationFee.HasValue ? (object)course.RegistrationFee.Value : DBNull.Value),
                    new MySqlParameter("@other", course.OtherCharges.HasValue ? (object)course.OtherCharges.Value : DBNull.Value),
                    new MySqlParameter("@scholarship", course.ScholarshipTypes ?? (object)DBNull.Value),
                    new MySqlParameter("@minQual", course.MinQualification ?? (object)DBNull.Value),
                    new MySqlParameter("@minPct", course.MinPercentage.HasValue ? (object)course.MinPercentage.Value : DBNull.Value),
                    new MySqlParameter("@exam", course.EntranceExam ?? (object)DBNull.Value),
                    new MySqlParameter("@accred", course.Accreditation ?? (object)DBNull.Value),
                    new MySqlParameter("@highlights", course.Highlights ?? (object)DBNull.Value),
                    new MySqlParameter("@desc", course.Description ?? string.Empty),
                    new MySqlParameter("@status", course.Status ?? "Active"));
            }
        }

        public int DeleteCourse(int id)
        {
            return ExecuteNonQuery("DELETE FROM courses WHERE id = @id", new MySqlParameter("@id", id));
        }

        #endregion

        #region Dropdown & Lookups

        public DataTable GetCoursesDropdown()
        {
            return ExecuteDataTable("SELECT id, course_name, course_code FROM courses WHERE status = 'Active' ORDER BY course_name");
        }

        public DataTable GetCounselorsDropdown()
        {
            return ExecuteDataTable("SELECT id, name, email FROM users WHERE role_id = 3 AND status = 'Active' ORDER BY name");
        }

        public DataTable GetInquiriesDropdown()
        {
            return ExecuteDataTable(@"
                SELECT id, CONCAT(inquiry_no, ' - ', first_name, ' ', last_name) AS label, course_id, counselor_id
                FROM inquiries
                ORDER BY id DESC");
        }

        public DataTable GetApplicationsDropdown()
        {
            return ExecuteDataTable(@"
                SELECT a.id, CONCAT(a.application_no, ' - ', i.first_name, ' ', i.last_name, ' (', c.course_code, ')') AS label
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                ORDER BY a.id DESC");
        }

        #endregion

        #region Reports & Analytics (Syllabus: LINQ to Objects, Generics, Disconnected ADO.NET)

        public DataTable GetInquiriesReport(DateTime? fromDate, DateTime? toDate, string courseId, string status)
        {
            string query = @"
                SELECT i.*, 
                       CONCAT(i.first_name, ' ', i.last_name) AS full_name,
                       c.course_name, c.course_code,
                       u.name AS counselor_name
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                WHERE 1=1";

            List<MySqlParameter> parameters = new List<MySqlParameter>();

            if (fromDate.HasValue)
            {
                query += " AND DATE(i.created_at) >= @fromDate";
                parameters.Add(new MySqlParameter("@fromDate", fromDate.Value.ToString("yyyy-MM-dd")));
            }
            if (toDate.HasValue)
            {
                query += " AND DATE(i.created_at) <= @toDate";
                parameters.Add(new MySqlParameter("@toDate", toDate.Value.ToString("yyyy-MM-dd")));
            }
            if (!string.IsNullOrWhiteSpace(courseId) && courseId != "all")
            {
                query += " AND i.course_id = @courseId";
                parameters.Add(new MySqlParameter("@courseId", courseId));
            }
            if (!string.IsNullOrWhiteSpace(status) && status != "all")
            {
                query += " AND i.status = @status";
                parameters.Add(new MySqlParameter("@status", status));
            }

            query += " ORDER BY i.id DESC";

            return ExecuteDataTable(query, parameters.ToArray());
        }

        public DataTable GetAdmissionsReport(DateTime? fromDate, DateTime? toDate, string courseId, string status)
        {
            string query = @"
                SELECT a.*,
                       CONCAT(COALESCE(i.first_name, ''), ' ', COALESCE(i.last_name, '')) AS applicant_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       i.city AS applicant_city,
                       c.course_name, c.course_code, c.tuition_fee,
                       u.name AS counselor_name
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                WHERE 1=1";

            List<MySqlParameter> parameters = new List<MySqlParameter>();

            if (fromDate.HasValue)
            {
                query += " AND a.application_date >= @fromDate";
                parameters.Add(new MySqlParameter("@fromDate", fromDate.Value.ToString("yyyy-MM-dd")));
            }
            if (toDate.HasValue)
            {
                query += " AND a.application_date <= @toDate";
                parameters.Add(new MySqlParameter("@toDate", toDate.Value.ToString("yyyy-MM-dd")));
            }
            if (!string.IsNullOrWhiteSpace(courseId) && courseId != "all")
            {
                query += " AND a.course_id = @courseId";
                parameters.Add(new MySqlParameter("@courseId", courseId));
            }
            if (!string.IsNullOrWhiteSpace(status) && status != "all")
            {
                query += " AND a.status = @status";
                parameters.Add(new MySqlParameter("@status", status));
            }

            query += " ORDER BY a.id DESC";

            return ExecuteDataTable(query, parameters.ToArray());
        }

        #endregion

        #region User & Profile Operations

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

        public int UpdateUserProfile(int userId, string name, string email, string phone)
        {
            return UpdateUserProfile(userId, name, email, phone, null, null, null, null);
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

        public bool ChangePassword(int userId, string currentPassword, string newPassword, out string errorMessage)
        {
            errorMessage = null;
            DataRow userRow = ExecuteSingleRow("SELECT password FROM users WHERE id = @id LIMIT 1", new MySqlParameter("@id", userId));
            if (userRow == null)
            {
                errorMessage = "User account not found.";
                return false;
            }

            string storedPassword = Convert.ToString(userRow["password"]);
            if (!AdminDatabase.VerifyPasswordHash(currentPassword, storedPassword))
            {
                errorMessage = "Current password is incorrect.";
                return false;
            }

            string newHash = AdminDatabase.CreatePasswordHash(newPassword);
            int rows = ExecuteNonQuery("UPDATE users SET password = @pwd WHERE id = @id",
                new MySqlParameter("@pwd", newHash),
                new MySqlParameter("@id", userId));

            if (rows <= 0)
            {
                errorMessage = "Failed to update password.";
                return false;
            }

            LogAction("Password Changed", "Admission Manager updated their password.", "Admission Manager");
            return true;
        }

        #endregion

        #region Unified Calendar Events (Counseling & Follow-ups)

        public List<CalendarEventDto> GetUnifiedCalendarEvents(int? counselorId = null)
        {
            List<CalendarEventDto> list = new List<CalendarEventDto>();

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

                    list.Add(new CalendarEventDto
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
                        DetailsUrl = VirtualPathUtility.ToAbsolute("~/Admission-Manager/Counseling_Details.aspx?id=" + r["id"]),
                        ColorClass = colorClass
                    });
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[Error in GetUnifiedCalendarEvents CS] " + ex.Message);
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

                    list.Add(new CalendarEventDto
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
                        DetailsUrl = VirtualPathUtility.ToAbsolute("~/Admission-Manager/Followup-Details.aspx?id=" + r["id"]),
                        ColorClass = colorClass
                    });
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("[Error in GetUnifiedCalendarEvents FUP] " + ex.Message);
            }

            return list;
        }

        #endregion
    }

    [Serializable]
    public class CalendarEventDto
    {
        public int Id { get; set; }
        public string EventType { get; set; } // "counseling" or "followup"
        public string EventTypeLabel { get; set; } // "Counseling Session" or "Follow-up"
        public string EventNo { get; set; }
        public string StudentName { get; set; }
        public string StudentPhone { get; set; }
        public string StudentEmail { get; set; }
        public string CourseName { get; set; }
        public int CounselorId { get; set; }
        public string CounselorName { get; set; }
        public string EventDate { get; set; } // "yyyy-MM-dd"
        public string EventTime { get; set; } // "hh:mm tt"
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

    #region Base Page for Admission Manager (Syllabus: Web Programming, State Management, Controls)

    /// <summary>
    /// Base page for all Admission Manager pages.
    /// Implements Authentication check, State Management (Session, ViewState, Application),
    /// and standard formatting/alerting helpers.
    /// </summary>
    public class AdmissionManagerBasePage : Page
    {
        private AdmissionManagerRepository _repo;

        public AdmissionManagerRepository Repo
        {
            get
            {
                if (_repo == null)
                    _repo = new AdmissionManagerRepository();
                return _repo;
            }
        }

        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            // Syllabus: Server-Side State Management - Session & Application
            EnsureAuthenticatedSession();
        }

        /// <summary>
        /// Ensures the user is logged in as Admission Manager.
        /// If not logged in, redirects to Login page.
        /// </summary>
        protected void EnsureAuthenticatedSession()
        {
            if (Session["UserId"] == null)
            {
                // User is not logged in - redirect to login page
                Response.Redirect("~/Authentication/Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            // Application state tracking
            if (Application["TotalAdmissionsProcessed"] == null)
                Application["TotalAdmissionsProcessed"] = 0;
        }

        protected void EnsureAuthenticated()
        {
            EnsureAuthenticatedSession();
        }

        protected void LogError(string context, Exception ex)
        {
            System.Diagnostics.Trace.WriteLine(string.Format("[Error in {0}] {1}", context, ex != null ? ex.Message : "Unknown error"));
        }

        protected int CurrentUserId
        {
            get { return (Session["UserId"] != null) ? Convert.ToInt32(Session["UserId"]) : 2; }
        }

        protected string CurrentUserName
        {
            get { return (Session["UserName"] != null) ? Session["UserName"].ToString() : "Admission Manager"; }
        }

        protected int GetQueryId(string paramName = "id")
        {
            int id;
            return int.TryParse(Request.QueryString[paramName], out id) && id > 0 ? id : 0;
        }

        protected void ShowAlert(string message, bool isSuccess = true)
        {
            string cleanMessage = HttpUtility.JavaScriptStringEncode(message ?? string.Empty);
            string script = string.Format("alert('{0}');", cleanMessage);
            ClientScript.RegisterStartupScript(GetType(), Guid.NewGuid().ToString(), script, true);
        }

        public string FormatDate(object date)
        {
            if (date == null || date == DBNull.Value) return "—";
            DateTime dt;
            return DateTime.TryParse(date.ToString(), out dt) ? dt.ToString("dd MMM yyyy") : "—";
        }

        public string FormatDateTime(object dateTime)
        {
            if (dateTime == null || dateTime == DBNull.Value) return "—";
            DateTime dt;
            return DateTime.TryParse(dateTime.ToString(), out dt) ? dt.ToString("dd MMM yyyy hh:mm tt") : "—";
        }

        public string FormatCurrency(object amount)
        {
            if (amount == null || amount == DBNull.Value) return "₹0.00";
            decimal val;
            return decimal.TryParse(amount.ToString(), out val) ? string.Format("₹{0:N2}", val) : "₹0.00";
        }

        public string GetInitials(object name)
        {
            if (name == null || name == DBNull.Value) return "AM";
            string text = name.ToString().Trim();
            if (text.Length == 0) return "AM";
            string[] parts = text.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length == 1) return parts[0].Substring(0, 1).ToUpperInvariant();
            return (parts[0].Substring(0, 1) + parts[parts.Length - 1].Substring(0, 1)).ToUpperInvariant();
        }

        public string GetStatusBadgeClass(object status)
        {
            string s = Convert.ToString(status ?? "").Trim().ToLowerInvariant();
            if (s == "approved" || s == "enrolled" || s == "active" || s == "qualified" || s == "completed" || s == "verified")
                return "badge-success";
            if (s == "rejected" || s == "cancelled" || s == "lost" || s == "inactive")
                return "badge-danger";
            if (s == "under review" || s == "document verification" || s == "contacted" || s == "online" || s == "zoom")
                return "badge-info";
            if (s == "scheduled" || s == "pending")
                return "badge-warning";
            return "badge-primary";
        }

        public string GetPriorityClass(object priority)
        {
            string p = Convert.ToString(priority ?? "").Trim().ToLowerInvariant();
            if (p == "high") return "high";
            if (p == "low") return "low";
            return "medium";
        }
    }

    #endregion
}
