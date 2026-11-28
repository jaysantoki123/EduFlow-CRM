namespace EduFlow.Admission_Manager
{
    public partial class Document_Verification
    {
        protected global::System.Web.UI.HtmlControls.HtmlForm form1;

        protected global::System.Web.UI.WebControls.Literal litApplicantSummary;
        protected global::System.Web.UI.WebControls.HyperLink lnkBackToApp;
        protected global::System.Web.UI.WebControls.HyperLink lnkGoToDecision;
        protected global::System.Web.UI.WebControls.Literal litDocCount;
        protected global::System.Web.UI.WebControls.Literal litDocVerifiedSub;
        protected global::System.Web.UI.WebControls.Literal litDocProgress;
        protected global::System.Web.UI.WebControls.Repeater rptDocList;
        protected global::System.Web.UI.WebControls.Literal litCurrentDocName;
        protected global::System.Web.UI.WebControls.Literal litCurrentDocStatus;
        protected global::System.Web.UI.WebControls.Literal litDocPreviewContent;

        protected global::System.Web.UI.WebControls.HiddenField verificationAction;
        protected global::System.Web.UI.WebControls.CustomValidator cvVerificationAction;

        protected global::System.Web.UI.WebControls.CheckBox chkLegible;
        protected global::System.Web.UI.WebControls.CheckBox chkNameMatches;
        protected global::System.Web.UI.WebControls.CheckBox chkNoTampering;
        protected global::System.Web.UI.WebControls.CheckBox chkOfficialSeal;
        protected global::System.Web.UI.WebControls.CustomValidator cvChecklist;

        protected global::System.Web.UI.WebControls.DropDownList rejectionReason;
        protected global::System.Web.UI.WebControls.CustomValidator cvRejectionReason;

        protected global::System.Web.UI.WebControls.TextBox verificationComments;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvVerificationComments;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revVerificationComments;

        protected global::System.Web.UI.WebControls.Button saveVerifyBtn;
    }
}
