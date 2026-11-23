using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using MySql.Data.MySqlClient;

/// <summary>
/// Central MySQL database connection and helper layer for the Admin panel.
/// </summary>
public static class AdminDatabase
{
    private static string ConnectionString
    {
        get
        {
            ConnectionStringSettings settings =
                ConfigurationManager.ConnectionStrings["EduCRMConnection"]
                ?? ConfigurationManager.ConnectionStrings["EduFlowDB"];

            if (settings != null && !string.IsNullOrWhiteSpace(settings.ConnectionString))
            {
                return settings.ConnectionString;
            }

            return "Server=localhost;Port=3306;Database=educrm;Uid=root;Pwd=;SslMode=Disabled;";
        }
    }

    public static MySqlConnection GetConnection()
    {
        return new MySqlConnection(ConnectionString);
    }

    public static string CreatePasswordHash(string plainPassword)
    {
        const int iterations = 100000;
        byte[] salt = new byte[16];

        using (RandomNumberGenerator rng = RandomNumberGenerator.Create())
        {
            rng.GetBytes(salt);
        }

        byte[] hash;
        using (Rfc2898DeriveBytes pbkdf2 = new Rfc2898DeriveBytes(
            plainPassword, salt, iterations, HashAlgorithmName.SHA256))
        {
            hash = pbkdf2.GetBytes(32);
        }

        return "PBKDF2-SHA256$" +
               iterations + "$" +
               Convert.ToBase64String(salt) + "$" +
               Convert.ToBase64String(hash);
    }

    public static bool VerifyPasswordHash(string plainPassword, string storedHash)
    {
        if (string.IsNullOrEmpty(plainPassword) || string.IsNullOrEmpty(storedHash))
            return false;

        if (!storedHash.StartsWith("PBKDF2-SHA256$", StringComparison.Ordinal))
            return string.Equals(plainPassword, storedHash, StringComparison.Ordinal);

        string[] parts = storedHash.Split('$');
        if (parts.Length != 4)
            return false;

        int iterations;
        if (!int.TryParse(parts[1], out iterations))
            return false;

        byte[] salt = Convert.FromBase64String(parts[2]);
        byte[] expectedHash = Convert.FromBase64String(parts[3]);

        byte[] actualHash;
        using (Rfc2898DeriveBytes pbkdf2 = new Rfc2898DeriveBytes(
            plainPassword, salt, iterations, HashAlgorithmName.SHA256))
        {
            actualHash = pbkdf2.GetBytes(expectedHash.Length);
        }

        if (actualHash.Length != expectedHash.Length)
            return false;

        int diff = 0;
        for (int i = 0; i < actualHash.Length; i++)
        {
            diff |= actualHash[i] ^ expectedHash[i];
        }
        return diff == 0;
    }
}

namespace EduFlow.Admin.Backend
{
    /// <summary>
    /// Abstract base repository demonstrating Abstraction, Encapsulation, and Polymorphism.
    /// </summary>
    public abstract class AdminRepositoryBase
    {
        protected abstract string TableName { get; }

        protected MySqlConnection CreateConnection()
        {
            return AdminDatabase.GetConnection();
        }

        public virtual int GetTotalCount()
        {
            return ExecuteScalarInt("SELECT COUNT(*) FROM " + TableName);
        }

