using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;

namespace EduFlow.Admission_Manager
{
    public partial class Profile : AdmissionManagerBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAuthenticated();

            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"] ?? 2);
                DataRow userRow = Repo.GetUserById(userId);

                if (userRow != null)
                {
                    string fullName = Convert.ToString(userRow["name"]);
                    string email = Convert.ToString(userRow["email"]);
                    string phone = Convert.ToString(userRow["phone"]);
                    string role = Convert.ToString(userRow["role_name"] ?? "Admission Manager");
                    DateTime createdAt = DateTime.Now.AddYears(-2);
                    if (userRow.Table.Columns.Contains("created_at") && userRow["created_at"] != DBNull.Value)
                    {
                        DateTime.TryParse(Convert.ToString(userRow["created_at"]), out createdAt);
                    }

                    // Gender: prioritize DB, then Session fallback, then default Female
                    string gender = "Female";
                    if (userRow.Table.Columns.Contains("gender") && userRow["gender"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(userRow["gender"])))
                    {
                        gender = Convert.ToString(userRow["gender"]).Trim();
                    }
                    else if (Session["UserGender"] != null && !string.IsNullOrWhiteSpace(Session["UserGender"].ToString()))
                    {
                        gender = Session["UserGender"].ToString().Trim();
                    }

                    // DOB
                    DateTime dob = new DateTime(1988, 8, 12);
                    if (userRow.Table.Columns.Contains("dob") && userRow["dob"] != DBNull.Value)
                    {
                        DateTime.TryParse(Convert.ToString(userRow["dob"]), out dob);
                    }
                    else if (Session["UserDob"] != null)
                    {
                        DateTime.TryParse(Session["UserDob"].ToString(), out dob);
                    }

                    // Address
                    string address = "Pune, Maharashtra";
                    if (userRow.Table.Columns.Contains("address") && userRow["address"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(userRow["address"])))
                    {
                        address = Convert.ToString(userRow["address"]).Trim();
                    }
                    else if (Session["UserAddress"] != null)
                    {
                        address = Session["UserAddress"].ToString().Trim();
                    }

                    // Bio
                    string bio = "Coordinates admission operations and application processing.";
                    if (userRow.Table.Columns.Contains("bio") && userRow["bio"] != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(userRow["bio"])))
                    {
                        bio = Convert.ToString(userRow["bio"]).Trim();
                    }
                    else if (Session["UserBio"] != null)
                    {
                        bio = Session["UserBio"].ToString().Trim();
                    }

                    litProfileName.Text = fullName;
                    litViewFullName.Text = fullName;
                    litProfileRole.Text = string.IsNullOrEmpty(role) ? "Admission Manager" : role;
                    litProfileEmail.Text = email;
                    litViewEmail.Text = email;
                    litProfilePhone.Text = string.IsNullOrEmpty(phone) ? "+91 98765 10001" : phone;
                    litViewPhone.Text = string.IsNullOrEmpty(phone) ? "+91 98765 10001" : phone;
                    litEmployeeId.Text = "ADM-MGR-" + userId.ToString("D3");
                    litViewEmployeeId.Text = "ADM-MGR-" + userId.ToString("D3");
                    litJoinedDate.Text = "Joined " + createdAt.ToString("MMM yyyy");
                    litAvatarInitials.Text = GetInitials(fullName);

                    // View details literals
                    litViewGender.Text = gender;
                    litViewDob.Text = dob.ToString("MMMM dd, yyyy");
                    litViewAddress.Text = address;
                    litViewBio.Text = bio;

                    // Form controls for edit mode
                    string[] nameParts = fullName.Split(new[] { ' ' }, 2, StringSplitOptions.RemoveEmptyEntries);
                    editFirstName.Text = nameParts.Length > 0 ? nameParts[0] : "";
                    editLastName.Text = nameParts.Length > 1 ? nameParts[1] : "";
                    editEmail.Text = email;
                    editPhone.Text = string.IsNullOrEmpty(phone) ? "+91 98765 10001" : phone;
                    editDob.Text = dob.ToString("yyyy-MM-dd");

                    if (editGender.Items.FindByValue(gender) != null)
                    {
                        editGender.ClearSelection();
                        editGender.SelectedValue = gender;
                    }
                    else
                    {
                        // Match case-insensitively
                        foreach (ListItem item in editGender.Items)
                        {
                            if (string.Equals(item.Value, gender, StringComparison.OrdinalIgnoreCase))
                            {
                                editGender.ClearSelection();
                                item.Selected = true;
                                break;
                            }
                        }
                    }

                    editAddress.Text = address;
                    editBio.Text = bio;
                }
            }
            catch (Exception ex)
            {
                LogError("Profile.LoadUserProfile", ex);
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
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserId"] ?? 2);
                string first = editFirstName.Text.Trim();
                string last = editLastName.Text.Trim();
                string fullName = (first + " " + last).Trim();
                string email = editEmail.Text.Trim();
                string phone = editPhone.Text.Trim();
                string gender = editGender.SelectedValue;
                DateTime? dob = null;
                DateTime parsedDob;
                if (DateTime.TryParse(editDob.Text.Trim(), out parsedDob))
                {
                    dob = parsedDob;
                }
                string address = editAddress.Text.Trim();
                string bio = editBio.Text.Trim();

                int rowsUpdated = Repo.UpdateUserProfile(userId, fullName, email, phone, gender, dob, address, bio);

                // Update session state so any other page or base page reflects the updated profile
                Session["UserName"] = fullName;
                Session["UserEmail"] = email;
                Session["UserPhone"] = phone;
                Session["UserGender"] = gender;
                if (dob.HasValue) Session["UserDob"] = dob.Value.ToString("yyyy-MM-dd");
                Session["UserAddress"] = address;
                Session["UserBio"] = bio;

                Repo.LogAction("Profile Updated", "Admission manager updated profile details (Gender: " + gender + ").", fullName);

                litAlertMessage.Text = "<div class='alert alert-success mt-3 mb-3' role='alert'><i class='fas fa-check-circle me-2'></i> Profile updated successfully!</div>";
                LoadUserProfile();
            }
            catch (Exception ex)
            {
                LogError("Profile.btnSaveProfile_Click", ex);
                litAlertMessage.Text = "<div class='alert alert-danger mt-3 mb-3' role='alert'><i class='fas fa-times-circle me-2'></i> An error occurred while saving: " + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }
    }
}
