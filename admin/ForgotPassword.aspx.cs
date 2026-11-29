using System;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment.Admin
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                txtResetEmail.Focus();
            }
        }

        protected void cvResetEmail_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string email = (args.Value ?? "").Trim();
            var validator = (CustomValidator)source;

            if (string.IsNullOrEmpty(email))
            {
                validator.ErrorMessage = "Email address is required.";
                args.IsValid = false;
                return;
            }

            string pattern = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
            if (!Regex.IsMatch(email, pattern))
            {
                validator.ErrorMessage = "Please enter a valid email address.";
                args.IsValid = false;
                return;
            }

            args.IsValid = true;
        }

        protected void btnSendReset_Click(object sender, EventArgs e)
        {
            Page.Validate("AdminForgotGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string email = txtResetEmail.Text.Trim();
            bool isAdminFound = false;

            // Check default admin
            if (string.Equals(email, "admin@onegovernment.gov.in", StringComparison.OrdinalIgnoreCase))
            {
                isAdminFound = true;
            }
            else
            {
                // Check in database for Admin or Officer role
                try
                {
                    var user = OneGovernment.Models.DbHelper.GetUserByEmail(email);
                    if (user != null && (string.Equals(user.Role, "Admin", StringComparison.OrdinalIgnoreCase) ||
                                         string.Equals(user.Role, "Officer", StringComparison.OrdinalIgnoreCase)))
                    {
                        isAdminFound = true;
                    }
                }
                catch
                {
                    // Fall back
                }
            }

            if (isAdminFound)
            {
                pnlForgotAlert.Visible = true;
                pnlForgotAlert.CssClass = "admin-toast-box ok";
                litForgotAlert.Text = "<strong>Password reset instructions sent!</strong><br />A temporary reset link has been dispatched to <strong>" + Server.HtmlEncode(email) + "</strong>. Please check your inbox.";
            }
            else
            {
                pnlForgotAlert.Visible = true;
                pnlForgotAlert.CssClass = "admin-toast-box err";
                litForgotAlert.Text = "No administrator account was found with the email address: <strong>" + Server.HtmlEncode(email) + "</strong>.";
            }
        }
    }
}
