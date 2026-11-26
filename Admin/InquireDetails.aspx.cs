using System;
using System.Data;
using EduFlow.Admin.Backend;

namespace EduFlow.Admin
{
    public partial class InquireDetails : AdminBasePage
    {
        private readonly AdminCrmRepository _crmRepo = new AdminCrmRepository();
        private readonly AdminUserRepository _userRepo = new AdminUserRepository();
        public DataRow CurrentInquiry { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id = GetQueryId("id");
                if (id <= 0)
                {
                    DataTable all = _crmRepo.GetInquiries();
                    if (all.Rows.Count > 0)
                        id = Convert.ToInt32(all.Rows[0]["id"]);
                }

                ViewState["InquiryId"] = id;
                if (id > 0)
                {
                    LoadInquiryAndNotes(id);
                }
            }
        }

        private void LoadInquiryAndNotes(int inquiryId)
        {
            CurrentInquiry = _crmRepo.GetInquiryById(inquiryId);
            DataTable notes = _crmRepo.GetNotesForInquiry(inquiryId);
            rptNotes.DataSource = notes;
            rptNotes.DataBind();
        }

        protected void btnAddNote_Click(object sender, EventArgs e)
        {
            int inquiryId = ViewState["InquiryId"] != null ? Convert.ToInt32(ViewState["InquiryId"]) : GetQueryId("id");
            if (inquiryId <= 0)
            {
                ShowAlert("No inquiry selected.");
                return;
            }

            string noteText = (txtNote.Text ?? "").Trim();
            if (string.IsNullOrEmpty(noteText))
            {
                ShowAlert("Please enter a note before adding.");
                return;
            }

            try
            {
                int? userId = null;
                string adminEmail = Convert.ToString(Session["AdminEmail"] ?? "");
                if (!string.IsNullOrWhiteSpace(adminEmail))
                {
                    DataRow userRow = _userRepo.GetUserByEmail(adminEmail);
                    if (userRow != null && userRow["id"] != DBNull.Value)
                        userId = Convert.ToInt32(userRow["id"]);
                }

                _crmRepo.InsertInquiryNote(inquiryId, userId, noteText);
                txtNote.Text = "";
                LoadInquiryAndNotes(inquiryId);
            }
            catch (Exception ex)
            {
                ShowAlert("Database error saving note: " + ex.Message);
            }
        }
    }
}
