using System;
using System.Data;
using System.IO;
using System.Web.UI.WebControls;
using EduFlow.Admission_Manager.Backend;
using MySql.Data.MySqlClient;

namespace EduFlow.Admission_Manager
{
    public partial class Document_Verification : AdmissionManagerBasePage
    {
        public int DocProgressPercent
        {
            get { return ViewState["DocProgressPercent"] != null ? Convert.ToInt32(ViewState["DocProgressPercent"]) : 0; }
            set { ViewState["DocProgressPercent"] = value; }
        }

        public int SelectedDocumentId
        {
            get { return ViewState["CurrentDocId"] != null ? Convert.ToInt32(ViewState["CurrentDocId"]) : 0; }
            set { ViewState["CurrentDocId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int qDocId = GetQueryId("doc_id");
                if (qDocId > 0) SelectedDocumentId = qDocId;
                LoadDocumentsData();
            }
        }

        public bool IsSelectedDocument(object idObj)
        {
            int id;
            return idObj != null && int.TryParse(idObj.ToString(), out id) && id == SelectedDocumentId;
        }

        private void LoadDocumentsData()
        {
            int appId = ViewState["ApplicationId"] != null ? Convert.ToInt32(ViewState["ApplicationId"]) : GetQueryId();
            if (appId == 0)
            {
                DataTable apps = Repo.GetAllApplications();
                if (apps.Rows.Count > 0)
                    appId = Convert.ToInt32(apps.Rows[0]["id"]);
            }

            if (appId == 0)
            {
                Response.Redirect("Application_List.aspx");
                return;
            }

            try
            {
                ViewState["ApplicationId"] = appId;
                lnkBackToApp.NavigateUrl = "Application-Details.aspx?id=" + appId;
                lnkGoToDecision.NavigateUrl = "Admission_Approval.aspx?id=" + appId;

                DataRow app = Repo.GetApplicationById(appId);
                if (app != null)
                {
                    litApplicantSummary.Text = string.Format("{0} - #{1} - {2} ({3})",
                        app["applicant_name"], app["application_no"], app["course_name"], app["status"]);
                }

                DataTable dtDocs = Repo.GetDocumentsByApplication(appId);

                int totalDocs = dtDocs.Rows.Count;
                int verifiedDocs = 0;
                int firstPendingId = 0;
                bool selectedExists = false;

                foreach (DataRow row in dtDocs.Rows)
                {
                    int rowDocId = Convert.ToInt32(row["id"]);
                    if (rowDocId == SelectedDocumentId) selectedExists = true;

                    string status = Convert.ToString(row["verification_status"]);
                    if (string.Equals(status, "Verified", StringComparison.OrdinalIgnoreCase))
                        verifiedDocs++;
                    else if (firstPendingId == 0)
                        firstPendingId = rowDocId;
                }

                if (!selectedExists)
                {
                    SelectedDocumentId = firstPendingId > 0
                        ? firstPendingId
                        : (totalDocs > 0 ? Convert.ToInt32(dtDocs.Rows[0]["id"]) : 0);
                }

                rptDocList.DataSource = dtDocs;
                rptDocList.DataBind();

                int progressPct = totalDocs > 0 ? (verifiedDocs * 100 / totalDocs) : 0;
                DocProgressPercent = progressPct;
                litDocCount.Text = totalDocs.ToString();
                litDocVerifiedSub.Text = string.Format("{0} verified - {1} pending", verifiedDocs, totalDocs - verifiedDocs);
                litDocProgress.Text = progressPct + "%";

                BindSelectedDocumentPreview(app);
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading document verification: " + ex.Message, false);
            }
        }

        private void BindSelectedDocumentPreview(DataRow app)
        {
            if (SelectedDocumentId <= 0)
            {
                litCurrentDocName.Text = "No Documents Attached";
                litCurrentDocStatus.Text = "None";
                litDocPreviewContent.Text = "<div class='preview-placeholder'><i class='fas fa-folder-open'></i><p>No documents found for this application.</p><span>Ask the counselor or applicant to upload documents.</span></div>";
                saveVerifyBtn.Enabled = false;
                return;
            }

            saveVerifyBtn.Enabled = true;
            DataRow doc = Repo.GetDocumentById(SelectedDocumentId);
            if (doc == null) return;

            string docName = Convert.ToString(doc["document_name"]);
            string docStatus = Convert.ToString(doc["verification_status"]);
            string filePath = Convert.ToString(doc["file_path"] ?? "");
            string remarks = Convert.ToString(doc["remarks"] ?? "—");
            string verifiedBy = Convert.ToString(doc["verified_by_name"] ?? "Pending Review");

            litCurrentDocName.Text = Server.HtmlEncode(docName);
            litCurrentDocStatus.Text = Server.HtmlEncode(docStatus);

            string studentName = app != null ? Convert.ToString(app["applicant_name"]) : "Applicant";
            string courseName = app != null ? Convert.ToString(app["course_name"]) : "Program";
            string qual = app != null ? Convert.ToString(app["previous_qualification"] ?? "—") : "—";

            string resolvedUrl = !string.IsNullOrWhiteSpace(filePath) ? ResolveUrl(filePath) : "";
            bool hasPhysicalFile = false;
            if (!string.IsNullOrWhiteSpace(filePath))
            {
                try
                {
                    string physical = Server.MapPath(filePath);
                    hasPhysicalFile = File.Exists(physical);
                }
                catch { }
            }

            string ext = Path.GetExtension(filePath).ToLowerInvariant();
            string mediaHtml = "";
            if (hasPhysicalFile)
            {
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".gif")
                {
                    mediaHtml = string.Format("<div class='mb-3'><img src='{0}' alt='{1}' style='max-width:100%; max-height:360px; border-radius:8px; border:1px solid #ddd;' /></div>",
                        resolvedUrl, Server.HtmlEncode(docName));
                }
                else if (ext == ".pdf")
                {
                    mediaHtml = string.Format("<div class='mb-3'><iframe src='{0}' style='width:100%; height:360px; border:1px solid #ddd; border-radius:8px;'></iframe></div>", resolvedUrl);
                }
                mediaHtml += string.Format("<div class='mb-3'><a href='{0}' target='_blank' class='btn btn-sm btn-outline-primary'><i class='fas fa-external-link-alt me-1'></i>Open / Download File</a></div>", resolvedUrl);
            }
            else
            {
                mediaHtml = "<div class='mb-3 text-muted small'><i class='fas fa-file-signature fa-2x mb-2 text-primary d-block'></i>Physical copy / reference record attached for manual verification.</div>";
            }

            litDocPreviewContent.Text = string.Format(@"
                <div class='preview-placeholder' style='width:100%;'>
                    <p class='fw-bold mb-1'>{0}</p>
                    <span class='d-block mb-3'>File Ref: {1}</span>
                    {2}
                    <div style='margin:0 auto; padding:16px; background:white; border-radius:12px; max-width:520px; border:1px solid #e2e8f0;'>
                        <table style='width:100%; font-size:13px; text-align:left;'>
                            <tr><td class='py-1 text-muted'>Applicant</td><td class='py-1 fw-semibold'>{3}</td></tr>
                            <tr><td class='py-1 text-muted'>Course</td><td class='py-1'>{4}</td></tr>
                            <tr><td class='py-1 text-muted'>Qualification</td><td class='py-1'>{5}</td></tr>
                            <tr><td class='py-1 text-muted'>Verification Status</td><td class='py-1 fw-semibold'>{6}</td></tr>
                            <tr><td class='py-1 text-muted'>Verified By</td><td class='py-1'>{7}</td></tr>
                            <tr><td class='py-1 text-muted'>Remarks</td><td class='py-1'>{8}</td></tr>
                        </table>
                    </div>
                </div>",
                Server.HtmlEncode(docName),
                Server.HtmlEncode(string.IsNullOrWhiteSpace(filePath) ? "On File" : filePath),
                mediaHtml,
                Server.HtmlEncode(studentName),
                Server.HtmlEncode(courseName),
                Server.HtmlEncode(qual),
                Server.HtmlEncode(docStatus),
                Server.HtmlEncode(string.IsNullOrWhiteSpace(verifiedBy) ? "Pending Review" : verifiedBy),
                Server.HtmlEncode(remarks));
        }

