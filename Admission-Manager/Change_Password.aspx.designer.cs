namespace EduFlow.Admission_Manager
{
    public partial class Change_Password
    {
        protected global::System.Web.UI.HtmlControls.HtmlForm passwordForm;
        protected global::System.Web.UI.WebControls.Literal litPasswordAlert;
        protected global::System.Web.UI.WebControls.TextBox currentPassword;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvCurrentPassword;
        protected global::System.Web.UI.WebControls.TextBox newPassword;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvNewPassword;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revNewPassword;
        protected global::System.Web.UI.WebControls.CustomValidator cvDifferentPassword;
        protected global::System.Web.UI.WebControls.TextBox confirmPassword;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvConfirmPassword;
        protected global::System.Web.UI.WebControls.CompareValidator cvConfirmPassword;
        protected global::System.Web.UI.WebControls.CheckBox logoutAll;
        protected global::System.Web.UI.WebControls.Button btnUpdatePassword;
    }
}
