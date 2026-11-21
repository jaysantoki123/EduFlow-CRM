using System;
using System.Data;
using System.Web.UI.WebControls;
using EduFlow.Counselor.Backend;

namespace EduFlow.Counselor
{
    public partial class Profile : CounselorBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            try
            {
                int userId = CurrentCounselorId;
                DataRow userRow = Repo.GetUserById(userId);

                if (userRow != null)
                {
                    string fullName = Convert.ToString(userRow["name"]);
                    string email = Convert.ToString(userRow["email"]);
                    string phone = Convert.ToString(userRow["phone"]);
                    string role = Convert.ToString(userRow["role_name"] ?? "Counselor");

                    DateTime createdAt = DateTime.Now.AddYears(-1);
                    if (userRow.Table.Columns.Contains("created_at") && userRow["created_at"] != DBNull.Value)
                        DateTime.TryParse(Convert.ToString(userRow["created_at"]), out createdAt);

                    string gender = "Female";
                    if (userRow.Table.Columns.Contains("gender") && userRow["gender"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(userRow["gender"])))
                        gender = Convert.ToString(userRow["gender"]).Trim();
                    else if (Session["UserGender"] != null)
                        gender = Session["UserGender"].ToString();

                    DateTime dob = new DateTime(1992, 5, 15);
                    if (userRow.Table.Columns.Contains("dob") && userRow["dob"] != DBNull.Value)
                        DateTime.TryParse(Convert.ToString(userRow["dob"]), out dob);
                    else if (Session["UserDob"] != null)
                        DateTime.TryParse(Session["UserDob"].ToString(), out dob);

                    string address = "Pune, Maharashtra";
                    if (userRow.Table.Columns.Contains("address") && userRow["address"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(userRow["address"])))
                        address = Convert.ToString(userRow["address"]).Trim();
                    else if (Session["UserAddress"] != null)
                        address = Session["UserAddress"].ToString();

                    string bio = "Guides prospective students through admission counseling and course selection.";
                    if (userRow.Table.Columns.Contains("bio") && userRow["bio"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(userRow["bio"])))
                        bio = Convert.ToString(userRow["bio"]).Trim();
                    else if (Session["UserBio"] != null)
                        bio = Session["UserBio"].ToString();

                    litAvatarInitials.Text = GetInitials(fullName);
                    litProfileName.Text = Server.HtmlEncode(fullName);
                    litViewFullName.Text = Server.HtmlEncode(fullName);
                    litProfileRole.Text = string.IsNullOrEmpty(role) ? "Counselor" : Server.HtmlEncode(role);
                    litViewDesignation.Text = string.IsNullOrEmpty(role) ? "Counselor" : Server.HtmlEncode(role);
                    litEmployeeId.Text = "CNS-" + userId.ToString("D3");
                    litViewEmployeeId.Text = "CNS-" + userId.ToString("D3");
                    litProfileEmail.Text = Server.HtmlEncode(email);
                    litViewEmail.Text = Server.HtmlEncode(email);
                    litProfilePhone.Text = string.IsNullOrEmpty(phone) ? "—" : Server.HtmlEncode(phone);
                    litViewPhone.Text = string.IsNullOrEmpty(phone) ? "—" : Server.HtmlEncode(phone);
                    litJoinedDate.Text = "Joined " + createdAt.ToString("MMM yyyy");

                    litViewGender.Text = Server.HtmlEncode(gender);
                    litViewDob.Text = dob.ToString("MMMM dd, yyyy");
                    litViewAddress.Text = Server.HtmlEncode(address);
                    litViewBio.Text = Server.HtmlEncode(bio);

                    string[] nameParts = fullName.Split(new[] { ' ' }, 2, StringSplitOptions.RemoveEmptyEntries);
                    editFirstName.Text = nameParts.Length > 0 ? nameParts[0] : "";
                    editLastName.Text = nameParts.Length > 1 ? nameParts[1] : "";
                    editEmail.Text = email;
                    editPhone.Text = phone;
                    editDob.Text = dob.ToString("yyyy-MM-dd");

                    if (editGender.Items.FindByValue(gender) != null)
                    {
                        editGender.ClearSelection();
                        editGender.SelectedValue = gender;
                    }
                    editAddress.Text = address;
                    editBio.Text = bio;
                }
            }
            catch (Exception ex)
            {
                LogError("Counselor.Profile.LoadUserProfile", ex);
            }
        }

        protected void cvEditDob_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DateTime dob;
            args.IsValid = DateTime.TryParse(args.Value, out dob)
                && dob >= new DateTime(1900, 1, 1)
                && dob.Date <= DateTime.Today;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            Page.Validate("EditProfile");
            if (!Page.IsValid) return;

            try
            {
                int userId = CurrentCounselorId;
                string fullName = (editFirstName.Text.Trim() + " " + editLastName.Text.Trim()).Trim();
                string email = editEmail.Text.Trim();
                string phone = editPhone.Text.Trim();
                string gender = editGender.SelectedValue;
                DateTime? dob = null;
                DateTime parsedDob;
                if (DateTime.TryParse(editDob.Text.Trim(), out parsedDob)) dob = parsedDob;
                string address = editAddress.Text.Trim();
                string bio = editBio.Text.Trim();

                Repo.UpdateUserProfile(userId, fullName, email, phone, gender, dob, address, bio);

                Session["UserName"] = fullName;
                Session["UserEmail"] = email;
                Session["UserGender"] = gender;
                if (dob.HasValue) Session["UserDob"] = dob.Value.ToString("yyyy-MM-dd");
                Session["UserAddress"] = address;
                Session["UserBio"] = bio;

                Repo.LogAction("Profile Updated", "Counselor updated profile details.", fullName);
                litAlertMessage.Text = "<div class='alert alert-success mt-3 mb-3' role='alert'><i class='fas fa-check-circle me-2'></i> Profile updated successfully!</div>";
                LoadUserProfile();
            }
            catch (Exception ex)
            {
                LogError("Counselor.Profile.btnSaveProfile_Click", ex);
                litAlertMessage.Text = "<div class='alert alert-danger mt-3 mb-3' role='alert'><i class='fas fa-times-circle me-2'></i> Error saving profile: " + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }
    }
}