        protected void rptDocList_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SelectDoc")
            {
                int docId;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out docId) && docId > 0)
                {
                    SelectedDocumentId = docId;
                    LoadDocumentsData();
                }
            }
        }

        protected void cvVerificationAction_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string action = verificationAction.Value;
            args.IsValid = action == "approve" || action == "reject" || action == "reupload";
        }

        protected void cvChecklist_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (verificationAction.Value != "approve")
            {
                args.IsValid = true;
                return;
            }

            args.IsValid = chkLegible.Checked && chkNameMatches.Checked &&
                           chkNoTampering.Checked && chkOfficialSeal.Checked;
        }

        protected void cvRejectionReason_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (verificationAction.Value != "reject")
            {
                args.IsValid = true;
                return;
            }

            args.IsValid = !string.IsNullOrWhiteSpace(rejectionReason.SelectedValue);
        }

        protected void saveVerifyBtn_Click(object sender, EventArgs e)
        {
            Page.Validate("verifyGroup");
            if (!Page.IsValid) return;

            int appId = ViewState["ApplicationId"] != null ? Convert.ToInt32(ViewState["ApplicationId"]) : GetQueryId();
            int docId = ViewState["CurrentDocId"] != null ? Convert.ToInt32(ViewState["CurrentDocId"]) : 0;

            string action = verificationAction.Value;
            string reason = rejectionReason.SelectedValue;
            string comments = verificationComments.Text.Trim();

            string status = "Pending";
            if (action == "approve") status = "Verified";
            else if (action == "reject") status = "Rejected";
            else if (action == "reupload") status = "Pending";

            string fullComments = comments;
            if (!string.IsNullOrEmpty(reason))
                fullComments = reason + " | " + fullComments;

            try
            {
                if (docId > 0)
                {
                    Repo.UpdateDocumentVerification(docId, status, CurrentUserId, fullComments);
                }

                // Check if all docs are now verified
                DataTable dtDocs = Repo.GetDocumentsByApplication(appId);
                bool allVerified = dtDocs.Rows.Count > 0;
                foreach (DataRow row in dtDocs.Rows)
                {
                    if (!string.Equals(Convert.ToString(row["verification_status"]), "Verified", StringComparison.OrdinalIgnoreCase))
                    {
                        allVerified = false;
                        break;
                    }
                }

                if (allVerified)
                {
                    Repo.UpdateApplicationStatus(appId, "Verified", "All application documents verified.");
                    Response.Redirect("Application-Details.aspx?id=" + appId + "&verified=1", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    if (status == "Rejected" || action == "reupload")
                    {
                        Repo.UpdateApplicationStatus(appId, "Document Pending", fullComments);
                    }
                    else
                    {
                        Repo.UpdateApplicationStatus(appId, "Under Review", "");
                    }
                    SelectedDocumentId = 0; // Advance to next pending document
                    verificationComments.Text = string.Empty;
                    LoadDocumentsData();
                    ShowAlert("Document marked " + status + ". Proceed with remaining documents.");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Verification failed: " + ex.Message, false);
            }
        }

        protected void skipBtn_Click(object sender, EventArgs e)
        {
            int appId = ViewState["ApplicationId"] != null ? Convert.ToInt32(ViewState["ApplicationId"]) : GetQueryId();
            Response.Redirect("Application-Details.aspx?id=" + appId, false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