        protected int ExecuteScalarInt(string query, params MySqlParameter[] parameters)
        {
            using (MySqlConnection con = CreateConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, con))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                con.Open();
                object result = cmd.ExecuteScalar();
                return (result == null || result == DBNull.Value) ? 0 : Convert.ToInt32(result);
            }
        }

        protected DataTable ExecuteDataTable(string query, params MySqlParameter[] parameters)
        {
            DataTable dt = new DataTable();
            using (MySqlConnection con = CreateConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, con))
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

        protected DataRow ExecuteSingleRow(string query, params MySqlParameter[] parameters)
        {
            DataTable dt = ExecuteDataTable(query, parameters);
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }

        protected int ExecuteNonQuery(string query, params MySqlParameter[] parameters)
        {
            using (MySqlConnection con = CreateConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, con))
            {
                if (parameters != null && parameters.Length > 0)
                    cmd.Parameters.AddRange(parameters);

                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }

    public class AdminUserRepository : AdminRepositoryBase
    {
        protected override string TableName { get { return "users"; } }

        public DataTable GetAllUsers()
        {
            return ExecuteDataTable(@"
                SELECT u.id, u.role_id, r.role_name, u.name, u.email, u.phone, u.status, u.created_at
                FROM users u
                LEFT JOIN roles r ON u.role_id = r.id
                ORDER BY u.id DESC");
        }

        public DataRow GetUserById(int userId)
        {
            return ExecuteSingleRow(@"
                SELECT u.id, u.role_id, r.role_name, u.name, u.email, u.phone, u.status, u.created_at
                FROM users u
                LEFT JOIN roles r ON u.role_id = r.id
                WHERE u.id = @id LIMIT 1",
                new MySqlParameter("@id", userId));
        }

        public DataRow GetUserByEmail(string email)
        {
            return ExecuteSingleRow(@"
                SELECT u.id, u.role_id, r.role_name, u.name, u.email, u.phone, u.password, u.status, u.created_at
                FROM users u
                LEFT JOIN roles r ON u.role_id = r.id
                WHERE u.email = @email LIMIT 1",
                new MySqlParameter("@email", email));
        }

        public int GetRoleIdByName(string roleName)
        {
            return ExecuteScalarInt(
                "SELECT id FROM roles WHERE role_name = @roleName LIMIT 1",
                new MySqlParameter("@roleName", roleName));
        }

        public int UpdateUser(int userId, int roleId, string name, string email, string phone, string status)
        {
            return ExecuteNonQuery(@"
                UPDATE users
                SET role_id = @roleId, name = @name, email = @email, phone = @phone, status = @status
                WHERE id = @id",
                new MySqlParameter("@roleId", roleId),
                new MySqlParameter("@name", name),
                new MySqlParameter("@email", email),
                new MySqlParameter("@phone", phone ?? (object)DBNull.Value),
                new MySqlParameter("@status", status),
                new MySqlParameter("@id", userId));
        }

        public int UpdateProfile(int userId, string name, string email, string phone)
        {
            return ExecuteNonQuery(@"
                UPDATE users
                SET name = @name, email = @email, phone = @phone
                WHERE id = @id",
                new MySqlParameter("@name", name),
                new MySqlParameter("@email", email),
                new MySqlParameter("@phone", phone ?? (object)DBNull.Value),
                new MySqlParameter("@id", userId));
        }

        public bool ChangePassword(int userId, string currentPlain, string newPlain, out string errorMessage)
        {
            errorMessage = null;
            DataRow row = ExecuteSingleRow("SELECT password FROM users WHERE id = @id LIMIT 1",
                new MySqlParameter("@id", userId));

            if (row == null)
            {
                errorMessage = "User account not found.";
                return false;
            }

            string stored = Convert.ToString(row["password"]);
            if (!AdminDatabase.VerifyPasswordHash(currentPlain, stored))
            {
                errorMessage = "Current password is incorrect.";
                return false;
            }

            string newHash = AdminDatabase.CreatePasswordHash(newPlain);
            int affected = ExecuteNonQuery(
                "UPDATE users SET password = @pwd WHERE id = @id",
                new MySqlParameter("@pwd", newHash),
                new MySqlParameter("@id", userId));

            if (affected <= 0)
            {
                errorMessage = "Unable to update password.";
                return false;
            }
            return true;
        }

        public int DeleteUser(int userId)
        {
            return ExecuteNonQuery("DELETE FROM users WHERE id = @id",
                new MySqlParameter("@id", userId));
        }

        public DataTable GetRolesWithUserCounts()
        {
            return ExecuteDataTable(@"
                SELECT r.id, r.role_name,
                       COALESCE(r.description, '') AS description,
                       COALESCE(r.color, 'primary') AS color,
                       COALESCE(r.is_system, 0) AS is_system,
                       COUNT(DISTINCT u.id) AS user_count,
                       COUNT(DISTINCT rp.permission_code) AS permission_count
                FROM roles r
                LEFT JOIN users u ON r.id = u.role_id
                LEFT JOIN role_permissions rp ON r.id = rp.role_id
                GROUP BY r.id, r.role_name, r.description, r.color, r.is_system
                ORDER BY r.id ASC");
        }

        public int CreateRole(string roleName)
        {
            return CreateRole(roleName, null, "primary", null);
        }

        public int CreateRole(string roleName, string description, string color, List<string> permissions = null)
        {
            using (var conn = AdminDatabase.GetConnection())
            {
                conn.Open();
                using (var cmd = new MySqlCommand(
                    "INSERT INTO roles (role_name, description, color, is_system) VALUES (@name, @desc, @color, 0); SELECT LAST_INSERT_ID();", conn))
                {
                    cmd.Parameters.AddWithValue("@name", roleName.Trim());
                    cmd.Parameters.AddWithValue("@desc", string.IsNullOrWhiteSpace(description) ? (object)DBNull.Value : description.Trim());
                    cmd.Parameters.AddWithValue("@color", string.IsNullOrWhiteSpace(color) ? "primary" : color.Trim());
                    int roleId = Convert.ToInt32(cmd.ExecuteScalar());

                    if (permissions != null && permissions.Count > 0)
                    {
                        SaveRolePermissions(roleId, permissions, conn);
                    }
                    return roleId;
                }
            }
        }

        public bool UpdateRole(int roleId, string roleName, string description, string color, List<string> permissions = null)
        {
            using (var conn = AdminDatabase.GetConnection())
            {
                conn.Open();
                using (var cmd = new MySqlCommand(
                    "UPDATE roles SET role_name = @name, description = @desc, color = @color WHERE id = @id", conn))
                {
                    cmd.Parameters.AddWithValue("@name", roleName.Trim());
                    cmd.Parameters.AddWithValue("@desc", string.IsNullOrWhiteSpace(description) ? (object)DBNull.Value : description.Trim());
                    cmd.Parameters.AddWithValue("@color", string.IsNullOrWhiteSpace(color) ? "primary" : color.Trim());
                    cmd.Parameters.AddWithValue("@id", roleId);
                    int rows = cmd.ExecuteNonQuery();

                    if (permissions != null)
                    {
                        SaveRolePermissions(roleId, permissions, conn);
                    }
                    return rows > 0;
                }
            }
        }

        public bool DeleteRole(int roleId, out string errorMessage)
        {
            errorMessage = null;
            if (roleId == 1)
            {
                errorMessage = "Cannot delete the Super Admin role.";
                return false;
            }

            using (var conn = AdminDatabase.GetConnection())
            {
                conn.Open();

                // Check if any users have this role
                using (var checkCmd = new MySqlCommand("SELECT COUNT(*) FROM users WHERE role_id = @id", conn))
                {
                    checkCmd.Parameters.AddWithValue("@id", roleId);
                    int userCount = Convert.ToInt32(checkCmd.ExecuteScalar());
                    if (userCount > 0)
                    {
                        errorMessage = string.Format("Cannot delete this role because {0} user(s) are currently assigned to it. Please reassign those users to another role first.", userCount);
                        return false;
                    }
                }

                // Delete role_permissions first (or cascade)
                using (var delPerms = new MySqlCommand("DELETE FROM role_permissions WHERE role_id = @id", conn))
                {
                    delPerms.Parameters.AddWithValue("@id", roleId);
                    delPerms.ExecuteNonQuery();
                }

                // Delete the role
                using (var delRole = new MySqlCommand("DELETE FROM roles WHERE id = @id", conn))
                {
                    delRole.Parameters.AddWithValue("@id", roleId);
                    int rows = delRole.ExecuteNonQuery();
                    return rows > 0;
                }
            }
        }

        public List<string> GetRolePermissions(int roleId)
        {
            List<string> list = new List<string>();
            using (var conn = AdminDatabase.GetConnection())
            {
                conn.Open();
                using (var cmd = new MySqlCommand("SELECT permission_code FROM role_permissions WHERE role_id = @id", conn))
                {
                    cmd.Parameters.AddWithValue("@id", roleId);
                    using (var r = cmd.ExecuteReader())
                    {
                        while (r.Read())
                        {
                            list.Add(r["permission_code"].ToString().ToLowerInvariant());
                        }
                    }
                }
            }
            return list;
        }

        public Dictionary<int, List<string>> GetAllRolePermissions()
        {
            var dict = new Dictionary<int, List<string>>();
            using (var conn = AdminDatabase.GetConnection())
            {
                conn.Open();
                using (var cmd = new MySqlCommand("SELECT role_id, permission_code FROM role_permissions", conn))
                {
                    using (var r = cmd.ExecuteReader())
                    {
                        while (r.Read())
                        {
                            int rId = Convert.ToInt32(r["role_id"]);
                            string code = r["permission_code"].ToString().ToLowerInvariant();
                            if (!dict.ContainsKey(rId)) dict[rId] = new List<string>();
                            dict[rId].Add(code);
                        }
                    }
                }
            }
            return dict;
        }

        public void SaveRolePermissions(int roleId, List<string> permissions, MySqlConnection conn = null)
        {
            bool shouldClose = false;
            if (conn == null)
            {
                conn = AdminDatabase.GetConnection();
                conn.Open();
                shouldClose = true;
            }

            try
            {
                using (var delCmd = new MySqlCommand("DELETE FROM role_permissions WHERE role_id = @id", conn))
                {
                    delCmd.Parameters.AddWithValue("@id", roleId);
                    delCmd.ExecuteNonQuery();
                }

                if (permissions != null && permissions.Count > 0)
                {
                    foreach (var perm in permissions.Distinct())
                    {
                        if (string.IsNullOrWhiteSpace(perm)) continue;
                        using (var insCmd = new MySqlCommand(
                            "INSERT IGNORE INTO role_permissions (role_id, permission_code) VALUES (@id, @code)", conn))
                        {
                            insCmd.Parameters.AddWithValue("@id", roleId);
                            insCmd.Parameters.AddWithValue("@code", perm.Trim().ToLowerInvariant());
                            insCmd.ExecuteNonQuery();
                        }
                    }
                }
            }
            finally
            {
                if (shouldClose && conn != null)
                {
                    conn.Close();
                }
            }
        }

        public void SaveMatrixPermissions(Dictionary<int, List<string>> matrixData)
        {
            using (var conn = AdminDatabase.GetConnection())
            {
                conn.Open();
                using (var trans = conn.BeginTransaction())
                {
                    try
                    {
                        foreach (var kvp in matrixData)
                        {
                            int roleId = kvp.Key;
                            if (roleId == 1) continue; // Super Admin always keeps full permissions

                            using (var delCmd = new MySqlCommand("DELETE FROM role_permissions WHERE role_id = @id", conn, trans))
                            {
                                delCmd.Parameters.AddWithValue("@id", roleId);
                                delCmd.ExecuteNonQuery();
                            }

                            if (kvp.Value != null)
                            {
                                foreach (var code in kvp.Value.Distinct())
                                {
                                    if (string.IsNullOrWhiteSpace(code)) continue;
                                    using (var insCmd = new MySqlCommand(
                                        "INSERT INTO role_permissions (role_id, permission_code) VALUES (@id, @code)", conn, trans))
                                    {
                                        insCmd.Parameters.AddWithValue("@id", roleId);
                                        insCmd.Parameters.AddWithValue("@code", code.Trim().ToLowerInvariant());
                                        insCmd.ExecuteNonQuery();
                                    }
                                }
                            }
                        }
                        trans.Commit();
                    }
                    catch
                    {
                        trans.Rollback();
                        throw;
                    }
                }
            }
        }
    }

    public class AdminCourseRepository : AdminRepositoryBase
    {
        protected override string TableName { get { return "courses"; } }

        public DataTable GetAllCourses()
        {
            return ExecuteDataTable(@"
                SELECT c.*,
                       (SELECT COUNT(*) FROM inquiries i WHERE i.course_id = c.id) AS inquiry_count,
                       (SELECT COUNT(*) FROM students s WHERE s.course_id = c.id) AS student_count
                FROM courses c
                ORDER BY c.id DESC");
        }

        public DataRow GetCourseById(int courseId)
        {
            return ExecuteSingleRow(
                "SELECT * FROM courses WHERE id = @id LIMIT 1",
                new MySqlParameter("@id", courseId));
        }

        public int InsertCourse(
            string courseName, string courseCode, string department, string level, string mode,
            string duration, int? totalSemesters, int? totalSeats,
            decimal? tuitionFee, decimal? registrationFee, decimal? otherCharges,
            string scholarshipTypes, string minQualification, decimal? minPercentage,
            string entranceExam, string accreditation, string highlights,
            string description, string status)
        {
            return ExecuteNonQuery(@"
                INSERT INTO courses
                (course_name, course_code, department, level, mode, duration, total_semesters, total_seats,
                 tuition_fee, registration_fee, other_charges, scholarship_types, min_qualification,
                 min_percentage, entrance_exam, accreditation, highlights, description, status)
                VALUES
                (@name, @code, @dept, @level, @mode, @duration, @semesters, @seats,
                 @tuition, @regFee, @other, @scholarship, @minQual,
                 @minPct, @exam, @accred, @highlights, @description, @status)",
                new MySqlParameter("@name", courseName),
                new MySqlParameter("@code", string.IsNullOrWhiteSpace(courseCode) ? (object)DBNull.Value : courseCode),
                new MySqlParameter("@dept", string.IsNullOrWhiteSpace(department) ? (object)DBNull.Value : department),
                new MySqlParameter("@level", string.IsNullOrWhiteSpace(level) ? (object)DBNull.Value : level),
                new MySqlParameter("@mode", string.IsNullOrWhiteSpace(mode) ? (object)DBNull.Value : mode),
                new MySqlParameter("@duration", string.IsNullOrWhiteSpace(duration) ? (object)DBNull.Value : duration),
                new MySqlParameter("@semesters", totalSemesters.HasValue ? (object)totalSemesters.Value : DBNull.Value),
                new MySqlParameter("@seats", totalSeats.HasValue ? (object)totalSeats.Value : DBNull.Value),
                new MySqlParameter("@tuition", tuitionFee.HasValue ? (object)tuitionFee.Value : DBNull.Value),
                new MySqlParameter("@regFee", registrationFee.HasValue ? (object)registrationFee.Value : DBNull.Value),
                new MySqlParameter("@other", otherCharges.HasValue ? (object)otherCharges.Value : DBNull.Value),
                new MySqlParameter("@scholarship", string.IsNullOrWhiteSpace(scholarshipTypes) ? (object)DBNull.Value : scholarshipTypes),
                new MySqlParameter("@minQual", string.IsNullOrWhiteSpace(minQualification) ? (object)DBNull.Value : minQualification),
                new MySqlParameter("@minPct", minPercentage.HasValue ? (object)minPercentage.Value : DBNull.Value),
                new MySqlParameter("@exam", string.IsNullOrWhiteSpace(entranceExam) ? (object)DBNull.Value : entranceExam),
                new MySqlParameter("@accred", string.IsNullOrWhiteSpace(accreditation) ? (object)DBNull.Value : accreditation),
                new MySqlParameter("@highlights", string.IsNullOrWhiteSpace(highlights) ? (object)DBNull.Value : highlights),
                new MySqlParameter("@description", string.IsNullOrWhiteSpace(description) ? (object)DBNull.Value : description),
                new MySqlParameter("@status", status));
        }

        public int UpdateCourse(
            int courseId, string courseName, string courseCode, string department, string level, string mode,
            string duration, int? totalSemesters, int? totalSeats,
            decimal? tuitionFee, decimal? registrationFee, decimal? otherCharges,
            string scholarshipTypes, string minQualification, decimal? minPercentage,
            string entranceExam, string description, string status)
        {
            return ExecuteNonQuery(@"
                UPDATE courses
                SET course_name = @name, course_code = @code, department = @dept, level = @level, mode = @mode,
                    duration = @duration, total_semesters = @semesters, total_seats = @seats,
                    tuition_fee = @tuition, registration_fee = @regFee, other_charges = @other,
                    scholarship_types = @scholarship, min_qualification = @minQual, min_percentage = @minPct,
                    entrance_exam = @exam, description = @description, status = @status
                WHERE id = @id",
                new MySqlParameter("@name", courseName),
                new MySqlParameter("@code", string.IsNullOrWhiteSpace(courseCode) ? (object)DBNull.Value : courseCode),
                new MySqlParameter("@dept", string.IsNullOrWhiteSpace(department) ? (object)DBNull.Value : department),
                new MySqlParameter("@level", string.IsNullOrWhiteSpace(level) ? (object)DBNull.Value : level),
                new MySqlParameter("@mode", string.IsNullOrWhiteSpace(mode) ? (object)DBNull.Value : mode),
                new MySqlParameter("@duration", string.IsNullOrWhiteSpace(duration) ? (object)DBNull.Value : duration),
                new MySqlParameter("@semesters", totalSemesters.HasValue ? (object)totalSemesters.Value : DBNull.Value),
                new MySqlParameter("@seats", totalSeats.HasValue ? (object)totalSeats.Value : DBNull.Value),
                new MySqlParameter("@tuition", tuitionFee.HasValue ? (object)tuitionFee.Value : DBNull.Value),
                new MySqlParameter("@regFee", registrationFee.HasValue ? (object)registrationFee.Value : DBNull.Value),
                new MySqlParameter("@other", otherCharges.HasValue ? (object)otherCharges.Value : DBNull.Value),
                new MySqlParameter("@scholarship", string.IsNullOrWhiteSpace(scholarshipTypes) ? (object)DBNull.Value : scholarshipTypes),
                new MySqlParameter("@minQual", string.IsNullOrWhiteSpace(minQualification) ? (object)DBNull.Value : minQualification),
                new MySqlParameter("@minPct", minPercentage.HasValue ? (object)minPercentage.Value : DBNull.Value),
                new MySqlParameter("@exam", string.IsNullOrWhiteSpace(entranceExam) ? (object)DBNull.Value : entranceExam),
                new MySqlParameter("@description", string.IsNullOrWhiteSpace(description) ? (object)DBNull.Value : description),
                new MySqlParameter("@status", status),
                new MySqlParameter("@id", courseId));
        }

        public int DeleteCourse(int courseId)
        {
            return ExecuteNonQuery("DELETE FROM courses WHERE id = @id",
                new MySqlParameter("@id", courseId));
        }
    }

    public class AdminCrmRepository : AdminRepositoryBase
    {
        protected override string TableName { get { return "inquiries"; } }

        public Dictionary<string, int> GetDashboardStats()
        {
            var stats = new Dictionary<string, int>();
            stats["TotalInquiries"] = ExecuteScalarInt("SELECT COUNT(*) FROM inquiries");
            stats["NewInquiries"] = ExecuteScalarInt("SELECT COUNT(*) FROM inquiries WHERE status = 'New'");
            stats["TotalApplications"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications");
            stats["TotalAdmissions"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications WHERE status IN ('Approved','Enrolled')");
            stats["PendingApplications"] = ExecuteScalarInt("SELECT COUNT(*) FROM applications WHERE status IN ('Submitted','Under Review','Document Verification')");
            stats["TotalStudents"] = ExecuteScalarInt("SELECT COUNT(*) FROM students");
            stats["ActiveStudents"] = ExecuteScalarInt("SELECT COUNT(*) FROM students WHERE status = 'Active'");
            stats["TotalCourses"] = ExecuteScalarInt("SELECT COUNT(*) FROM courses");
            stats["ActiveCourses"] = ExecuteScalarInt("SELECT COUNT(*) FROM courses WHERE status = 'Active'");
            stats["TotalUsers"] = ExecuteScalarInt("SELECT COUNT(*) FROM users");
            stats["TotalCounselors"] = ExecuteScalarInt("SELECT COUNT(*) FROM users WHERE role_id = 3");
            stats["TotalCounseling"] = ExecuteScalarInt("SELECT COUNT(*) FROM counseling_sessions");
            stats["PendingFollowups"] = ExecuteScalarInt("SELECT COUNT(*) FROM followups WHERE status = 'Pending'");
            return stats;
        }

        public DataTable GetRecentApplications(int limit = 5)
        {
            return ExecuteDataTable(@"
                SELECT a.id, a.application_no, a.application_date, a.status,
                       CONCAT(i.first_name, ' ', i.last_name) AS applicant_name,
                       c.course_name
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                ORDER BY a.id DESC
                LIMIT @limit",
                new MySqlParameter("@limit", limit));
        }

        public DataTable GetInquiries()
        {
            return ExecuteDataTable(@"
                SELECT i.*, c.course_name, u.name AS counselor_name
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                ORDER BY i.id DESC");
        }

        public DataRow GetInquiryById(int id)
        {
            return ExecuteSingleRow(@"
                SELECT i.*, c.course_name, u.name AS counselor_name
                FROM inquiries i
                LEFT JOIN courses c ON i.course_id = c.id
                LEFT JOIN users u ON i.counselor_id = u.id
                WHERE i.id = @id LIMIT 1",
                new MySqlParameter("@id", id));
        }

        public DataTable GetCounselingSessions()
        {
            return ExecuteDataTable(@"
                SELECT cs.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS student_name,
                       u.name AS counselor_name
                FROM counseling_sessions cs
                LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                LEFT JOIN students s ON cs.student_id = s.id
                LEFT JOIN users u ON cs.counselor_id = u.id
                ORDER BY cs.session_date DESC, cs.id DESC");
        }

        public DataRow GetCounselingById(int id)
        {
            return ExecuteSingleRow(@"
                SELECT cs.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS student_name,
                       COALESCE(i.email, s.email) AS student_email,
                       COALESCE(i.phone, s.phone) AS student_phone,
                       u.name AS counselor_name
                FROM counseling_sessions cs
                LEFT JOIN inquiries i ON cs.inquiry_id = i.id
                LEFT JOIN students s ON cs.student_id = s.id
                LEFT JOIN users u ON cs.counselor_id = u.id
                WHERE cs.id = @id LIMIT 1",
                new MySqlParameter("@id", id));
        }

        public DataTable GetFollowups()
        {
            return ExecuteDataTable(@"
                SELECT f.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS contact_name,
                       COALESCE(i.phone, s.phone) AS contact_phone,
                       u.name AS counselor_name
                FROM followups f
                LEFT JOIN inquiries i ON f.inquiry_id = i.id
                LEFT JOIN students s ON f.student_id = s.id
                LEFT JOIN users u ON f.counselor_id = u.id
                ORDER BY f.followup_date DESC, f.id DESC");
        }

        public DataRow GetFollowupById(int id)
        {
            return ExecuteSingleRow(@"
                SELECT f.*,
                       CONCAT(COALESCE(i.first_name, s.first_name, ''), ' ', COALESCE(i.last_name, s.last_name, '')) AS contact_name,
                       COALESCE(i.email, s.email) AS contact_email,
                       COALESCE(i.phone, s.phone) AS contact_phone,
                       u.name AS counselor_name
                FROM followups f
                LEFT JOIN inquiries i ON f.inquiry_id = i.id
                LEFT JOIN students s ON f.student_id = s.id
                LEFT JOIN users u ON f.counselor_id = u.id
                WHERE f.id = @id LIMIT 1",
                new MySqlParameter("@id", id));
        }

        public DataTable GetApplications()
        {
            return ExecuteDataTable(@"
                SELECT a.*,
                       CONCAT(i.first_name, ' ', i.last_name) AS applicant_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       c.course_name,
                       u.name AS counselor_name
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                ORDER BY a.id DESC");
        }

        public DataRow GetApplicationById(int id)
        {
            return ExecuteSingleRow(@"
                SELECT a.*,
                       CONCAT(i.first_name, ' ', i.last_name) AS applicant_name,
                       i.email AS applicant_email,
                       i.phone AS applicant_phone,
                       i.gender AS applicant_gender,
                       i.date_of_birth AS applicant_dob,
                       i.address AS applicant_address,
                       i.city AS applicant_city,
                       i.previous_qualification,
                       i.previous_institution,
                       c.course_name,
                       u.name AS counselor_name
                FROM applications a
                LEFT JOIN inquiries i ON a.inquiry_id = i.id
                LEFT JOIN courses c ON a.course_id = c.id
                LEFT JOIN users u ON a.counselor_id = u.id
                WHERE a.id = @id LIMIT 1",
                new MySqlParameter("@id", id));
        }

        public DataTable GetDocumentsByApplication(int applicationId)
        {
            return ExecuteDataTable(@"
                SELECT d.*, u.name AS verified_by_name
                FROM documents d
                LEFT JOIN users u ON d.verified_by = u.id
                WHERE d.application_id = @appId
                ORDER BY d.id ASC",
                new MySqlParameter("@appId", applicationId));
        }

        public DataTable GetStudents()
        {
            return ExecuteDataTable(@"
                SELECT s.*, c.course_name, a.application_no
                FROM students s
                LEFT JOIN courses c ON s.course_id = c.id
                LEFT JOIN applications a ON s.application_id = a.id
                ORDER BY s.id DESC");
        }

        public DataRow GetStudentById(int id)
        {
            return ExecuteSingleRow(@"
                SELECT s.*, c.course_name, a.application_no
                FROM students s
                LEFT JOIN courses c ON s.course_id = c.id
                LEFT JOIN applications a ON s.application_id = a.id
                WHERE s.id = @id LIMIT 1",
                new MySqlParameter("@id", id));
        }

        public DataTable GetNotesForInquiry(int inquiryId)
        {
            return ExecuteDataTable(@"
                SELECT n.*, u.name AS author_name
                FROM notes n
                LEFT JOIN users u ON n.user_id = u.id
                WHERE n.inquiry_id = @id
                ORDER BY n.created_at DESC, n.id DESC",
                new MySqlParameter("@id", inquiryId));
        }

        public int InsertInquiryNote(int inquiryId, int? userId, string note)
        {
            return ExecuteNonQuery(@"
                INSERT INTO notes (inquiry_id, user_id, note)
                VALUES (@inquiryId, @userId, @note)",
                new MySqlParameter("@inquiryId", inquiryId),
                new MySqlParameter("@userId", userId.HasValue ? (object)userId.Value : DBNull.Value),
                new MySqlParameter("@note", note));
        }

        // ==========================================
        // INQUIRIES CRUD
        // ==========================================
        public int InsertInquiry(string inquiryNo, string firstName, string lastName, string email, string phone,
            int? courseId, string source, string priority, string status, int? counselorId, string notes)
        {
            return ExecuteNonQuery(@"
                INSERT INTO inquiries (inquiry_no, first_name, last_name, email, phone, course_id, inquiry_source, priority, status, counselor_id, notes)
                VALUES (@no, @fn, @ln, @email, @phone, @courseId, @source, @priority, @status, @counselorId, @notes)",
                new MySqlParameter("@no", inquiryNo),
                new MySqlParameter("@fn", firstName),
                new MySqlParameter("@ln", lastName),
                new MySqlParameter("@email", string.IsNullOrWhiteSpace(email) ? (object)DBNull.Value : email),
                new MySqlParameter("@phone", phone),
                new MySqlParameter("@courseId", courseId.HasValue && courseId.Value > 0 ? (object)courseId.Value : DBNull.Value),
                new MySqlParameter("@source", string.IsNullOrWhiteSpace(source) ? (object)DBNull.Value : source),
                new MySqlParameter("@priority", priority),
                new MySqlParameter("@status", status),
                new MySqlParameter("@counselorId", counselorId.HasValue && counselorId.Value > 0 ? (object)counselorId.Value : DBNull.Value),
                new MySqlParameter("@notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes));
        }

        public int UpdateInquiryStatus(int id, string status, string priority)
        {
            return ExecuteNonQuery(
                "UPDATE inquiries SET status = @status, priority = @priority WHERE id = @id",
                new MySqlParameter("@status", status),
                new MySqlParameter("@priority", priority),
                new MySqlParameter("@id", id));
        }

        public int DeleteInquiry(int id)
        {
            try { ExecuteNonQuery("DELETE FROM notes WHERE inquiry_id = @id", new MySqlParameter("@id", id)); } catch { }
            try { ExecuteNonQuery("DELETE FROM followups WHERE inquiry_id = @id", new MySqlParameter("@id", id)); } catch { }
            try { ExecuteNonQuery("DELETE FROM counseling_sessions WHERE inquiry_id = @id", new MySqlParameter("@id", id)); } catch { }
            try { ExecuteNonQuery("DELETE FROM documents WHERE application_id IN (SELECT id FROM applications WHERE inquiry_id = @id)", new MySqlParameter("@id", id)); } catch { }
            try { ExecuteNonQuery("DELETE FROM application_documents WHERE application_id IN (SELECT id FROM applications WHERE inquiry_id = @id)", new MySqlParameter("@id", id)); } catch { }
            try { ExecuteNonQuery("UPDATE students SET application_id = NULL WHERE application_id IN (SELECT id FROM applications WHERE inquiry_id = @id)", new MySqlParameter("@id", id)); } catch { }
            try { ExecuteNonQuery("DELETE FROM applications WHERE inquiry_id = @id", new MySqlParameter("@id", id)); } catch { }
            return ExecuteNonQuery("DELETE FROM inquiries WHERE id = @id", new MySqlParameter("@id", id));
        }

        // ==========================================
        // COUNSELING CRUD
        // ==========================================
        public int InsertCounselingSession(string sessionNo, int? inquiryId, int counselorId, DateTime sessionDate,
            string sessionTime, string mode, string agenda, string status)
        {
            string safeMode = mode;
            if (string.IsNullOrWhiteSpace(safeMode) || safeMode.Equals("offline", StringComparison.OrdinalIgnoreCase) || safeMode.Equals("In-Person", StringComparison.OrdinalIgnoreCase))
                safeMode = "In Person";
            else if (safeMode.Equals("online", StringComparison.OrdinalIgnoreCase))
                safeMode = "Online";
            else if (safeMode.Equals("phone", StringComparison.OrdinalIgnoreCase))
                safeMode = "Phone";

            return ExecuteNonQuery(@"
                INSERT INTO counseling_sessions (session_no, inquiry_id, counselor_id, session_date, session_time, mode, agenda, status)
                VALUES (@no, @inqId, @cId, @sDate, @sTime, @mode, @agenda, @status)",
                new MySqlParameter("@no", sessionNo),
                new MySqlParameter("@inqId", inquiryId.HasValue && inquiryId.Value > 0 ? (object)inquiryId.Value : DBNull.Value),
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@sDate", sessionDate.ToString("yyyy-MM-dd")),
                new MySqlParameter("@sTime", string.IsNullOrWhiteSpace(sessionTime) ? (object)DBNull.Value : sessionTime),
                new MySqlParameter("@mode", safeMode),
                new MySqlParameter("@agenda", string.IsNullOrWhiteSpace(agenda) ? (object)DBNull.Value : agenda),
                new MySqlParameter("@status", status));
        }

        public int UpdateCounselingStatus(int id, string status)
        {
            return ExecuteNonQuery(
                "UPDATE counseling_sessions SET status = @status WHERE id = @id",
                new MySqlParameter("@status", status),
                new MySqlParameter("@id", id));
        }

        public int DeleteCounselingSession(int id)
        {
            return ExecuteNonQuery("DELETE FROM counseling_sessions WHERE id = @id", new MySqlParameter("@id", id));
        }

        // ==========================================
        // FOLLOW-UPS CRUD
        // ==========================================
        public int InsertFollowup(int? inquiryId, int counselorId, string followupType, string subject,
            string description, DateTime followupDate, string priority, string status)
        {
            return ExecuteNonQuery(@"
                INSERT INTO followups (inquiry_id, counselor_id, followup_type, subject, description, followup_date, priority, status)
                VALUES (@inqId, @cId, @fType, @subject, @desc, @fDate, @priority, @status)",
                new MySqlParameter("@inqId", inquiryId.HasValue && inquiryId.Value > 0 ? (object)inquiryId.Value : DBNull.Value),
                new MySqlParameter("@cId", counselorId),
                new MySqlParameter("@fType", followupType),
                new MySqlParameter("@subject", string.IsNullOrWhiteSpace(subject) ? (object)DBNull.Value : subject),
                new MySqlParameter("@desc", string.IsNullOrWhiteSpace(description) ? (object)DBNull.Value : description),
                new MySqlParameter("@fDate", followupDate.ToString("yyyy-MM-dd HH:mm:ss")),
                new MySqlParameter("@priority", priority),
                new MySqlParameter("@status", status));
        }

        public int UpdateFollowupStatus(int id, string status)
        {
            return ExecuteNonQuery(
                "UPDATE followups SET status = @status WHERE id = @id",
                new MySqlParameter("@status", status),
                new MySqlParameter("@id", id));
        }

        public int DeleteFollowup(int id)
        {
            return ExecuteNonQuery("DELETE FROM followups WHERE id = @id", new MySqlParameter("@id", id));
        }

        // ==========================================
        // APPLICATIONS CRUD
        // ==========================================
        public int InsertApplication(string appNo, int inquiryId, int courseId, int? counselorId, DateTime appDate, string status, string remarks)
        {
            return ExecuteNonQuery(@"
                INSERT INTO applications (application_no, inquiry_id, course_id, counselor_id, application_date, status, remarks)
                VALUES (@no, @inqId, @courseId, @cId, @appDate, @status, @remarks)",
                new MySqlParameter("@no", appNo),
                new MySqlParameter("@inqId", inquiryId),
                new MySqlParameter("@courseId", courseId),
                new MySqlParameter("@cId", counselorId.HasValue && counselorId.Value > 0 ? (object)counselorId.Value : DBNull.Value),
                new MySqlParameter("@appDate", appDate.ToString("yyyy-MM-dd")),
                new MySqlParameter("@status", status),
                new MySqlParameter("@remarks", string.IsNullOrWhiteSpace(remarks) ? (object)DBNull.Value : remarks));
        }

        public int UpdateApplicationStatus(int id, string status)
        {
            return ExecuteNonQuery(
                "UPDATE applications SET status = @status WHERE id = @id",
                new MySqlParameter("@status", status),
                new MySqlParameter("@id", id));
        }

        public int DeleteApplication(int id)
        {
            return ExecuteNonQuery("DELETE FROM applications WHERE id = @id", new MySqlParameter("@id", id));
        }

        // ==========================================
        // STUDENTS CRUD
        // ==========================================
        public int InsertStudent(string studentNo, int? courseId, string firstName, string lastName, string email,
            string phone, DateTime admissionDate, string batchName, string status)
        {
            return ExecuteNonQuery(@"
                INSERT INTO students (student_no, course_id, first_name, last_name, email, phone, admission_date, batch_name, status)
                VALUES (@no, @courseId, @fn, @ln, @email, @phone, @admDate, @batch, @status)",
                new MySqlParameter("@no", studentNo),
                new MySqlParameter("@courseId", courseId.HasValue && courseId.Value > 0 ? (object)courseId.Value : DBNull.Value),
                new MySqlParameter("@fn", firstName),
                new MySqlParameter("@ln", lastName),
                new MySqlParameter("@email", string.IsNullOrWhiteSpace(email) ? (object)DBNull.Value : email),
                new MySqlParameter("@phone", string.IsNullOrWhiteSpace(phone) ? (object)DBNull.Value : phone),
                new MySqlParameter("@admDate", admissionDate.ToString("yyyy-MM-dd")),
                new MySqlParameter("@batch", string.IsNullOrWhiteSpace(batchName) ? (object)DBNull.Value : batchName),
                new MySqlParameter("@status", status));
        }

        public int UpdateStudentStatus(int id, string status)
        {
            return ExecuteNonQuery(
                "UPDATE students SET status = @status WHERE id = @id",
                new MySqlParameter("@status", status),
                new MySqlParameter("@id", id));
        }

        public int DeleteStudent(int id)
        {
            return ExecuteNonQuery("DELETE FROM students WHERE id = @id", new MySqlParameter("@id", id));
        }

        public DataTable GetCounselorsDropdown()
        {
            return ExecuteDataTable("SELECT id, name FROM users WHERE role_id = 3 AND status = 'Active' ORDER BY name");
        }

        public DataTable GetCoursesDropdown()
        {
            return ExecuteDataTable("SELECT id, course_name FROM courses WHERE status = 'Active' ORDER BY course_name");
        }

        public DataTable GetInquiriesDropdown()
        {
            return ExecuteDataTable("SELECT id, CONCAT(inquiry_no, ' - ', first_name, ' ', last_name) AS label FROM inquiries ORDER BY id DESC");
        }

        public DataTable GetNotesForStudent(int studentId)
        {
            return ExecuteDataTable(@"
                SELECT n.*, u.name AS author_name
                FROM notes n
                LEFT JOIN users u ON n.user_id = u.id
                WHERE n.student_id = @id
                ORDER BY n.created_at DESC",
                new MySqlParameter("@id", studentId));
        }
    }

    /// <summary>
    /// Base Page class for Admin pages demonstrating Inheritance and shared State/UI helpers.
    /// </summary>
    public class AdminBasePage : Page
    {
        protected void EnsureAdmin()
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Authentication/Login.aspx");
                return;
            }
        }

        protected void ShowAlert(string message)
        {
            string safe = HttpUtility.JavaScriptStringEncode(message ?? string.Empty);
            ClientScript.RegisterStartupScript(
                GetType(),
                Guid.NewGuid().ToString(),
                "alert('" + safe + "');",
                true);
        }

        protected int GetQueryId(string key = "id")
        {
            int id;
            return int.TryParse(Request.QueryString[key], out id) && id > 0 ? id : 0;
        }

        public string FormatDate(object date)
        {
            if (date == null || date == DBNull.Value)
                return "—";
            DateTime dt;
            return DateTime.TryParse(date.ToString(), out dt) ? dt.ToString("dd MMM yyyy") : "—";
        }

        public string GetInitials(object name)
        {
            if (name == null || name == DBNull.Value)
                return "U";
            string text = name.ToString().Trim();
            if (text.Length == 0)
                return "U";
            string[] parts = text.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length == 1)
                return parts[0].Substring(0, 1).ToUpperInvariant();
            return (parts[0].Substring(0, 1) + parts[parts.Length - 1].Substring(0, 1)).ToUpperInvariant();
        }
    }
}
