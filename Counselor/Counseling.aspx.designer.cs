namespace EduFlow.Counselor
{
    public partial class Counseling
    {
        protected global::System.Web.UI.HtmlControls.HtmlForm form1;
        protected global::System.Web.UI.WebControls.Button btnTabAll;
        protected global::System.Web.UI.WebControls.Button btnTabScheduled;
        protected global::System.Web.UI.WebControls.Button btnTabCompleted;
        protected global::System.Web.UI.WebControls.HiddenField hfActiveSessionId;
        protected global::System.Web.UI.WebControls.Repeater rptSessions;
        protected global::System.Web.UI.WebControls.Panel pnlNoSessions;
        protected global::System.Web.UI.WebControls.TextBox txtCounselingNotes;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvCounselingNotes;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revCounselingNotes;
        protected global::System.Web.UI.WebControls.CustomValidator cvCounselingNotes;
        protected global::System.Web.UI.WebControls.DropDownList ddlReadinessRating;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvReadinessRating;
        protected global::System.Web.UI.WebControls.CustomValidator cvReadinessRating;
        protected global::System.Web.UI.WebControls.DropDownList ddlRecommendedCourse;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvRecommendedCourse;
        protected global::System.Web.UI.WebControls.CustomValidator cvRecommendedCourse;
        protected global::System.Web.UI.WebControls.Button btnSaveNotes;
        protected global::System.Web.UI.WebControls.FileUpload fuStudentDocument;
        protected global::System.Web.UI.WebControls.CustomValidator cvStudentDocument;
        protected global::System.Web.UI.WebControls.DropDownList ddlDocumentCategory;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvDocumentCategory;
        protected global::System.Web.UI.WebControls.CustomValidator cvDocumentCategory;
        protected global::System.Web.UI.WebControls.Button btnUploadDocument;
        protected global::System.Web.UI.WebControls.DropDownList ddlNewSessionInquiry;
        protected global::System.Web.UI.WebControls.TextBox txtNewSessionDate;
        protected global::System.Web.UI.WebControls.TextBox txtNewSessionTime;
        protected global::System.Web.UI.WebControls.DropDownList ddlNewSessionMode;
        protected global::System.Web.UI.WebControls.TextBox txtNewSessionMeetingLink;
        protected global::System.Web.UI.WebControls.TextBox txtNewSessionAgenda;
        protected global::System.Web.UI.WebControls.Button btnScheduleSession;
    }
}
