using System;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment.Admin
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                txtAdminEmail.Focus();
            }
        }

        protected void cvAdminEmail_ServerValidate(object source, ServerValidateEventArgs args)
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

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            Page.Validate("AdminLoginGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string email = txtAdminEmail.Text.Trim();
            string password = txtAdminPassword.Text;

            // 1. Check database for user with Admin or Officer role
            try
            {
                var user = OneGovernment.Models.DbHelper.AuthenticateUser(email, password);
                if (user != null && (string.Equals(user.Role, "Admin", StringComparison.OrdinalIgnoreCase) ||
                                     string.Equals(user.Role, "Officer", StringComparison.OrdinalIgnoreCase)))
                {
                    Session["AdminUser"] = user.Email;
                    Session["AdminName"] = user.FullName;
                    Session["AdminRole"] = user.Role;
                    Response.Redirect("Dashboard.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
            }
            catch
            {
                // Fall back to demo authentication
            }

            // 2. Demo credentials fallback
            if (string.Equals(email, "admin@onegovernment.gov.in", StringComparison.OrdinalIgnoreCase) && password == "Password123!")
            {
                Session["AdminUser"] = email;
                Session["AdminName"] = "Admin User";
                Session["AdminRole"] = "Super Administrator";
                Response.Redirect("Dashboard.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            else
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Invalid admin email or password. Please try again.";
            }
        }
    }
}
